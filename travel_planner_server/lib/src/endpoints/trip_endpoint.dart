import 'dart:io';
import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';
import 'package:travel_planner_server/src/services/ai_service.dart';
import 'package:travel_planner_server/src/services/image_service.dart';
import 'package:travel_planner_server/src/services/input_validator.dart';
import 'package:travel_planner_server/src/services/itinerary_export_service.dart';
import 'package:travel_planner_server/src/services/rate_limiter.dart';

/// Authenticated endpoint managing trips, AI itinerary generation,
/// day-level regeneration, editing, sharing, and exporting.
class TripEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final AiService _aiService = AiService();
  final ImageService _imageService = ImageService();

  /// Creates a new trip from [input], generates its initial AI itinerary,
  /// stores both in PostgreSQL, and logs activity history.
  Future<TripWithItinerary> createTrip(
    Session session,
    CreateTripInput input,
  ) async {
    final userId = _requireUserId(session);
    await EndpointRateLimiter.check(
      session,
      key: 'ai:$userId',
      maxRequests: 20,
      window: const Duration(hours: 1),
    );

    final destination = InputValidator.cleanText(
      input.destination,
      field: 'Destination',
      maxLen: 120,
    );
    if (input.endDate.isBefore(input.startDate)) {
      throw TravelPlannerException(
        message: 'End date must be on or after start date.',
        code: 'validation_error',
      );
    }
    final durationDays = input.endDate.difference(input.startDate).inDays + 1;
    if (durationDays < 1 || durationDays > 30) {
      throw TravelPlannerException(
        message: 'Trip duration must be between 1 and 30 days.',
        code: 'validation_error',
      );
    }
    if (input.groupSize < 1 || input.groupSize > 50) {
      throw TravelPlannerException(
        message: 'Group size must be between 1 and 50.',
        code: 'validation_error',
      );
    }
    if (input.budgetPerDayInr < 100 || input.budgetPerDayInr > 500000) {
      throw TravelPlannerException(
        message: 'Daily budget must be between ₹100 and ₹500,000.',
        code: 'validation_error',
      );
    }

    final rawStyle = input.travelStyle.trim().toLowerCase();
    final travelStyle = rawStyle.isEmpty
        ? 'cultural'
        : (InputValidator.allowedTravelStyles.contains(rawStyle)
              ? rawStyle
              : throw TravelPlannerException(
                  message: 'Unsupported travel style.',
                  code: 'validation_error',
                ));

    final rawPace = input.pace.trim().toLowerCase();
    final pace = rawPace.isEmpty
        ? 'moderate'
        : (InputValidator.allowedPaces.contains(rawPace)
              ? rawPace
              : throw TravelPlannerException(
                  message: 'Pace must be relaxed, moderate, or fast.',
                  code: 'validation_error',
                ));

    final interests = InputValidator.cleanTagList(
      input.interests,
      field: 'Interests',
      maxItems: 15,
      maxItemLen: 50,
    );
    final dietary = InputValidator.cleanTagList(
      input.dietaryRestrictions,
      field: 'Dietary restrictions',
      maxItems: 10,
      maxItemLen: 50,
    );
    final mobility = InputValidator.cleanOptionalText(
      input.mobilityConcerns,
      field: 'Mobility considerations',
      maxLen: 300,
    );
    final notes = InputValidator.cleanOptionalText(
      input.additionalNotes,
      field: 'Additional notes',
      maxLen: 500,
    );

    final unsplashKey =
        session.passwords['unsplashAccessKey'] ??
        Platform.environment['UNSPLASH_ACCESS_KEY'];
    final imageUrl = await _imageService.resolveDestinationImage(
      destination,
      unsplashAccessKey: unsplashKey,
    );

    final now = DateTime.now().toUtc();
    var trip = Trip(
      userId: userId,
      destination: destination,
      startDate: input.startDate.toUtc(),
      endDate: input.endDate.toUtc(),
      durationDays: durationDays,
      travelStyle: travelStyle,
      interests: interests,
      groupSize: input.groupSize,
      pace: pace,
      budgetPerDayInr: input.budgetPerDayInr,
      totalEstimatedCost: 0,
      dietaryRestrictions: dietary,
      mobilityConcerns: mobility,
      additionalNotes: notes,
      imageUrl: imageUrl,
      status: 'planned',
      isPublic: false,
      createdAt: now,
      updatedAt: now,
    );

    trip = await Trip.db.insertRow(session, trip);
    await _logHistory(
      session,
      userId: userId,
      tripId: trip.id,
      action: 'created',
      title: 'Created trip to ${trip.destination}',
      details:
          '${trip.durationDays} days · ${trip.travelStyle} · ₹${trip.budgetPerDayInr.round()}/day',
    );

    return _generateAndSaveItinerary(session, trip, userId, version: 1);
  }

  /// Regenerates the full itinerary for an existing [tripId].
  Future<TripWithItinerary> generateItinerary(
    Session session,
    int tripId,
  ) async {
    final userId = _requireUserId(session);
    await EndpointRateLimiter.check(
      session,
      key: 'ai:$userId',
      maxRequests: 20,
      window: const Duration(hours: 1),
    );
    final trip = await _findOwnedTrip(session, tripId, userId);

    final existing = await _latestItinerary(session, tripId);
    final nextVersion = (existing?.version ?? 0) + 1;

    return _generateAndSaveItinerary(
      session,
      trip,
      userId,
      version: nextVersion,
    );
  }

  /// Regenerates a single day of the trip itinerary with optional vibe feedback.
  Future<TripWithItinerary> regenerateDay(
    Session session,
    RegenerateDayInput input,
  ) async {
    final userId = _requireUserId(session);
    await EndpointRateLimiter.check(
      session,
      key: 'ai:$userId',
      maxRequests: 20,
      window: const Duration(hours: 1),
    );
    final trip = await _findOwnedTrip(session, input.tripId, userId);
    final itinerary = await _latestItinerary(session, trip.id!);

    if (itinerary == null) {
      throw TravelPlannerException(
        message: 'No itinerary exists for this trip yet.',
        code: 'not_found',
      );
    }
    if (input.dayNumber < 1 || input.dayNumber > itinerary.days.length) {
      throw TravelPlannerException(
        message: 'Invalid day number ${input.dayNumber}.',
        code: 'validation_error',
      );
    }

    final cleanFeedback = InputValidator.cleanOptionalText(
      input.vibeFeedback,
      field: 'Vibe feedback',
      maxLen: 300,
    );
    String? cleanPace;
    if (input.newPace != null && input.newPace!.trim().isNotEmpty) {
      final candidate = input.newPace!.trim().toLowerCase();
      if (!InputValidator.allowedPaces.contains(candidate)) {
        throw TravelPlannerException(
          message: 'Pace must be relaxed, moderate, or fast.',
          code: 'validation_error',
        );
      }
      cleanPace = candidate;
    }

    final updatedDay = await _aiService.regenerateDay(
      session,
      trip: trip,
      dayNumber: input.dayNumber,
      existingDays: itinerary.days,
      vibeFeedback: cleanFeedback,
      newPace: cleanPace,
    );

    final updatedDays = itinerary.days.map((d) {
      return d.dayNumber == input.dayNumber ? updatedDay : d;
    }).toList();

    final totalCost = updatedDays.fold<double>(
      0.0,
      (sum, d) => sum + d.estimatedCostInr,
    );
    final now = DateTime.now().toUtc();

    final savedItinerary = await Itinerary.db.updateRow(
      session,
      itinerary.copyWith(
        days: updatedDays,
        version: itinerary.version + 1,
        updatedAt: now,
      ),
    );

    final savedTrip = await Trip.db.updateRow(
      session,
      trip.copyWith(
        totalEstimatedCost: totalCost,
        pace: cleanPace ?? trip.pace,
        updatedAt: now,
      ),
    );

    await _logHistory(
      session,
      userId: userId,
      tripId: trip.id,
      action: 'regenerated_day',
      title: 'Refined Day ${input.dayNumber} of ${trip.destination}',
      details: cleanFeedback ?? 'Regenerated daily schedule',
    );

    return TripWithItinerary(trip: savedTrip, itinerary: savedItinerary);
  }

  /// Persists validated user edits to activities or notes across [days].
  Future<TripWithItinerary> updateItinerary(
    Session session,
    int tripId,
    List<ItineraryDay> days,
  ) async {
    final userId = _requireUserId(session);
    final trip = await _findOwnedTrip(session, tripId, userId);
    final itinerary = await _latestItinerary(session, tripId);

    if (itinerary == null) {
      throw TravelPlannerException(
        message: 'Itinerary not found for trip $tripId.',
        code: 'not_found',
      );
    }
    if (days.isEmpty || days.length > 30) {
      throw TravelPlannerException(
        message: 'Itinerary must contain between 1 and 30 days.',
        code: 'validation_error',
      );
    }

    final normalizedDays = days.map((day) {
      if (day.activities.length > 12) {
        throw TravelPlannerException(
          message: 'Each day cannot have more than 12 activities.',
          code: 'validation_error',
        );
      }
      final validatedActivities = day.activities.map((act) {
        final slot = act.slot.trim().toLowerCase();
        if (!InputValidator.allowedSlots.contains(slot)) {
          throw TravelPlannerException(
            message: 'Invalid activity slot "$slot".',
            code: 'validation_error',
          );
        }
        if (act.estimatedCostInr < 0 || act.estimatedCostInr > 1000000) {
          throw TravelPlannerException(
            message: 'Activity cost must be between ₹0 and ₹1,000,000.',
            code: 'validation_error',
          );
        }
        if (act.durationMinutes < 5 || act.durationMinutes > 720) {
          throw TravelPlannerException(
            message: 'Activity duration must be between 5 and 720 minutes.',
            code: 'validation_error',
          );
        }
        final cleanTitle = InputValidator.cleanText(
          act.title,
          field: 'Activity title',
          maxLen: 150,
        );
        final cleanDesc = InputValidator.cleanText(
          act.description,
          field: 'Activity description',
          maxLen: 600,
        );
        final cleanLoc = InputValidator.cleanText(
          act.locationName,
          field: 'Activity location',
          maxLen: 150,
        );
        final cleanImage = InputValidator.validateHttpsUrl(act.imageUrl);
        return act.copyWith(
          slot: slot,
          title: cleanTitle,
          description: cleanDesc,
          locationName: cleanLoc,
          imageUrl: cleanImage,
        );
      }).toList();

      final dayCost = validatedActivities.fold<double>(
        0.0,
        (sum, act) => sum + act.estimatedCostInr,
      );
      return day.copyWith(
        title: InputValidator.cleanText(
          day.title,
          field: 'Day title',
          maxLen: 150,
        ),
        notes: InputValidator.cleanOptionalText(
          day.notes,
          field: 'Day notes',
          maxLen: 500,
        ),
        activities: validatedActivities,
        estimatedCostInr: dayCost,
      );
    }).toList();

    final totalCost = normalizedDays.fold<double>(
      0.0,
      (sum, d) => sum + d.estimatedCostInr,
    );
    final now = DateTime.now().toUtc();

    final updatedItinerary = await Itinerary.db.updateRow(
      session,
      itinerary.copyWith(
        days: normalizedDays,
        updatedAt: now,
      ),
    );
    final updatedTrip = await Trip.db.updateRow(
      session,
      trip.copyWith(
        totalEstimatedCost: totalCost,
        updatedAt: now,
      ),
    );

    await _logHistory(
      session,
      userId: userId,
      tripId: trip.id,
      action: 'edited',
      title: 'Updated ${trip.destination} itinerary',
      details: 'Saved customized daily activities',
    );

    return TripWithItinerary(trip: updatedTrip, itinerary: updatedItinerary);
  }

  /// Lists all trips belonging to the authenticated user, newest first.
  Future<List<Trip>> listTrips(Session session) async {
    final userId = _requireUserId(session);
    return Trip.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Fetches a single owned [Trip] together with its latest [Itinerary].
  Future<TripWithItinerary> getTripDetail(
    Session session,
    int tripId,
  ) async {
    final userId = _requireUserId(session);
    final trip = await _findOwnedTrip(session, tripId, userId);
    final itinerary = await _latestItinerary(session, tripId);
    return TripWithItinerary(trip: trip, itinerary: itinerary);
  }

  /// Deletes an owned trip (cascades to itineraries) and logs history.
  Future<bool> deleteTrip(Session session, int tripId) async {
    final userId = _requireUserId(session);
    final trip = await _findOwnedTrip(session, tripId, userId);
    await Trip.db.deleteRow(session, trip);
    await _logHistory(
      session,
      userId: userId,
      tripId: null,
      action: 'deleted',
      title: 'Deleted trip to ${trip.destination}',
      details: 'Removed trip and its generated itinerary',
    );
    return true;
  }

  /// Generates (or reuses) a high-entropy public share token for [tripId].
  Future<String> createShareLink(Session session, int tripId) async {
    final userId = _requireUserId(session);
    final trip = await _findOwnedTrip(session, tripId, userId);

    final token = (trip.shareToken != null && trip.shareToken!.length >= 24)
        ? trip.shareToken!
        : _generateShareToken();

    await Trip.db.updateRow(
      session,
      trip.copyWith(
        shareToken: token,
        isPublic: true,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    await _logHistory(
      session,
      userId: userId,
      tripId: trip.id,
      action: 'shared',
      title: 'Shared ${trip.destination} itinerary',
      details: 'Generated public share link',
    );

    return token;
  }

  /// Revokes public sharing for [tripId].
  Future<bool> revokeShareLink(Session session, int tripId) async {
    final userId = _requireUserId(session);
    final trip = await _findOwnedTrip(session, tripId, userId);

    await Trip.db.updateRow(
      session,
      trip.copyWith(
        shareToken: null,
        isPublic: false,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    await _logHistory(
      session,
      userId: userId,
      tripId: trip.id,
      action: 'unshared',
      title: 'Revoked share link for ${trip.destination}',
      details: 'Made trip private',
    );

    return true;
  }

  /// Exports [tripId] as a formatted Markdown document.
  Future<String> exportItineraryMarkdown(
    Session session,
    int tripId,
  ) async {
    final detail = await getTripDetail(session, tripId);
    final userId = _requireUserId(session);
    await _logHistory(
      session,
      userId: userId,
      tripId: tripId,
      action: 'exported',
      title: 'Exported ${detail.trip.destination} itinerary',
      details: 'Generated Markdown travel summary',
    );
    return ItineraryExportService.toMarkdown(detail);
  }

  Future<TripWithItinerary> _generateAndSaveItinerary(
    Session session,
    Trip trip,
    UuidValue userId, {
    required int version,
  }) async {
    final result = await _aiService.generateItinerary(session, trip);
    final totalCost = result.days.fold<double>(
      0.0,
      (sum, d) => sum + d.estimatedCostInr,
    );
    final now = DateTime.now().toUtc();

    final itinerary = await Itinerary.db.insertRow(
      session,
      Itinerary(
        tripId: trip.id!,
        userId: userId,
        version: version,
        summary: result.summary,
        days: result.days,
        aiProviderUsed: result.providerUsed,
        promptUsed: result.promptUsed,
        createdAt: now,
        updatedAt: now,
      ),
    );

    final updatedTrip = await Trip.db.updateRow(
      session,
      trip.copyWith(
        totalEstimatedCost: totalCost,
        status: 'generated',
        updatedAt: now,
      ),
    );

    await _logHistory(
      session,
      userId: userId,
      tripId: trip.id,
      action: 'generated',
      title: 'Generated itinerary for ${trip.destination}',
      details:
          '${result.days.length} days via ${result.providerUsed} · Est. ₹${totalCost.round()}',
    );

    return TripWithItinerary(trip: updatedTrip, itinerary: itinerary);
  }

  Future<Trip> _findOwnedTrip(
    Session session,
    int tripId,
    UuidValue userId,
  ) async {
    final trip = await Trip.db.findById(session, tripId);
    if (trip == null || trip.userId != userId) {
      throw TravelPlannerException(
        message: 'Trip not found.',
        code: 'not_found',
      );
    }
    return trip;
  }

  Future<Itinerary?> _latestItinerary(Session session, int tripId) async {
    return Itinerary.db.findFirstRow(
      session,
      where: (t) => t.tripId.equals(tripId),
      orderBy: (t) => t.version.desc(),
    );
  }

  Future<void> _logHistory(
    Session session, {
    required UuidValue userId,
    required int? tripId,
    required String action,
    required String title,
    required String details,
  }) async {
    await TripHistory.db.insertRow(
      session,
      TripHistory(
        userId: userId,
        tripId: tripId,
        action: action,
        title: title,
        details: details,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  UuidValue _requireUserId(Session session) {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw TravelPlannerException(
        message: 'Authentication required.',
        code: 'unauthenticated',
      );
    }
    return userId;
  }

  String _generateShareToken() {
    const chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random.secure();
    return List.generate(32, (_) => chars[rand.nextInt(chars.length)]).join();
  }
}

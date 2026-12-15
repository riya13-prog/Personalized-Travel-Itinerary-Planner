import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';
import 'package:travel_planner_server/src/services/image_service.dart';
import 'package:travel_planner_server/src/services/input_validator.dart';

/// Authenticated endpoint for managing bookmarked places across trips.
class SavedPlaceEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Lists all saved places for the authenticated user.
  Future<List<SavedPlace>> listSavedPlaces(Session session) async {
    final userId = session.authenticated!.authUserId;
    return SavedPlace.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Bookmarks a validated place for the authenticated user and logs history.
  Future<SavedPlace> savePlace(Session session, SavedPlace place) async {
    final userId = session.authenticated!.authUserId;
    final cleanName = InputValidator.cleanText(
      place.name,
      field: 'Place name',
      maxLen: 150,
    );
    final cleanDest = InputValidator.cleanText(
      place.destination,
      field: 'Destination',
      maxLen: 120,
    );
    final cleanCat = InputValidator.cleanText(
      place.category,
      field: 'Category',
      maxLen: 50,
    );
    final cleanDesc = InputValidator.cleanText(
      place.description,
      field: 'Description',
      maxLen: 600,
    );
    final cleanCost = InputValidator.cleanOptionalText(
      place.costDisplay,
      field: 'Cost display',
      maxLen: 40,
    );
    if (place.durationMinutes != null &&
        (place.durationMinutes! < 1 || place.durationMinutes! > 1440)) {
      throw TravelPlannerException(
        message: 'Duration must be between 1 and 1440 minutes.',
        code: 'validation_error',
      );
    }

    final validatedUrl = InputValidator.validateHttpsUrl(place.imageUrl);
    final resolvedImage =
        validatedUrl ?? ImageService.curatedOrDefault(cleanDest);

    final created = await SavedPlace.db.insertRow(
      session,
      SavedPlace(
        userId: userId,
        tripId: place.tripId,
        name: cleanName,
        destination: cleanDest,
        category: cleanCat,
        description: cleanDesc,
        durationMinutes: place.durationMinutes,
        costDisplay: cleanCost,
        imageUrl: resolvedImage,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await TripHistory.db.insertRow(
      session,
      TripHistory(
        userId: userId,
        tripId: place.tripId,
        action: 'saved_place',
        title: 'Saved $cleanName',
        details: '$cleanDest · $cleanCat',
        createdAt: DateTime.now().toUtc(),
      ),
    );

    return created;
  }

  /// Removes a saved place owned by the authenticated user.
  Future<bool> removeSavedPlace(Session session, int placeId) async {
    final userId = session.authenticated!.authUserId;
    final existing = await SavedPlace.db.findById(session, placeId);
    if (existing == null || existing.userId != userId) {
      throw TravelPlannerException(
        message: 'Saved place not found.',
        code: 'not_found',
      );
    }
    await SavedPlace.db.deleteRow(session, existing);
    return true;
  }
}

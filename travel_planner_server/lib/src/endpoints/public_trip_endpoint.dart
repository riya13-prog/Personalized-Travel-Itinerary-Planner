import 'package:serverpod/serverpod.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';
import 'package:travel_planner_server/src/services/rate_limiter.dart';

/// Public endpoint allowing anyone with a valid share token to view a sanitized
/// shared trip without exposing private user identifiers or internal prompts.
class PublicTripEndpoint extends Endpoint {
  static final RegExp _tokenPattern = RegExp(r'^[a-zA-Z0-9]{12,64}$');

  /// Returns the sanitized [PublicSharedTrip] for [shareToken], if public.
  Future<PublicSharedTrip> getSharedTrip(
    Session session,
    String shareToken,
  ) async {
    final cleaned = shareToken.trim();
    if (!_tokenPattern.hasMatch(cleaned)) {
      throw TravelPlannerException(
        message: 'Invalid share token.',
        code: 'validation_error',
      );
    }

    await EndpointRateLimiter.check(
      session,
      key: 'public_trip:$cleaned',
      maxRequests: 120,
      window: const Duration(minutes: 1),
    );

    final trip = await Trip.db.findFirstRow(
      session,
      where: (t) => t.shareToken.equals(cleaned) & t.isPublic.equals(true),
    );
    if (trip == null) {
      throw TravelPlannerException(
        message: 'Shared itinerary not found or no longer public.',
        code: 'not_found',
      );
    }

    final itinerary = await Itinerary.db.findFirstRow(
      session,
      where: (t) => t.tripId.equals(trip.id!),
      orderBy: (t) => t.version.desc(),
    );

    return PublicSharedTrip(
      destination: trip.destination,
      startDate: trip.startDate,
      endDate: trip.endDate,
      durationDays: trip.durationDays,
      travelStyle: trip.travelStyle,
      interests: trip.interests,
      groupSize: trip.groupSize,
      pace: trip.pace,
      budgetPerDayInr: trip.budgetPerDayInr,
      totalEstimatedCost: trip.totalEstimatedCost,
      imageUrl: trip.imageUrl,
      summary: itinerary?.summary,
      days: itinerary?.days ?? [],
    );
  }
}

import 'package:serverpod/serverpod.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';

/// Public endpoint allowing anyone with a valid share token to view a shared trip.
class PublicTripEndpoint extends Endpoint {
  /// Returns the shared [TripWithItinerary] for [shareToken], if public.
  Future<TripWithItinerary> getSharedTrip(
    Session session,
    String shareToken,
  ) async {
    final cleaned = shareToken.trim();
    if (cleaned.isEmpty) {
      throw TravelPlannerException(
        message: 'Share token is required.',
        code: 'validation_error',
      );
    }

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

    return TripWithItinerary(trip: trip, itinerary: itinerary);
  }
}

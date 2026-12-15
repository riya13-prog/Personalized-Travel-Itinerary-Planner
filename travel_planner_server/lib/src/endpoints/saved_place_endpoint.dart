import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';
import 'package:travel_planner_server/src/services/image_service.dart';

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

  /// Bookmarks a place for the authenticated user and records trip history.
  Future<SavedPlace> savePlace(Session session, SavedPlace place) async {
    final userId = session.authenticated!.authUserId;
    final resolvedImage = (place.imageUrl != null && place.imageUrl!.isNotEmpty)
        ? place.imageUrl!
        : ImageService.curatedOrDefault(place.destination);

    final created = await SavedPlace.db.insertRow(
      session,
      place.copyWith(
        id: null,
        userId: userId,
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
        title: 'Saved ${place.name}',
        details: '${place.destination} · ${place.category}',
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

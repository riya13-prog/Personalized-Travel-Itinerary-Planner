import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';

/// Authenticated endpoint aggregating workspace KPIs, recent trips, and activity.
class DashboardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns an overview summary for the authenticated traveler's workspace.
  Future<DashboardSummary> getDashboardSummary(Session session) async {
    final userId = session.authenticated!.authUserId;

    final totalTrips = await Trip.db.count(
      session,
      where: (t) => t.userId.equals(userId),
    );
    final generatedItineraries = await Itinerary.db.count(
      session,
      where: (t) => t.userId.equals(userId),
    );
    final savedPlacesCount = await SavedPlace.db.count(
      session,
      where: (t) => t.userId.equals(userId),
    );

    final recentTrips = await Trip.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 6,
    );

    final recentHistory = await TripHistory.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 25,
    );

    return DashboardSummary(
      totalTrips: totalTrips,
      generatedItineraries: generatedItineraries,
      savedPlacesCount: savedPlacesCount,
      recentTrips: recentTrips,
      recentHistory: recentHistory,
    );
  }
}

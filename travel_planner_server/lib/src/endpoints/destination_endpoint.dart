import 'package:serverpod/serverpod.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';
import 'package:travel_planner_server/src/services/destination_catalog.dart';

/// Public endpoint serving curated destination recommendations by vibe.
class DestinationEndpoint extends Endpoint {
  /// Returns curated destinations optionally filtered by [vibe] and [query].
  Future<List<DestinationInfo>> listDestinations(
    Session session, {
    String? vibe,
    String? query,
  }) async {
    return DestinationCatalog.filter(vibe: vibe, query: query);
  }
}

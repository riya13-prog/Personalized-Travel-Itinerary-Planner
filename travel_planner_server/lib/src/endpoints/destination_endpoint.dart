import 'package:serverpod/serverpod.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';
import 'package:travel_planner_server/src/services/destination_catalog.dart';
import 'package:travel_planner_server/src/services/input_validator.dart';

/// Public endpoint serving curated destination recommendations by vibe.
class DestinationEndpoint extends Endpoint {
  /// Returns curated destinations optionally filtered by [vibe] and [query].
  Future<List<DestinationInfo>> listDestinations(
    Session session, {
    String? vibe,
    String? query,
  }) async {
    final safeVibe = InputValidator.cleanOptionalText(
      vibe,
      field: 'Vibe',
      maxLen: 40,
    );
    final safeQuery = InputValidator.cleanOptionalText(
      query,
      field: 'Search query',
      maxLen: 100,
    );
    return DestinationCatalog.filter(vibe: safeVibe, query: safeQuery);
  }
}

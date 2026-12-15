/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:travel_planner_client/src/protocol/protocol.dart' as _i4rll8dq;
import 'trip.dart' as _itnschwf;
import 'trip_history.dart' as _iy8u7mc8;

/// Workspace overview summary for the authenticated traveler.
abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.totalTrips,
    required this.generatedItineraries,
    required this.savedPlacesCount,
    required this.recentTrips,
    required this.recentHistory,
  });

  factory DashboardSummary({
    required int totalTrips,
    required int generatedItineraries,
    required int savedPlacesCount,
    required List<_itnschwf.Trip> recentTrips,
    required List<_iy8u7mc8.TripHistory> recentHistory,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      totalTrips: jsonSerialization['totalTrips'] as int,
      generatedItineraries: jsonSerialization['generatedItineraries'] as int,
      savedPlacesCount: jsonSerialization['savedPlacesCount'] as int,
      recentTrips: _i4rll8dq.Protocol().deserialize<List<_itnschwf.Trip>>(
        jsonSerialization['recentTrips'],
      ),
      recentHistory: _i4rll8dq.Protocol()
          .deserialize<List<_iy8u7mc8.TripHistory>>(
            jsonSerialization['recentHistory'],
          ),
    );
  }

  int totalTrips;

  int generatedItineraries;

  int savedPlacesCount;

  List<_itnschwf.Trip> recentTrips;

  List<_iy8u7mc8.TripHistory> recentHistory;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    int? totalTrips,
    int? generatedItineraries,
    int? savedPlacesCount,
    List<_itnschwf.Trip>? recentTrips,
    List<_iy8u7mc8.TripHistory>? recentHistory,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'totalTrips': totalTrips,
      'generatedItineraries': generatedItineraries,
      'savedPlacesCount': savedPlacesCount,
      'recentTrips': recentTrips.toJson(valueToJson: (v) => v.toJson()),
      'recentHistory': recentHistory.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'totalTrips': totalTrips,
      'generatedItineraries': generatedItineraries,
      'savedPlacesCount': savedPlacesCount,
      'recentTrips': recentTrips.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentHistory': recentHistory.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required int totalTrips,
    required int generatedItineraries,
    required int savedPlacesCount,
    required List<_itnschwf.Trip> recentTrips,
    required List<_iy8u7mc8.TripHistory> recentHistory,
  }) : super._(
         totalTrips: totalTrips,
         generatedItineraries: generatedItineraries,
         savedPlacesCount: savedPlacesCount,
         recentTrips: recentTrips,
         recentHistory: recentHistory,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    int? totalTrips,
    int? generatedItineraries,
    int? savedPlacesCount,
    List<_itnschwf.Trip>? recentTrips,
    List<_iy8u7mc8.TripHistory>? recentHistory,
  }) {
    return DashboardSummary(
      totalTrips: totalTrips ?? this.totalTrips,
      generatedItineraries: generatedItineraries ?? this.generatedItineraries,
      savedPlacesCount: savedPlacesCount ?? this.savedPlacesCount,
      recentTrips:
          recentTrips ?? this.recentTrips.map((e0) => e0.copyWith()).toList(),
      recentHistory:
          recentHistory ??
          this.recentHistory.map((e0) => e0.copyWith()).toList(),
    );
  }
}

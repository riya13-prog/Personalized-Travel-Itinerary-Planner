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
import 'itinerary.dart' as _igsx5olj;
import 'trip.dart' as _itnschwf;

/// Combined trip and its latest generated itinerary.
abstract class TripWithItinerary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TripWithItinerary._({
    required this.trip,
    this.itinerary,
  });

  factory TripWithItinerary({
    required _itnschwf.Trip trip,
    _igsx5olj.Itinerary? itinerary,
  }) = _TripWithItineraryImpl;

  factory TripWithItinerary.fromJson(Map<String, dynamic> jsonSerialization) {
    return TripWithItinerary(
      trip: _i4rll8dq.Protocol().deserialize<_itnschwf.Trip>(
        jsonSerialization['trip'],
      ),
      itinerary: jsonSerialization['itinerary'] == null
          ? null
          : _i4rll8dq.Protocol().deserialize<_igsx5olj.Itinerary>(
              jsonSerialization['itinerary'],
            ),
    );
  }

  _itnschwf.Trip trip;

  _igsx5olj.Itinerary? itinerary;

  /// Returns a shallow copy of this [TripWithItinerary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TripWithItinerary copyWith({
    _itnschwf.Trip? trip,
    _igsx5olj.Itinerary? itinerary =
        const _UndefinedTripWithItinerary$itinerary(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TripWithItinerary',
      'trip': trip.toJson(),
      if (itinerary != null) 'itinerary': itinerary?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TripWithItinerary',
      'trip': trip.toJsonForProtocol(),
      if (itinerary != null) 'itinerary': itinerary?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedTripWithItinerary$itinerary extends _isc.UndefinedSentinel
    implements _igsx5olj.Itinerary {
  const _UndefinedTripWithItinerary$itinerary();
}

class _TripWithItineraryImpl extends TripWithItinerary {
  _TripWithItineraryImpl({
    required _itnschwf.Trip trip,
    _igsx5olj.Itinerary? itinerary,
  }) : super._(
         trip: trip,
         itinerary: itinerary,
       );

  /// Returns a shallow copy of this [TripWithItinerary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TripWithItinerary copyWith({
    _itnschwf.Trip? trip,
    _igsx5olj.Itinerary? itinerary =
        const _UndefinedTripWithItinerary$itinerary(),
  }) {
    return TripWithItinerary(
      trip: trip ?? this.trip.copyWith(),
      itinerary: itinerary is _isc.UndefinedSentinel
          ? this.itinerary?.copyWith()
          : itinerary,
    );
  }
}

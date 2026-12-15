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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:travel_planner_server/src/generated/protocol.dart' as _ir2oorcx;
import 'itinerary.dart' as _igsx5olj;
import 'trip.dart' as _itnschwf;

/// Combined trip and its latest generated itinerary.
abstract class TripWithItinerary
    implements _is.SerializableModel, _is.ProtocolSerialization {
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
      trip: _ir2oorcx.Protocol().deserialize<_itnschwf.Trip>(
        jsonSerialization['trip'],
      ),
      itinerary: jsonSerialization['itinerary'] == null
          ? null
          : _ir2oorcx.Protocol().deserialize<_igsx5olj.Itinerary>(
              jsonSerialization['itinerary'],
            ),
    );
  }

  _itnschwf.Trip trip;

  _igsx5olj.Itinerary? itinerary;

  /// Returns a shallow copy of this [TripWithItinerary]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedTripWithItinerary$itinerary extends _is.UndefinedSentinel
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
  @_is.useResult
  @override
  TripWithItinerary copyWith({
    _itnschwf.Trip? trip,
    _igsx5olj.Itinerary? itinerary =
        const _UndefinedTripWithItinerary$itinerary(),
  }) {
    return TripWithItinerary(
      trip: trip ?? this.trip.copyWith(),
      itinerary: itinerary is _is.UndefinedSentinel
          ? this.itinerary?.copyWith()
          : itinerary,
    );
  }
}

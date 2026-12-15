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
import 'itinerary_day.dart' as _ijdrw340;

/// Sanitized public DTO for shared itineraries (excludes private userId and internal prompt data).
abstract class PublicSharedTrip
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PublicSharedTrip._({
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.durationDays,
    required this.travelStyle,
    required this.interests,
    required this.groupSize,
    required this.pace,
    required this.budgetPerDayInr,
    required this.totalEstimatedCost,
    this.imageUrl,
    this.summary,
    required this.days,
  });

  factory PublicSharedTrip({
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
    required int durationDays,
    required String travelStyle,
    required List<String> interests,
    required int groupSize,
    required String pace,
    required double budgetPerDayInr,
    required double totalEstimatedCost,
    String? imageUrl,
    String? summary,
    required List<_ijdrw340.ItineraryDay> days,
  }) = _PublicSharedTripImpl;

  factory PublicSharedTrip.fromJson(Map<String, dynamic> jsonSerialization) {
    return PublicSharedTrip(
      destination: jsonSerialization['destination'] as String,
      startDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      endDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['endDate'],
      ),
      durationDays: jsonSerialization['durationDays'] as int,
      travelStyle: jsonSerialization['travelStyle'] as String,
      interests: _i4rll8dq.Protocol().deserialize<List<String>>(
        jsonSerialization['interests'],
      ),
      groupSize: jsonSerialization['groupSize'] as int,
      pace: jsonSerialization['pace'] as String,
      budgetPerDayInr: (jsonSerialization['budgetPerDayInr'] as num).toDouble(),
      totalEstimatedCost: (jsonSerialization['totalEstimatedCost'] as num)
          .toDouble(),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      summary: jsonSerialization['summary'] as String?,
      days: _i4rll8dq.Protocol().deserialize<List<_ijdrw340.ItineraryDay>>(
        jsonSerialization['days'],
      ),
    );
  }

  String destination;

  DateTime startDate;

  DateTime endDate;

  int durationDays;

  String travelStyle;

  List<String> interests;

  int groupSize;

  String pace;

  double budgetPerDayInr;

  double totalEstimatedCost;

  String? imageUrl;

  String? summary;

  List<_ijdrw340.ItineraryDay> days;

  /// Returns a shallow copy of this [PublicSharedTrip]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PublicSharedTrip copyWith({
    String? destination,
    DateTime? startDate,
    DateTime? endDate,
    int? durationDays,
    String? travelStyle,
    List<String>? interests,
    int? groupSize,
    String? pace,
    double? budgetPerDayInr,
    double? totalEstimatedCost,
    String? imageUrl,
    String? summary,
    List<_ijdrw340.ItineraryDay>? days,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PublicSharedTrip',
      'destination': destination,
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'durationDays': durationDays,
      'travelStyle': travelStyle,
      'interests': interests.toJson(),
      'groupSize': groupSize,
      'pace': pace,
      'budgetPerDayInr': budgetPerDayInr,
      'totalEstimatedCost': totalEstimatedCost,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (summary != null) 'summary': summary,
      'days': days.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PublicSharedTrip',
      'destination': destination,
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'durationDays': durationDays,
      'travelStyle': travelStyle,
      'interests': interests.toJson(),
      'groupSize': groupSize,
      'pace': pace,
      'budgetPerDayInr': budgetPerDayInr,
      'totalEstimatedCost': totalEstimatedCost,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (summary != null) 'summary': summary,
      'days': days.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PublicSharedTripImpl extends PublicSharedTrip {
  _PublicSharedTripImpl({
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
    required int durationDays,
    required String travelStyle,
    required List<String> interests,
    required int groupSize,
    required String pace,
    required double budgetPerDayInr,
    required double totalEstimatedCost,
    String? imageUrl,
    String? summary,
    required List<_ijdrw340.ItineraryDay> days,
  }) : super._(
         destination: destination,
         startDate: startDate,
         endDate: endDate,
         durationDays: durationDays,
         travelStyle: travelStyle,
         interests: interests,
         groupSize: groupSize,
         pace: pace,
         budgetPerDayInr: budgetPerDayInr,
         totalEstimatedCost: totalEstimatedCost,
         imageUrl: imageUrl,
         summary: summary,
         days: days,
       );

  /// Returns a shallow copy of this [PublicSharedTrip]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PublicSharedTrip copyWith({
    String? destination,
    DateTime? startDate,
    DateTime? endDate,
    int? durationDays,
    String? travelStyle,
    List<String>? interests,
    int? groupSize,
    String? pace,
    double? budgetPerDayInr,
    double? totalEstimatedCost,
    Object? imageUrl = _Undefined,
    Object? summary = _Undefined,
    List<_ijdrw340.ItineraryDay>? days,
  }) {
    return PublicSharedTrip(
      destination: destination ?? this.destination,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      durationDays: durationDays ?? this.durationDays,
      travelStyle: travelStyle ?? this.travelStyle,
      interests: interests ?? this.interests.map((e0) => e0).toList(),
      groupSize: groupSize ?? this.groupSize,
      pace: pace ?? this.pace,
      budgetPerDayInr: budgetPerDayInr ?? this.budgetPerDayInr,
      totalEstimatedCost: totalEstimatedCost ?? this.totalEstimatedCost,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      summary: summary is String? ? summary : this.summary,
      days: days ?? this.days.map((e0) => e0.copyWith()).toList(),
    );
  }
}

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
import 'itinerary_activity.dart' as _izv7fp42;

/// A single day plan containing ordered time-slot activities.
abstract class ItineraryDay
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ItineraryDay._({
    required this.dayNumber,
    required this.dateLabel,
    required this.title,
    required this.dailyCapInr,
    required this.estimatedCostInr,
    required this.activities,
    this.notes,
  });

  factory ItineraryDay({
    required int dayNumber,
    required String dateLabel,
    required String title,
    required double dailyCapInr,
    required double estimatedCostInr,
    required List<_izv7fp42.ItineraryActivity> activities,
    String? notes,
  }) = _ItineraryDayImpl;

  factory ItineraryDay.fromJson(Map<String, dynamic> jsonSerialization) {
    return ItineraryDay(
      dayNumber: jsonSerialization['dayNumber'] as int,
      dateLabel: jsonSerialization['dateLabel'] as String,
      title: jsonSerialization['title'] as String,
      dailyCapInr: (jsonSerialization['dailyCapInr'] as num).toDouble(),
      estimatedCostInr: (jsonSerialization['estimatedCostInr'] as num)
          .toDouble(),
      activities: _i4rll8dq.Protocol()
          .deserialize<List<_izv7fp42.ItineraryActivity>>(
            jsonSerialization['activities'],
          ),
      notes: jsonSerialization['notes'] as String?,
    );
  }

  int dayNumber;

  String dateLabel;

  String title;

  double dailyCapInr;

  double estimatedCostInr;

  List<_izv7fp42.ItineraryActivity> activities;

  String? notes;

  /// Returns a shallow copy of this [ItineraryDay]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ItineraryDay copyWith({
    int? dayNumber,
    String? dateLabel,
    String? title,
    double? dailyCapInr,
    double? estimatedCostInr,
    List<_izv7fp42.ItineraryActivity>? activities,
    String? notes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ItineraryDay',
      'dayNumber': dayNumber,
      'dateLabel': dateLabel,
      'title': title,
      'dailyCapInr': dailyCapInr,
      'estimatedCostInr': estimatedCostInr,
      'activities': activities.toJson(valueToJson: (v) => v.toJson()),
      if (notes != null) 'notes': notes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ItineraryDay',
      'dayNumber': dayNumber,
      'dateLabel': dateLabel,
      'title': title,
      'dailyCapInr': dailyCapInr,
      'estimatedCostInr': estimatedCostInr,
      'activities': activities.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (notes != null) 'notes': notes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItineraryDayImpl extends ItineraryDay {
  _ItineraryDayImpl({
    required int dayNumber,
    required String dateLabel,
    required String title,
    required double dailyCapInr,
    required double estimatedCostInr,
    required List<_izv7fp42.ItineraryActivity> activities,
    String? notes,
  }) : super._(
         dayNumber: dayNumber,
         dateLabel: dateLabel,
         title: title,
         dailyCapInr: dailyCapInr,
         estimatedCostInr: estimatedCostInr,
         activities: activities,
         notes: notes,
       );

  /// Returns a shallow copy of this [ItineraryDay]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ItineraryDay copyWith({
    int? dayNumber,
    String? dateLabel,
    String? title,
    double? dailyCapInr,
    double? estimatedCostInr,
    List<_izv7fp42.ItineraryActivity>? activities,
    Object? notes = _Undefined,
  }) {
    return ItineraryDay(
      dayNumber: dayNumber ?? this.dayNumber,
      dateLabel: dateLabel ?? this.dateLabel,
      title: title ?? this.title,
      dailyCapInr: dailyCapInr ?? this.dailyCapInr,
      estimatedCostInr: estimatedCostInr ?? this.estimatedCostInr,
      activities:
          activities ?? this.activities.map((e0) => e0.copyWith()).toList(),
      notes: notes is String? ? notes : this.notes,
    );
  }
}

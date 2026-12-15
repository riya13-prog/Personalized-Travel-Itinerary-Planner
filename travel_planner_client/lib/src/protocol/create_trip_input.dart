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

/// Request payload from the multi-step Create Trip wizard.
abstract class CreateTripInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CreateTripInput._({
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.travelStyle,
    required this.interests,
    required this.groupSize,
    required this.pace,
    required this.budgetPerDayInr,
    required this.dietaryRestrictions,
    this.mobilityConcerns,
    this.additionalNotes,
  });

  factory CreateTripInput({
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
    required String travelStyle,
    required List<String> interests,
    required int groupSize,
    required String pace,
    required double budgetPerDayInr,
    required List<String> dietaryRestrictions,
    String? mobilityConcerns,
    String? additionalNotes,
  }) = _CreateTripInputImpl;

  factory CreateTripInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return CreateTripInput(
      destination: jsonSerialization['destination'] as String,
      startDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      endDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['endDate'],
      ),
      travelStyle: jsonSerialization['travelStyle'] as String,
      interests: _i4rll8dq.Protocol().deserialize<List<String>>(
        jsonSerialization['interests'],
      ),
      groupSize: jsonSerialization['groupSize'] as int,
      pace: jsonSerialization['pace'] as String,
      budgetPerDayInr: (jsonSerialization['budgetPerDayInr'] as num).toDouble(),
      dietaryRestrictions: _i4rll8dq.Protocol().deserialize<List<String>>(
        jsonSerialization['dietaryRestrictions'],
      ),
      mobilityConcerns: jsonSerialization['mobilityConcerns'] as String?,
      additionalNotes: jsonSerialization['additionalNotes'] as String?,
    );
  }

  String destination;

  DateTime startDate;

  DateTime endDate;

  String travelStyle;

  List<String> interests;

  int groupSize;

  String pace;

  double budgetPerDayInr;

  List<String> dietaryRestrictions;

  String? mobilityConcerns;

  String? additionalNotes;

  /// Returns a shallow copy of this [CreateTripInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CreateTripInput copyWith({
    String? destination,
    DateTime? startDate,
    DateTime? endDate,
    String? travelStyle,
    List<String>? interests,
    int? groupSize,
    String? pace,
    double? budgetPerDayInr,
    List<String>? dietaryRestrictions,
    String? mobilityConcerns,
    String? additionalNotes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CreateTripInput',
      'destination': destination,
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'travelStyle': travelStyle,
      'interests': interests.toJson(),
      'groupSize': groupSize,
      'pace': pace,
      'budgetPerDayInr': budgetPerDayInr,
      'dietaryRestrictions': dietaryRestrictions.toJson(),
      if (mobilityConcerns != null) 'mobilityConcerns': mobilityConcerns,
      if (additionalNotes != null) 'additionalNotes': additionalNotes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CreateTripInput',
      'destination': destination,
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'travelStyle': travelStyle,
      'interests': interests.toJson(),
      'groupSize': groupSize,
      'pace': pace,
      'budgetPerDayInr': budgetPerDayInr,
      'dietaryRestrictions': dietaryRestrictions.toJson(),
      if (mobilityConcerns != null) 'mobilityConcerns': mobilityConcerns,
      if (additionalNotes != null) 'additionalNotes': additionalNotes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CreateTripInputImpl extends CreateTripInput {
  _CreateTripInputImpl({
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
    required String travelStyle,
    required List<String> interests,
    required int groupSize,
    required String pace,
    required double budgetPerDayInr,
    required List<String> dietaryRestrictions,
    String? mobilityConcerns,
    String? additionalNotes,
  }) : super._(
         destination: destination,
         startDate: startDate,
         endDate: endDate,
         travelStyle: travelStyle,
         interests: interests,
         groupSize: groupSize,
         pace: pace,
         budgetPerDayInr: budgetPerDayInr,
         dietaryRestrictions: dietaryRestrictions,
         mobilityConcerns: mobilityConcerns,
         additionalNotes: additionalNotes,
       );

  /// Returns a shallow copy of this [CreateTripInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CreateTripInput copyWith({
    String? destination,
    DateTime? startDate,
    DateTime? endDate,
    String? travelStyle,
    List<String>? interests,
    int? groupSize,
    String? pace,
    double? budgetPerDayInr,
    List<String>? dietaryRestrictions,
    Object? mobilityConcerns = _Undefined,
    Object? additionalNotes = _Undefined,
  }) {
    return CreateTripInput(
      destination: destination ?? this.destination,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      travelStyle: travelStyle ?? this.travelStyle,
      interests: interests ?? this.interests.map((e0) => e0).toList(),
      groupSize: groupSize ?? this.groupSize,
      pace: pace ?? this.pace,
      budgetPerDayInr: budgetPerDayInr ?? this.budgetPerDayInr,
      dietaryRestrictions:
          dietaryRestrictions ??
          this.dietaryRestrictions.map((e0) => e0).toList(),
      mobilityConcerns: mobilityConcerns is String?
          ? mobilityConcerns
          : this.mobilityConcerns,
      additionalNotes: additionalNotes is String?
          ? additionalNotes
          : this.additionalNotes,
    );
  }
}

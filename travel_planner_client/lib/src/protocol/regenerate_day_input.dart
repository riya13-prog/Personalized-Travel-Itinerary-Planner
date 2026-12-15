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

/// Request payload to regenerate or refine a single day of an itinerary.
abstract class RegenerateDayInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RegenerateDayInput._({
    required this.tripId,
    required this.dayNumber,
    this.vibeFeedback,
    this.newPace,
  });

  factory RegenerateDayInput({
    required int tripId,
    required int dayNumber,
    String? vibeFeedback,
    String? newPace,
  }) = _RegenerateDayInputImpl;

  factory RegenerateDayInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return RegenerateDayInput(
      tripId: jsonSerialization['tripId'] as int,
      dayNumber: jsonSerialization['dayNumber'] as int,
      vibeFeedback: jsonSerialization['vibeFeedback'] as String?,
      newPace: jsonSerialization['newPace'] as String?,
    );
  }

  int tripId;

  int dayNumber;

  String? vibeFeedback;

  String? newPace;

  /// Returns a shallow copy of this [RegenerateDayInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RegenerateDayInput copyWith({
    int? tripId,
    int? dayNumber,
    String? vibeFeedback,
    String? newPace,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RegenerateDayInput',
      'tripId': tripId,
      'dayNumber': dayNumber,
      if (vibeFeedback != null) 'vibeFeedback': vibeFeedback,
      if (newPace != null) 'newPace': newPace,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RegenerateDayInput',
      'tripId': tripId,
      'dayNumber': dayNumber,
      if (vibeFeedback != null) 'vibeFeedback': vibeFeedback,
      if (newPace != null) 'newPace': newPace,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RegenerateDayInputImpl extends RegenerateDayInput {
  _RegenerateDayInputImpl({
    required int tripId,
    required int dayNumber,
    String? vibeFeedback,
    String? newPace,
  }) : super._(
         tripId: tripId,
         dayNumber: dayNumber,
         vibeFeedback: vibeFeedback,
         newPace: newPace,
       );

  /// Returns a shallow copy of this [RegenerateDayInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RegenerateDayInput copyWith({
    int? tripId,
    int? dayNumber,
    Object? vibeFeedback = _Undefined,
    Object? newPace = _Undefined,
  }) {
    return RegenerateDayInput(
      tripId: tripId ?? this.tripId,
      dayNumber: dayNumber ?? this.dayNumber,
      vibeFeedback: vibeFeedback is String? ? vibeFeedback : this.vibeFeedback,
      newPace: newPace is String? ? newPace : this.newPace,
    );
  }
}

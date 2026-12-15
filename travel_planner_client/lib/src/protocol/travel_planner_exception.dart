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

/// Typed exception returned to Flutter clients on validation or AI errors.
abstract class TravelPlannerException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  TravelPlannerException._({
    required this.message,
    required this.code,
  });

  factory TravelPlannerException({
    required String message,
    required String code,
  }) = _TravelPlannerExceptionImpl;

  factory TravelPlannerException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TravelPlannerException(
      message: jsonSerialization['message'] as String,
      code: jsonSerialization['code'] as String,
    );
  }

  String message;

  String code;

  /// Returns a shallow copy of this [TravelPlannerException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TravelPlannerException copyWith({
    String? message,
    String? code,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TravelPlannerException',
      'message': message,
      'code': code,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TravelPlannerException',
      'message': message,
      'code': code,
    };
  }

  @override
  String toString() {
    return 'TravelPlannerException(message: $message, code: $code)';
  }
}

class _TravelPlannerExceptionImpl extends TravelPlannerException {
  _TravelPlannerExceptionImpl({
    required String message,
    required String code,
  }) : super._(
         message: message,
         code: code,
       );

  /// Returns a shallow copy of this [TravelPlannerException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TravelPlannerException copyWith({
    String? message,
    String? code,
  }) {
    return TravelPlannerException(
      message: message ?? this.message,
      code: code ?? this.code,
    );
  }
}

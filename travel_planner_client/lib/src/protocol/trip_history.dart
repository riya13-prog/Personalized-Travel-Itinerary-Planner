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

/// Audit and activity history log for user trip actions.
abstract class TripHistory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TripHistory._({
    this.id,
    required this.userId,
    this.tripId,
    required this.action,
    required this.title,
    required this.details,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory TripHistory({
    int? id,
    required _isc.UuidValue userId,
    int? tripId,
    required String action,
    required String title,
    required String details,
    DateTime? createdAt,
  }) = _TripHistoryImpl;

  factory TripHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return TripHistory(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      tripId: jsonSerialization['tripId'] as int?,
      action: jsonSerialization['action'] as String,
      title: jsonSerialization['title'] as String,
      details: jsonSerialization['details'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  int? tripId;

  String action;

  String title;

  String details;

  DateTime createdAt;

  /// Returns a shallow copy of this [TripHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TripHistory copyWith({
    int? id,
    _isc.UuidValue? userId,
    int? tripId,
    String? action,
    String? title,
    String? details,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TripHistory',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      if (tripId != null) 'tripId': tripId,
      'action': action,
      'title': title,
      'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TripHistory',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      if (tripId != null) 'tripId': tripId,
      'action': action,
      'title': title,
      'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TripHistoryImpl extends TripHistory {
  _TripHistoryImpl({
    int? id,
    required _isc.UuidValue userId,
    int? tripId,
    required String action,
    required String title,
    required String details,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         tripId: tripId,
         action: action,
         title: title,
         details: details,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TripHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TripHistory copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    Object? tripId = _Undefined,
    String? action,
    String? title,
    String? details,
    DateTime? createdAt,
  }) {
    return TripHistory(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      tripId: tripId is int? ? tripId : this.tripId,
      action: action ?? this.action,
      title: title ?? this.title,
      details: details ?? this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

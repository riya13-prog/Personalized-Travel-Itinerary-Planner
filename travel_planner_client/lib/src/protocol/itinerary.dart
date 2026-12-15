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

/// Generated day-by-day itinerary linked to a Trip.
abstract class Itinerary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Itinerary._({
    this.id,
    required this.tripId,
    required this.userId,
    int? version,
    required this.summary,
    required this.days,
    required this.aiProviderUsed,
    required this.promptUsed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : version = version ?? 1,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Itinerary({
    int? id,
    required int tripId,
    required _isc.UuidValue userId,
    int? version,
    required String summary,
    required List<_ijdrw340.ItineraryDay> days,
    required String aiProviderUsed,
    required String promptUsed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ItineraryImpl;

  factory Itinerary.fromJson(Map<String, dynamic> jsonSerialization) {
    return Itinerary(
      id: jsonSerialization['id'] as int?,
      tripId: jsonSerialization['tripId'] as int,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      version: jsonSerialization['version'] as int?,
      summary: jsonSerialization['summary'] as String,
      days: _i4rll8dq.Protocol().deserialize<List<_ijdrw340.ItineraryDay>>(
        jsonSerialization['days'],
      ),
      aiProviderUsed: jsonSerialization['aiProviderUsed'] as String,
      promptUsed: jsonSerialization['promptUsed'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int tripId;

  _isc.UuidValue userId;

  int version;

  String summary;

  List<_ijdrw340.ItineraryDay> days;

  String aiProviderUsed;

  String promptUsed;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Itinerary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Itinerary copyWith({
    int? id,
    int? tripId,
    _isc.UuidValue? userId,
    int? version,
    String? summary,
    List<_ijdrw340.ItineraryDay>? days,
    String? aiProviderUsed,
    String? promptUsed,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Itinerary',
      if (id != null) 'id': id,
      'tripId': tripId,
      'userId': userId.toJson(),
      'version': version,
      'summary': summary,
      'days': days.toJson(valueToJson: (v) => v.toJson()),
      'aiProviderUsed': aiProviderUsed,
      'promptUsed': promptUsed,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Itinerary',
      if (id != null) 'id': id,
      'tripId': tripId,
      'userId': userId.toJson(),
      'version': version,
      'summary': summary,
      'days': days.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'aiProviderUsed': aiProviderUsed,
      'promptUsed': promptUsed,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItineraryImpl extends Itinerary {
  _ItineraryImpl({
    int? id,
    required int tripId,
    required _isc.UuidValue userId,
    int? version,
    required String summary,
    required List<_ijdrw340.ItineraryDay> days,
    required String aiProviderUsed,
    required String promptUsed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tripId: tripId,
         userId: userId,
         version: version,
         summary: summary,
         days: days,
         aiProviderUsed: aiProviderUsed,
         promptUsed: promptUsed,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Itinerary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Itinerary copyWith({
    Object? id = _Undefined,
    int? tripId,
    _isc.UuidValue? userId,
    int? version,
    String? summary,
    List<_ijdrw340.ItineraryDay>? days,
    String? aiProviderUsed,
    String? promptUsed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Itinerary(
      id: id is int? ? id : this.id,
      tripId: tripId ?? this.tripId,
      userId: userId ?? this.userId,
      version: version ?? this.version,
      summary: summary ?? this.summary,
      days: days ?? this.days.map((e0) => e0.copyWith()).toList(),
      aiProviderUsed: aiProviderUsed ?? this.aiProviderUsed,
      promptUsed: promptUsed ?? this.promptUsed,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

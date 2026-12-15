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

/// Place bookmarked by a user from an itinerary or explore view.
abstract class SavedPlace
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SavedPlace._({
    this.id,
    required this.userId,
    this.tripId,
    required this.name,
    required this.destination,
    required this.category,
    required this.description,
    this.durationMinutes,
    this.costDisplay,
    this.imageUrl,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory SavedPlace({
    int? id,
    required _isc.UuidValue userId,
    int? tripId,
    required String name,
    required String destination,
    required String category,
    required String description,
    int? durationMinutes,
    String? costDisplay,
    String? imageUrl,
    DateTime? createdAt,
  }) = _SavedPlaceImpl;

  factory SavedPlace.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavedPlace(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      tripId: jsonSerialization['tripId'] as int?,
      name: jsonSerialization['name'] as String,
      destination: jsonSerialization['destination'] as String,
      category: jsonSerialization['category'] as String,
      description: jsonSerialization['description'] as String,
      durationMinutes: jsonSerialization['durationMinutes'] as int?,
      costDisplay: jsonSerialization['costDisplay'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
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

  String name;

  String destination;

  String category;

  String description;

  int? durationMinutes;

  String? costDisplay;

  String? imageUrl;

  DateTime createdAt;

  /// Returns a shallow copy of this [SavedPlace]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SavedPlace copyWith({
    int? id,
    _isc.UuidValue? userId,
    int? tripId,
    String? name,
    String? destination,
    String? category,
    String? description,
    int? durationMinutes,
    String? costDisplay,
    String? imageUrl,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedPlace',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      if (tripId != null) 'tripId': tripId,
      'name': name,
      'destination': destination,
      'category': category,
      'description': description,
      if (durationMinutes != null) 'durationMinutes': durationMinutes,
      if (costDisplay != null) 'costDisplay': costDisplay,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedPlace',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      if (tripId != null) 'tripId': tripId,
      'name': name,
      'destination': destination,
      'category': category,
      'description': description,
      if (durationMinutes != null) 'durationMinutes': durationMinutes,
      if (costDisplay != null) 'costDisplay': costDisplay,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedPlaceImpl extends SavedPlace {
  _SavedPlaceImpl({
    int? id,
    required _isc.UuidValue userId,
    int? tripId,
    required String name,
    required String destination,
    required String category,
    required String description,
    int? durationMinutes,
    String? costDisplay,
    String? imageUrl,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         tripId: tripId,
         name: name,
         destination: destination,
         category: category,
         description: description,
         durationMinutes: durationMinutes,
         costDisplay: costDisplay,
         imageUrl: imageUrl,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SavedPlace]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SavedPlace copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    Object? tripId = _Undefined,
    String? name,
    String? destination,
    String? category,
    String? description,
    Object? durationMinutes = _Undefined,
    Object? costDisplay = _Undefined,
    Object? imageUrl = _Undefined,
    DateTime? createdAt,
  }) {
    return SavedPlace(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      tripId: tripId is int? ? tripId : this.tripId,
      name: name ?? this.name,
      destination: destination ?? this.destination,
      category: category ?? this.category,
      description: description ?? this.description,
      durationMinutes: durationMinutes is int?
          ? durationMinutes
          : this.durationMinutes,
      costDisplay: costDisplay is String? ? costDisplay : this.costDisplay,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

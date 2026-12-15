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

/// Saved user travel preferences and planning defaults.
abstract class Preference
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Preference._({
    this.id,
    required this.userId,
    required this.preferredStyles,
    required this.favoriteInterests,
    String? defaultPace,
    double? defaultBudgetPerDayInr,
    required this.dietaryRestrictions,
    this.mobilityConcerns,
    DateTime? updatedAt,
  }) : defaultPace = defaultPace ?? 'moderate',
       defaultBudgetPerDayInr = defaultBudgetPerDayInr ?? 3500.0,
       updatedAt = updatedAt ?? DateTime.now();

  factory Preference({
    int? id,
    required _isc.UuidValue userId,
    required List<String> preferredStyles,
    required List<String> favoriteInterests,
    String? defaultPace,
    double? defaultBudgetPerDayInr,
    required List<String> dietaryRestrictions,
    String? mobilityConcerns,
    DateTime? updatedAt,
  }) = _PreferenceImpl;

  factory Preference.fromJson(Map<String, dynamic> jsonSerialization) {
    return Preference(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      preferredStyles: _i4rll8dq.Protocol().deserialize<List<String>>(
        jsonSerialization['preferredStyles'],
      ),
      favoriteInterests: _i4rll8dq.Protocol().deserialize<List<String>>(
        jsonSerialization['favoriteInterests'],
      ),
      defaultPace: jsonSerialization['defaultPace'] as String?,
      defaultBudgetPerDayInr:
          (jsonSerialization['defaultBudgetPerDayInr'] as num?)?.toDouble(),
      dietaryRestrictions: _i4rll8dq.Protocol().deserialize<List<String>>(
        jsonSerialization['dietaryRestrictions'],
      ),
      mobilityConcerns: jsonSerialization['mobilityConcerns'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  List<String> preferredStyles;

  List<String> favoriteInterests;

  String defaultPace;

  double defaultBudgetPerDayInr;

  List<String> dietaryRestrictions;

  String? mobilityConcerns;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Preference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Preference copyWith({
    int? id,
    _isc.UuidValue? userId,
    List<String>? preferredStyles,
    List<String>? favoriteInterests,
    String? defaultPace,
    double? defaultBudgetPerDayInr,
    List<String>? dietaryRestrictions,
    String? mobilityConcerns,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Preference',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'preferredStyles': preferredStyles.toJson(),
      'favoriteInterests': favoriteInterests.toJson(),
      'defaultPace': defaultPace,
      'defaultBudgetPerDayInr': defaultBudgetPerDayInr,
      'dietaryRestrictions': dietaryRestrictions.toJson(),
      if (mobilityConcerns != null) 'mobilityConcerns': mobilityConcerns,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Preference',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'preferredStyles': preferredStyles.toJson(),
      'favoriteInterests': favoriteInterests.toJson(),
      'defaultPace': defaultPace,
      'defaultBudgetPerDayInr': defaultBudgetPerDayInr,
      'dietaryRestrictions': dietaryRestrictions.toJson(),
      if (mobilityConcerns != null) 'mobilityConcerns': mobilityConcerns,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PreferenceImpl extends Preference {
  _PreferenceImpl({
    int? id,
    required _isc.UuidValue userId,
    required List<String> preferredStyles,
    required List<String> favoriteInterests,
    String? defaultPace,
    double? defaultBudgetPerDayInr,
    required List<String> dietaryRestrictions,
    String? mobilityConcerns,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         preferredStyles: preferredStyles,
         favoriteInterests: favoriteInterests,
         defaultPace: defaultPace,
         defaultBudgetPerDayInr: defaultBudgetPerDayInr,
         dietaryRestrictions: dietaryRestrictions,
         mobilityConcerns: mobilityConcerns,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Preference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Preference copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    List<String>? preferredStyles,
    List<String>? favoriteInterests,
    String? defaultPace,
    double? defaultBudgetPerDayInr,
    List<String>? dietaryRestrictions,
    Object? mobilityConcerns = _Undefined,
    DateTime? updatedAt,
  }) {
    return Preference(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      preferredStyles:
          preferredStyles ?? this.preferredStyles.map((e0) => e0).toList(),
      favoriteInterests:
          favoriteInterests ?? this.favoriteInterests.map((e0) => e0).toList(),
      defaultPace: defaultPace ?? this.defaultPace,
      defaultBudgetPerDayInr:
          defaultBudgetPerDayInr ?? this.defaultBudgetPerDayInr,
      dietaryRestrictions:
          dietaryRestrictions ??
          this.dietaryRestrictions.map((e0) => e0).toList(),
      mobilityConcerns: mobilityConcerns is String?
          ? mobilityConcerns
          : this.mobilityConcerns,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

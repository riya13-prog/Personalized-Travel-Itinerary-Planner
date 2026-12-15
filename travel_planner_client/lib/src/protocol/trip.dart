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

/// Persistent trip record owned by an authenticated traveler.
abstract class Trip
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Trip._({
    this.id,
    required this.userId,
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
    required this.dietaryRestrictions,
    this.mobilityConcerns,
    this.additionalNotes,
    this.imageUrl,
    String? status,
    this.shareToken,
    bool? isPublic,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? 'planned',
       isPublic = isPublic ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Trip({
    int? id,
    required _isc.UuidValue userId,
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
    required List<String> dietaryRestrictions,
    String? mobilityConcerns,
    String? additionalNotes,
    String? imageUrl,
    String? status,
    String? shareToken,
    bool? isPublic,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TripImpl;

  factory Trip.fromJson(Map<String, dynamic> jsonSerialization) {
    return Trip(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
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
      dietaryRestrictions: _i4rll8dq.Protocol().deserialize<List<String>>(
        jsonSerialization['dietaryRestrictions'],
      ),
      mobilityConcerns: jsonSerialization['mobilityConcerns'] as String?,
      additionalNotes: jsonSerialization['additionalNotes'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: jsonSerialization['status'] as String?,
      shareToken: jsonSerialization['shareToken'] as String?,
      isPublic: jsonSerialization['isPublic'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPublic']),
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

  _isc.UuidValue userId;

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

  List<String> dietaryRestrictions;

  String? mobilityConcerns;

  String? additionalNotes;

  String? imageUrl;

  String status;

  String? shareToken;

  bool isPublic;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Trip]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Trip copyWith({
    int? id,
    _isc.UuidValue? userId,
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
    List<String>? dietaryRestrictions,
    String? mobilityConcerns,
    String? additionalNotes,
    String? imageUrl,
    String? status,
    String? shareToken,
    bool? isPublic,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Trip',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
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
      'dietaryRestrictions': dietaryRestrictions.toJson(),
      if (mobilityConcerns != null) 'mobilityConcerns': mobilityConcerns,
      if (additionalNotes != null) 'additionalNotes': additionalNotes,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status,
      if (shareToken != null) 'shareToken': shareToken,
      'isPublic': isPublic,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Trip',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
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
      'dietaryRestrictions': dietaryRestrictions.toJson(),
      if (mobilityConcerns != null) 'mobilityConcerns': mobilityConcerns,
      if (additionalNotes != null) 'additionalNotes': additionalNotes,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status,
      if (shareToken != null) 'shareToken': shareToken,
      'isPublic': isPublic,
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

class _TripImpl extends Trip {
  _TripImpl({
    int? id,
    required _isc.UuidValue userId,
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
    required List<String> dietaryRestrictions,
    String? mobilityConcerns,
    String? additionalNotes,
    String? imageUrl,
    String? status,
    String? shareToken,
    bool? isPublic,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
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
         dietaryRestrictions: dietaryRestrictions,
         mobilityConcerns: mobilityConcerns,
         additionalNotes: additionalNotes,
         imageUrl: imageUrl,
         status: status,
         shareToken: shareToken,
         isPublic: isPublic,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Trip]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Trip copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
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
    List<String>? dietaryRestrictions,
    Object? mobilityConcerns = _Undefined,
    Object? additionalNotes = _Undefined,
    Object? imageUrl = _Undefined,
    String? status,
    Object? shareToken = _Undefined,
    bool? isPublic,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Trip(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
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
      dietaryRestrictions:
          dietaryRestrictions ??
          this.dietaryRestrictions.map((e0) => e0).toList(),
      mobilityConcerns: mobilityConcerns is String?
          ? mobilityConcerns
          : this.mobilityConcerns,
      additionalNotes: additionalNotes is String?
          ? additionalNotes
          : this.additionalNotes,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      status: status ?? this.status,
      shareToken: shareToken is String? ? shareToken : this.shareToken,
      isPublic: isPublic ?? this.isPublic,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

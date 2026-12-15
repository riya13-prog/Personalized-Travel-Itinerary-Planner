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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:travel_planner_server/src/generated/protocol.dart' as _ir2oorcx;

/// Persistent trip record owned by an authenticated traveler.
abstract class Trip implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue userId,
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
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      destination: jsonSerialization['destination'] as String,
      startDate: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      endDate: _is.DateTimeJsonExtension.fromJson(jsonSerialization['endDate']),
      durationDays: jsonSerialization['durationDays'] as int,
      travelStyle: jsonSerialization['travelStyle'] as String,
      interests: _ir2oorcx.Protocol().deserialize<List<String>>(
        jsonSerialization['interests'],
      ),
      groupSize: jsonSerialization['groupSize'] as int,
      pace: jsonSerialization['pace'] as String,
      budgetPerDayInr: (jsonSerialization['budgetPerDayInr'] as num).toDouble(),
      totalEstimatedCost: (jsonSerialization['totalEstimatedCost'] as num)
          .toDouble(),
      dietaryRestrictions: _ir2oorcx.Protocol().deserialize<List<String>>(
        jsonSerialization['dietaryRestrictions'],
      ),
      mobilityConcerns: jsonSerialization['mobilityConcerns'] as String?,
      additionalNotes: jsonSerialization['additionalNotes'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: jsonSerialization['status'] as String?,
      shareToken: jsonSerialization['shareToken'] as String?,
      isPublic: jsonSerialization['isPublic'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPublic']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = TripTable();

  static const db = TripRepository._();

  @override
  int? id;

  _is.UuidValue userId;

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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Trip]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Trip copyWith({
    int? id,
    _is.UuidValue? userId,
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

  static TripInclude include() {
    return TripInclude._();
  }

  static TripIncludeList includeList({
    _is.WhereExpressionBuilder<TripTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    TripInclude? include,
  }) {
    return TripIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TripImpl extends Trip {
  _TripImpl({
    int? id,
    required _is.UuidValue userId,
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
  @_is.useResult
  @override
  Trip copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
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

class TripUpdateTable extends _is.UpdateTable<TripTable> {
  TripUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> destination(String value) => _is.ColumnValue(
    table.destination,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startDate(DateTime value) =>
      _is.ColumnValue(
        table.startDate,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endDate(DateTime value) =>
      _is.ColumnValue(
        table.endDate,
        value,
      );

  _is.ColumnValue<int, int> durationDays(int value) => _is.ColumnValue(
    table.durationDays,
    value,
  );

  _is.ColumnValue<String, String> travelStyle(String value) => _is.ColumnValue(
    table.travelStyle,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> interests(List<String> value) =>
      _is.ColumnValue(
        table.interests,
        value,
      );

  _is.ColumnValue<int, int> groupSize(int value) => _is.ColumnValue(
    table.groupSize,
    value,
  );

  _is.ColumnValue<String, String> pace(String value) => _is.ColumnValue(
    table.pace,
    value,
  );

  _is.ColumnValue<double, double> budgetPerDayInr(double value) =>
      _is.ColumnValue(
        table.budgetPerDayInr,
        value,
      );

  _is.ColumnValue<double, double> totalEstimatedCost(double value) =>
      _is.ColumnValue(
        table.totalEstimatedCost,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> dietaryRestrictions(
    List<String> value,
  ) => _is.ColumnValue(
    table.dietaryRestrictions,
    value,
  );

  _is.ColumnValue<String, String> mobilityConcerns(String? value) =>
      _is.ColumnValue(
        table.mobilityConcerns,
        value,
      );

  _is.ColumnValue<String, String> additionalNotes(String? value) =>
      _is.ColumnValue(
        table.additionalNotes,
        value,
      );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> shareToken(String? value) => _is.ColumnValue(
    table.shareToken,
    value,
  );

  _is.ColumnValue<bool, bool> isPublic(bool value) => _is.ColumnValue(
    table.isPublic,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class TripTable extends _is.Table<int?> {
  TripTable({super.tableRelation}) : super(tableName: 'trip') {
    updateTable = TripUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    destination = _is.ColumnString(
      'destination',
      this,
    );
    startDate = _is.ColumnDateTime(
      'startDate',
      this,
    );
    endDate = _is.ColumnDateTime(
      'endDate',
      this,
    );
    durationDays = _is.ColumnInt(
      'durationDays',
      this,
    );
    travelStyle = _is.ColumnString(
      'travelStyle',
      this,
    );
    interests = _is.ColumnSerializable<List<String>>(
      'interests',
      this,
    );
    groupSize = _is.ColumnInt(
      'groupSize',
      this,
    );
    pace = _is.ColumnString(
      'pace',
      this,
    );
    budgetPerDayInr = _is.ColumnDouble(
      'budgetPerDayInr',
      this,
    );
    totalEstimatedCost = _is.ColumnDouble(
      'totalEstimatedCost',
      this,
    );
    dietaryRestrictions = _is.ColumnSerializable<List<String>>(
      'dietaryRestrictions',
      this,
    );
    mobilityConcerns = _is.ColumnString(
      'mobilityConcerns',
      this,
    );
    additionalNotes = _is.ColumnString(
      'additionalNotes',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    shareToken = _is.ColumnString(
      'shareToken',
      this,
    );
    isPublic = _is.ColumnBool(
      'isPublic',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final TripUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnString destination;

  late final _is.ColumnDateTime startDate;

  late final _is.ColumnDateTime endDate;

  late final _is.ColumnInt durationDays;

  late final _is.ColumnString travelStyle;

  late final _is.ColumnSerializable<List<String>> interests;

  late final _is.ColumnInt groupSize;

  late final _is.ColumnString pace;

  late final _is.ColumnDouble budgetPerDayInr;

  late final _is.ColumnDouble totalEstimatedCost;

  late final _is.ColumnSerializable<List<String>> dietaryRestrictions;

  late final _is.ColumnString mobilityConcerns;

  late final _is.ColumnString additionalNotes;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnString status;

  late final _is.ColumnString shareToken;

  late final _is.ColumnBool isPublic;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    destination,
    startDate,
    endDate,
    durationDays,
    travelStyle,
    interests,
    groupSize,
    pace,
    budgetPerDayInr,
    totalEstimatedCost,
    dietaryRestrictions,
    mobilityConcerns,
    additionalNotes,
    imageUrl,
    status,
    shareToken,
    isPublic,
    createdAt,
    updatedAt,
  ];
}

class TripInclude extends _is.IncludeObject {
  TripInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Trip.t;
}

class TripIncludeList extends _is.IncludeList {
  TripIncludeList._({
    _is.WhereExpressionBuilder<TripTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Trip.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Trip.t;
}

class TripRepository {
  const TripRepository._();

  /// Returns a list of [Trip]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Trip>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Trip>(
      where: where?.call(Trip.t),
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Trip]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Trip.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Trip>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Trip>(
      where: where?.call(Trip.t),
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Trip] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Trip?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripTable>? where,
    int? offset,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Trip>(
      where: where?.call(Trip.t),
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Trip] by its [id] or null if no such row exists.
  Future<Trip?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Trip>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Trip]s in the list and returns the inserted rows.
  ///
  /// The returned [Trip]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Trip>> insert(
    _is.DatabaseSession session,
    List<Trip> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Trip>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Trip] and returns the inserted row.
  ///
  /// The returned [Trip] will have its `id` field set.
  Future<Trip> insertRow(
    _is.DatabaseSession session,
    Trip row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Trip>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Trip]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Trip]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Trip>> upsert(
    _is.DatabaseSession session,
    List<Trip> rows, {
    required _is.ColumnSelections<TripTable> conflictColumns,
    _is.ColumnSelections<TripTable>? updateColumns,
    _is.WhereExpressionBuilder<TripTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Trip>(
      rows,
      conflictColumns: conflictColumns(Trip.t),
      updateColumns: updateColumns?.call(Trip.t),
      updateWhere: updateWhere?.call(Trip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Trip] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Trip] will have its `id` field set.
  Future<Trip?> upsertRow(
    _is.DatabaseSession session,
    Trip row, {
    required _is.ColumnSelections<TripTable> conflictColumns,
    _is.ColumnSelections<TripTable>? updateColumns,
    _is.WhereExpressionBuilder<TripTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Trip>(
      row,
      conflictColumns: conflictColumns(Trip.t),
      updateColumns: updateColumns?.call(Trip.t),
      updateWhere: updateWhere?.call(Trip.t),
      transaction: transaction,
    );
  }

  /// Updates all [Trip]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Trip>> update(
    _is.DatabaseSession session,
    List<Trip> rows, {
    _is.ColumnSelections<TripTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Trip>(
      rows,
      columns: columns?.call(Trip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Trip]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Trip> updateRow(
    _is.DatabaseSession session,
    Trip row, {
    _is.ColumnSelections<TripTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Trip>(
      row,
      columns: columns?.call(Trip.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Trip] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Trip?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TripUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Trip>(
      id,
      columnValues: columnValues(Trip.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Trip]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Trip>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TripUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TripTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Trip>(
      columnValues: columnValues(Trip.t.updateTable),
      where: where(Trip.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Trip]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Trip>> delete(
    _is.DatabaseSession session,
    List<Trip> rows, {
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Trip>(
      rows,
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Trip].
  Future<Trip> deleteRow(
    _is.DatabaseSession session,
    Trip row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Trip>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Trip>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TripTable> where,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Trip>(
      where: where(Trip.t),
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Trip>(
      where: where?.call(Trip.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Trip] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TripTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Trip>(
      where: where(Trip.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

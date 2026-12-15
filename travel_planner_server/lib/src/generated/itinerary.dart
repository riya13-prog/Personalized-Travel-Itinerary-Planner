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
import 'itinerary_day.dart' as _ijdrw340;

/// Generated day-by-day itinerary linked to a Trip.
abstract class Itinerary
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue userId,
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
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      version: jsonSerialization['version'] as int?,
      summary: jsonSerialization['summary'] as String,
      days: _ir2oorcx.Protocol().deserialize<List<_ijdrw340.ItineraryDay>>(
        jsonSerialization['days'],
      ),
      aiProviderUsed: jsonSerialization['aiProviderUsed'] as String,
      promptUsed: jsonSerialization['promptUsed'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ItineraryTable();

  static const db = ItineraryRepository._();

  @override
  int? id;

  int tripId;

  _is.UuidValue userId;

  int version;

  String summary;

  List<_ijdrw340.ItineraryDay> days;

  String aiProviderUsed;

  String promptUsed;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Itinerary]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Itinerary copyWith({
    int? id,
    int? tripId,
    _is.UuidValue? userId,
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

  static ItineraryInclude include() {
    return ItineraryInclude._();
  }

  static ItineraryIncludeList includeList({
    _is.WhereExpressionBuilder<ItineraryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ItineraryTable>? orderBy,
    _is.OrderByListBuilder<ItineraryTable>? orderByList,
    ItineraryInclude? include,
  }) {
    return ItineraryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Itinerary.t),
      orderByList: orderByList?.call(Itinerary.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItineraryImpl extends Itinerary {
  _ItineraryImpl({
    int? id,
    required int tripId,
    required _is.UuidValue userId,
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
  @_is.useResult
  @override
  Itinerary copyWith({
    Object? id = _Undefined,
    int? tripId,
    _is.UuidValue? userId,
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

class ItineraryUpdateTable extends _is.UpdateTable<ItineraryTable> {
  ItineraryUpdateTable(super.table);

  _is.ColumnValue<int, int> tripId(int value) => _is.ColumnValue(
    table.tripId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<int, int> version(int value) => _is.ColumnValue(
    table.version,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<List<_ijdrw340.ItineraryDay>, List<_ijdrw340.ItineraryDay>>
  days(List<_ijdrw340.ItineraryDay> value) => _is.ColumnValue(
    table.days,
    value,
  );

  _is.ColumnValue<String, String> aiProviderUsed(String value) =>
      _is.ColumnValue(
        table.aiProviderUsed,
        value,
      );

  _is.ColumnValue<String, String> promptUsed(String value) => _is.ColumnValue(
    table.promptUsed,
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

class ItineraryTable extends _is.Table<int?> {
  ItineraryTable({super.tableRelation}) : super(tableName: 'itinerary') {
    updateTable = ItineraryUpdateTable(this);
    tripId = _is.ColumnInt(
      'tripId',
      this,
    );
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    version = _is.ColumnInt(
      'version',
      this,
      hasDefault: true,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    days = _is.ColumnSerializable<List<_ijdrw340.ItineraryDay>>(
      'days',
      this,
    );
    aiProviderUsed = _is.ColumnString(
      'aiProviderUsed',
      this,
    );
    promptUsed = _is.ColumnString(
      'promptUsed',
      this,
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

  late final ItineraryUpdateTable updateTable;

  late final _is.ColumnInt tripId;

  late final _is.ColumnUuid userId;

  late final _is.ColumnInt version;

  late final _is.ColumnString summary;

  late final _is.ColumnSerializable<List<_ijdrw340.ItineraryDay>> days;

  late final _is.ColumnString aiProviderUsed;

  late final _is.ColumnString promptUsed;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    tripId,
    userId,
    version,
    summary,
    days,
    aiProviderUsed,
    promptUsed,
    createdAt,
    updatedAt,
  ];
}

class ItineraryInclude extends _is.IncludeObject {
  ItineraryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Itinerary.t;
}

class ItineraryIncludeList extends _is.IncludeList {
  ItineraryIncludeList._({
    _is.WhereExpressionBuilder<ItineraryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Itinerary.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Itinerary.t;
}

class ItineraryRepository {
  const ItineraryRepository._();

  /// Returns a list of [Itinerary]s matching the given query parameters.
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
  Future<List<Itinerary>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ItineraryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ItineraryTable>? orderBy,
    _is.OrderByListBuilder<ItineraryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Itinerary>(
      where: where?.call(Itinerary.t),
      orderBy: orderBy?.call(Itinerary.t),
      orderByList: orderByList?.call(Itinerary.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Itinerary]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Itinerary.t`.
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
  _ida.Stream<List<Itinerary>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ItineraryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ItineraryTable>? orderBy,
    _is.OrderByListBuilder<ItineraryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Itinerary>(
      where: where?.call(Itinerary.t),
      orderBy: orderBy?.call(Itinerary.t),
      orderByList: orderByList?.call(Itinerary.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Itinerary] matching the given query parameters.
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
  Future<Itinerary?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ItineraryTable>? where,
    int? offset,
    _is.OrderByBuilder<ItineraryTable>? orderBy,
    _is.OrderByListBuilder<ItineraryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Itinerary>(
      where: where?.call(Itinerary.t),
      orderBy: orderBy?.call(Itinerary.t),
      orderByList: orderByList?.call(Itinerary.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Itinerary] by its [id] or null if no such row exists.
  Future<Itinerary?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Itinerary>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Itinerary]s in the list and returns the inserted rows.
  ///
  /// The returned [Itinerary]s will have their `id` fields set.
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
  Future<List<Itinerary>> insert(
    _is.DatabaseSession session,
    List<Itinerary> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Itinerary>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Itinerary] and returns the inserted row.
  ///
  /// The returned [Itinerary] will have its `id` field set.
  Future<Itinerary> insertRow(
    _is.DatabaseSession session,
    Itinerary row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Itinerary>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Itinerary]s in the list and returns the resulting rows.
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
  /// The returned [Itinerary]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Itinerary>> upsert(
    _is.DatabaseSession session,
    List<Itinerary> rows, {
    required _is.ColumnSelections<ItineraryTable> conflictColumns,
    _is.ColumnSelections<ItineraryTable>? updateColumns,
    _is.WhereExpressionBuilder<ItineraryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Itinerary>(
      rows,
      conflictColumns: conflictColumns(Itinerary.t),
      updateColumns: updateColumns?.call(Itinerary.t),
      updateWhere: updateWhere?.call(Itinerary.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Itinerary] and returns the resulting row.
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
  /// The returned [Itinerary] will have its `id` field set.
  Future<Itinerary?> upsertRow(
    _is.DatabaseSession session,
    Itinerary row, {
    required _is.ColumnSelections<ItineraryTable> conflictColumns,
    _is.ColumnSelections<ItineraryTable>? updateColumns,
    _is.WhereExpressionBuilder<ItineraryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Itinerary>(
      row,
      conflictColumns: conflictColumns(Itinerary.t),
      updateColumns: updateColumns?.call(Itinerary.t),
      updateWhere: updateWhere?.call(Itinerary.t),
      transaction: transaction,
    );
  }

  /// Updates all [Itinerary]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Itinerary>> update(
    _is.DatabaseSession session,
    List<Itinerary> rows, {
    _is.ColumnSelections<ItineraryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Itinerary>(
      rows,
      columns: columns?.call(Itinerary.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Itinerary]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Itinerary> updateRow(
    _is.DatabaseSession session,
    Itinerary row, {
    _is.ColumnSelections<ItineraryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Itinerary>(
      row,
      columns: columns?.call(Itinerary.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Itinerary] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Itinerary?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ItineraryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Itinerary>(
      id,
      columnValues: columnValues(Itinerary.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Itinerary]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Itinerary>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ItineraryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ItineraryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ItineraryTable>? orderBy,
    _is.OrderByListBuilder<ItineraryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Itinerary>(
      columnValues: columnValues(Itinerary.t.updateTable),
      where: where(Itinerary.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Itinerary.t),
      orderByList: orderByList?.call(Itinerary.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Itinerary]s in the list and returns the deleted rows.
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
  Future<List<Itinerary>> delete(
    _is.DatabaseSession session,
    List<Itinerary> rows, {
    _is.OrderByBuilder<ItineraryTable>? orderBy,
    _is.OrderByListBuilder<ItineraryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Itinerary>(
      rows,
      orderBy: orderBy?.call(Itinerary.t),
      orderByList: orderByList?.call(Itinerary.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Itinerary].
  Future<Itinerary> deleteRow(
    _is.DatabaseSession session,
    Itinerary row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Itinerary>(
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
  Future<List<Itinerary>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ItineraryTable> where,
    _is.OrderByBuilder<ItineraryTable>? orderBy,
    _is.OrderByListBuilder<ItineraryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Itinerary>(
      where: where(Itinerary.t),
      orderBy: orderBy?.call(Itinerary.t),
      orderByList: orderByList?.call(Itinerary.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ItineraryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Itinerary>(
      where: where?.call(Itinerary.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Itinerary] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ItineraryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Itinerary>(
      where: where(Itinerary.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

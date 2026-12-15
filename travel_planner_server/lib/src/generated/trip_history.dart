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

/// Audit and activity history log for user trip actions.
abstract class TripHistory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue userId,
    int? tripId,
    required String action,
    required String title,
    required String details,
    DateTime? createdAt,
  }) = _TripHistoryImpl;

  factory TripHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return TripHistory(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      tripId: jsonSerialization['tripId'] as int?,
      action: jsonSerialization['action'] as String,
      title: jsonSerialization['title'] as String,
      details: jsonSerialization['details'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = TripHistoryTable();

  static const db = TripHistoryRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  int? tripId;

  String action;

  String title;

  String details;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TripHistory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TripHistory copyWith({
    int? id,
    _is.UuidValue? userId,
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

  static TripHistoryInclude include() {
    return TripHistoryInclude._();
  }

  static TripHistoryIncludeList includeList({
    _is.WhereExpressionBuilder<TripHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripHistoryTable>? orderBy,
    _is.OrderByListBuilder<TripHistoryTable>? orderByList,
    TripHistoryInclude? include,
  }) {
    return TripHistoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TripHistory.t),
      orderByList: orderByList?.call(TripHistory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TripHistoryImpl extends TripHistory {
  _TripHistoryImpl({
    int? id,
    required _is.UuidValue userId,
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
  @_is.useResult
  @override
  TripHistory copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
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

class TripHistoryUpdateTable extends _is.UpdateTable<TripHistoryTable> {
  TripHistoryUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<int, int> tripId(int? value) => _is.ColumnValue(
    table.tripId,
    value,
  );

  _is.ColumnValue<String, String> action(String value) => _is.ColumnValue(
    table.action,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> details(String value) => _is.ColumnValue(
    table.details,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class TripHistoryTable extends _is.Table<int?> {
  TripHistoryTable({super.tableRelation}) : super(tableName: 'trip_history') {
    updateTable = TripHistoryUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    tripId = _is.ColumnInt(
      'tripId',
      this,
    );
    action = _is.ColumnString(
      'action',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    details = _is.ColumnString(
      'details',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final TripHistoryUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnInt tripId;

  late final _is.ColumnString action;

  late final _is.ColumnString title;

  late final _is.ColumnString details;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    tripId,
    action,
    title,
    details,
    createdAt,
  ];
}

class TripHistoryInclude extends _is.IncludeObject {
  TripHistoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TripHistory.t;
}

class TripHistoryIncludeList extends _is.IncludeList {
  TripHistoryIncludeList._({
    _is.WhereExpressionBuilder<TripHistoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TripHistory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TripHistory.t;
}

class TripHistoryRepository {
  const TripHistoryRepository._();

  /// Returns a list of [TripHistory]s matching the given query parameters.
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
  Future<List<TripHistory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripHistoryTable>? orderBy,
    _is.OrderByListBuilder<TripHistoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TripHistory>(
      where: where?.call(TripHistory.t),
      orderBy: orderBy?.call(TripHistory.t),
      orderByList: orderByList?.call(TripHistory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TripHistory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TripHistory.t`.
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
  _ida.Stream<List<TripHistory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripHistoryTable>? orderBy,
    _is.OrderByListBuilder<TripHistoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TripHistory>(
      where: where?.call(TripHistory.t),
      orderBy: orderBy?.call(TripHistory.t),
      orderByList: orderByList?.call(TripHistory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TripHistory] matching the given query parameters.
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
  Future<TripHistory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripHistoryTable>? where,
    int? offset,
    _is.OrderByBuilder<TripHistoryTable>? orderBy,
    _is.OrderByListBuilder<TripHistoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TripHistory>(
      where: where?.call(TripHistory.t),
      orderBy: orderBy?.call(TripHistory.t),
      orderByList: orderByList?.call(TripHistory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TripHistory] by its [id] or null if no such row exists.
  Future<TripHistory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TripHistory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TripHistory]s in the list and returns the inserted rows.
  ///
  /// The returned [TripHistory]s will have their `id` fields set.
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
  Future<List<TripHistory>> insert(
    _is.DatabaseSession session,
    List<TripHistory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TripHistory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TripHistory] and returns the inserted row.
  ///
  /// The returned [TripHistory] will have its `id` field set.
  Future<TripHistory> insertRow(
    _is.DatabaseSession session,
    TripHistory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TripHistory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TripHistory]s in the list and returns the resulting rows.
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
  /// The returned [TripHistory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TripHistory>> upsert(
    _is.DatabaseSession session,
    List<TripHistory> rows, {
    required _is.ColumnSelections<TripHistoryTable> conflictColumns,
    _is.ColumnSelections<TripHistoryTable>? updateColumns,
    _is.WhereExpressionBuilder<TripHistoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TripHistory>(
      rows,
      conflictColumns: conflictColumns(TripHistory.t),
      updateColumns: updateColumns?.call(TripHistory.t),
      updateWhere: updateWhere?.call(TripHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TripHistory] and returns the resulting row.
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
  /// The returned [TripHistory] will have its `id` field set.
  Future<TripHistory?> upsertRow(
    _is.DatabaseSession session,
    TripHistory row, {
    required _is.ColumnSelections<TripHistoryTable> conflictColumns,
    _is.ColumnSelections<TripHistoryTable>? updateColumns,
    _is.WhereExpressionBuilder<TripHistoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TripHistory>(
      row,
      conflictColumns: conflictColumns(TripHistory.t),
      updateColumns: updateColumns?.call(TripHistory.t),
      updateWhere: updateWhere?.call(TripHistory.t),
      transaction: transaction,
    );
  }

  /// Updates all [TripHistory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TripHistory>> update(
    _is.DatabaseSession session,
    List<TripHistory> rows, {
    _is.ColumnSelections<TripHistoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TripHistory>(
      rows,
      columns: columns?.call(TripHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TripHistory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TripHistory> updateRow(
    _is.DatabaseSession session,
    TripHistory row, {
    _is.ColumnSelections<TripHistoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TripHistory>(
      row,
      columns: columns?.call(TripHistory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TripHistory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TripHistory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TripHistoryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TripHistory>(
      id,
      columnValues: columnValues(TripHistory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TripHistory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TripHistory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TripHistoryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TripHistoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripHistoryTable>? orderBy,
    _is.OrderByListBuilder<TripHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TripHistory>(
      columnValues: columnValues(TripHistory.t.updateTable),
      where: where(TripHistory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TripHistory.t),
      orderByList: orderByList?.call(TripHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TripHistory]s in the list and returns the deleted rows.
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
  Future<List<TripHistory>> delete(
    _is.DatabaseSession session,
    List<TripHistory> rows, {
    _is.OrderByBuilder<TripHistoryTable>? orderBy,
    _is.OrderByListBuilder<TripHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TripHistory>(
      rows,
      orderBy: orderBy?.call(TripHistory.t),
      orderByList: orderByList?.call(TripHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TripHistory].
  Future<TripHistory> deleteRow(
    _is.DatabaseSession session,
    TripHistory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TripHistory>(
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
  Future<List<TripHistory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TripHistoryTable> where,
    _is.OrderByBuilder<TripHistoryTable>? orderBy,
    _is.OrderByListBuilder<TripHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TripHistory>(
      where: where(TripHistory.t),
      orderBy: orderBy?.call(TripHistory.t),
      orderByList: orderByList?.call(TripHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripHistoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TripHistory>(
      where: where?.call(TripHistory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TripHistory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TripHistoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TripHistory>(
      where: where(TripHistory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

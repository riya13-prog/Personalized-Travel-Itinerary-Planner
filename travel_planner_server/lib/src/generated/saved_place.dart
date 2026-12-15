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

/// Place bookmarked by a user from an itinerary or explore view.
abstract class SavedPlace
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue userId,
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
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = SavedPlaceTable();

  static const db = SavedPlaceRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  int? tripId;

  String name;

  String destination;

  String category;

  String description;

  int? durationMinutes;

  String? costDisplay;

  String? imageUrl;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SavedPlace]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SavedPlace copyWith({
    int? id,
    _is.UuidValue? userId,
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

  static SavedPlaceInclude include() {
    return SavedPlaceInclude._();
  }

  static SavedPlaceIncludeList includeList({
    _is.WhereExpressionBuilder<SavedPlaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedPlaceTable>? orderBy,
    _is.OrderByListBuilder<SavedPlaceTable>? orderByList,
    SavedPlaceInclude? include,
  }) {
    return SavedPlaceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavedPlace.t),
      orderByList: orderByList?.call(SavedPlace.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedPlaceImpl extends SavedPlace {
  _SavedPlaceImpl({
    int? id,
    required _is.UuidValue userId,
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
  @_is.useResult
  @override
  SavedPlace copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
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

class SavedPlaceUpdateTable extends _is.UpdateTable<SavedPlaceTable> {
  SavedPlaceUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<int, int> tripId(int? value) => _is.ColumnValue(
    table.tripId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> destination(String value) => _is.ColumnValue(
    table.destination,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> durationMinutes(int? value) => _is.ColumnValue(
    table.durationMinutes,
    value,
  );

  _is.ColumnValue<String, String> costDisplay(String? value) => _is.ColumnValue(
    table.costDisplay,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SavedPlaceTable extends _is.Table<int?> {
  SavedPlaceTable({super.tableRelation}) : super(tableName: 'saved_place') {
    updateTable = SavedPlaceUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    tripId = _is.ColumnInt(
      'tripId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    destination = _is.ColumnString(
      'destination',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    durationMinutes = _is.ColumnInt(
      'durationMinutes',
      this,
    );
    costDisplay = _is.ColumnString(
      'costDisplay',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final SavedPlaceUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnInt tripId;

  late final _is.ColumnString name;

  late final _is.ColumnString destination;

  late final _is.ColumnString category;

  late final _is.ColumnString description;

  late final _is.ColumnInt durationMinutes;

  late final _is.ColumnString costDisplay;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    tripId,
    name,
    destination,
    category,
    description,
    durationMinutes,
    costDisplay,
    imageUrl,
    createdAt,
  ];
}

class SavedPlaceInclude extends _is.IncludeObject {
  SavedPlaceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SavedPlace.t;
}

class SavedPlaceIncludeList extends _is.IncludeList {
  SavedPlaceIncludeList._({
    _is.WhereExpressionBuilder<SavedPlaceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SavedPlace.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SavedPlace.t;
}

class SavedPlaceRepository {
  const SavedPlaceRepository._();

  /// Returns a list of [SavedPlace]s matching the given query parameters.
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
  Future<List<SavedPlace>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedPlaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedPlaceTable>? orderBy,
    _is.OrderByListBuilder<SavedPlaceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SavedPlace>(
      where: where?.call(SavedPlace.t),
      orderBy: orderBy?.call(SavedPlace.t),
      orderByList: orderByList?.call(SavedPlace.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SavedPlace]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SavedPlace.t`.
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
  _ida.Stream<List<SavedPlace>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedPlaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedPlaceTable>? orderBy,
    _is.OrderByListBuilder<SavedPlaceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SavedPlace>(
      where: where?.call(SavedPlace.t),
      orderBy: orderBy?.call(SavedPlace.t),
      orderByList: orderByList?.call(SavedPlace.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SavedPlace] matching the given query parameters.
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
  Future<SavedPlace?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedPlaceTable>? where,
    int? offset,
    _is.OrderByBuilder<SavedPlaceTable>? orderBy,
    _is.OrderByListBuilder<SavedPlaceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SavedPlace>(
      where: where?.call(SavedPlace.t),
      orderBy: orderBy?.call(SavedPlace.t),
      orderByList: orderByList?.call(SavedPlace.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SavedPlace] by its [id] or null if no such row exists.
  Future<SavedPlace?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SavedPlace>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SavedPlace]s in the list and returns the inserted rows.
  ///
  /// The returned [SavedPlace]s will have their `id` fields set.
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
  Future<List<SavedPlace>> insert(
    _is.DatabaseSession session,
    List<SavedPlace> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SavedPlace>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SavedPlace] and returns the inserted row.
  ///
  /// The returned [SavedPlace] will have its `id` field set.
  Future<SavedPlace> insertRow(
    _is.DatabaseSession session,
    SavedPlace row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SavedPlace>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SavedPlace]s in the list and returns the resulting rows.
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
  /// The returned [SavedPlace]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedPlace>> upsert(
    _is.DatabaseSession session,
    List<SavedPlace> rows, {
    required _is.ColumnSelections<SavedPlaceTable> conflictColumns,
    _is.ColumnSelections<SavedPlaceTable>? updateColumns,
    _is.WhereExpressionBuilder<SavedPlaceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SavedPlace>(
      rows,
      conflictColumns: conflictColumns(SavedPlace.t),
      updateColumns: updateColumns?.call(SavedPlace.t),
      updateWhere: updateWhere?.call(SavedPlace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SavedPlace] and returns the resulting row.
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
  /// The returned [SavedPlace] will have its `id` field set.
  Future<SavedPlace?> upsertRow(
    _is.DatabaseSession session,
    SavedPlace row, {
    required _is.ColumnSelections<SavedPlaceTable> conflictColumns,
    _is.ColumnSelections<SavedPlaceTable>? updateColumns,
    _is.WhereExpressionBuilder<SavedPlaceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SavedPlace>(
      row,
      conflictColumns: conflictColumns(SavedPlace.t),
      updateColumns: updateColumns?.call(SavedPlace.t),
      updateWhere: updateWhere?.call(SavedPlace.t),
      transaction: transaction,
    );
  }

  /// Updates all [SavedPlace]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedPlace>> update(
    _is.DatabaseSession session,
    List<SavedPlace> rows, {
    _is.ColumnSelections<SavedPlaceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SavedPlace>(
      rows,
      columns: columns?.call(SavedPlace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SavedPlace]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SavedPlace> updateRow(
    _is.DatabaseSession session,
    SavedPlace row, {
    _is.ColumnSelections<SavedPlaceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SavedPlace>(
      row,
      columns: columns?.call(SavedPlace.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SavedPlace] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SavedPlace?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SavedPlaceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SavedPlace>(
      id,
      columnValues: columnValues(SavedPlace.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SavedPlace]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedPlace>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SavedPlaceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SavedPlaceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedPlaceTable>? orderBy,
    _is.OrderByListBuilder<SavedPlaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SavedPlace>(
      columnValues: columnValues(SavedPlace.t.updateTable),
      where: where(SavedPlace.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavedPlace.t),
      orderByList: orderByList?.call(SavedPlace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SavedPlace]s in the list and returns the deleted rows.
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
  Future<List<SavedPlace>> delete(
    _is.DatabaseSession session,
    List<SavedPlace> rows, {
    _is.OrderByBuilder<SavedPlaceTable>? orderBy,
    _is.OrderByListBuilder<SavedPlaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SavedPlace>(
      rows,
      orderBy: orderBy?.call(SavedPlace.t),
      orderByList: orderByList?.call(SavedPlace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SavedPlace].
  Future<SavedPlace> deleteRow(
    _is.DatabaseSession session,
    SavedPlace row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SavedPlace>(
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
  Future<List<SavedPlace>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavedPlaceTable> where,
    _is.OrderByBuilder<SavedPlaceTable>? orderBy,
    _is.OrderByListBuilder<SavedPlaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SavedPlace>(
      where: where(SavedPlace.t),
      orderBy: orderBy?.call(SavedPlace.t),
      orderByList: orderByList?.call(SavedPlace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedPlaceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SavedPlace>(
      where: where?.call(SavedPlace.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SavedPlace] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavedPlaceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SavedPlace>(
      where: where(SavedPlace.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

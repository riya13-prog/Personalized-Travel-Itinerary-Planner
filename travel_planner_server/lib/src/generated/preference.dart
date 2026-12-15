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

/// Saved user travel preferences and planning defaults.
abstract class Preference
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue userId,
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
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      preferredStyles: _ir2oorcx.Protocol().deserialize<List<String>>(
        jsonSerialization['preferredStyles'],
      ),
      favoriteInterests: _ir2oorcx.Protocol().deserialize<List<String>>(
        jsonSerialization['favoriteInterests'],
      ),
      defaultPace: jsonSerialization['defaultPace'] as String?,
      defaultBudgetPerDayInr:
          (jsonSerialization['defaultBudgetPerDayInr'] as num?)?.toDouble(),
      dietaryRestrictions: _ir2oorcx.Protocol().deserialize<List<String>>(
        jsonSerialization['dietaryRestrictions'],
      ),
      mobilityConcerns: jsonSerialization['mobilityConcerns'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = PreferenceTable();

  static const db = PreferenceRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  List<String> preferredStyles;

  List<String> favoriteInterests;

  String defaultPace;

  double defaultBudgetPerDayInr;

  List<String> dietaryRestrictions;

  String? mobilityConcerns;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Preference]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Preference copyWith({
    int? id,
    _is.UuidValue? userId,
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

  static PreferenceInclude include() {
    return PreferenceInclude._();
  }

  static PreferenceIncludeList includeList({
    _is.WhereExpressionBuilder<PreferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreferenceTable>? orderBy,
    _is.OrderByListBuilder<PreferenceTable>? orderByList,
    PreferenceInclude? include,
  }) {
    return PreferenceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Preference.t),
      orderByList: orderByList?.call(Preference.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PreferenceImpl extends Preference {
  _PreferenceImpl({
    int? id,
    required _is.UuidValue userId,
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
  @_is.useResult
  @override
  Preference copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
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

class PreferenceUpdateTable extends _is.UpdateTable<PreferenceTable> {
  PreferenceUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> preferredStyles(
    List<String> value,
  ) => _is.ColumnValue(
    table.preferredStyles,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> favoriteInterests(
    List<String> value,
  ) => _is.ColumnValue(
    table.favoriteInterests,
    value,
  );

  _is.ColumnValue<String, String> defaultPace(String value) => _is.ColumnValue(
    table.defaultPace,
    value,
  );

  _is.ColumnValue<double, double> defaultBudgetPerDayInr(double value) =>
      _is.ColumnValue(
        table.defaultBudgetPerDayInr,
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

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class PreferenceTable extends _is.Table<int?> {
  PreferenceTable({super.tableRelation}) : super(tableName: 'preference') {
    updateTable = PreferenceUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    preferredStyles = _is.ColumnSerializable<List<String>>(
      'preferredStyles',
      this,
    );
    favoriteInterests = _is.ColumnSerializable<List<String>>(
      'favoriteInterests',
      this,
    );
    defaultPace = _is.ColumnString(
      'defaultPace',
      this,
      hasDefault: true,
    );
    defaultBudgetPerDayInr = _is.ColumnDouble(
      'defaultBudgetPerDayInr',
      this,
      hasDefault: true,
    );
    dietaryRestrictions = _is.ColumnSerializable<List<String>>(
      'dietaryRestrictions',
      this,
    );
    mobilityConcerns = _is.ColumnString(
      'mobilityConcerns',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final PreferenceUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnSerializable<List<String>> preferredStyles;

  late final _is.ColumnSerializable<List<String>> favoriteInterests;

  late final _is.ColumnString defaultPace;

  late final _is.ColumnDouble defaultBudgetPerDayInr;

  late final _is.ColumnSerializable<List<String>> dietaryRestrictions;

  late final _is.ColumnString mobilityConcerns;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    preferredStyles,
    favoriteInterests,
    defaultPace,
    defaultBudgetPerDayInr,
    dietaryRestrictions,
    mobilityConcerns,
    updatedAt,
  ];
}

class PreferenceInclude extends _is.IncludeObject {
  PreferenceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Preference.t;
}

class PreferenceIncludeList extends _is.IncludeList {
  PreferenceIncludeList._({
    _is.WhereExpressionBuilder<PreferenceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Preference.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Preference.t;
}

class PreferenceRepository {
  const PreferenceRepository._();

  /// Returns a list of [Preference]s matching the given query parameters.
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
  Future<List<Preference>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreferenceTable>? orderBy,
    _is.OrderByListBuilder<PreferenceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Preference>(
      where: where?.call(Preference.t),
      orderBy: orderBy?.call(Preference.t),
      orderByList: orderByList?.call(Preference.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Preference]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Preference.t`.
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
  _ida.Stream<List<Preference>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreferenceTable>? orderBy,
    _is.OrderByListBuilder<PreferenceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Preference>(
      where: where?.call(Preference.t),
      orderBy: orderBy?.call(Preference.t),
      orderByList: orderByList?.call(Preference.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Preference] matching the given query parameters.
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
  Future<Preference?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreferenceTable>? where,
    int? offset,
    _is.OrderByBuilder<PreferenceTable>? orderBy,
    _is.OrderByListBuilder<PreferenceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Preference>(
      where: where?.call(Preference.t),
      orderBy: orderBy?.call(Preference.t),
      orderByList: orderByList?.call(Preference.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Preference] by its [id] or null if no such row exists.
  Future<Preference?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Preference>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Preference]s in the list and returns the inserted rows.
  ///
  /// The returned [Preference]s will have their `id` fields set.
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
  Future<List<Preference>> insert(
    _is.DatabaseSession session,
    List<Preference> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Preference>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Preference] and returns the inserted row.
  ///
  /// The returned [Preference] will have its `id` field set.
  Future<Preference> insertRow(
    _is.DatabaseSession session,
    Preference row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Preference>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Preference]s in the list and returns the resulting rows.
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
  /// The returned [Preference]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Preference>> upsert(
    _is.DatabaseSession session,
    List<Preference> rows, {
    required _is.ColumnSelections<PreferenceTable> conflictColumns,
    _is.ColumnSelections<PreferenceTable>? updateColumns,
    _is.WhereExpressionBuilder<PreferenceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Preference>(
      rows,
      conflictColumns: conflictColumns(Preference.t),
      updateColumns: updateColumns?.call(Preference.t),
      updateWhere: updateWhere?.call(Preference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Preference] and returns the resulting row.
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
  /// The returned [Preference] will have its `id` field set.
  Future<Preference?> upsertRow(
    _is.DatabaseSession session,
    Preference row, {
    required _is.ColumnSelections<PreferenceTable> conflictColumns,
    _is.ColumnSelections<PreferenceTable>? updateColumns,
    _is.WhereExpressionBuilder<PreferenceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Preference>(
      row,
      conflictColumns: conflictColumns(Preference.t),
      updateColumns: updateColumns?.call(Preference.t),
      updateWhere: updateWhere?.call(Preference.t),
      transaction: transaction,
    );
  }

  /// Updates all [Preference]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Preference>> update(
    _is.DatabaseSession session,
    List<Preference> rows, {
    _is.ColumnSelections<PreferenceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Preference>(
      rows,
      columns: columns?.call(Preference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Preference]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Preference> updateRow(
    _is.DatabaseSession session,
    Preference row, {
    _is.ColumnSelections<PreferenceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Preference>(
      row,
      columns: columns?.call(Preference.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Preference] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Preference?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PreferenceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Preference>(
      id,
      columnValues: columnValues(Preference.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Preference]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Preference>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PreferenceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PreferenceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreferenceTable>? orderBy,
    _is.OrderByListBuilder<PreferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Preference>(
      columnValues: columnValues(Preference.t.updateTable),
      where: where(Preference.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Preference.t),
      orderByList: orderByList?.call(Preference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Preference]s in the list and returns the deleted rows.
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
  Future<List<Preference>> delete(
    _is.DatabaseSession session,
    List<Preference> rows, {
    _is.OrderByBuilder<PreferenceTable>? orderBy,
    _is.OrderByListBuilder<PreferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Preference>(
      rows,
      orderBy: orderBy?.call(Preference.t),
      orderByList: orderByList?.call(Preference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Preference].
  Future<Preference> deleteRow(
    _is.DatabaseSession session,
    Preference row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Preference>(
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
  Future<List<Preference>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PreferenceTable> where,
    _is.OrderByBuilder<PreferenceTable>? orderBy,
    _is.OrderByListBuilder<PreferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Preference>(
      where: where(Preference.t),
      orderBy: orderBy?.call(Preference.t),
      orderByList: orderByList?.call(Preference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreferenceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Preference>(
      where: where?.call(Preference.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Preference] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PreferenceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Preference>(
      where: where(Preference.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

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

abstract class RideRating
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideRating._({
    this.id,
    required this.driverUserId,
    required this.passengerUserId,
    required this.stars,
    this.comment,
    required this.createdAt,
  });

  factory RideRating({
    int? id,
    required int driverUserId,
    required int passengerUserId,
    required int stars,
    String? comment,
    required DateTime createdAt,
  }) = _RideRatingImpl;

  factory RideRating.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRating(
      id: jsonSerialization['id'] as int?,
      driverUserId: jsonSerialization['driverUserId'] as int,
      passengerUserId: jsonSerialization['passengerUserId'] as int,
      stars: jsonSerialization['stars'] as int,
      comment: jsonSerialization['comment'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RideRatingTable();

  static const db = RideRatingRepository._();

  @override
  int? id;

  int driverUserId;

  int passengerUserId;

  int stars;

  String? comment;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideRating]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideRating copyWith({
    int? id,
    int? driverUserId,
    int? passengerUserId,
    int? stars,
    String? comment,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRating',
      if (id != null) 'id': id,
      'driverUserId': driverUserId,
      'passengerUserId': passengerUserId,
      'stars': stars,
      if (comment != null) 'comment': comment,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRating',
      if (id != null) 'id': id,
      'driverUserId': driverUserId,
      'passengerUserId': passengerUserId,
      'stars': stars,
      if (comment != null) 'comment': comment,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideRatingInclude include() {
    return RideRatingInclude._();
  }

  static RideRatingIncludeList includeList({
    _is.WhereExpressionBuilder<RideRatingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRatingTable>? orderBy,
    _is.OrderByListBuilder<RideRatingTable>? orderByList,
    RideRatingInclude? include,
  }) {
    return RideRatingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideRating.t),
      orderByList: orderByList?.call(RideRating.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideRatingImpl extends RideRating {
  _RideRatingImpl({
    int? id,
    required int driverUserId,
    required int passengerUserId,
    required int stars,
    String? comment,
    required DateTime createdAt,
  }) : super._(
         id: id,
         driverUserId: driverUserId,
         passengerUserId: passengerUserId,
         stars: stars,
         comment: comment,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideRating]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideRating copyWith({
    Object? id = _Undefined,
    int? driverUserId,
    int? passengerUserId,
    int? stars,
    Object? comment = _Undefined,
    DateTime? createdAt,
  }) {
    return RideRating(
      id: id is int? ? id : this.id,
      driverUserId: driverUserId ?? this.driverUserId,
      passengerUserId: passengerUserId ?? this.passengerUserId,
      stars: stars ?? this.stars,
      comment: comment is String? ? comment : this.comment,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideRatingUpdateTable extends _is.UpdateTable<RideRatingTable> {
  RideRatingUpdateTable(super.table);

  _is.ColumnValue<int, int> driverUserId(int value) => _is.ColumnValue(
    table.driverUserId,
    value,
  );

  _is.ColumnValue<int, int> passengerUserId(int value) => _is.ColumnValue(
    table.passengerUserId,
    value,
  );

  _is.ColumnValue<int, int> stars(int value) => _is.ColumnValue(
    table.stars,
    value,
  );

  _is.ColumnValue<String, String> comment(String? value) => _is.ColumnValue(
    table.comment,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideRatingTable extends _is.Table<int?> {
  RideRatingTable({super.tableRelation}) : super(tableName: 'ride_ratings') {
    updateTable = RideRatingUpdateTable(this);
    driverUserId = _is.ColumnInt(
      'driverUserId',
      this,
    );
    passengerUserId = _is.ColumnInt(
      'passengerUserId',
      this,
    );
    stars = _is.ColumnInt(
      'stars',
      this,
    );
    comment = _is.ColumnString(
      'comment',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RideRatingUpdateTable updateTable;

  late final _is.ColumnInt driverUserId;

  late final _is.ColumnInt passengerUserId;

  late final _is.ColumnInt stars;

  late final _is.ColumnString comment;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    driverUserId,
    passengerUserId,
    stars,
    comment,
    createdAt,
  ];
}

class RideRatingInclude extends _is.IncludeObject {
  RideRatingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideRating.t;
}

class RideRatingIncludeList extends _is.IncludeList {
  RideRatingIncludeList._({
    _is.WhereExpressionBuilder<RideRatingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideRating.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideRating.t;
}

class RideRatingRepository {
  const RideRatingRepository._();

  /// Returns a list of [RideRating]s matching the given query parameters.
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
  Future<List<RideRating>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRatingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRatingTable>? orderBy,
    _is.OrderByListBuilder<RideRatingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideRating>(
      where: where?.call(RideRating.t),
      orderBy: orderBy?.call(RideRating.t),
      orderByList: orderByList?.call(RideRating.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideRating]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideRating.t`.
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
  _ida.Stream<List<RideRating>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRatingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRatingTable>? orderBy,
    _is.OrderByListBuilder<RideRatingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideRating>(
      where: where?.call(RideRating.t),
      orderBy: orderBy?.call(RideRating.t),
      orderByList: orderByList?.call(RideRating.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideRating] matching the given query parameters.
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
  Future<RideRating?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRatingTable>? where,
    int? offset,
    _is.OrderByBuilder<RideRatingTable>? orderBy,
    _is.OrderByListBuilder<RideRatingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideRating>(
      where: where?.call(RideRating.t),
      orderBy: orderBy?.call(RideRating.t),
      orderByList: orderByList?.call(RideRating.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideRating] by its [id] or null if no such row exists.
  Future<RideRating?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideRating>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideRating]s in the list and returns the inserted rows.
  ///
  /// The returned [RideRating]s will have their `id` fields set.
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
  Future<List<RideRating>> insert(
    _is.DatabaseSession session,
    List<RideRating> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideRating>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideRating] and returns the inserted row.
  ///
  /// The returned [RideRating] will have its `id` field set.
  Future<RideRating> insertRow(
    _is.DatabaseSession session,
    RideRating row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideRating>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideRating]s in the list and returns the resulting rows.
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
  /// The returned [RideRating]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRating>> upsert(
    _is.DatabaseSession session,
    List<RideRating> rows, {
    required _is.ColumnSelections<RideRatingTable> conflictColumns,
    _is.ColumnSelections<RideRatingTable>? updateColumns,
    _is.WhereExpressionBuilder<RideRatingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideRating>(
      rows,
      conflictColumns: conflictColumns(RideRating.t),
      updateColumns: updateColumns?.call(RideRating.t),
      updateWhere: updateWhere?.call(RideRating.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideRating] and returns the resulting row.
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
  /// The returned [RideRating] will have its `id` field set.
  Future<RideRating?> upsertRow(
    _is.DatabaseSession session,
    RideRating row, {
    required _is.ColumnSelections<RideRatingTable> conflictColumns,
    _is.ColumnSelections<RideRatingTable>? updateColumns,
    _is.WhereExpressionBuilder<RideRatingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideRating>(
      row,
      conflictColumns: conflictColumns(RideRating.t),
      updateColumns: updateColumns?.call(RideRating.t),
      updateWhere: updateWhere?.call(RideRating.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideRating]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRating>> update(
    _is.DatabaseSession session,
    List<RideRating> rows, {
    _is.ColumnSelections<RideRatingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideRating>(
      rows,
      columns: columns?.call(RideRating.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideRating]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideRating> updateRow(
    _is.DatabaseSession session,
    RideRating row, {
    _is.ColumnSelections<RideRatingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideRating>(
      row,
      columns: columns?.call(RideRating.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideRating] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideRating?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideRatingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideRating>(
      id,
      columnValues: columnValues(RideRating.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideRating]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRating>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideRatingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideRatingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRatingTable>? orderBy,
    _is.OrderByListBuilder<RideRatingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideRating>(
      columnValues: columnValues(RideRating.t.updateTable),
      where: where(RideRating.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideRating.t),
      orderByList: orderByList?.call(RideRating.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideRating]s in the list and returns the deleted rows.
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
  Future<List<RideRating>> delete(
    _is.DatabaseSession session,
    List<RideRating> rows, {
    _is.OrderByBuilder<RideRatingTable>? orderBy,
    _is.OrderByListBuilder<RideRatingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideRating>(
      rows,
      orderBy: orderBy?.call(RideRating.t),
      orderByList: orderByList?.call(RideRating.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideRating].
  Future<RideRating> deleteRow(
    _is.DatabaseSession session,
    RideRating row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideRating>(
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
  Future<List<RideRating>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideRatingTable> where,
    _is.OrderByBuilder<RideRatingTable>? orderBy,
    _is.OrderByListBuilder<RideRatingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideRating>(
      where: where(RideRating.t),
      orderBy: orderBy?.call(RideRating.t),
      orderByList: orderByList?.call(RideRating.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRatingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideRating>(
      where: where?.call(RideRating.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideRating] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideRatingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideRating>(
      where: where(RideRating.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

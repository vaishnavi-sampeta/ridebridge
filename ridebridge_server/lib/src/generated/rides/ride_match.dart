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

abstract class RideMatch
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideMatch._({
    this.id,
    required this.rideAId,
    required this.rideBId,
    required this.overlapPercent,
    required this.matchScore,
    required this.status,
    this.fareTotal,
    this.fareShareA,
    this.fareShareB,
    this.tollAmount,
    this.detourKm,
    required this.createdAt,
  });

  factory RideMatch({
    int? id,
    required int rideAId,
    required int rideBId,
    required double overlapPercent,
    required double matchScore,
    required String status,
    double? fareTotal,
    double? fareShareA,
    double? fareShareB,
    double? tollAmount,
    double? detourKm,
    required DateTime createdAt,
  }) = _RideMatchImpl;

  factory RideMatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideMatch(
      id: jsonSerialization['id'] as int?,
      rideAId: jsonSerialization['rideAId'] as int,
      rideBId: jsonSerialization['rideBId'] as int,
      overlapPercent: (jsonSerialization['overlapPercent'] as num).toDouble(),
      matchScore: (jsonSerialization['matchScore'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      fareTotal: (jsonSerialization['fareTotal'] as num?)?.toDouble(),
      fareShareA: (jsonSerialization['fareShareA'] as num?)?.toDouble(),
      fareShareB: (jsonSerialization['fareShareB'] as num?)?.toDouble(),
      tollAmount: (jsonSerialization['tollAmount'] as num?)?.toDouble(),
      detourKm: (jsonSerialization['detourKm'] as num?)?.toDouble(),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RideMatchTable();

  static const db = RideMatchRepository._();

  @override
  int? id;

  int rideAId;

  int rideBId;

  double overlapPercent;

  double matchScore;

  String status;

  double? fareTotal;

  double? fareShareA;

  double? fareShareB;

  double? tollAmount;

  double? detourKm;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideMatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideMatch copyWith({
    int? id,
    int? rideAId,
    int? rideBId,
    double? overlapPercent,
    double? matchScore,
    String? status,
    double? fareTotal,
    double? fareShareA,
    double? fareShareB,
    double? tollAmount,
    double? detourKm,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideMatch',
      if (id != null) 'id': id,
      'rideAId': rideAId,
      'rideBId': rideBId,
      'overlapPercent': overlapPercent,
      'matchScore': matchScore,
      'status': status,
      if (fareTotal != null) 'fareTotal': fareTotal,
      if (fareShareA != null) 'fareShareA': fareShareA,
      if (fareShareB != null) 'fareShareB': fareShareB,
      if (tollAmount != null) 'tollAmount': tollAmount,
      if (detourKm != null) 'detourKm': detourKm,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideMatch',
      if (id != null) 'id': id,
      'rideAId': rideAId,
      'rideBId': rideBId,
      'overlapPercent': overlapPercent,
      'matchScore': matchScore,
      'status': status,
      if (fareTotal != null) 'fareTotal': fareTotal,
      if (fareShareA != null) 'fareShareA': fareShareA,
      if (fareShareB != null) 'fareShareB': fareShareB,
      if (tollAmount != null) 'tollAmount': tollAmount,
      if (detourKm != null) 'detourKm': detourKm,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideMatchInclude include() {
    return RideMatchInclude._();
  }

  static RideMatchIncludeList includeList({
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    RideMatchInclude? include,
  }) {
    return RideMatchIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideMatchImpl extends RideMatch {
  _RideMatchImpl({
    int? id,
    required int rideAId,
    required int rideBId,
    required double overlapPercent,
    required double matchScore,
    required String status,
    double? fareTotal,
    double? fareShareA,
    double? fareShareB,
    double? tollAmount,
    double? detourKm,
    required DateTime createdAt,
  }) : super._(
         id: id,
         rideAId: rideAId,
         rideBId: rideBId,
         overlapPercent: overlapPercent,
         matchScore: matchScore,
         status: status,
         fareTotal: fareTotal,
         fareShareA: fareShareA,
         fareShareB: fareShareB,
         tollAmount: tollAmount,
         detourKm: detourKm,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideMatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideMatch copyWith({
    Object? id = _Undefined,
    int? rideAId,
    int? rideBId,
    double? overlapPercent,
    double? matchScore,
    String? status,
    Object? fareTotal = _Undefined,
    Object? fareShareA = _Undefined,
    Object? fareShareB = _Undefined,
    Object? tollAmount = _Undefined,
    Object? detourKm = _Undefined,
    DateTime? createdAt,
  }) {
    return RideMatch(
      id: id is int? ? id : this.id,
      rideAId: rideAId ?? this.rideAId,
      rideBId: rideBId ?? this.rideBId,
      overlapPercent: overlapPercent ?? this.overlapPercent,
      matchScore: matchScore ?? this.matchScore,
      status: status ?? this.status,
      fareTotal: fareTotal is double? ? fareTotal : this.fareTotal,
      fareShareA: fareShareA is double? ? fareShareA : this.fareShareA,
      fareShareB: fareShareB is double? ? fareShareB : this.fareShareB,
      tollAmount: tollAmount is double? ? tollAmount : this.tollAmount,
      detourKm: detourKm is double? ? detourKm : this.detourKm,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideMatchUpdateTable extends _is.UpdateTable<RideMatchTable> {
  RideMatchUpdateTable(super.table);

  _is.ColumnValue<int, int> rideAId(int value) => _is.ColumnValue(
    table.rideAId,
    value,
  );

  _is.ColumnValue<int, int> rideBId(int value) => _is.ColumnValue(
    table.rideBId,
    value,
  );

  _is.ColumnValue<double, double> overlapPercent(double value) =>
      _is.ColumnValue(
        table.overlapPercent,
        value,
      );

  _is.ColumnValue<double, double> matchScore(double value) => _is.ColumnValue(
    table.matchScore,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<double, double> fareTotal(double? value) => _is.ColumnValue(
    table.fareTotal,
    value,
  );

  _is.ColumnValue<double, double> fareShareA(double? value) => _is.ColumnValue(
    table.fareShareA,
    value,
  );

  _is.ColumnValue<double, double> fareShareB(double? value) => _is.ColumnValue(
    table.fareShareB,
    value,
  );

  _is.ColumnValue<double, double> tollAmount(double? value) => _is.ColumnValue(
    table.tollAmount,
    value,
  );

  _is.ColumnValue<double, double> detourKm(double? value) => _is.ColumnValue(
    table.detourKm,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideMatchTable extends _is.Table<int?> {
  RideMatchTable({super.tableRelation}) : super(tableName: 'ride_matches') {
    updateTable = RideMatchUpdateTable(this);
    rideAId = _is.ColumnInt(
      'rideAId',
      this,
    );
    rideBId = _is.ColumnInt(
      'rideBId',
      this,
    );
    overlapPercent = _is.ColumnDouble(
      'overlapPercent',
      this,
    );
    matchScore = _is.ColumnDouble(
      'matchScore',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    fareTotal = _is.ColumnDouble(
      'fareTotal',
      this,
    );
    fareShareA = _is.ColumnDouble(
      'fareShareA',
      this,
    );
    fareShareB = _is.ColumnDouble(
      'fareShareB',
      this,
    );
    tollAmount = _is.ColumnDouble(
      'tollAmount',
      this,
    );
    detourKm = _is.ColumnDouble(
      'detourKm',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RideMatchUpdateTable updateTable;

  late final _is.ColumnInt rideAId;

  late final _is.ColumnInt rideBId;

  late final _is.ColumnDouble overlapPercent;

  late final _is.ColumnDouble matchScore;

  late final _is.ColumnString status;

  late final _is.ColumnDouble fareTotal;

  late final _is.ColumnDouble fareShareA;

  late final _is.ColumnDouble fareShareB;

  late final _is.ColumnDouble tollAmount;

  late final _is.ColumnDouble detourKm;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    rideAId,
    rideBId,
    overlapPercent,
    matchScore,
    status,
    fareTotal,
    fareShareA,
    fareShareB,
    tollAmount,
    detourKm,
    createdAt,
  ];
}

class RideMatchInclude extends _is.IncludeObject {
  RideMatchInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideMatch.t;
}

class RideMatchIncludeList extends _is.IncludeList {
  RideMatchIncludeList._({
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideMatch.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideMatch.t;
}

class RideMatchRepository {
  const RideMatchRepository._();

  /// Returns a list of [RideMatch]s matching the given query parameters.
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
  Future<List<RideMatch>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideMatch>(
      where: where?.call(RideMatch.t),
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideMatch]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideMatch.t`.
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
  _ida.Stream<List<RideMatch>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideMatch>(
      where: where?.call(RideMatch.t),
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideMatch] matching the given query parameters.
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
  Future<RideMatch?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    int? offset,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideMatch>(
      where: where?.call(RideMatch.t),
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideMatch] by its [id] or null if no such row exists.
  Future<RideMatch?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideMatch>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideMatch]s in the list and returns the inserted rows.
  ///
  /// The returned [RideMatch]s will have their `id` fields set.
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
  Future<List<RideMatch>> insert(
    _is.DatabaseSession session,
    List<RideMatch> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideMatch>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideMatch] and returns the inserted row.
  ///
  /// The returned [RideMatch] will have its `id` field set.
  Future<RideMatch> insertRow(
    _is.DatabaseSession session,
    RideMatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideMatch>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideMatch]s in the list and returns the resulting rows.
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
  /// The returned [RideMatch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideMatch>> upsert(
    _is.DatabaseSession session,
    List<RideMatch> rows, {
    required _is.ColumnSelections<RideMatchTable> conflictColumns,
    _is.ColumnSelections<RideMatchTable>? updateColumns,
    _is.WhereExpressionBuilder<RideMatchTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideMatch>(
      rows,
      conflictColumns: conflictColumns(RideMatch.t),
      updateColumns: updateColumns?.call(RideMatch.t),
      updateWhere: updateWhere?.call(RideMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideMatch] and returns the resulting row.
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
  /// The returned [RideMatch] will have its `id` field set.
  Future<RideMatch?> upsertRow(
    _is.DatabaseSession session,
    RideMatch row, {
    required _is.ColumnSelections<RideMatchTable> conflictColumns,
    _is.ColumnSelections<RideMatchTable>? updateColumns,
    _is.WhereExpressionBuilder<RideMatchTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideMatch>(
      row,
      conflictColumns: conflictColumns(RideMatch.t),
      updateColumns: updateColumns?.call(RideMatch.t),
      updateWhere: updateWhere?.call(RideMatch.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideMatch]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideMatch>> update(
    _is.DatabaseSession session,
    List<RideMatch> rows, {
    _is.ColumnSelections<RideMatchTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideMatch>(
      rows,
      columns: columns?.call(RideMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideMatch]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideMatch> updateRow(
    _is.DatabaseSession session,
    RideMatch row, {
    _is.ColumnSelections<RideMatchTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideMatch>(
      row,
      columns: columns?.call(RideMatch.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideMatch] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideMatch?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideMatchUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideMatch>(
      id,
      columnValues: columnValues(RideMatch.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideMatch]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideMatch>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideMatchUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideMatchTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideMatch>(
      columnValues: columnValues(RideMatch.t.updateTable),
      where: where(RideMatch.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideMatch]s in the list and returns the deleted rows.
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
  Future<List<RideMatch>> delete(
    _is.DatabaseSession session,
    List<RideMatch> rows, {
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideMatch>(
      rows,
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideMatch].
  Future<RideMatch> deleteRow(
    _is.DatabaseSession session,
    RideMatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideMatch>(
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
  Future<List<RideMatch>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideMatchTable> where,
    _is.OrderByBuilder<RideMatchTable>? orderBy,
    _is.OrderByListBuilder<RideMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideMatch>(
      where: where(RideMatch.t),
      orderBy: orderBy?.call(RideMatch.t),
      orderByList: orderByList?.call(RideMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMatchTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideMatch>(
      where: where?.call(RideMatch.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideMatch] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideMatchTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideMatch>(
      where: where(RideMatch.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

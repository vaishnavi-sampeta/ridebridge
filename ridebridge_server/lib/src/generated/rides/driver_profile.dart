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

abstract class DriverProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DriverProfile._({
    this.id,
    required this.authUserId,
    required this.licenceNumber,
    this.licencePhoto,
    this.rcNumber,
    required this.vehicleModel,
    required this.vehicleNumber,
    required this.seatsAvailable,
    required this.verified,
    this.verifiedAt,
    required this.createdAt,
  });

  factory DriverProfile({
    int? id,
    required String authUserId,
    required String licenceNumber,
    String? licencePhoto,
    String? rcNumber,
    required String vehicleModel,
    required String vehicleNumber,
    required int seatsAvailable,
    required bool verified,
    DateTime? verifiedAt,
    required DateTime createdAt,
  }) = _DriverProfileImpl;

  factory DriverProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return DriverProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      licenceNumber: jsonSerialization['licenceNumber'] as String,
      licencePhoto: jsonSerialization['licencePhoto'] as String?,
      rcNumber: jsonSerialization['rcNumber'] as String?,
      vehicleModel: jsonSerialization['vehicleModel'] as String,
      vehicleNumber: jsonSerialization['vehicleNumber'] as String,
      seatsAvailable: jsonSerialization['seatsAvailable'] as int,
      verified: _is.BoolJsonExtension.fromJson(jsonSerialization['verified']),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['verifiedAt']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = DriverProfileTable();

  static const db = DriverProfileRepository._();

  @override
  int? id;

  String authUserId;

  String licenceNumber;

  String? licencePhoto;

  String? rcNumber;

  String vehicleModel;

  String vehicleNumber;

  int seatsAvailable;

  bool verified;

  DateTime? verifiedAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DriverProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DriverProfile copyWith({
    int? id,
    String? authUserId,
    String? licenceNumber,
    String? licencePhoto,
    String? rcNumber,
    String? vehicleModel,
    String? vehicleNumber,
    int? seatsAvailable,
    bool? verified,
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'licenceNumber': licenceNumber,
      if (licencePhoto != null) 'licencePhoto': licencePhoto,
      if (rcNumber != null) 'rcNumber': rcNumber,
      'vehicleModel': vehicleModel,
      'vehicleNumber': vehicleNumber,
      'seatsAvailable': seatsAvailable,
      'verified': verified,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'licenceNumber': licenceNumber,
      if (licencePhoto != null) 'licencePhoto': licencePhoto,
      if (rcNumber != null) 'rcNumber': rcNumber,
      'vehicleModel': vehicleModel,
      'vehicleNumber': vehicleNumber,
      'seatsAvailable': seatsAvailable,
      'verified': verified,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static DriverProfileInclude include() {
    return DriverProfileInclude._();
  }

  static DriverProfileIncludeList includeList({
    _is.WhereExpressionBuilder<DriverProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverProfileTable>? orderBy,
    _is.OrderByListBuilder<DriverProfileTable>? orderByList,
    DriverProfileInclude? include,
  }) {
    return DriverProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DriverProfile.t),
      orderByList: orderByList?.call(DriverProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DriverProfileImpl extends DriverProfile {
  _DriverProfileImpl({
    int? id,
    required String authUserId,
    required String licenceNumber,
    String? licencePhoto,
    String? rcNumber,
    required String vehicleModel,
    required String vehicleNumber,
    required int seatsAvailable,
    required bool verified,
    DateTime? verifiedAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         licenceNumber: licenceNumber,
         licencePhoto: licencePhoto,
         rcNumber: rcNumber,
         vehicleModel: vehicleModel,
         vehicleNumber: vehicleNumber,
         seatsAvailable: seatsAvailable,
         verified: verified,
         verifiedAt: verifiedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DriverProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DriverProfile copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? licenceNumber,
    Object? licencePhoto = _Undefined,
    Object? rcNumber = _Undefined,
    String? vehicleModel,
    String? vehicleNumber,
    int? seatsAvailable,
    bool? verified,
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return DriverProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      licenceNumber: licenceNumber ?? this.licenceNumber,
      licencePhoto: licencePhoto is String? ? licencePhoto : this.licencePhoto,
      rcNumber: rcNumber is String? ? rcNumber : this.rcNumber,
      vehicleModel: vehicleModel ?? this.vehicleModel,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      seatsAvailable: seatsAvailable ?? this.seatsAvailable,
      verified: verified ?? this.verified,
      verifiedAt: verifiedAt is _is.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class DriverProfileUpdateTable extends _is.UpdateTable<DriverProfileTable> {
  DriverProfileUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> licenceNumber(String value) =>
      _is.ColumnValue(
        table.licenceNumber,
        value,
      );

  _is.ColumnValue<String, String> licencePhoto(String? value) =>
      _is.ColumnValue(
        table.licencePhoto,
        value,
      );

  _is.ColumnValue<String, String> rcNumber(String? value) => _is.ColumnValue(
    table.rcNumber,
    value,
  );

  _is.ColumnValue<String, String> vehicleModel(String value) => _is.ColumnValue(
    table.vehicleModel,
    value,
  );

  _is.ColumnValue<String, String> vehicleNumber(String value) =>
      _is.ColumnValue(
        table.vehicleNumber,
        value,
      );

  _is.ColumnValue<int, int> seatsAvailable(int value) => _is.ColumnValue(
    table.seatsAvailable,
    value,
  );

  _is.ColumnValue<bool, bool> verified(bool value) => _is.ColumnValue(
    table.verified,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime? value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class DriverProfileTable extends _is.Table<int?> {
  DriverProfileTable({super.tableRelation})
    : super(tableName: 'driver_profiles') {
    updateTable = DriverProfileUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    licenceNumber = _is.ColumnString(
      'licenceNumber',
      this,
    );
    licencePhoto = _is.ColumnString(
      'licencePhoto',
      this,
    );
    rcNumber = _is.ColumnString(
      'rcNumber',
      this,
    );
    vehicleModel = _is.ColumnString(
      'vehicleModel',
      this,
    );
    vehicleNumber = _is.ColumnString(
      'vehicleNumber',
      this,
    );
    seatsAvailable = _is.ColumnInt(
      'seatsAvailable',
      this,
    );
    verified = _is.ColumnBool(
      'verified',
      this,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final DriverProfileUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString licenceNumber;

  late final _is.ColumnString licencePhoto;

  late final _is.ColumnString rcNumber;

  late final _is.ColumnString vehicleModel;

  late final _is.ColumnString vehicleNumber;

  late final _is.ColumnInt seatsAvailable;

  late final _is.ColumnBool verified;

  late final _is.ColumnDateTime verifiedAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    licenceNumber,
    licencePhoto,
    rcNumber,
    vehicleModel,
    vehicleNumber,
    seatsAvailable,
    verified,
    verifiedAt,
    createdAt,
  ];
}

class DriverProfileInclude extends _is.IncludeObject {
  DriverProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DriverProfile.t;
}

class DriverProfileIncludeList extends _is.IncludeList {
  DriverProfileIncludeList._({
    _is.WhereExpressionBuilder<DriverProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DriverProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DriverProfile.t;
}

class DriverProfileRepository {
  const DriverProfileRepository._();

  /// Returns a list of [DriverProfile]s matching the given query parameters.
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
  Future<List<DriverProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverProfileTable>? orderBy,
    _is.OrderByListBuilder<DriverProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DriverProfile>(
      where: where?.call(DriverProfile.t),
      orderBy: orderBy?.call(DriverProfile.t),
      orderByList: orderByList?.call(DriverProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DriverProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DriverProfile.t`.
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
  _ida.Stream<List<DriverProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverProfileTable>? orderBy,
    _is.OrderByListBuilder<DriverProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DriverProfile>(
      where: where?.call(DriverProfile.t),
      orderBy: orderBy?.call(DriverProfile.t),
      orderByList: orderByList?.call(DriverProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DriverProfile] matching the given query parameters.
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
  Future<DriverProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<DriverProfileTable>? orderBy,
    _is.OrderByListBuilder<DriverProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DriverProfile>(
      where: where?.call(DriverProfile.t),
      orderBy: orderBy?.call(DriverProfile.t),
      orderByList: orderByList?.call(DriverProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DriverProfile] by its [id] or null if no such row exists.
  Future<DriverProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DriverProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DriverProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [DriverProfile]s will have their `id` fields set.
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
  Future<List<DriverProfile>> insert(
    _is.DatabaseSession session,
    List<DriverProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DriverProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DriverProfile] and returns the inserted row.
  ///
  /// The returned [DriverProfile] will have its `id` field set.
  Future<DriverProfile> insertRow(
    _is.DatabaseSession session,
    DriverProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DriverProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DriverProfile]s in the list and returns the resulting rows.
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
  /// The returned [DriverProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DriverProfile>> upsert(
    _is.DatabaseSession session,
    List<DriverProfile> rows, {
    required _is.ColumnSelections<DriverProfileTable> conflictColumns,
    _is.ColumnSelections<DriverProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<DriverProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DriverProfile>(
      rows,
      conflictColumns: conflictColumns(DriverProfile.t),
      updateColumns: updateColumns?.call(DriverProfile.t),
      updateWhere: updateWhere?.call(DriverProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DriverProfile] and returns the resulting row.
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
  /// The returned [DriverProfile] will have its `id` field set.
  Future<DriverProfile?> upsertRow(
    _is.DatabaseSession session,
    DriverProfile row, {
    required _is.ColumnSelections<DriverProfileTable> conflictColumns,
    _is.ColumnSelections<DriverProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<DriverProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DriverProfile>(
      row,
      conflictColumns: conflictColumns(DriverProfile.t),
      updateColumns: updateColumns?.call(DriverProfile.t),
      updateWhere: updateWhere?.call(DriverProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [DriverProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DriverProfile>> update(
    _is.DatabaseSession session,
    List<DriverProfile> rows, {
    _is.ColumnSelections<DriverProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DriverProfile>(
      rows,
      columns: columns?.call(DriverProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DriverProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DriverProfile> updateRow(
    _is.DatabaseSession session,
    DriverProfile row, {
    _is.ColumnSelections<DriverProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DriverProfile>(
      row,
      columns: columns?.call(DriverProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DriverProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DriverProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DriverProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DriverProfile>(
      id,
      columnValues: columnValues(DriverProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DriverProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DriverProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DriverProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DriverProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverProfileTable>? orderBy,
    _is.OrderByListBuilder<DriverProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DriverProfile>(
      columnValues: columnValues(DriverProfile.t.updateTable),
      where: where(DriverProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DriverProfile.t),
      orderByList: orderByList?.call(DriverProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DriverProfile]s in the list and returns the deleted rows.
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
  Future<List<DriverProfile>> delete(
    _is.DatabaseSession session,
    List<DriverProfile> rows, {
    _is.OrderByBuilder<DriverProfileTable>? orderBy,
    _is.OrderByListBuilder<DriverProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DriverProfile>(
      rows,
      orderBy: orderBy?.call(DriverProfile.t),
      orderByList: orderByList?.call(DriverProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DriverProfile].
  Future<DriverProfile> deleteRow(
    _is.DatabaseSession session,
    DriverProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DriverProfile>(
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
  Future<List<DriverProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DriverProfileTable> where,
    _is.OrderByBuilder<DriverProfileTable>? orderBy,
    _is.OrderByListBuilder<DriverProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DriverProfile>(
      where: where(DriverProfile.t),
      orderBy: orderBy?.call(DriverProfile.t),
      orderByList: orderByList?.call(DriverProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DriverProfile>(
      where: where?.call(DriverProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DriverProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DriverProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DriverProfile>(
      where: where(DriverProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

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

abstract class RideUser
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideUser._({
    this.id,
    this.authUserId,
    required this.name,
    required this.phone,
    this.email,
    this.emergencyContact,
    this.photoUrl,
    this.collegeCompanyId,
    this.upiId,
    this.role,
    required this.reliabilityScore,
    required this.totalRides,
    required this.createdAt,
  });

  factory RideUser({
    int? id,
    String? authUserId,
    required String name,
    required String phone,
    String? email,
    String? emergencyContact,
    String? photoUrl,
    String? collegeCompanyId,
    String? upiId,
    String? role,
    required double reliabilityScore,
    required int totalRides,
    required DateTime createdAt,
  }) = _RideUserImpl;

  factory RideUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideUser(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String?,
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String?,
      emergencyContact: jsonSerialization['emergencyContact'] as String?,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      collegeCompanyId: jsonSerialization['collegeCompanyId'] as String?,
      upiId: jsonSerialization['upiId'] as String?,
      role: jsonSerialization['role'] as String?,
      reliabilityScore: (jsonSerialization['reliabilityScore'] as num)
          .toDouble(),
      totalRides: jsonSerialization['totalRides'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RideUserTable();

  static const db = RideUserRepository._();

  @override
  int? id;

  String? authUserId;

  String name;

  String phone;

  String? email;

  String? emergencyContact;

  String? photoUrl;

  String? collegeCompanyId;

  String? upiId;

  String? role;

  double reliabilityScore;

  int totalRides;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideUser copyWith({
    int? id,
    String? authUserId,
    String? name,
    String? phone,
    String? email,
    String? emergencyContact,
    String? photoUrl,
    String? collegeCompanyId,
    String? upiId,
    String? role,
    double? reliabilityScore,
    int? totalRides,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideUser',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId,
      'name': name,
      'phone': phone,
      if (email != null) 'email': email,
      if (emergencyContact != null) 'emergencyContact': emergencyContact,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (collegeCompanyId != null) 'collegeCompanyId': collegeCompanyId,
      if (upiId != null) 'upiId': upiId,
      if (role != null) 'role': role,
      'reliabilityScore': reliabilityScore,
      'totalRides': totalRides,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideUser',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId,
      'name': name,
      'phone': phone,
      if (email != null) 'email': email,
      if (emergencyContact != null) 'emergencyContact': emergencyContact,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (collegeCompanyId != null) 'collegeCompanyId': collegeCompanyId,
      if (upiId != null) 'upiId': upiId,
      if (role != null) 'role': role,
      'reliabilityScore': reliabilityScore,
      'totalRides': totalRides,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideUserInclude include() {
    return RideUserInclude._();
  }

  static RideUserIncludeList includeList({
    _is.WhereExpressionBuilder<RideUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideUserTable>? orderBy,
    _is.OrderByListBuilder<RideUserTable>? orderByList,
    RideUserInclude? include,
  }) {
    return RideUserIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideUser.t),
      orderByList: orderByList?.call(RideUser.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideUserImpl extends RideUser {
  _RideUserImpl({
    int? id,
    String? authUserId,
    required String name,
    required String phone,
    String? email,
    String? emergencyContact,
    String? photoUrl,
    String? collegeCompanyId,
    String? upiId,
    String? role,
    required double reliabilityScore,
    required int totalRides,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         name: name,
         phone: phone,
         email: email,
         emergencyContact: emergencyContact,
         photoUrl: photoUrl,
         collegeCompanyId: collegeCompanyId,
         upiId: upiId,
         role: role,
         reliabilityScore: reliabilityScore,
         totalRides: totalRides,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideUser copyWith({
    Object? id = _Undefined,
    Object? authUserId = _Undefined,
    String? name,
    String? phone,
    Object? email = _Undefined,
    Object? emergencyContact = _Undefined,
    Object? photoUrl = _Undefined,
    Object? collegeCompanyId = _Undefined,
    Object? upiId = _Undefined,
    Object? role = _Undefined,
    double? reliabilityScore,
    int? totalRides,
    DateTime? createdAt,
  }) {
    return RideUser(
      id: id is int? ? id : this.id,
      authUserId: authUserId is String? ? authUserId : this.authUserId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email is String? ? email : this.email,
      emergencyContact: emergencyContact is String?
          ? emergencyContact
          : this.emergencyContact,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      collegeCompanyId: collegeCompanyId is String?
          ? collegeCompanyId
          : this.collegeCompanyId,
      upiId: upiId is String? ? upiId : this.upiId,
      role: role is String? ? role : this.role,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      totalRides: totalRides ?? this.totalRides,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideUserUpdateTable extends _is.UpdateTable<RideUserTable> {
  RideUserUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String? value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> phone(String value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<String, String> email(String? value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> emergencyContact(String? value) =>
      _is.ColumnValue(
        table.emergencyContact,
        value,
      );

  _is.ColumnValue<String, String> photoUrl(String? value) => _is.ColumnValue(
    table.photoUrl,
    value,
  );

  _is.ColumnValue<String, String> collegeCompanyId(String? value) =>
      _is.ColumnValue(
        table.collegeCompanyId,
        value,
      );

  _is.ColumnValue<String, String> upiId(String? value) => _is.ColumnValue(
    table.upiId,
    value,
  );

  _is.ColumnValue<String, String> role(String? value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<double, double> reliabilityScore(double value) =>
      _is.ColumnValue(
        table.reliabilityScore,
        value,
      );

  _is.ColumnValue<int, int> totalRides(int value) => _is.ColumnValue(
    table.totalRides,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideUserTable extends _is.Table<int?> {
  RideUserTable({super.tableRelation}) : super(tableName: 'ride_users') {
    updateTable = RideUserUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    emergencyContact = _is.ColumnString(
      'emergencyContact',
      this,
    );
    photoUrl = _is.ColumnString(
      'photoUrl',
      this,
    );
    collegeCompanyId = _is.ColumnString(
      'collegeCompanyId',
      this,
    );
    upiId = _is.ColumnString(
      'upiId',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    reliabilityScore = _is.ColumnDouble(
      'reliabilityScore',
      this,
    );
    totalRides = _is.ColumnInt(
      'totalRides',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RideUserUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString name;

  late final _is.ColumnString phone;

  late final _is.ColumnString email;

  late final _is.ColumnString emergencyContact;

  late final _is.ColumnString photoUrl;

  late final _is.ColumnString collegeCompanyId;

  late final _is.ColumnString upiId;

  late final _is.ColumnString role;

  late final _is.ColumnDouble reliabilityScore;

  late final _is.ColumnInt totalRides;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    name,
    phone,
    email,
    emergencyContact,
    photoUrl,
    collegeCompanyId,
    upiId,
    role,
    reliabilityScore,
    totalRides,
    createdAt,
  ];
}

class RideUserInclude extends _is.IncludeObject {
  RideUserInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideUser.t;
}

class RideUserIncludeList extends _is.IncludeList {
  RideUserIncludeList._({
    _is.WhereExpressionBuilder<RideUserTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideUser.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideUser.t;
}

class RideUserRepository {
  const RideUserRepository._();

  /// Returns a list of [RideUser]s matching the given query parameters.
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
  Future<List<RideUser>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideUserTable>? orderBy,
    _is.OrderByListBuilder<RideUserTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideUser>(
      where: where?.call(RideUser.t),
      orderBy: orderBy?.call(RideUser.t),
      orderByList: orderByList?.call(RideUser.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideUser]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideUser.t`.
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
  _ida.Stream<List<RideUser>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideUserTable>? orderBy,
    _is.OrderByListBuilder<RideUserTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideUser>(
      where: where?.call(RideUser.t),
      orderBy: orderBy?.call(RideUser.t),
      orderByList: orderByList?.call(RideUser.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideUser] matching the given query parameters.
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
  Future<RideUser?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideUserTable>? where,
    int? offset,
    _is.OrderByBuilder<RideUserTable>? orderBy,
    _is.OrderByListBuilder<RideUserTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideUser>(
      where: where?.call(RideUser.t),
      orderBy: orderBy?.call(RideUser.t),
      orderByList: orderByList?.call(RideUser.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideUser] by its [id] or null if no such row exists.
  Future<RideUser?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideUser>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideUser]s in the list and returns the inserted rows.
  ///
  /// The returned [RideUser]s will have their `id` fields set.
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
  Future<List<RideUser>> insert(
    _is.DatabaseSession session,
    List<RideUser> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideUser>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideUser] and returns the inserted row.
  ///
  /// The returned [RideUser] will have its `id` field set.
  Future<RideUser> insertRow(
    _is.DatabaseSession session,
    RideUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideUser>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideUser]s in the list and returns the resulting rows.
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
  /// The returned [RideUser]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideUser>> upsert(
    _is.DatabaseSession session,
    List<RideUser> rows, {
    required _is.ColumnSelections<RideUserTable> conflictColumns,
    _is.ColumnSelections<RideUserTable>? updateColumns,
    _is.WhereExpressionBuilder<RideUserTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideUser>(
      rows,
      conflictColumns: conflictColumns(RideUser.t),
      updateColumns: updateColumns?.call(RideUser.t),
      updateWhere: updateWhere?.call(RideUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideUser] and returns the resulting row.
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
  /// The returned [RideUser] will have its `id` field set.
  Future<RideUser?> upsertRow(
    _is.DatabaseSession session,
    RideUser row, {
    required _is.ColumnSelections<RideUserTable> conflictColumns,
    _is.ColumnSelections<RideUserTable>? updateColumns,
    _is.WhereExpressionBuilder<RideUserTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideUser>(
      row,
      conflictColumns: conflictColumns(RideUser.t),
      updateColumns: updateColumns?.call(RideUser.t),
      updateWhere: updateWhere?.call(RideUser.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideUser]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideUser>> update(
    _is.DatabaseSession session,
    List<RideUser> rows, {
    _is.ColumnSelections<RideUserTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideUser>(
      rows,
      columns: columns?.call(RideUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideUser]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideUser> updateRow(
    _is.DatabaseSession session,
    RideUser row, {
    _is.ColumnSelections<RideUserTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideUser>(
      row,
      columns: columns?.call(RideUser.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideUser] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideUser?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideUserUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideUser>(
      id,
      columnValues: columnValues(RideUser.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideUser]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideUser>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideUserUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideUserTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideUserTable>? orderBy,
    _is.OrderByListBuilder<RideUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideUser>(
      columnValues: columnValues(RideUser.t.updateTable),
      where: where(RideUser.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideUser.t),
      orderByList: orderByList?.call(RideUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideUser]s in the list and returns the deleted rows.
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
  Future<List<RideUser>> delete(
    _is.DatabaseSession session,
    List<RideUser> rows, {
    _is.OrderByBuilder<RideUserTable>? orderBy,
    _is.OrderByListBuilder<RideUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideUser>(
      rows,
      orderBy: orderBy?.call(RideUser.t),
      orderByList: orderByList?.call(RideUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideUser].
  Future<RideUser> deleteRow(
    _is.DatabaseSession session,
    RideUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideUser>(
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
  Future<List<RideUser>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideUserTable> where,
    _is.OrderByBuilder<RideUserTable>? orderBy,
    _is.OrderByListBuilder<RideUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideUser>(
      where: where(RideUser.t),
      orderBy: orderBy?.call(RideUser.t),
      orderByList: orderByList?.call(RideUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideUserTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideUser>(
      where: where?.call(RideUser.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideUser] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideUserTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideUser>(
      where: where(RideUser.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

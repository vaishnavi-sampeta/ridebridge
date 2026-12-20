/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:ridebridge_server/src/generated/rides/ride.dart' as _iz8nzpkg;
import 'package:ridebridge_server/src/generated/rides/ride_match.dart'
    as _iueakzxx;
import 'package:ridebridge_server/src/generated/rides/ride_rating.dart'
    as _i6f9k4hu;
import 'package:ridebridge_server/src/generated/rides/ride_user.dart'
    as _i1p9evvd;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'rides/driver_profile.dart' as _iy66fi2g;
import 'rides/fare_result.dart' as _ifbnfzx6;
import 'rides/group_fare.dart' as _i5ne8hoo;
import 'rides/group_plan.dart' as _ie1t5s4p;
import 'rides/rescue_option.dart' as _ib8n6vun;
import 'rides/rescue_result.dart' as _ixr6j5gr;
import 'rides/ride.dart' as _ianvh4p4;
import 'rides/ride_match.dart' as _i2r9um8f;
import 'rides/ride_rating.dart' as _itomwnp9;
import 'rides/ride_user.dart' as _i8pskd3x;
export 'greetings/greeting.dart';
export 'rides/driver_profile.dart';
export 'rides/fare_result.dart';
export 'rides/group_fare.dart';
export 'rides/group_plan.dart';
export 'rides/rescue_option.dart';
export 'rides/rescue_result.dart';
export 'rides/ride.dart';
export 'rides/ride_match.dart';
export 'rides/ride_rating.dart';
export 'rides/ride_user.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iy66fi2g.DriverProfile>,
          _is.getType<_ifbnfzx6.FareResult>,
          _is.getType<_i5ne8hoo.GroupFare>,
          _is.getType<_ie1t5s4p.GroupPlan>,
          _is.getType<_ib8n6vun.RescueOption>,
          _is.getType<_ixr6j5gr.RescueResult>,
          _is.getType<_ianvh4p4.Ride>,
          _is.getType<_i2r9um8f.RideMatch>,
          _is.getType<_itomwnp9.RideRating>,
          _is.getType<_i8pskd3x.RideUser>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iy66fi2g.DriverProfile?>,
          _is.getType<_ifbnfzx6.FareResult?>,
          _is.getType<_i5ne8hoo.GroupFare?>,
          _is.getType<_ie1t5s4p.GroupPlan?>,
          _is.getType<_ib8n6vun.RescueOption?>,
          _is.getType<_ixr6j5gr.RescueResult?>,
          _is.getType<_ianvh4p4.Ride?>,
          _is.getType<_i2r9um8f.RideMatch?>,
          _is.getType<_itomwnp9.RideRating?>,
          _is.getType<_i8pskd3x.RideUser?>,
          _is.getType<List<String>>,
          _is.getType<List<_i5ne8hoo.GroupFare>>,
          _is.getType<List<_ib8n6vun.RescueOption>>,
          _is.getType<List<_iz8nzpkg.Ride>>,
          _is.getType<List<_iueakzxx.RideMatch>>,
          _is.getType<List<_i6f9k4hu.RideRating>>,
          _is.getType<Map<String, double>>,
          _is.getType<List<double>>,
          _is.getType<List<int>>,
          _is.getType<List<_i1p9evvd.RideUser>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'DriverProfile',
          'FareResult',
          'GroupFare',
          'GroupPlan',
          'RescueOption',
          'RescueResult',
          'Ride',
          'RideMatch',
          'RideRating',
          'RideUser',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'driver_profiles',
      dartName: 'DriverProfile',
      schema: 'public',
      module: 'ridebridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'licenceNumber',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'licencePhoto',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'rcNumber',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleModel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleNumber',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'seatsAvailable',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'verified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_matches',
      dartName: 'RideMatch',
      schema: 'public',
      module: 'ridebridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'rideAId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'rideBId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'overlapPercent',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'matchScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fareTotal',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'fareShareA',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'fareShareB',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'tollAmount',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'detourKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_ratings',
      dartName: 'RideRating',
      schema: 'public',
      module: 'ridebridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'driverUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'passengerUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'stars',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'comment',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ix_ride_ratings_driver',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_users',
      dartName: 'RideUser',
      schema: 'public',
      module: 'ridebridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'emergencyContact',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'collegeCompanyId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'upiId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reliabilityScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'totalRides',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'rides',
      dartName: 'Ride',
      schema: 'public',
      module: 'ridebridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'pickupAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dropLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'dropLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'dropAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rideType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'availableSeats',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'departureTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'flexMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isRecurring',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'recurringDays',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iy66fi2g.DriverProfile) {
      return _iy66fi2g.DriverProfile.fromJson(data) as T;
    }
    if (t == _ifbnfzx6.FareResult) {
      return _ifbnfzx6.FareResult.fromJson(data) as T;
    }
    if (t == _i5ne8hoo.GroupFare) {
      return _i5ne8hoo.GroupFare.fromJson(data) as T;
    }
    if (t == _ie1t5s4p.GroupPlan) {
      return _ie1t5s4p.GroupPlan.fromJson(data) as T;
    }
    if (t == _ib8n6vun.RescueOption) {
      return _ib8n6vun.RescueOption.fromJson(data) as T;
    }
    if (t == _ixr6j5gr.RescueResult) {
      return _ixr6j5gr.RescueResult.fromJson(data) as T;
    }
    if (t == _ianvh4p4.Ride) {
      return _ianvh4p4.Ride.fromJson(data) as T;
    }
    if (t == _i2r9um8f.RideMatch) {
      return _i2r9um8f.RideMatch.fromJson(data) as T;
    }
    if (t == _itomwnp9.RideRating) {
      return _itomwnp9.RideRating.fromJson(data) as T;
    }
    if (t == _i8pskd3x.RideUser) {
      return _i8pskd3x.RideUser.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iy66fi2g.DriverProfile?>()) {
      return (data != null ? _iy66fi2g.DriverProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifbnfzx6.FareResult?>()) {
      return (data != null ? _ifbnfzx6.FareResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5ne8hoo.GroupFare?>()) {
      return (data != null ? _i5ne8hoo.GroupFare.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ie1t5s4p.GroupPlan?>()) {
      return (data != null ? _ie1t5s4p.GroupPlan.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ib8n6vun.RescueOption?>()) {
      return (data != null ? _ib8n6vun.RescueOption.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixr6j5gr.RescueResult?>()) {
      return (data != null ? _ixr6j5gr.RescueResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ianvh4p4.Ride?>()) {
      return (data != null ? _ianvh4p4.Ride.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2r9um8f.RideMatch?>()) {
      return (data != null ? _i2r9um8f.RideMatch.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itomwnp9.RideRating?>()) {
      return (data != null ? _itomwnp9.RideRating.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8pskd3x.RideUser?>()) {
      return (data != null ? _i8pskd3x.RideUser.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i5ne8hoo.GroupFare>) {
      return (data as List)
              .map((e) => deserialize<_i5ne8hoo.GroupFare>(e))
              .toList()
          as T;
    }
    if (t == List<_ib8n6vun.RescueOption>) {
      return (data as List)
              .map((e) => deserialize<_ib8n6vun.RescueOption>(e))
              .toList()
          as T;
    }
    if (t == List<_iz8nzpkg.Ride>) {
      return (data as List).map((e) => deserialize<_iz8nzpkg.Ride>(e)).toList()
          as T;
    }
    if (t == List<_iueakzxx.RideMatch>) {
      return (data as List)
              .map((e) => deserialize<_iueakzxx.RideMatch>(e))
              .toList()
          as T;
    }
    if (t == List<_i6f9k4hu.RideRating>) {
      return (data as List)
              .map((e) => deserialize<_i6f9k4hu.RideRating>(e))
              .toList()
          as T;
    }
    if (t == Map<String, double>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<double>(v)),
          )
          as T;
    }
    if (t == List<double>) {
      return (data as List).map((e) => deserialize<double>(e)).toList() as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i1p9evvd.RideUser>) {
      return (data as List)
              .map((e) => deserialize<_i1p9evvd.RideUser>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _iy66fi2g.DriverProfile => 'DriverProfile',
      _ifbnfzx6.FareResult => 'FareResult',
      _i5ne8hoo.GroupFare => 'GroupFare',
      _ie1t5s4p.GroupPlan => 'GroupPlan',
      _ib8n6vun.RescueOption => 'RescueOption',
      _ixr6j5gr.RescueResult => 'RescueResult',
      _ianvh4p4.Ride => 'Ride',
      _i2r9um8f.RideMatch => 'RideMatch',
      _itomwnp9.RideRating => 'RideRating',
      _i8pskd3x.RideUser => 'RideUser',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('ridebridge.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iy66fi2g.DriverProfile():
        return 'DriverProfile';
      case _ifbnfzx6.FareResult():
        return 'FareResult';
      case _i5ne8hoo.GroupFare():
        return 'GroupFare';
      case _ie1t5s4p.GroupPlan():
        return 'GroupPlan';
      case _ib8n6vun.RescueOption():
        return 'RescueOption';
      case _ixr6j5gr.RescueResult():
        return 'RescueResult';
      case _ianvh4p4.Ride():
        return 'Ride';
      case _i2r9um8f.RideMatch():
        return 'RideMatch';
      case _itomwnp9.RideRating():
        return 'RideRating';
      case _i8pskd3x.RideUser():
        return 'RideUser';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'DriverProfile') {
      return deserialize<_iy66fi2g.DriverProfile>(data['data']);
    }
    if (dataClassName == 'FareResult') {
      return deserialize<_ifbnfzx6.FareResult>(data['data']);
    }
    if (dataClassName == 'GroupFare') {
      return deserialize<_i5ne8hoo.GroupFare>(data['data']);
    }
    if (dataClassName == 'GroupPlan') {
      return deserialize<_ie1t5s4p.GroupPlan>(data['data']);
    }
    if (dataClassName == 'RescueOption') {
      return deserialize<_ib8n6vun.RescueOption>(data['data']);
    }
    if (dataClassName == 'RescueResult') {
      return deserialize<_ixr6j5gr.RescueResult>(data['data']);
    }
    if (dataClassName == 'Ride') {
      return deserialize<_ianvh4p4.Ride>(data['data']);
    }
    if (dataClassName == 'RideMatch') {
      return deserialize<_i2r9um8f.RideMatch>(data['data']);
    }
    if (dataClassName == 'RideRating') {
      return deserialize<_itomwnp9.RideRating>(data['data']);
    }
    if (dataClassName == 'RideUser') {
      return deserialize<_i8pskd3x.RideUser>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('ridebridge', this);
    _iacs.Protocol().registerHostProtocol('ridebridge', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iy66fi2g.DriverProfile:
        return _iy66fi2g.DriverProfile.t;
      case _ianvh4p4.Ride:
        return _ianvh4p4.Ride.t;
      case _i2r9um8f.RideMatch:
        return _i2r9um8f.RideMatch.t;
      case _itomwnp9.RideRating:
        return _itomwnp9.RideRating.t;
      case _i8pskd3x.RideUser:
        return _i8pskd3x.RideUser.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'ridebridge';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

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
import 'package:ridebridge_client/src/protocol/rides/ride.dart' as _i5hljgy8;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'rides/fare_result.dart' as _ifbnfzx6;
import 'rides/ride.dart' as _ianvh4p4;
import 'rides/ride_match.dart' as _i2r9um8f;
import 'rides/ride_user.dart' as _i8pskd3x;
export 'greetings/greeting.dart';
export 'rides/fare_result.dart';
export 'rides/ride.dart';
export 'rides/ride_match.dart';
export 'rides/ride_user.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ifbnfzx6.FareResult>,
          _isc.getType<_ianvh4p4.Ride>,
          _isc.getType<_i2r9um8f.RideMatch>,
          _isc.getType<_i8pskd3x.RideUser>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ifbnfzx6.FareResult?>,
          _isc.getType<_ianvh4p4.Ride?>,
          _isc.getType<_i2r9um8f.RideMatch?>,
          _isc.getType<_i8pskd3x.RideUser?>,
          _isc.getType<List<_i5hljgy8.Ride>>,
          _isc.getType<List<double>>,
          _isc.getType<List<int>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'FareResult',
          'Ride',
          'RideMatch',
          'RideUser',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ifbnfzx6.FareResult) {
      return _ifbnfzx6.FareResult.fromJson(data) as T;
    }
    if (t == _ianvh4p4.Ride) {
      return _ianvh4p4.Ride.fromJson(data) as T;
    }
    if (t == _i2r9um8f.RideMatch) {
      return _i2r9um8f.RideMatch.fromJson(data) as T;
    }
    if (t == _i8pskd3x.RideUser) {
      return _i8pskd3x.RideUser.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifbnfzx6.FareResult?>()) {
      return (data != null ? _ifbnfzx6.FareResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ianvh4p4.Ride?>()) {
      return (data != null ? _ianvh4p4.Ride.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2r9um8f.RideMatch?>()) {
      return (data != null ? _i2r9um8f.RideMatch.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8pskd3x.RideUser?>()) {
      return (data != null ? _i8pskd3x.RideUser.fromJson(data) : null) as T;
    }
    if (t == List<_i5hljgy8.Ride>) {
      return (data as List).map((e) => deserialize<_i5hljgy8.Ride>(e)).toList()
          as T;
    }
    if (t == List<double>) {
      return (data as List).map((e) => deserialize<double>(e)).toList() as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _ifbnfzx6.FareResult => 'FareResult',
      _ianvh4p4.Ride => 'Ride',
      _i2r9um8f.RideMatch => 'RideMatch',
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
      case _ifbnfzx6.FareResult():
        return 'FareResult';
      case _ianvh4p4.Ride():
        return 'Ride';
      case _i2r9um8f.RideMatch():
        return 'RideMatch';
      case _i8pskd3x.RideUser():
        return 'RideUser';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
    if (dataClassName == 'FareResult') {
      return deserialize<_ifbnfzx6.FareResult>(data['data']);
    }
    if (dataClassName == 'Ride') {
      return deserialize<_ianvh4p4.Ride>(data['data']);
    }
    if (dataClassName == 'RideMatch') {
      return deserialize<_i2r9um8f.RideMatch>(data['data']);
    }
    if (dataClassName == 'RideUser') {
      return deserialize<_i8pskd3x.RideUser>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('ridebridge', this);
    _iacc.Protocol().registerHostProtocol('ridebridge', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class DriverProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      verified: _isc.BoolJsonExtension.fromJson(jsonSerialization['verified']),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['verifiedAt'],
            ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [DriverProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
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
      verifiedAt: verifiedAt is _isc.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

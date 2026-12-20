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

abstract class RideUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [RideUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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

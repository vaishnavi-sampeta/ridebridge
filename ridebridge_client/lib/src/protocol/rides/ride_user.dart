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
    required this.name,
    required this.phone,
    required this.email,
    this.upiId,
    required this.reliabilityScore,
    required this.totalRides,
    required this.createdAt,
  });

  factory RideUser({
    int? id,
    required String name,
    required String phone,
    required String email,
    String? upiId,
    required double reliabilityScore,
    required int totalRides,
    required DateTime createdAt,
  }) = _RideUserImpl;

  factory RideUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideUser(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String,
      upiId: jsonSerialization['upiId'] as String?,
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

  String name;

  String phone;

  String email;

  String? upiId;

  double reliabilityScore;

  int totalRides;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideUser copyWith({
    int? id,
    String? name,
    String? phone,
    String? email,
    String? upiId,
    double? reliabilityScore,
    int? totalRides,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideUser',
      if (id != null) 'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      if (upiId != null) 'upiId': upiId,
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
      'name': name,
      'phone': phone,
      'email': email,
      if (upiId != null) 'upiId': upiId,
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
    required String name,
    required String phone,
    required String email,
    String? upiId,
    required double reliabilityScore,
    required int totalRides,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         phone: phone,
         email: email,
         upiId: upiId,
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
    String? name,
    String? phone,
    String? email,
    Object? upiId = _Undefined,
    double? reliabilityScore,
    int? totalRides,
    DateTime? createdAt,
  }) {
    return RideUser(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      upiId: upiId is String? ? upiId : this.upiId,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      totalRides: totalRides ?? this.totalRides,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

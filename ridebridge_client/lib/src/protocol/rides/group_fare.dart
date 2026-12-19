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

abstract class GroupFare
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GroupFare._({
    required this.name,
    required this.role,
    required this.pickupAddress,
    required this.dropAddress,
    required this.fareRupees,
    required this.detourKm,
    required this.delayMinutes,
    this.upiId,
  });

  factory GroupFare({
    required String name,
    required String role,
    required String pickupAddress,
    required String dropAddress,
    required double fareRupees,
    required double detourKm,
    required double delayMinutes,
    String? upiId,
  }) = _GroupFareImpl;

  factory GroupFare.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupFare(
      name: jsonSerialization['name'] as String,
      role: jsonSerialization['role'] as String,
      pickupAddress: jsonSerialization['pickupAddress'] as String,
      dropAddress: jsonSerialization['dropAddress'] as String,
      fareRupees: (jsonSerialization['fareRupees'] as num).toDouble(),
      detourKm: (jsonSerialization['detourKm'] as num).toDouble(),
      delayMinutes: (jsonSerialization['delayMinutes'] as num).toDouble(),
      upiId: jsonSerialization['upiId'] as String?,
    );
  }

  String name;

  String role;

  String pickupAddress;

  String dropAddress;

  double fareRupees;

  double detourKm;

  double delayMinutes;

  String? upiId;

  /// Returns a shallow copy of this [GroupFare]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GroupFare copyWith({
    String? name,
    String? role,
    String? pickupAddress,
    String? dropAddress,
    double? fareRupees,
    double? detourKm,
    double? delayMinutes,
    String? upiId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupFare',
      'name': name,
      'role': role,
      'pickupAddress': pickupAddress,
      'dropAddress': dropAddress,
      'fareRupees': fareRupees,
      'detourKm': detourKm,
      'delayMinutes': delayMinutes,
      if (upiId != null) 'upiId': upiId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupFare',
      'name': name,
      'role': role,
      'pickupAddress': pickupAddress,
      'dropAddress': dropAddress,
      'fareRupees': fareRupees,
      'detourKm': detourKm,
      'delayMinutes': delayMinutes,
      if (upiId != null) 'upiId': upiId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GroupFareImpl extends GroupFare {
  _GroupFareImpl({
    required String name,
    required String role,
    required String pickupAddress,
    required String dropAddress,
    required double fareRupees,
    required double detourKm,
    required double delayMinutes,
    String? upiId,
  }) : super._(
         name: name,
         role: role,
         pickupAddress: pickupAddress,
         dropAddress: dropAddress,
         fareRupees: fareRupees,
         detourKm: detourKm,
         delayMinutes: delayMinutes,
         upiId: upiId,
       );

  /// Returns a shallow copy of this [GroupFare]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GroupFare copyWith({
    String? name,
    String? role,
    String? pickupAddress,
    String? dropAddress,
    double? fareRupees,
    double? detourKm,
    double? delayMinutes,
    Object? upiId = _Undefined,
  }) {
    return GroupFare(
      name: name ?? this.name,
      role: role ?? this.role,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      dropAddress: dropAddress ?? this.dropAddress,
      fareRupees: fareRupees ?? this.fareRupees,
      detourKm: detourKm ?? this.detourKm,
      delayMinutes: delayMinutes ?? this.delayMinutes,
      upiId: upiId is String? ? upiId : this.upiId,
    );
  }
}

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

abstract class RescueOption
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RescueOption._({
    required this.kind,
    required this.title,
    required this.detail,
    required this.costRupees,
    required this.etaMinutes,
    this.rideId,
    this.partnerName,
    this.upiId,
    this.availableSeats,
  });

  factory RescueOption({
    required String kind,
    required String title,
    required String detail,
    required double costRupees,
    required double etaMinutes,
    int? rideId,
    String? partnerName,
    String? upiId,
    int? availableSeats,
  }) = _RescueOptionImpl;

  factory RescueOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return RescueOption(
      kind: jsonSerialization['kind'] as String,
      title: jsonSerialization['title'] as String,
      detail: jsonSerialization['detail'] as String,
      costRupees: (jsonSerialization['costRupees'] as num).toDouble(),
      etaMinutes: (jsonSerialization['etaMinutes'] as num).toDouble(),
      rideId: jsonSerialization['rideId'] as int?,
      partnerName: jsonSerialization['partnerName'] as String?,
      upiId: jsonSerialization['upiId'] as String?,
      availableSeats: jsonSerialization['availableSeats'] as int?,
    );
  }

  String kind;

  String title;

  String detail;

  double costRupees;

  double etaMinutes;

  int? rideId;

  String? partnerName;

  String? upiId;

  int? availableSeats;

  /// Returns a shallow copy of this [RescueOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RescueOption copyWith({
    String? kind,
    String? title,
    String? detail,
    double? costRupees,
    double? etaMinutes,
    int? rideId,
    String? partnerName,
    String? upiId,
    int? availableSeats,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RescueOption',
      'kind': kind,
      'title': title,
      'detail': detail,
      'costRupees': costRupees,
      'etaMinutes': etaMinutes,
      if (rideId != null) 'rideId': rideId,
      if (partnerName != null) 'partnerName': partnerName,
      if (upiId != null) 'upiId': upiId,
      if (availableSeats != null) 'availableSeats': availableSeats,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RescueOption',
      'kind': kind,
      'title': title,
      'detail': detail,
      'costRupees': costRupees,
      'etaMinutes': etaMinutes,
      if (rideId != null) 'rideId': rideId,
      if (partnerName != null) 'partnerName': partnerName,
      if (upiId != null) 'upiId': upiId,
      if (availableSeats != null) 'availableSeats': availableSeats,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RescueOptionImpl extends RescueOption {
  _RescueOptionImpl({
    required String kind,
    required String title,
    required String detail,
    required double costRupees,
    required double etaMinutes,
    int? rideId,
    String? partnerName,
    String? upiId,
    int? availableSeats,
  }) : super._(
         kind: kind,
         title: title,
         detail: detail,
         costRupees: costRupees,
         etaMinutes: etaMinutes,
         rideId: rideId,
         partnerName: partnerName,
         upiId: upiId,
         availableSeats: availableSeats,
       );

  /// Returns a shallow copy of this [RescueOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RescueOption copyWith({
    String? kind,
    String? title,
    String? detail,
    double? costRupees,
    double? etaMinutes,
    Object? rideId = _Undefined,
    Object? partnerName = _Undefined,
    Object? upiId = _Undefined,
    Object? availableSeats = _Undefined,
  }) {
    return RescueOption(
      kind: kind ?? this.kind,
      title: title ?? this.title,
      detail: detail ?? this.detail,
      costRupees: costRupees ?? this.costRupees,
      etaMinutes: etaMinutes ?? this.etaMinutes,
      rideId: rideId is int? ? rideId : this.rideId,
      partnerName: partnerName is String? ? partnerName : this.partnerName,
      upiId: upiId is String? ? upiId : this.upiId,
      availableSeats: availableSeats is int?
          ? availableSeats
          : this.availableSeats,
    );
  }
}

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
import 'package:ridebridge_client/src/protocol/protocol.dart' as _i0raq17k;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../rides/group_fare.dart' as _ic4570zh;

abstract class GroupPlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GroupPlan._({
    required this.rideId,
    required this.driverName,
    this.driverUpiId,
    required this.sequence,
    required this.totalKm,
    required this.extraKm,
    required this.fuelCost,
    required this.tollAmount,
    required this.totalCost,
    required this.driverFare,
    required this.costCapHolds,
    required this.passengers,
  });

  factory GroupPlan({
    required int rideId,
    required String driverName,
    String? driverUpiId,
    required List<String> sequence,
    required double totalKm,
    required double extraKm,
    required double fuelCost,
    required double tollAmount,
    required double totalCost,
    required double driverFare,
    required bool costCapHolds,
    required List<_ic4570zh.GroupFare> passengers,
  }) = _GroupPlanImpl;

  factory GroupPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupPlan(
      rideId: jsonSerialization['rideId'] as int,
      driverName: jsonSerialization['driverName'] as String,
      driverUpiId: jsonSerialization['driverUpiId'] as String?,
      sequence: _i0raq17k.Protocol().deserialize<List<String>>(
        jsonSerialization['sequence'],
      ),
      totalKm: (jsonSerialization['totalKm'] as num).toDouble(),
      extraKm: (jsonSerialization['extraKm'] as num).toDouble(),
      fuelCost: (jsonSerialization['fuelCost'] as num).toDouble(),
      tollAmount: (jsonSerialization['tollAmount'] as num).toDouble(),
      totalCost: (jsonSerialization['totalCost'] as num).toDouble(),
      driverFare: (jsonSerialization['driverFare'] as num).toDouble(),
      costCapHolds: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['costCapHolds'],
      ),
      passengers: _i0raq17k.Protocol().deserialize<List<_ic4570zh.GroupFare>>(
        jsonSerialization['passengers'],
      ),
    );
  }

  int rideId;

  String driverName;

  String? driverUpiId;

  List<String> sequence;

  double totalKm;

  double extraKm;

  double fuelCost;

  double tollAmount;

  double totalCost;

  double driverFare;

  bool costCapHolds;

  List<_ic4570zh.GroupFare> passengers;

  /// Returns a shallow copy of this [GroupPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GroupPlan copyWith({
    int? rideId,
    String? driverName,
    String? driverUpiId,
    List<String>? sequence,
    double? totalKm,
    double? extraKm,
    double? fuelCost,
    double? tollAmount,
    double? totalCost,
    double? driverFare,
    bool? costCapHolds,
    List<_ic4570zh.GroupFare>? passengers,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupPlan',
      'rideId': rideId,
      'driverName': driverName,
      if (driverUpiId != null) 'driverUpiId': driverUpiId,
      'sequence': sequence.toJson(),
      'totalKm': totalKm,
      'extraKm': extraKm,
      'fuelCost': fuelCost,
      'tollAmount': tollAmount,
      'totalCost': totalCost,
      'driverFare': driverFare,
      'costCapHolds': costCapHolds,
      'passengers': passengers.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupPlan',
      'rideId': rideId,
      'driverName': driverName,
      if (driverUpiId != null) 'driverUpiId': driverUpiId,
      'sequence': sequence.toJson(),
      'totalKm': totalKm,
      'extraKm': extraKm,
      'fuelCost': fuelCost,
      'tollAmount': tollAmount,
      'totalCost': totalCost,
      'driverFare': driverFare,
      'costCapHolds': costCapHolds,
      'passengers': passengers.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GroupPlanImpl extends GroupPlan {
  _GroupPlanImpl({
    required int rideId,
    required String driverName,
    String? driverUpiId,
    required List<String> sequence,
    required double totalKm,
    required double extraKm,
    required double fuelCost,
    required double tollAmount,
    required double totalCost,
    required double driverFare,
    required bool costCapHolds,
    required List<_ic4570zh.GroupFare> passengers,
  }) : super._(
         rideId: rideId,
         driverName: driverName,
         driverUpiId: driverUpiId,
         sequence: sequence,
         totalKm: totalKm,
         extraKm: extraKm,
         fuelCost: fuelCost,
         tollAmount: tollAmount,
         totalCost: totalCost,
         driverFare: driverFare,
         costCapHolds: costCapHolds,
         passengers: passengers,
       );

  /// Returns a shallow copy of this [GroupPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GroupPlan copyWith({
    int? rideId,
    String? driverName,
    Object? driverUpiId = _Undefined,
    List<String>? sequence,
    double? totalKm,
    double? extraKm,
    double? fuelCost,
    double? tollAmount,
    double? totalCost,
    double? driverFare,
    bool? costCapHolds,
    List<_ic4570zh.GroupFare>? passengers,
  }) {
    return GroupPlan(
      rideId: rideId ?? this.rideId,
      driverName: driverName ?? this.driverName,
      driverUpiId: driverUpiId is String? ? driverUpiId : this.driverUpiId,
      sequence: sequence ?? this.sequence.map((e0) => e0).toList(),
      totalKm: totalKm ?? this.totalKm,
      extraKm: extraKm ?? this.extraKm,
      fuelCost: fuelCost ?? this.fuelCost,
      tollAmount: tollAmount ?? this.tollAmount,
      totalCost: totalCost ?? this.totalCost,
      driverFare: driverFare ?? this.driverFare,
      costCapHolds: costCapHolds ?? this.costCapHolds,
      passengers:
          passengers ?? this.passengers.map((e0) => e0.copyWith()).toList(),
    );
  }
}

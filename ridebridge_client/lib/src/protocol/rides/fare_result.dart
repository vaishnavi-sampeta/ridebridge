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

abstract class FareResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FareResult._({
    required this.fuelCost,
    required this.tollAmount,
    required this.detourCost,
    required this.totalCost,
    required this.perPersonShare,
    required this.shareA,
    required this.shareB,
    required this.sharedKm,
    required this.soloKmA,
    required this.soloKmB,
    required this.splitType,
  });

  factory FareResult({
    required double fuelCost,
    required double tollAmount,
    required double detourCost,
    required double totalCost,
    required double perPersonShare,
    required double shareA,
    required double shareB,
    required double sharedKm,
    required double soloKmA,
    required double soloKmB,
    required String splitType,
  }) = _FareResultImpl;

  factory FareResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return FareResult(
      fuelCost: (jsonSerialization['fuelCost'] as num).toDouble(),
      tollAmount: (jsonSerialization['tollAmount'] as num).toDouble(),
      detourCost: (jsonSerialization['detourCost'] as num).toDouble(),
      totalCost: (jsonSerialization['totalCost'] as num).toDouble(),
      perPersonShare: (jsonSerialization['perPersonShare'] as num).toDouble(),
      shareA: (jsonSerialization['shareA'] as num).toDouble(),
      shareB: (jsonSerialization['shareB'] as num).toDouble(),
      sharedKm: (jsonSerialization['sharedKm'] as num).toDouble(),
      soloKmA: (jsonSerialization['soloKmA'] as num).toDouble(),
      soloKmB: (jsonSerialization['soloKmB'] as num).toDouble(),
      splitType: jsonSerialization['splitType'] as String,
    );
  }

  double fuelCost;

  double tollAmount;

  double detourCost;

  double totalCost;

  double perPersonShare;

  double shareA;

  double shareB;

  double sharedKm;

  double soloKmA;

  double soloKmB;

  String splitType;

  /// Returns a shallow copy of this [FareResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FareResult copyWith({
    double? fuelCost,
    double? tollAmount,
    double? detourCost,
    double? totalCost,
    double? perPersonShare,
    double? shareA,
    double? shareB,
    double? sharedKm,
    double? soloKmA,
    double? soloKmB,
    String? splitType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FareResult',
      'fuelCost': fuelCost,
      'tollAmount': tollAmount,
      'detourCost': detourCost,
      'totalCost': totalCost,
      'perPersonShare': perPersonShare,
      'shareA': shareA,
      'shareB': shareB,
      'sharedKm': sharedKm,
      'soloKmA': soloKmA,
      'soloKmB': soloKmB,
      'splitType': splitType,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FareResult',
      'fuelCost': fuelCost,
      'tollAmount': tollAmount,
      'detourCost': detourCost,
      'totalCost': totalCost,
      'perPersonShare': perPersonShare,
      'shareA': shareA,
      'shareB': shareB,
      'sharedKm': sharedKm,
      'soloKmA': soloKmA,
      'soloKmB': soloKmB,
      'splitType': splitType,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FareResultImpl extends FareResult {
  _FareResultImpl({
    required double fuelCost,
    required double tollAmount,
    required double detourCost,
    required double totalCost,
    required double perPersonShare,
    required double shareA,
    required double shareB,
    required double sharedKm,
    required double soloKmA,
    required double soloKmB,
    required String splitType,
  }) : super._(
         fuelCost: fuelCost,
         tollAmount: tollAmount,
         detourCost: detourCost,
         totalCost: totalCost,
         perPersonShare: perPersonShare,
         shareA: shareA,
         shareB: shareB,
         sharedKm: sharedKm,
         soloKmA: soloKmA,
         soloKmB: soloKmB,
         splitType: splitType,
       );

  /// Returns a shallow copy of this [FareResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FareResult copyWith({
    double? fuelCost,
    double? tollAmount,
    double? detourCost,
    double? totalCost,
    double? perPersonShare,
    double? shareA,
    double? shareB,
    double? sharedKm,
    double? soloKmA,
    double? soloKmB,
    String? splitType,
  }) {
    return FareResult(
      fuelCost: fuelCost ?? this.fuelCost,
      tollAmount: tollAmount ?? this.tollAmount,
      detourCost: detourCost ?? this.detourCost,
      totalCost: totalCost ?? this.totalCost,
      perPersonShare: perPersonShare ?? this.perPersonShare,
      shareA: shareA ?? this.shareA,
      shareB: shareB ?? this.shareB,
      sharedKm: sharedKm ?? this.sharedKm,
      soloKmA: soloKmA ?? this.soloKmA,
      soloKmB: soloKmB ?? this.soloKmB,
      splitType: splitType ?? this.splitType,
    );
  }
}

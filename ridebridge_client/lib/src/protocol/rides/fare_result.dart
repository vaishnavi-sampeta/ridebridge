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
  });

  factory FareResult({
    required double fuelCost,
    required double tollAmount,
    required double detourCost,
    required double totalCost,
    required double perPersonShare,
  }) = _FareResultImpl;

  factory FareResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return FareResult(
      fuelCost: (jsonSerialization['fuelCost'] as num).toDouble(),
      tollAmount: (jsonSerialization['tollAmount'] as num).toDouble(),
      detourCost: (jsonSerialization['detourCost'] as num).toDouble(),
      totalCost: (jsonSerialization['totalCost'] as num).toDouble(),
      perPersonShare: (jsonSerialization['perPersonShare'] as num).toDouble(),
    );
  }

  double fuelCost;

  double tollAmount;

  double detourCost;

  double totalCost;

  double perPersonShare;

  /// Returns a shallow copy of this [FareResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FareResult copyWith({
    double? fuelCost,
    double? tollAmount,
    double? detourCost,
    double? totalCost,
    double? perPersonShare,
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
  }) : super._(
         fuelCost: fuelCost,
         tollAmount: tollAmount,
         detourCost: detourCost,
         totalCost: totalCost,
         perPersonShare: perPersonShare,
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
  }) {
    return FareResult(
      fuelCost: fuelCost ?? this.fuelCost,
      tollAmount: tollAmount ?? this.tollAmount,
      detourCost: detourCost ?? this.detourCost,
      totalCost: totalCost ?? this.totalCost,
      perPersonShare: perPersonShare ?? this.perPersonShare,
    );
  }
}

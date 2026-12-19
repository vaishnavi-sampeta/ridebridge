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
import '../rides/rescue_option.dart' as _iywv6w0v;

abstract class RescueResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RescueResult._({
    required this.rideId,
    required this.rideLabel,
    required this.options,
    required this.recommendedKind,
    required this.recommendedTitle,
    required this.recommendedDetail,
    required this.recommendedCost,
    required this.recommendedEta,
  });

  factory RescueResult({
    required int rideId,
    required String rideLabel,
    required List<_iywv6w0v.RescueOption> options,
    required String recommendedKind,
    required String recommendedTitle,
    required String recommendedDetail,
    required double recommendedCost,
    required double recommendedEta,
  }) = _RescueResultImpl;

  factory RescueResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return RescueResult(
      rideId: jsonSerialization['rideId'] as int,
      rideLabel: jsonSerialization['rideLabel'] as String,
      options: _i0raq17k.Protocol().deserialize<List<_iywv6w0v.RescueOption>>(
        jsonSerialization['options'],
      ),
      recommendedKind: jsonSerialization['recommendedKind'] as String,
      recommendedTitle: jsonSerialization['recommendedTitle'] as String,
      recommendedDetail: jsonSerialization['recommendedDetail'] as String,
      recommendedCost: (jsonSerialization['recommendedCost'] as num).toDouble(),
      recommendedEta: (jsonSerialization['recommendedEta'] as num).toDouble(),
    );
  }

  int rideId;

  String rideLabel;

  List<_iywv6w0v.RescueOption> options;

  String recommendedKind;

  String recommendedTitle;

  String recommendedDetail;

  double recommendedCost;

  double recommendedEta;

  /// Returns a shallow copy of this [RescueResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RescueResult copyWith({
    int? rideId,
    String? rideLabel,
    List<_iywv6w0v.RescueOption>? options,
    String? recommendedKind,
    String? recommendedTitle,
    String? recommendedDetail,
    double? recommendedCost,
    double? recommendedEta,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RescueResult',
      'rideId': rideId,
      'rideLabel': rideLabel,
      'options': options.toJson(valueToJson: (v) => v.toJson()),
      'recommendedKind': recommendedKind,
      'recommendedTitle': recommendedTitle,
      'recommendedDetail': recommendedDetail,
      'recommendedCost': recommendedCost,
      'recommendedEta': recommendedEta,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RescueResult',
      'rideId': rideId,
      'rideLabel': rideLabel,
      'options': options.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'recommendedKind': recommendedKind,
      'recommendedTitle': recommendedTitle,
      'recommendedDetail': recommendedDetail,
      'recommendedCost': recommendedCost,
      'recommendedEta': recommendedEta,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RescueResultImpl extends RescueResult {
  _RescueResultImpl({
    required int rideId,
    required String rideLabel,
    required List<_iywv6w0v.RescueOption> options,
    required String recommendedKind,
    required String recommendedTitle,
    required String recommendedDetail,
    required double recommendedCost,
    required double recommendedEta,
  }) : super._(
         rideId: rideId,
         rideLabel: rideLabel,
         options: options,
         recommendedKind: recommendedKind,
         recommendedTitle: recommendedTitle,
         recommendedDetail: recommendedDetail,
         recommendedCost: recommendedCost,
         recommendedEta: recommendedEta,
       );

  /// Returns a shallow copy of this [RescueResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RescueResult copyWith({
    int? rideId,
    String? rideLabel,
    List<_iywv6w0v.RescueOption>? options,
    String? recommendedKind,
    String? recommendedTitle,
    String? recommendedDetail,
    double? recommendedCost,
    double? recommendedEta,
  }) {
    return RescueResult(
      rideId: rideId ?? this.rideId,
      rideLabel: rideLabel ?? this.rideLabel,
      options: options ?? this.options.map((e0) => e0.copyWith()).toList(),
      recommendedKind: recommendedKind ?? this.recommendedKind,
      recommendedTitle: recommendedTitle ?? this.recommendedTitle,
      recommendedDetail: recommendedDetail ?? this.recommendedDetail,
      recommendedCost: recommendedCost ?? this.recommendedCost,
      recommendedEta: recommendedEta ?? this.recommendedEta,
    );
  }
}

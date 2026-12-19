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

abstract class RideMatch
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideMatch._({
    this.id,
    required this.rideAId,
    required this.rideBId,
    required this.overlapPercent,
    required this.matchScore,
    required this.status,
    this.fareTotal,
    this.fareShareA,
    this.fareShareB,
    this.tollAmount,
    this.detourKm,
    required this.createdAt,
  });

  factory RideMatch({
    int? id,
    required int rideAId,
    required int rideBId,
    required double overlapPercent,
    required double matchScore,
    required String status,
    double? fareTotal,
    double? fareShareA,
    double? fareShareB,
    double? tollAmount,
    double? detourKm,
    required DateTime createdAt,
  }) = _RideMatchImpl;

  factory RideMatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideMatch(
      id: jsonSerialization['id'] as int?,
      rideAId: jsonSerialization['rideAId'] as int,
      rideBId: jsonSerialization['rideBId'] as int,
      overlapPercent: (jsonSerialization['overlapPercent'] as num).toDouble(),
      matchScore: (jsonSerialization['matchScore'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      fareTotal: (jsonSerialization['fareTotal'] as num?)?.toDouble(),
      fareShareA: (jsonSerialization['fareShareA'] as num?)?.toDouble(),
      fareShareB: (jsonSerialization['fareShareB'] as num?)?.toDouble(),
      tollAmount: (jsonSerialization['tollAmount'] as num?)?.toDouble(),
      detourKm: (jsonSerialization['detourKm'] as num?)?.toDouble(),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideAId;

  int rideBId;

  double overlapPercent;

  double matchScore;

  String status;

  double? fareTotal;

  double? fareShareA;

  double? fareShareB;

  double? tollAmount;

  double? detourKm;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideMatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideMatch copyWith({
    int? id,
    int? rideAId,
    int? rideBId,
    double? overlapPercent,
    double? matchScore,
    String? status,
    double? fareTotal,
    double? fareShareA,
    double? fareShareB,
    double? tollAmount,
    double? detourKm,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideMatch',
      if (id != null) 'id': id,
      'rideAId': rideAId,
      'rideBId': rideBId,
      'overlapPercent': overlapPercent,
      'matchScore': matchScore,
      'status': status,
      if (fareTotal != null) 'fareTotal': fareTotal,
      if (fareShareA != null) 'fareShareA': fareShareA,
      if (fareShareB != null) 'fareShareB': fareShareB,
      if (tollAmount != null) 'tollAmount': tollAmount,
      if (detourKm != null) 'detourKm': detourKm,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideMatch',
      if (id != null) 'id': id,
      'rideAId': rideAId,
      'rideBId': rideBId,
      'overlapPercent': overlapPercent,
      'matchScore': matchScore,
      'status': status,
      if (fareTotal != null) 'fareTotal': fareTotal,
      if (fareShareA != null) 'fareShareA': fareShareA,
      if (fareShareB != null) 'fareShareB': fareShareB,
      if (tollAmount != null) 'tollAmount': tollAmount,
      if (detourKm != null) 'detourKm': detourKm,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideMatchImpl extends RideMatch {
  _RideMatchImpl({
    int? id,
    required int rideAId,
    required int rideBId,
    required double overlapPercent,
    required double matchScore,
    required String status,
    double? fareTotal,
    double? fareShareA,
    double? fareShareB,
    double? tollAmount,
    double? detourKm,
    required DateTime createdAt,
  }) : super._(
         id: id,
         rideAId: rideAId,
         rideBId: rideBId,
         overlapPercent: overlapPercent,
         matchScore: matchScore,
         status: status,
         fareTotal: fareTotal,
         fareShareA: fareShareA,
         fareShareB: fareShareB,
         tollAmount: tollAmount,
         detourKm: detourKm,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideMatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideMatch copyWith({
    Object? id = _Undefined,
    int? rideAId,
    int? rideBId,
    double? overlapPercent,
    double? matchScore,
    String? status,
    Object? fareTotal = _Undefined,
    Object? fareShareA = _Undefined,
    Object? fareShareB = _Undefined,
    Object? tollAmount = _Undefined,
    Object? detourKm = _Undefined,
    DateTime? createdAt,
  }) {
    return RideMatch(
      id: id is int? ? id : this.id,
      rideAId: rideAId ?? this.rideAId,
      rideBId: rideBId ?? this.rideBId,
      overlapPercent: overlapPercent ?? this.overlapPercent,
      matchScore: matchScore ?? this.matchScore,
      status: status ?? this.status,
      fareTotal: fareTotal is double? ? fareTotal : this.fareTotal,
      fareShareA: fareShareA is double? ? fareShareA : this.fareShareA,
      fareShareB: fareShareB is double? ? fareShareB : this.fareShareB,
      tollAmount: tollAmount is double? ? tollAmount : this.tollAmount,
      detourKm: detourKm is double? ? detourKm : this.detourKm,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

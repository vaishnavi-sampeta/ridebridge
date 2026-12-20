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

abstract class RideRating
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideRating._({
    this.id,
    required this.driverUserId,
    required this.passengerUserId,
    required this.stars,
    this.comment,
    required this.createdAt,
  });

  factory RideRating({
    int? id,
    required int driverUserId,
    required int passengerUserId,
    required int stars,
    String? comment,
    required DateTime createdAt,
  }) = _RideRatingImpl;

  factory RideRating.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRating(
      id: jsonSerialization['id'] as int?,
      driverUserId: jsonSerialization['driverUserId'] as int,
      passengerUserId: jsonSerialization['passengerUserId'] as int,
      stars: jsonSerialization['stars'] as int,
      comment: jsonSerialization['comment'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int driverUserId;

  int passengerUserId;

  int stars;

  String? comment;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideRating]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideRating copyWith({
    int? id,
    int? driverUserId,
    int? passengerUserId,
    int? stars,
    String? comment,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRating',
      if (id != null) 'id': id,
      'driverUserId': driverUserId,
      'passengerUserId': passengerUserId,
      'stars': stars,
      if (comment != null) 'comment': comment,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRating',
      if (id != null) 'id': id,
      'driverUserId': driverUserId,
      'passengerUserId': passengerUserId,
      'stars': stars,
      if (comment != null) 'comment': comment,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideRatingImpl extends RideRating {
  _RideRatingImpl({
    int? id,
    required int driverUserId,
    required int passengerUserId,
    required int stars,
    String? comment,
    required DateTime createdAt,
  }) : super._(
         id: id,
         driverUserId: driverUserId,
         passengerUserId: passengerUserId,
         stars: stars,
         comment: comment,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideRating]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideRating copyWith({
    Object? id = _Undefined,
    int? driverUserId,
    int? passengerUserId,
    int? stars,
    Object? comment = _Undefined,
    DateTime? createdAt,
  }) {
    return RideRating(
      id: id is int? ? id : this.id,
      driverUserId: driverUserId ?? this.driverUserId,
      passengerUserId: passengerUserId ?? this.passengerUserId,
      stars: stars ?? this.stars,
      comment: comment is String? ? comment : this.comment,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

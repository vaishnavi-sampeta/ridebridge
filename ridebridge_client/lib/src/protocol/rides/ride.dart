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

abstract class Ride
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Ride._({
    this.id,
    required this.userId,
    required this.pickupLat,
    required this.pickupLng,
    required this.pickupAddress,
    required this.dropLat,
    required this.dropLng,
    required this.dropAddress,
    required this.rideType,
    required this.role,
    this.availableSeats,
    required this.departureTime,
    required this.flexMinutes,
    required this.isRecurring,
    this.recurringDays,
    required this.status,
    required this.createdAt,
  });

  factory Ride({
    int? id,
    required int userId,
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    required double dropLat,
    required double dropLng,
    required String dropAddress,
    required String rideType,
    required String role,
    int? availableSeats,
    required DateTime departureTime,
    required int flexMinutes,
    required bool isRecurring,
    String? recurringDays,
    required String status,
    required DateTime createdAt,
  }) = _RideImpl;

  factory Ride.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ride(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      pickupLat: (jsonSerialization['pickupLat'] as num).toDouble(),
      pickupLng: (jsonSerialization['pickupLng'] as num).toDouble(),
      pickupAddress: jsonSerialization['pickupAddress'] as String,
      dropLat: (jsonSerialization['dropLat'] as num).toDouble(),
      dropLng: (jsonSerialization['dropLng'] as num).toDouble(),
      dropAddress: jsonSerialization['dropAddress'] as String,
      rideType: jsonSerialization['rideType'] as String,
      role: jsonSerialization['role'] as String,
      availableSeats: jsonSerialization['availableSeats'] as int?,
      departureTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      flexMinutes: jsonSerialization['flexMinutes'] as int,
      isRecurring: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isRecurring'],
      ),
      recurringDays: jsonSerialization['recurringDays'] as String?,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  double pickupLat;

  double pickupLng;

  String pickupAddress;

  double dropLat;

  double dropLng;

  String dropAddress;

  String rideType;

  String role;

  int? availableSeats;

  DateTime departureTime;

  int flexMinutes;

  bool isRecurring;

  String? recurringDays;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Ride copyWith({
    int? id,
    int? userId,
    double? pickupLat,
    double? pickupLng,
    String? pickupAddress,
    double? dropLat,
    double? dropLng,
    String? dropAddress,
    String? rideType,
    String? role,
    int? availableSeats,
    DateTime? departureTime,
    int? flexMinutes,
    bool? isRecurring,
    String? recurringDays,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'userId': userId,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'pickupAddress': pickupAddress,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'dropAddress': dropAddress,
      'rideType': rideType,
      'role': role,
      if (availableSeats != null) 'availableSeats': availableSeats,
      'departureTime': departureTime.toJson(),
      'flexMinutes': flexMinutes,
      'isRecurring': isRecurring,
      if (recurringDays != null) 'recurringDays': recurringDays,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ride',
      if (id != null) 'id': id,
      'userId': userId,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'pickupAddress': pickupAddress,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'dropAddress': dropAddress,
      'rideType': rideType,
      'role': role,
      if (availableSeats != null) 'availableSeats': availableSeats,
      'departureTime': departureTime.toJson(),
      'flexMinutes': flexMinutes,
      'isRecurring': isRecurring,
      if (recurringDays != null) 'recurringDays': recurringDays,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideImpl extends Ride {
  _RideImpl({
    int? id,
    required int userId,
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    required double dropLat,
    required double dropLng,
    required String dropAddress,
    required String rideType,
    required String role,
    int? availableSeats,
    required DateTime departureTime,
    required int flexMinutes,
    required bool isRecurring,
    String? recurringDays,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         pickupLat: pickupLat,
         pickupLng: pickupLng,
         pickupAddress: pickupAddress,
         dropLat: dropLat,
         dropLng: dropLng,
         dropAddress: dropAddress,
         rideType: rideType,
         role: role,
         availableSeats: availableSeats,
         departureTime: departureTime,
         flexMinutes: flexMinutes,
         isRecurring: isRecurring,
         recurringDays: recurringDays,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Ride]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Ride copyWith({
    Object? id = _Undefined,
    int? userId,
    double? pickupLat,
    double? pickupLng,
    String? pickupAddress,
    double? dropLat,
    double? dropLng,
    String? dropAddress,
    String? rideType,
    String? role,
    Object? availableSeats = _Undefined,
    DateTime? departureTime,
    int? flexMinutes,
    bool? isRecurring,
    Object? recurringDays = _Undefined,
    String? status,
    DateTime? createdAt,
  }) {
    return Ride(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      dropLat: dropLat ?? this.dropLat,
      dropLng: dropLng ?? this.dropLng,
      dropAddress: dropAddress ?? this.dropAddress,
      rideType: rideType ?? this.rideType,
      role: role ?? this.role,
      availableSeats: availableSeats is int?
          ? availableSeats
          : this.availableSeats,
      departureTime: departureTime ?? this.departureTime,
      flexMinutes: flexMinutes ?? this.flexMinutes,
      isRecurring: isRecurring ?? this.isRecurring,
      recurringDays: recurringDays is String?
          ? recurringDays
          : this.recurringDays,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

import 'dart:math';

import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Handles the passenger-request → driver-accept flow and fare computation.
class MatchEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // ── Passenger side ────────────────────────────────────────────────────────

  /// Passenger requests to join a driver's ride.
  ///
  /// Creates a RideMatch row with status='pending'. If the passenger already
  /// has a pending request on this driver ride it returns that existing row
  /// instead of creating a duplicate.
  Future<RideMatch> requestRide(Session session, int driverRideId) async {
    final authUserId = session.authenticated?.userIdentifier;
    if (authUserId == null) throw ArgumentError('Not signed in.');

    final users = await RideUser.db.find(
      session,
      where: (u) => u.authUserId.equals(authUserId),
      limit: 1,
    );
    if (users.isEmpty) throw ArgumentError('No profile found.');
    final passengerId = users.first.id!;

    final driverRide = await Ride.db.findById(session, driverRideId);
    if (driverRide == null) throw ArgumentError('Driver ride not found.');

    // Find or create a stub passenger ride so the match table has a rideBId.
    final passengerRides = await Ride.db.find(
      session,
      where: (r) => r.userId.equals(passengerId) & r.status.equals('searching'),
      limit: 1,
    );

    final int passengerRideId;
    if (passengerRides.isNotEmpty) {
      passengerRideId = passengerRides.first.id!;
    } else {
      final stub = Ride(
        userId: passengerId,
        pickupLat: driverRide.pickupLat,
        pickupLng: driverRide.pickupLng,
        pickupAddress: driverRide.pickupAddress,
        dropLat: driverRide.dropLat,
        dropLng: driverRide.dropLng,
        dropAddress: driverRide.dropAddress,
        rideType: driverRide.rideType,
        role: 'passenger',
        availableSeats: null,
        departureTime: driverRide.departureTime,
        flexMinutes: driverRide.flexMinutes,
        isRecurring: driverRide.isRecurring,
        recurringDays: driverRide.recurringDays,
        status: 'searching',
        createdAt: DateTime.now(),
      );
      final inserted = await Ride.db.insertRow(session, stub);
      passengerRideId = inserted.id!;
    }

    // Avoid duplicate pending requests.
    final existing = await RideMatch.db.find(
      session,
      where: (m) =>
          m.rideAId.equals(driverRideId) &
          m.rideBId.equals(passengerRideId) &
          m.status.equals('pending'),
      limit: 1,
    );
    if (existing.isNotEmpty) return existing.first;

    final match = RideMatch(
      rideAId: driverRideId,
      rideBId: passengerRideId,
      overlapPercent: 0,
      matchScore: 0,
      status: 'pending',
      createdAt: DateTime.now(),
    );
    return await RideMatch.db.insertRow(session, match);
  }

  /// Passenger polls this to find out if their request was accepted/rejected.
  ///
  /// Returns the latest RideMatch between the passenger's rides and the given
  /// driver ride, or null if none exists.
  Future<RideMatch?> getMyPendingRequest(
    Session session,
    int driverRideId,
  ) async {
    final authUserId = session.authenticated?.userIdentifier;
    if (authUserId == null) return null;

    final users = await RideUser.db.find(
      session,
      where: (u) => u.authUserId.equals(authUserId),
      limit: 1,
    );
    if (users.isEmpty) return null;
    final passengerId = users.first.id!;

    final passengerRides = await Ride.db.find(
      session,
      where: (r) => r.userId.equals(passengerId),
    );
    final passengerRideIds = passengerRides.map((r) => r.id!).toSet();
    if (passengerRideIds.isEmpty) return null;

    final matches = await RideMatch.db.find(
      session,
      where: (m) =>
          m.rideAId.equals(driverRideId) & m.rideBId.inSet(passengerRideIds),
      orderBy: (m) => m.createdAt,
    );
    return matches.isEmpty ? null : matches.last;
  }

  // ── Driver side ───────────────────────────────────────────────────────────

  /// Driver polls this to get all pending passenger requests on their rides.
  Future<List<RideMatch>> getPendingRequests(Session session) async {
    final authUserId = session.authenticated?.userIdentifier;
    if (authUserId == null) return [];

    final users = await RideUser.db.find(
      session,
      where: (u) => u.authUserId.equals(authUserId),
      limit: 1,
    );
    if (users.isEmpty) return [];
    final driverId = users.first.id!;

    final driverRides = await Ride.db.find(
      session,
      where: (r) =>
          r.userId.equals(driverId) &
          r.role.equals('driver') &
          r.status.equals('searching'),
    );
    if (driverRides.isEmpty) return [];

    final driverRideIds = driverRides.map((r) => r.id!).toSet();

    return await RideMatch.db.find(
      session,
      where: (m) => m.rideAId.inSet(driverRideIds) & m.status.equals('pending'),
      orderBy: (m) => m.createdAt,
    );
  }

  /// Driver accepts a passenger request.
  ///
  /// Sets status to 'accepted', marks both rides 'matched', computes fare.
  Future<RideMatch> acceptRequest(Session session, int matchId) async {
    final match = await RideMatch.db.findById(session, matchId);
    if (match == null) throw ArgumentError('Match not found.');

    final driverRide = await Ride.db.findById(session, match.rideAId);
    final passengerRide = await Ride.db.findById(session, match.rideBId);

    // Fare: (distance km ÷ 15 kmpl) × ₹103 split in half.
    double fareTotal = 0;
    if (driverRide != null) {
      final distKm = _haversineKm(
        driverRide.pickupLat,
        driverRide.pickupLng,
        driverRide.dropLat,
        driverRide.dropLng,
      );
      fareTotal = (distKm / 15.0) * 103.0;
    }
    final fareShare = fareTotal / 2.0;

    final updated = match.copyWith(
      status: 'accepted',
      fareTotal: fareTotal,
      fareShareA: fareShare,
      fareShareB: fareShare,
    );
    await RideMatch.db.updateRow(session, updated);

    if (driverRide != null) {
      await Ride.db.updateRow(
        session,
        driverRide.copyWith(status: 'matched'),
      );
    }
    if (passengerRide != null) {
      await Ride.db.updateRow(
        session,
        passengerRide.copyWith(status: 'matched'),
      );
    }

    return updated;
  }

  /// Driver rejects a passenger request.
  Future<bool> rejectRequest(Session session, int matchId) async {
    final match = await RideMatch.db.findById(session, matchId);
    if (match == null) return false;
    await RideMatch.db.updateRow(session, match.copyWith(status: 'rejected'));
    return true;
  }

  // ── Legacy methods ────────────────────────────────────────────────────────

  Future<RideMatch> acceptMatch(
    Session session, {
    required int rideAId,
    required int rideBId,
    required double overlapPercent,
    required double matchScore,
  }) async {
    final match = RideMatch(
      rideAId: rideAId,
      rideBId: rideBId,
      overlapPercent: overlapPercent,
      matchScore: matchScore,
      status: 'accepted',
      createdAt: DateTime.now(),
    );
    await RideMatch.db.insertRow(session, match);
    final rideA = await Ride.db.findById(session, rideAId);
    final rideB = await Ride.db.findById(session, rideBId);
    if (rideA != null) {
      await Ride.db.updateRow(session, rideA.copyWith(status: 'matched'));
    }
    if (rideB != null) {
      await Ride.db.updateRow(session, rideB.copyWith(status: 'matched'));
    }
    return match;
  }

  Future<bool> rejectMatch(Session session, int rideId) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) return false;
    await Ride.db.updateRow(session, ride.copyWith(status: 'searching'));
    return true;
  }

  Future<RideMatch?> getActiveMatch(Session session, int rideId) async {
    final matches = await RideMatch.db.find(
      session,
      where: (m) =>
          (m.rideAId.equals(rideId) | m.rideBId.equals(rideId)) &
          m.status.equals('accepted'),
      limit: 1,
    );
    return matches.isEmpty ? null : matches.first;
  }

  Future<bool> completeRide(Session session, int rideId) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) return false;
    await Ride.db.updateRow(session, ride.copyWith(status: 'completed'));
    return true;
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  double _haversineKm(double lat1, double lng1, double lat2, double lng2) {
    const r = 6371.0;
    final dLat = _rad(lat2 - lat1);
    final dLng = _rad(lng2 - lng1);
    final a =
        pow(sin(dLat / 2), 2) +
        cos(_rad(lat1)) * cos(_rad(lat2)) * pow(sin(dLng / 2), 2);
    return r * 2 * asin(sqrt(a));
  }

  double _rad(double deg) => deg * pi / 180.0;
}

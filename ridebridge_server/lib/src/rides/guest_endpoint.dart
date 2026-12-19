import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// No-authentication endpoints used by the hackathon demo flow.
///
/// These endpoints identify users by their phone number rather than a
/// Serverpod auth session, so the app works without an email/password sign-in.
/// A real production app would add phone OTP verification here.
class GuestEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  /// Register or retrieve a user by phone number.
  ///
  /// If a RideUser with this phone already exists it is returned as-is
  /// (idempotent). Otherwise a new row is created. The returned id is what
  /// the app stores in SharedPreferences as the persistent user identity.
  Future<RideUser> registerUser(
    Session session,
    String name,
    String phone,
  ) async {
    final trimName = name.trim();
    final trimPhone = phone.trim();

    if (trimName.isEmpty) throw ArgumentError('Name must not be empty.');
    if (trimPhone.length < 10) {
      throw ArgumentError('Enter a valid 10-digit phone number.');
    }

    // Return existing user if the phone is already registered.
    final existing = await RideUser.db.find(
      session,
      where: (u) => u.phone.equals(trimPhone),
      limit: 1,
    );
    if (existing.isNotEmpty) {
      final user = existing.first;
      // Update name if it changed.
      if (user.name != trimName) {
        final updated = user.copyWith(name: trimName);
        await RideUser.db.updateRow(session, updated);
        return updated;
      }
      return user;
    }

    final user = RideUser(
      authUserId: null,
      name: trimName,
      phone: trimPhone,
      email: null,
      upiId: null,
      role: null,
      reliabilityScore: 5.0,
      totalRides: 0,
      createdAt: DateTime.now(),
    );
    return await RideUser.db.insertRow(session, user);
  }

  /// Post a driver ride without requiring a Serverpod auth session.
  ///
  /// Uses [userId] (the int primary key from [registerUser]) to identify
  /// the driver.
  Future<Ride> postRideAsUser(
    Session session, {
    required int userId,
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    required double dropLat,
    required double dropLng,
    required String dropAddress,
    required String rideType,
    required int availableSeats,
    required DateTime departureTime,
    required int flexMinutes,
    required bool isRecurring,
    String? recurringDays,
  }) async {
    final ride = Ride(
      userId: userId,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      pickupAddress: pickupAddress,
      dropLat: dropLat,
      dropLng: dropLng,
      dropAddress: dropAddress,
      rideType: rideType,
      role: 'driver',
      availableSeats: availableSeats,
      departureTime: departureTime,
      flexMinutes: flexMinutes,
      isRecurring: isRecurring,
      recurringDays: recurringDays,
      status: 'searching',
      createdAt: DateTime.now(),
    );
    return await Ride.db.insertRow(session, ride);
  }

  /// All active driver posts (searching, flex window still open).
  Future<List<Ride>> getDriverPosts(Session session) async {
    await _expireOldRides(session);
    return await Ride.db.find(
      session,
      where: (r) => r.role.equals('driver') & r.status.equals('searching'),
      orderBy: (r) => r.departureTime,
    );
  }

  /// Latest active ride for a user (searching or matched).
  Future<Ride?> getMyRideStatus(Session session, int userId) async {
    final rides = await Ride.db.find(
      session,
      where: (r) =>
          r.userId.equals(userId) &
          (r.status.equals('searching') | r.status.equals('matched')),
      orderBy: (r) => r.createdAt,
    );
    return rides.isEmpty ? null : rides.last;
  }

  /// Passenger requests to join a driver's ride (no-auth version).
  Future<RideMatch> requestRide(
    Session session, {
    required int passengerUserId,
    required int driverRideId,
  }) async {
    final driverRide = await Ride.db.findById(session, driverRideId);
    if (driverRide == null) throw ArgumentError('Driver ride not found.');

    // Find or create a passenger ride stub.
    final passengerRides = await Ride.db.find(
      session,
      where: (r) =>
          r.userId.equals(passengerUserId) & r.status.equals('searching'),
      orderBy: (r) => r.createdAt,
      limit: 1,
    );

    final int passengerRideId;
    if (passengerRides.isNotEmpty) {
      passengerRideId = passengerRides.first.id!;
    } else {
      final stub = Ride(
        userId: passengerUserId,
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

    // Avoid duplicates.
    final existing = await RideMatch.db.find(
      session,
      where: (m) =>
          m.rideAId.equals(driverRideId) & m.rideBId.equals(passengerRideId),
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

  /// All pending passenger requests on a driver's rides.
  Future<List<RideMatch>> getPendingRequestsForDriver(
    Session session,
    int driverUserId,
  ) async {
    final driverRides = await Ride.db.find(
      session,
      where: (r) =>
          r.userId.equals(driverUserId) &
          r.role.equals('driver') &
          r.status.equals('searching'),
    );
    if (driverRides.isEmpty) return [];

    final ids = driverRides.map((r) => r.id!).toSet();
    return await RideMatch.db.find(
      session,
      where: (m) => m.rideAId.inSet(ids) & m.status.equals('pending'),
      orderBy: (m) => m.createdAt,
    );
  }

  /// Passenger polls — returns their latest match for a given driver ride.
  Future<RideMatch?> getRequestStatus(
    Session session, {
    required int passengerUserId,
    required int driverRideId,
  }) async {
    final passengerRides = await Ride.db.find(
      session,
      where: (r) => r.userId.equals(passengerUserId),
    );
    final pIds = passengerRides.map((r) => r.id!).toSet();
    if (pIds.isEmpty) return null;

    final matches = await RideMatch.db.find(
      session,
      where: (m) => m.rideAId.equals(driverRideId) & m.rideBId.inSet(pIds),
      orderBy: (m) => m.createdAt,
    );
    return matches.isEmpty ? null : matches.last;
  }

  /// Driver accepts a passenger request (no-auth version).
  Future<RideMatch> acceptRequest(Session session, int matchId) async {
    final match = await RideMatch.db.findById(session, matchId);
    if (match == null) throw ArgumentError('Match not found.');

    final driverRide = await Ride.db.findById(session, match.rideAId);
    final passengerRide = await Ride.db.findById(session, match.rideBId);

    double fareTotal = 0;
    if (driverRide != null) {
      fareTotal = _fare(
        driverRide.pickupLat,
        driverRide.pickupLng,
        driverRide.dropLat,
        driverRide.dropLng,
      );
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

  /// Get a passenger's RideUser profile by their id.
  Future<RideUser?> getUserById(Session session, int userId) async {
    return await RideUser.db.findById(session, userId);
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  Future<void> _expireOldRides(Session session) async {
    final now = DateTime.now();
    final stale = await Ride.db.find(
      session,
      where: (r) => r.status.equals('searching') & r.role.equals('driver'),
    );
    for (final ride in stale) {
      final windowEnd = ride.departureTime.add(
        Duration(minutes: ride.flexMinutes),
      );
      if (now.isAfter(windowEnd)) {
        await Ride.db.updateRow(session, ride.copyWith(status: 'cancelled'));
      }
    }
  }

  double _fare(double lat1, double lng1, double lat2, double lng2) {
    const r = 6371.0;
    double rad(double d) => d * 3.14159265358979 / 180;
    double sin2(double x) {
      final s = _sin(x);
      return s * s;
    }

    final a =
        sin2((rad(lat2) - rad(lat1)) / 2) +
        _cos(rad(lat1)) * _cos(rad(lat2)) * sin2((rad(lng2) - rad(lng1)) / 2);
    final dist = r * 2 * _asin(_sqrt(a));
    return (dist / 15.0) * 103.0; // fuel cost for full trip
  }

  // Dart core math via import — using dart:math would need an import at top.
  // We embed tiny Taylor approximations good enough for < 100 km.
  double _sin(double x) {
    // Reduce to [-pi, pi]
    const pi = 3.14159265358979;
    while (x > pi) {
      x -= 2 * pi;
    }
    while (x < -pi) {
      x += 2 * pi;
    }
    return x - x * x * x / 6 + x * x * x * x * x / 120;
  }

  double _cos(double x) => _sin(x + 3.14159265358979 / 2);
  double _asin(double x) {
    // Newton approximation, good for |x|<0.9
    if (x >= 1) return 3.14159265358979 / 2;
    if (x <= -1) return -3.14159265358979 / 2;
    double a = x;
    for (int i = 0; i < 10; i++) {
      a = a + (x - _sin(a)) / _cos(a);
    }
    return a;
  }

  double _sqrt(double x) {
    if (x <= 0) return 0;
    double r = x / 2;
    for (int i = 0; i < 20; i++) {
      r = (r + x / r) / 2;
    }
    return r;
  }
}

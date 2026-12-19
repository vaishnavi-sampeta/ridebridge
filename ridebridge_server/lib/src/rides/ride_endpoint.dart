import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/matching_engine.dart';

class RideEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Post a new **driver** ride.
  ///
  /// The signed-in user is always the driver. Role is fixed to 'driver' so
  /// passengers never accidentally post a driver ride, and drivers never
  /// accidentally post a passenger request.
  Future<Ride> postRide(
    Session session, {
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
    final authUserId = session.authenticated?.userIdentifier;
    if (authUserId == null) {
      throw ArgumentError('You must be signed in to post a ride.');
    }

    final users = await RideUser.db.find(
      session,
      where: (u) => u.authUserId.equals(authUserId),
      limit: 1,
    );
    if (users.isEmpty) {
      throw ArgumentError('No profile found. Please sign in again.');
    }
    final user = users.first;

    final ride = Ride(
      userId: user.id!,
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

  /// All active driver posts visible to passengers.
  ///
  /// Returns every ride with role='driver', status='searching', whose
  /// flexibility window has not yet closed (departureTime + flexMinutes is
  /// still in the future). Auto-expires stale posts as a side effect.
  Future<List<Ride>> getDriverPosts(Session session) async {
    await expireOldRides(session);

    return await Ride.db.find(
      session,
      where: (r) => r.role.equals('driver') & r.status.equals('searching'),
      orderBy: (r) => r.departureTime,
    );
  }

  /// Expire driver posts whose flexibility window has passed.
  ///
  /// A post expires when now > departureTime + flexMinutes. Expired posts are
  /// set to 'cancelled' so they no longer appear to passengers.
  Future<void> expireOldRides(Session session) async {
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
        await Ride.db.updateRow(
          session,
          ride.copyWith(status: 'cancelled'),
        );
      }
    }
  }

  /// Find top 3 matching rides for a given ride ID (used by scoring engine).
  Future<List<Ride>> findMatches(Session session, int rideId) async {
    final myRide = await Ride.db.findById(session, rideId);
    if (myRide == null) return [];

    final candidates = await Ride.db.find(
      session,
      where: (r) => r.status.equals('searching') & r.id.notEquals(rideId),
    );

    final myRequest = _toRequest(myRide);
    final matches = MatchingEngine.findMatches(
      myRequest,
      candidates.map(_toRequest).toList(),
    );

    return matches.map((m) {
      return candidates.firstWhere((r) => r.id == m.ride.id);
    }).toList();
  }

  /// Match scores for a list of candidate ride IDs relative to a base ride.
  Future<List<double>> getMatchScores(
    Session session,
    int rideId,
    List<int> candidateIds,
  ) async {
    final myRide = await Ride.db.findById(session, rideId);
    if (myRide == null) return [];

    final candidates = await Ride.db.find(
      session,
      where: (r) => r.id.inSet(candidateIds.toSet()),
    );

    final myRequest = _toRequest(myRide);
    final allMatches = MatchingEngine.findMatches(
      myRequest,
      candidates.map(_toRequest).toList(),
    );

    return candidateIds.map((id) {
      final match = allMatches.where((m) => m.ride.id == id).firstOrNull;
      return match?.matchScore ?? 0.0;
    }).toList();
  }

  /// All rides posted by the signed-in user.
  Future<List<Ride>> myRides(Session session) async {
    final authUserId = session.authenticated?.userIdentifier;
    if (authUserId == null) return [];

    final users = await RideUser.db.find(
      session,
      where: (u) => u.authUserId.equals(authUserId),
      limit: 1,
    );
    if (users.isEmpty) return [];
    final userId = users.first.id;

    return await Ride.db.find(
      session,
      where: (r) => r.userId.equals(userId),
      orderBy: (r) => r.createdAt,
    );
  }

  RideRequest _toRequest(Ride r) {
    return RideRequest(
      id: r.id!,
      pickupLat: r.pickupLat,
      pickupLng: r.pickupLng,
      dropLat: r.dropLat,
      dropLng: r.dropLng,
      rideType: r.rideType,
      role: r.role,
      departureTime: r.departureTime,
      flexMinutes: r.flexMinutes,
      isRecurring: r.isRecurring,
      recurringDays: r.recurringDays?.split(','),
    );
  }
}

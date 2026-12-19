import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/matching_engine.dart';

class RideEndpoint extends Endpoint {
  /// Post a new ride request.
  Future<Ride> postRide(
    Session session, {
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    required double dropLat,
    required double dropLng,
    required String dropAddress,
    required String rideType,
    required DateTime departureTime,
    required int flexMinutes,
    required bool isRecurring,
    String? recurringDays,
    required int userId,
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
      departureTime: departureTime,
      flexMinutes: flexMinutes,
      isRecurring: isRecurring,
      recurringDays: recurringDays,
      status: 'searching',
      createdAt: DateTime.now(),
    );

    await Ride.db.insertRow(session, ride);
    return ride;
  }

  /// Find top 3 matching rides for a given ride ID.
  Future<List<Ride>> findMatches(Session session, int rideId) async {
    final myRide = await Ride.db.findById(session, rideId);
    if (myRide == null) return [];

    final candidates = await Ride.db.find(
      session,
      where: (r) => r.status.equals('searching') & r.id.notEquals(rideId),
    );

    final myRequest = _toRequest(myRide);
    final candidateRequests = candidates.map(_toRequest).toList();
    final matches = MatchingEngine.findMatches(myRequest, candidateRequests);

    return matches.map((m) {
      return candidates.firstWhere((r) => r.id == m.ride.id);
    }).toList();
  }

  /// Get match scores for a list of candidate ride IDs relative to a base ride.
  Future<List<double>> getMatchScores(
      Session session, int rideId, List<int> candidateIds) async {
    final myRide = await Ride.db.findById(session, rideId);
    if (myRide == null) return [];

    final candidates = await Ride.db.find(
      session,
      where: (r) => r.id.inSet(candidateIds.toSet()),
    );

    final myRequest = _toRequest(myRide);
    final allMatches = MatchingEngine.findMatches(
        myRequest, candidates.map(_toRequest).toList());

    return candidateIds.map((id) {
      final match = allMatches.where((m) => m.ride.id == id).firstOrNull;
      return match?.matchScore ?? 0.0;
    }).toList();
  }

  /// Get all rides posted by a specific user.
  Future<List<Ride>> myRides(Session session, int userId) async {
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
      departureTime: r.departureTime,
      flexMinutes: r.flexMinutes,
      isRecurring: r.isRecurring,
      recurringDays: r.recurringDays?.split(','),
    );
  }
}

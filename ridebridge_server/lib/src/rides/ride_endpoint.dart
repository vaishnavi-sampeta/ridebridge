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
  }) async {
    final ride = Ride(
      userId: session.auth.authenticatedUserId ?? 0,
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
  Future<List<RideMatchResult>> findMatches(
      Session session, int rideId) async {
    // Fetch the requesting ride
    final myRide = await Ride.db.findById(session, rideId);
    if (myRide == null) return [];

    // Fetch all rides in 'searching' status (excluding own)
    final candidates = await Ride.db.find(
      session,
      where: (r) => r.status.equals('searching') & r.id.notEquals(rideId),
    );

    // Build RideRequest objects for the engine
    final myRequest = _toRequest(myRide);
    final candidateRequests = candidates.map(_toRequest).toList();

    final matches = MatchingEngine.findMatches(myRequest, candidateRequests);

    // Build result list with ride details
    final results = <RideMatchResult>[];
    for (final match in matches) {
      final rideB = candidates.firstWhere((r) => r.id == match.ride.id);
      results.add(RideMatchResult(
        ride: rideB,
        matchScore: match.matchScore,
        overlapPercent: match.overlapPercent,
      ));
    }
    return results;
  }

  /// Get all rides posted by the current user.
  Future<List<Ride>> myRides(Session session) async {
    final userId = session.auth.authenticatedUserId ?? 0;
    return await Ride.db.find(
      session,
      where: (r) => r.userId.equals(userId),
      orderBy: (r) => r.createdAt,
      orderDescending: true,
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

/// Result returned to the Flutter client.
class RideMatchResult {
  final Ride ride;
  final double matchScore;
  final double overlapPercent;

  RideMatchResult({
    required this.ride,
    required this.matchScore,
    required this.overlapPercent,
  });
}

import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Handles match accept/reject and notifications.
class MatchEndpoint extends Endpoint {
  /// Accept a ride match between two riders.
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

    // Update both rides to 'matched'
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

  /// Reject a match — keep ride in 'searching'.
  Future<bool> rejectMatch(Session session, int rideId) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) return false;
    await Ride.db.updateRow(session, ride.copyWith(status: 'searching'));
    return true;
  }

  /// Get active match for a ride.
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

  /// Complete a ride after journey ends.
  Future<bool> completeRide(Session session, int rideId) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) return false;
    await Ride.db.updateRow(session, ride.copyWith(status: 'completed'));
    return true;
  }
}

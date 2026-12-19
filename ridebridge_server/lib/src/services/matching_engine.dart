import 'dart:math';

/// Matching engine for RideBridge.
/// Scores potential ride partners on route overlap, time compatibility,
/// and recurring schedule alignment.
class MatchingEngine {
  static const double _earthRadiusKm = 6371.0;

  /// Returns candidates sorted by matchScore descending.
  static List<MatchCandidate> findMatches(
    RideRequest request,
    List<RideRequest> candidates,
  ) {
    final results = <MatchCandidate>[];

    for (final candidate in candidates) {
      if (candidate.id == request.id) continue;
      if (candidate.rideType != request.rideType) continue;

      final timeScore = _timeScore(request, candidate);
      if (timeScore == 0) continue;

      final overlapPercent = _overlapPercent(request, candidate);
      if (overlapPercent < 0.2) continue;

      final recurringScore = _recurringScore(request, candidate);

      final matchScore =
          (overlapPercent * 0.5) +
          (timeScore * 0.3) +
          (recurringScore * 0.2);

      results.add(MatchCandidate(
        ride: candidate,
        overlapPercent: overlapPercent,
        matchScore: matchScore,
      ));
    }

    results.sort((a, b) => b.matchScore.compareTo(a.matchScore));
    return results.take(3).toList();
  }

  static double _timeScore(RideRequest a, RideRequest b) {
    final aStart = a.departureTime.subtract(Duration(minutes: a.flexMinutes));
    final aEnd = a.departureTime.add(Duration(minutes: a.flexMinutes));
    final bStart = b.departureTime.subtract(Duration(minutes: b.flexMinutes));
    final bEnd = b.departureTime.add(Duration(minutes: b.flexMinutes));

    if (aEnd.isBefore(bStart) || bEnd.isBefore(aStart)) return 0.0;

    final overlapStart = aStart.isAfter(bStart) ? aStart : bStart;
    final overlapEnd = aEnd.isBefore(bEnd) ? aEnd : bEnd;
    final overlapMin = overlapEnd.difference(overlapStart).inMinutes;
    final maxWindow = max(
      aEnd.difference(aStart).inMinutes,
      bEnd.difference(bStart).inMinutes,
    );
    return maxWindow > 0 ? overlapMin / maxWindow : 1.0;
  }

  static double _overlapPercent(RideRequest a, RideRequest b) {
    final pickupDist = _haversineKm(
        a.pickupLat, a.pickupLng, b.pickupLat, b.pickupLng);
    final dropDist = _haversineKm(
        a.dropLat, a.dropLng, b.dropLat, b.dropLng);

    final aLen = _haversineKm(a.pickupLat, a.pickupLng, a.dropLat, a.dropLng);
    final bLen = _haversineKm(b.pickupLat, b.pickupLng, b.dropLat, b.dropLng);
    final avgLen = (aLen + bLen) / 2;

    if (avgLen == 0) return 0.0;
    final proximity = (pickupDist + dropDist) / 2;
    return max(0.0, 1.0 - (proximity / avgLen)).clamp(0.0, 1.0);
  }

  static double _recurringScore(RideRequest a, RideRequest b) {
    if (!a.isRecurring && !b.isRecurring) return 0.3;
    if (a.isRecurring != b.isRecurring) return 0.5;
    final aDays = Set<String>.from(a.recurringDays ?? []);
    final bDays = Set<String>.from(b.recurringDays ?? []);
    if (aDays.isEmpty || bDays.isEmpty) return 0.5;
    return aDays.intersection(bDays).length /
        max(aDays.length, bDays.length);
  }

  static double _haversineKm(
      double lat1, double lng1, double lat2, double lng2) {
    final dLat = _rad(lat2 - lat1);
    final dLng = _rad(lng2 - lng1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_rad(lat1)) * cos(_rad(lat2)) *
            sin(dLng / 2) * sin(dLng / 2);
    return _earthRadiusKm * 2 * atan2(sqrt(a), sqrt(1 - a));
  }

  static double _rad(double deg) => deg * pi / 180;
}

class RideRequest {
  final int id;
  final double pickupLat, pickupLng, dropLat, dropLng;
  final String rideType;
  final DateTime departureTime;
  final int flexMinutes;
  final bool isRecurring;
  final List<String>? recurringDays;

  const RideRequest({
    required this.id,
    required this.pickupLat,
    required this.pickupLng,
    required this.dropLat,
    required this.dropLng,
    required this.rideType,
    required this.departureTime,
    required this.flexMinutes,
    required this.isRecurring,
    this.recurringDays,
  });
}

class MatchCandidate {
  final RideRequest ride;
  final double overlapPercent;
  final double matchScore;

  const MatchCandidate({
    required this.ride,
    required this.overlapPercent,
    required this.matchScore,
  });
}

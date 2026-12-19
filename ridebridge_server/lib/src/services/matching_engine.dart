import 'dart:math';

import 'geo.dart';

/// A metro station used as a preset last-mile drop point.
class MetroStation {
  final String name;
  final double lat;
  final double lng;
  const MetroStation(this.name, this.lat, this.lng);
}

/// Matching engine for RideBridge.
/// Scores potential ride partners on route overlap, time compatibility,
/// and recurring schedule alignment.
///
/// Last-mile pooling: when both rides end at the same metro station (drop
/// coordinates within [_stationRadiusKm] of the same station), the engine
/// treats their drops as identical. Two people pooling a ride to the same
/// station then match on pickup proximity alone, which partial-route
/// overlapping alone would reject.
class MatchingEngine {
  /// Max distance from a drop point to a station for it to count as
  /// "dropping at that station".
  static const double _stationRadiusKm = 1.5;

  /// Preset metro stations (Hyderabad) usable as shared drop points.
  static const List<MetroStation> metroStations = [
    MetroStation('Miyapur', 17.4967, 78.3578),
    MetroStation('KPHB Colony', 17.4957, 78.3996),
    MetroStation('Kukatpally', 17.4849, 78.4138),
    MetroStation('JNTU', 17.4756, 78.3650),
    MetroStation('Ameerpet', 17.4374, 78.4487),
    MetroStation('Begumpet', 17.4457, 78.4665),
    MetroStation('Hitech City Metro', 17.4489, 78.3755),
    MetroStation('Secunderabad', 17.4347, 78.5013),
    MetroStation('LB Nagar', 17.3457, 78.5555),
    MetroStation('Uppal', 17.4009, 78.5583),
  ];

  /// Returns candidates sorted by matchScore descending.
  static List<MatchCandidate> findMatches(
    RideRequest request,
    List<RideRequest> candidates,
  ) {
    final results = <MatchCandidate>[];

    for (final candidate in candidates) {
      if (candidate.id == request.id) continue;
      if (candidate.rideType != request.rideType) continue;
      // Only match a passenger with a driver (not same role)
      if (candidate.role == request.role) continue;

      final timeScore = _timeScore(request, candidate);
      if (timeScore == 0) continue;

      final overlapPercent = _overlapPercent(request, candidate);
      if (overlapPercent < 0.2) continue;

      final recurringScore = _recurringScore(request, candidate);

      final matchScore =
          (overlapPercent * 0.5) + (timeScore * 0.3) + (recurringScore * 0.2);

      results.add(
        MatchCandidate(
          ride: candidate,
          overlapPercent: overlapPercent,
          matchScore: matchScore,
        ),
      );
    }

    results.sort((a, b) => b.matchScore.compareTo(a.matchScore));
    return results.take(3).toList();
  }

  /// Nearest metro station within [_stationRadiusKm], or null if the point
  /// is not at a station.
  static MetroStation? stationAt(double lat, double lng) {
    for (final station in metroStations) {
      if (haversineKm(lat, lng, station.lat, station.lng) <= _stationRadiusKm) {
        return station;
      }
    }
    return null;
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
    final pickupDist = haversineKm(
      a.pickupLat,
      a.pickupLng,
      b.pickupLat,
      b.pickupLng,
    );

    // Last-mile pooling: dropping at the same metro station means the two
    // drops are effectively one point, so drop distance counts as zero and
    // matching is driven by pickup proximity.
    final dropDist = _sameStationDrop(a, b)
        ? 0.0
        : haversineKm(a.dropLat, a.dropLng, b.dropLat, b.dropLng);

    final aLen = haversineKm(a.pickupLat, a.pickupLng, a.dropLat, a.dropLng);
    final bLen = haversineKm(b.pickupLat, b.pickupLng, b.dropLat, b.dropLng);
    final avgLen = (aLen + bLen) / 2;

    if (avgLen == 0) return 0.0;
    final proximity = (pickupDist + dropDist) / 2;
    return max(0.0, 1.0 - (proximity / avgLen)).clamp(0.0, 1.0);
  }

  /// True when both rides end at the same preset metro station.
  static bool _sameStationDrop(RideRequest a, RideRequest b) {
    final stationA = stationAt(a.dropLat, a.dropLng);
    if (stationA == null) return false;
    final stationB = stationAt(b.dropLat, b.dropLng);
    return stationB != null && stationA.name == stationB.name;
  }

  static double _recurringScore(RideRequest a, RideRequest b) {
    if (!a.isRecurring && !b.isRecurring) return 0.3;
    if (a.isRecurring != b.isRecurring) return 0.5;
    final aDays = Set<String>.from(a.recurringDays ?? []);
    final bDays = Set<String>.from(b.recurringDays ?? []);
    if (aDays.isEmpty || bDays.isEmpty) return 0.5;
    return aDays.intersection(bDays).length / max(aDays.length, bDays.length);
  }
}

class RideRequest {
  final int id;
  final double pickupLat, pickupLng, dropLat, dropLng;
  final String rideType;
  final String role; // 'driver' | 'passenger'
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
    required this.role,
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

import 'dart:math';

import 'geo.dart';

/// One rider in a group ride.
class GroupRider {
  final String name;
  final String role; // 'driver' | 'passenger'
  final double pickupLat, pickupLng, dropLat, dropLng;
  final String pickupAddress, dropAddress;
  final String? upiId;

  const GroupRider({
    required this.name,
    required this.role,
    required this.pickupLat,
    required this.pickupLng,
    required this.dropLat,
    required this.dropLng,
    required this.pickupAddress,
    required this.dropAddress,
    this.upiId,
  });
}

/// Segment-based fair-fare plan for a driver plus up to three passengers.
class GroupPlanData {
  final List<String> sequence; // ordered addresses as driven
  final double totalKm;
  final double extraKm; // km beyond the driver's solo route
  final double fuelCost;
  final double tollAmount;
  final double totalCost;
  final double driverFare;
  final List<GroupFareData> riders; // driver first, then passengers
  final bool costCapHolds;

  const GroupPlanData({
    required this.sequence,
    required this.totalKm,
    required this.extraKm,
    required this.fuelCost,
    required this.tollAmount,
    required this.totalCost,
    required this.driverFare,
    required this.riders,
    required this.costCapHolds,
  });
}

/// Per-rider share produced by the segment fare engine.
class GroupFareData {
  final GroupRider rider;
  final double fareRupees;
  final double detourKm;
  final double delayMinutes;

  const GroupFareData({
    required this.rider,
    required this.fareRupees,
    this.detourKm = 0,
    this.delayMinutes = 0,
  });
}

/// A leg between two consecutive stops.
class _Leg {
  final double km;
  final Set<String> occupants; // riders on board while driving this leg
  final String detourFor; // passenger name when the leg collects them

  _Leg({required this.km, required this.occupants, required this.detourFor});
}

/// Smart group route optimizer plus the fair-fare engine.
///
/// Matching collects a driver and 3-4 commuters heading the same way. The
/// optimizer picks the pickup and drop sequence that adds the least extra
/// distance (greedy nearest-next over pickups, then drops), then the fare
/// engine charges every route segment to the people actually on board:
///
/// - Fuel: each leg costs leg km × cost/km, split equally among the riders
///   in the vehicle during that leg (driver always included).
/// - Detour: the leg driven to reach a passenger's pickup is that
///   passenger's detour and is charged to that passenger alone.
/// - Toll: the toll section is the busiest shared leg; only riders on board
///   there share it, equally. The driver covers any toll remainder.
///
/// The total charged is therefore exactly fuel + toll: no equal splitting of
/// the whole trip, no invented fees, no platform cut.
class GroupRouteOptimizer {
  static const double _avgSpeedKmh = 25.0; // city average for delay estimates

  static GroupPlanData optimize({
    required GroupRider driver,
    required List<GroupRider> passengers,
    required double fuelPrice,
    required double mileage,
    required double tollAmount,
  }) {
    final costPerKm = fuelPrice / mileage;

    final driverSoloKm = haversineKm(
      driver.pickupLat,
      driver.pickupLng,
      driver.dropLat,
      driver.dropLng,
    );

    // ── Sequence: greedy nearest pickup, then greedy nearest drop ──
    final pickupOrder = _nearestFirst(
      fromLat: driver.pickupLat,
      fromLng: driver.pickupLng,
      candidates: [...passengers],
      positionOf: (r) => (r.pickupLat, r.pickupLng),
    );

    final lastPickup = pickupOrder.isEmpty ? null : pickupOrder.last;
    final dropStartLat = lastPickup?.pickupLat ?? driver.pickupLat;
    final dropStartLng = lastPickup?.pickupLng ?? driver.pickupLng;
    final dropOrder = _nearestFirst(
      fromLat: dropStartLat,
      fromLng: dropStartLng,
      candidates: [...passengers],
      positionOf: (r) => (r.dropLat, r.dropLng),
    );

    // ── Waypoints, legs and occupancy ──
    final sequence = <String>[driver.pickupAddress];
    final legs = <_Leg>[];
    final detourKmByRider = <String, double>{};

    var prevLat = driver.pickupLat;
    var prevLng = driver.pickupLng;
    final onBoard = <String>{driver.name};

    // Driving order: all pickups first (collect everyone), then drops,
    // driver's own drop last.
    final stops = <(GroupRider, bool /*isPickup*/)>[
      for (final p in pickupOrder) (p, true),
      for (final d in dropOrder) (d, false),
      (driver, false),
    ];

    for (final stop in stops) {
      final (rider, isPickup) = stop;
      final stopLat = isPickup ? rider.pickupLat : rider.dropLat;
      final stopLng = isPickup ? rider.pickupLng : rider.dropLng;

      final km = haversineKm(prevLat, prevLng, stopLat, stopLng);
      prevLat = stopLat;
      prevLng = stopLng;

      sequence.add(isPickup ? rider.pickupAddress : rider.dropAddress);
      legs.add(
        _Leg(
          km: km,
          occupants: Set<String>.of(onBoard),
          detourFor: isPickup ? rider.name : '',
        ),
      );

      if (isPickup) {
        detourKmByRider[rider.name] = (detourKmByRider[rider.name] ?? 0) + km;
        onBoard.add(rider.name);
      } else {
        onBoard.remove(rider.name);
      }
    }

    // ── Segment fare engine ──
    final fareByRider = <String, double>{
      driver.name: 0.0,
      for (final p in passengers) p.name: 0.0,
    };

    var fuelCost = 0.0;
    for (final leg in legs) {
      fuelCost += leg.km * costPerKm;

      if (leg.detourFor.isNotEmpty) {
        // Detour leg: the joining passenger pays it in full.
        fareByRider[leg.detourFor] =
            (fareByRider[leg.detourFor] ?? 0) + leg.km * costPerKm;
        continue;
      }

      final occupants = leg.occupants;
      if (occupants.isEmpty) continue;
      final share = (leg.km * costPerKm) / occupants.length;
      for (final name in occupants) {
        fareByRider[name] = (fareByRider[name] ?? 0) + share;
      }
    }

    // Toll: charged where the vehicle carries the most riders, split among
    // exactly those riders. Anyone collected after or dropped before that
    // toll section pays no toll.
    var tollLeg = legs.isNotEmpty ? legs.first : null;
    for (final leg in legs) {
      if (tollLeg == null ||
          leg.occupants.length > tollLeg.occupants.length ||
          (leg.occupants.length == tollLeg.occupants.length &&
              leg.km > tollLeg.km)) {
        tollLeg = leg;
      }
    }
    var tollAllocated = 0.0;
    if (tollLeg != null && tollLeg.occupants.isNotEmpty) {
      final tollShare = tollAmount / tollLeg.occupants.length;
      for (final name in tollLeg.occupants) {
        fareByRider[name] = (fareByRider[name] ?? 0) + tollShare;
        tollAllocated += tollShare;
      }
    }
    // Remainder (empty toll leg edge case) stays with the driver so the
    // charged total equals fuel + toll exactly.
    fareByRider[driver.name] =
        (fareByRider[driver.name] ?? 0) + (tollAmount - tollAllocated);

    // ── Totals ──
    final totalKm = legs.fold<double>(0, (sum, leg) => sum + leg.km);
    final extraKm = max(0.0, totalKm - driverSoloKm);
    final driverFare = fareByRider[driver.name] ?? 0.0;
    final totalCost = fareByRider.values.fold<double>(0, (a, b) => a + b);

    final riderOutcomes = <GroupFareData>[
      GroupFareData(rider: driver, fareRupees: driverFare),
      for (final p in passengers)
        GroupFareData(
          rider: p,
          fareRupees: fareByRider[p.name] ?? 0,
          detourKm: detourKmByRider[p.name] ?? 0,
          delayMinutes: (detourKmByRider[p.name] ?? 0) / _avgSpeedKmh * 60,
        ),
    ];

    return GroupPlanData(
      sequence: sequence,
      totalKm: totalKm,
      extraKm: extraKm,
      fuelCost: fuelCost,
      tollAmount: tollAmount,
      totalCost: totalCost,
      driverFare: driverFare,
      riders: riderOutcomes,
      costCapHolds:
          legs.isNotEmpty && (fuelCost + tollAmount - totalCost).abs() < 0.01,
    );
  }

  /// Greedy nearest-next ordering over [candidates] starting from the given
  /// position.
  static List<GroupRider> _nearestFirst({
    required double fromLat,
    required double fromLng,
    required List<GroupRider> candidates,
    required (double, double) Function(GroupRider) positionOf,
  }) {
    final ordered = <GroupRider>[];
    var curLat = fromLat;
    var curLng = fromLng;
    final remaining = [...candidates];

    while (remaining.isNotEmpty) {
      GroupRider? best;
      var bestDist = double.infinity;
      for (final c in remaining) {
        final (lat, lng) = positionOf(c);
        final d = haversineKm(curLat, curLng, lat, lng);
        if (d < bestDist) {
          bestDist = d;
          best = c;
        }
      }
      if (best == null) break;
      ordered.add(best);
      remaining.remove(best);
      final (lat, lng) = positionOf(best);
      curLat = lat;
      curLng = lng;
    }
    return ordered;
  }
}

import 'geo.dart';
import 'matching_engine.dart';

/// One rescue alternative with a comparable cost and ETA.
class RescueOptionData {
  final String kind; // 'carpool' | 'driver' | 'bus' | 'metro' | 'wait'
  final String title;
  final String detail;
  final double costRupees;
  final double etaMinutes; // minutes from now until arrival
  final int? rideId;
  final String? partnerName;
  final String? upiId;
  final int? availableSeats;

  const RescueOptionData({
    required this.kind,
    required this.title,
    required this.detail,
    required this.costRupees,
    required this.etaMinutes,
    this.rideId,
    this.partnerName,
    this.upiId,
    this.availableSeats,
  });
}

class RescueOutcome {
  final List<RescueOptionData> options;
  final RescueOptionData recommended;

  const RescueOutcome({required this.options, required this.recommended});
}

/// Ride Rescue: when a confirmed ride falls through, build every alternative
/// RideBridge can offer — a similar carpool, a nearby available driver, a
/// metro or bus connection, or waiting — priced in rupees and minutes so the
/// passenger is never stranded.
class RescueEngine {
  static const double _fuelPrice = 103.0;
  static const double _mileage = 15.0;
  static const double _avgSpeedKmh = 25.0;

  /// Public-transport constants (demo data; replace with live feeds later).
  static const double _busFare = 15.0;
  static const double _busWaitMinutes = 15.0;
  static const double _busSpeedKmh = 18.0;
  static const double _metroFare = 30.0;
  static const double _metroWaitMinutes = 8.0;
  static const double _metroSpeedKmh = 32.0;
  static const double _lastMileKm = 1.5;

  static RescueOutcome buildOptions({
    required RideRequest stranded,
    required List<RideRequest> searching,
    DateTime? now,
  }) {
    final currentTime = now ?? DateTime.now();
    final costPerKm = _fuelPrice / _mileage;
    final routeKm = haversineKm(
      stranded.pickupLat,
      stranded.pickupLng,
      stranded.dropLat,
      stranded.dropLng,
    );

    final options = <RescueOptionData>[];

    // ── Live carpool candidates: same direction, opposite role ──
    final carpools = MatchingEngine.findMatches(
      stranded,
      searching.where((r) => r.role != stranded.role).toList(),
    );

    for (final match in carpools) {
      final c = match.ride;
      final pickupDist = haversineKm(
        stranded.pickupLat,
        stranded.pickupLng,
        c.pickupLat,
        c.pickupLng,
      );
      final dropDist = haversineKm(
        stranded.dropLat,
        stranded.dropLng,
        c.dropLat,
        c.dropLng,
      );
      // Passenger rides the shared part of the candidate driver's route.
      final driverRouteKm = haversineKm(
        c.pickupLat,
        c.pickupLng,
        c.dropLat,
        c.dropLng,
      );
      final sharedKm = driverRouteKm < routeKm ? driverRouteKm : routeKm;
      final detourKm = pickupDist;
      final cost =
          (sharedKm / 2 + detourKm) * costPerKm; // half fuel + detour fuel

      final departInMin = c.departureTime
          .difference(currentTime)
          .inMinutes
          .clamp(0, 240)
          .toDouble();
      final eta =
          departInMin +
          (routeKm / _avgSpeedKmh) * 60 +
          pickupDist / _avgSpeedKmh * 60;

      options.add(
        RescueOptionData(
          kind: 'carpool',
          title: 'Carpool with a matched rider',
          detail:
              'Pickup ${pickupDist < 1.5 ? 'at your doorstep' : '${pickupDist.toStringAsFixed(1)} km away'} · '
              '${(match.matchScore * 100).toInt()}% match · drop ${(dropDist).toStringAsFixed(1)} km from your destination',
          costRupees: cost,
          etaMinutes: eta,
          rideId: c.id,
          availableSeats: null,
        ),
      );
    }

    // ── Nearby available driver: nearest searching driver regardless of
    // route overlap, as long as they leave soon. ──
    final nearbyDrivers = searching.where((r) => r.role == 'driver').toList()
      ..sort(
        (a, b) =>
            haversineKm(
              stranded.pickupLat,
              stranded.pickupLng,
              a.pickupLat,
              a.pickupLng,
            ).compareTo(
              haversineKm(
                stranded.pickupLat,
                stranded.pickupLng,
                b.pickupLat,
                b.pickupLng,
              ),
            ),
      );

    for (final c in nearbyDrivers.take(2)) {
      final pickupDist = haversineKm(
        stranded.pickupLat,
        stranded.pickupLng,
        c.pickupLat,
        c.pickupLng,
      );
      if (pickupDist > 8) continue; // too far to be a rescue
      final departInMin = c.departureTime
          .difference(currentTime)
          .inMinutes
          .clamp(0, 240)
          .toDouble();
      options.add(
        RescueOptionData(
          kind: 'driver',
          title: 'Nearby available driver',
          detail:
              '${pickupDist.toStringAsFixed(1)} km from your pickup · departs in ${departInMin.toStringAsFixed(0)} min',
          costRupees: (pickupDist + routeKm) * costPerKm,
          etaMinutes: departInMin + (routeKm + pickupDist) / _avgSpeedKmh * 60,
          rideId: c.id,
        ),
      );
    }

    // ── Metro connection, when both ends are near stations ──
    final pickupStation = MatchingEngine.stationAt(
      stranded.pickupLat,
      stranded.pickupLng,
    );
    final dropStation = MatchingEngine.stationAt(
      stranded.dropLat,
      stranded.dropLng,
    );
    if (pickupStation != null &&
        dropStation != null &&
        pickupStation.name != dropStation.name) {
      options.add(
        RescueOptionData(
          kind: 'metro',
          title: 'Metro ${pickupStation.name} → ${dropStation.name}',
          detail:
              'Short walk to the station · transfer once · last mile ~${_lastMileKm.toStringAsFixed(1)} km',
          costRupees: _metroFare + _lastMileKm * costPerKm,
          etaMinutes:
              _metroWaitMinutes +
              (routeKm / _metroSpeedKmh) * 60 +
              _lastMileKm / _avgSpeedKmh * 60,
        ),
      );
    }

    // ── Bus connection: always available as the budget fallback ──
    options.add(
      RescueOptionData(
        kind: 'bus',
        title: 'Bus connection',
        detail: 'Runs every ~10 min along this corridor',
        costRupees: _busFare,
        etaMinutes: _busWaitMinutes + (routeKm / _busSpeedKmh) * 60,
      ),
    );

    // ── Wait: repost the ride, nothing is charged ──
    options.add(
      RescueOptionData(
        kind: 'wait',
        title: 'Repost and wait',
        detail: 'Your ride goes back into matching · no charge',
        costRupees: 0,
        etaMinutes: 999, // unknown arrival, never recommended
      ),
    );

    return RescueOutcome(
      options: options,
      recommended: _recommend(options),
    );
  }

  /// Compares cost and arrival time and returns the best alternative.
  /// Cost weighs 60%, arrival time 40%, both normalized to the option set.
  static RescueOptionData _recommend(List<RescueOptionData> options) {
    final real = options.where((o) => o.kind != 'wait').toList();
    if (real.isEmpty) return options.firstWhere((o) => o.kind == 'wait');

    final maxCost = real
        .map((o) => o.costRupees)
        .reduce((a, b) => a > b ? a : b);
    final maxEta = real
        .map((o) => o.etaMinutes)
        .reduce((a, b) => a > b ? a : b);

    RescueOptionData best = real.first;
    var bestScore = double.infinity;
    for (final o in real) {
      final costNorm = maxCost > 0 ? o.costRupees / maxCost : 0.0;
      final etaNorm = maxEta > 0 ? o.etaMinutes / maxEta : 0.0;
      final score = 0.6 * costNorm + 0.4 * etaNorm;
      if (score < bestScore) {
        bestScore = score;
        best = o;
      }
    }
    return best;
  }
}

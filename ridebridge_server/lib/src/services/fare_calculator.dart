import 'dart:math';

/// Full fare calculator for RideBridge.
///
/// Rules:
/// - Shared fuel → split proportionally by distance
/// - Solo segment → that person pays alone
/// - Detour to pick up B → Person B pays (B caused it)
/// - B waiting time (B was late) → Person B pays
/// - A waiting time (A arrived early) → Person A pays
/// - Toll on shared segment → split equally
/// - Toll on solo → that person pays
/// - Traffic surge → split proportionally
class ProportionalFareCalculator {
  static const double _waitingCostPerMin = 2.0; // ₹2 per minute

  /// Surge multiplier based on departure time.
  /// Peak hours: 8–10 AM and 5–8 PM → 1.3×
  static double getSurgeMultiplier(DateTime departureTime) {
    final hour = departureTime.hour;
    final minute = departureTime.minute;
    final timeInMinutes = hour * 60 + minute;

    // Morning peak: 8:00 AM – 10:00 AM
    if (timeInMinutes >= 480 && timeInMinutes <= 600) return 1.3;
    // Evening peak: 5:00 PM – 8:00 PM
    if (timeInMinutes >= 1020 && timeInMinutes <= 1200) return 1.3;
    // Late night: 11 PM – 5 AM → slight premium
    if (timeInMinutes >= 1380 || timeInMinutes <= 300) return 1.1;
    return 1.0;
  }

  static String getSurgeLabel(double multiplier) {
    if (multiplier >= 1.3) return 'Peak hour (1.3×)';
    if (multiplier >= 1.1) return 'Late night (1.1×)';
    return 'Normal';
  }

  static FareSplitResult calculate({
    required double totalDistKmA,       // Person A total route
    required double totalDistKmB,       // Person B total route
    required double sharedKm,           // Distance both travel together
    required double detourKmForB,       // Extra km A drives to pick up B (B pays)
    required double waitingMinutesB,    // Minutes B was late (B pays)
    required double waitingMinutesA,    // Minutes A waited early (A pays)
    required double fuelPrice,          // ₹ per litre
    required double mileage,            // km per litre
    required double tollAmount,         // Total toll
    required DateTime departureTime,    // For surge calculation
  }) {
    final surge = getSurgeMultiplier(departureTime);
    final costPerKm = (fuelPrice / mileage) * surge;

    // Clamp shared km
    final actualShared = min(sharedKm, min(totalDistKmA, totalDistKmB));
    final soloKmA = max(0.0, totalDistKmA - actualShared);
    final soloKmB = max(0.0, totalDistKmB - actualShared);

    // ── Fuel costs ──────────────────────────────────────
    final sharedFuel = actualShared * costPerKm;
    final soloFuelA = soloKmA * costPerKm;
    final soloFuelB = soloKmB * costPerKm;
    final detourCost = detourKmForB * costPerKm; // B pays this

    // ── Waiting costs ────────────────────────────────────
    final waitingCostB = waitingMinutesB * _waitingCostPerMin; // B pays
    final waitingCostA = waitingMinutesA * _waitingCostPerMin; // A pays

    // ── Toll split ───────────────────────────────────────
    final sharedTollRatio =
        totalDistKmA > 0 ? actualShared / totalDistKmA : 0.5;
    final sharedToll = tollAmount * sharedTollRatio;
    final soloTollA = tollAmount * (1 - sharedTollRatio);
    // Person B has no solo toll in this model (dropped off mid-route)

    // ── Final shares ─────────────────────────────────────
    // Person A pays:
    //   - half of shared fuel
    //   - their own solo fuel
    //   - half of shared toll
    //   - their own solo toll
    //   - their own waiting cost (arrived early)
    final shareA = (sharedFuel / 2) + soloFuelA + (sharedToll / 2) +
        soloTollA + waitingCostA;

    // Person B pays:
    //   - half of shared fuel
    //   - their own solo fuel (if any)
    //   - half of shared toll
    //   - detour cost (they caused it)
    //   - their own waiting cost (they were late)
    final shareB = (sharedFuel / 2) + soloFuelB + (sharedToll / 2) +
        detourCost + waitingCostB;

    return FareSplitResult(
      shareA: shareA,
      shareB: shareB,
      totalCost: shareA + shareB,
      sharedKm: actualShared,
      soloKmA: soloKmA,
      soloKmB: soloKmB,
      sharedFuel: sharedFuel,
      soloFuelA: soloFuelA,
      soloFuelB: soloFuelB,
      detourCost: detourCost,
      waitingCostA: waitingCostA,
      waitingCostB: waitingCostB,
      sharedToll: sharedToll,
      soloTollA: soloTollA,
      surgeMultiplier: surge,
      surgeLabel: getSurgeLabel(surge),
      isProportional: soloKmA > 0 || soloKmB > 0 ||
          detourKmForB > 0 || waitingMinutesB > 0,
    );
  }
}

class FareSplitResult {
  final double shareA;
  final double shareB;
  final double totalCost;
  final double sharedKm;
  final double soloKmA;
  final double soloKmB;
  final double sharedFuel;
  final double soloFuelA;
  final double soloFuelB;
  final double detourCost;
  final double waitingCostA;
  final double waitingCostB;
  final double sharedToll;
  final double soloTollA;
  final double surgeMultiplier;
  final String surgeLabel;
  final bool isProportional;

  const FareSplitResult({
    required this.shareA,
    required this.shareB,
    required this.totalCost,
    required this.sharedKm,
    required this.soloKmA,
    required this.soloKmB,
    required this.sharedFuel,
    required this.soloFuelA,
    required this.soloFuelB,
    required this.detourCost,
    required this.waitingCostA,
    required this.waitingCostB,
    required this.sharedToll,
    required this.soloTollA,
    required this.surgeMultiplier,
    required this.surgeLabel,
    required this.isProportional,
  });
}

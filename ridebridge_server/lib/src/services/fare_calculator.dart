import 'dart:math';

/// Cost-capped fare calculator for RideBridge.
///
/// Hard guarantee, enforced by this class: the money owed between the two
/// riders is exactly the real running cost of the shared trip:
///
///     total = fuel + toll   (nothing else, ever)
///
/// - Fuel is charged per km actually driven: shared segment split half and
///   half, each person's solo segment paid by that person, and the detour km
///   the driver covers to collect the passenger is real fuel, so it is part
///   of the fuel total and is paid by the passenger who caused it.
/// - The toll is split: the portion covering the shared segment is halved,
///   the remainder belongs to the person who drives it alone.
/// - No surge markup and no waiting-time money charges. RideBridge takes no
///   cut and adds no invented fees, so the total can never exceed cost.
class ProportionalFareCalculator {
  /// Fuel + toll must equal the total to the cent. Verified in [calculate].
  static const double _epsilon = 0.01;

  static FareSplitResult calculate({
    required double totalDistKmA, // Driver's full route in km
    required double totalDistKmB, // Passenger's full route in km
    required double sharedKm, // Distance travelled together
    required double detourKmForB, // Extra km driven to collect B (B pays)
    required double fuelPrice, // ₹ per litre
    required double mileage, // km per litre
    required double tollAmount, // Total toll in ₹
  }) {
    final costPerKm = fuelPrice / mileage;

    // Segment split, clamped so nobody owes negative km.
    final actualShared = max(
      0.0,
      min(sharedKm, min(totalDistKmA, totalDistKmB)),
    );
    final soloKmA = max(0.0, totalDistKmA - actualShared);
    final soloKmB = max(0.0, totalDistKmB - actualShared);

    // ── Fuel costs ──────────────────────────────────────
    final sharedFuel = actualShared * costPerKm;
    final soloFuelA = soloKmA * costPerKm;
    final soloFuelB = soloKmB * costPerKm;
    final detourCost = detourKmForB * costPerKm; // B pays, still just fuel

    final fuelCostTotal = sharedFuel + soloFuelA + soloFuelB + detourCost;

    // ── Toll split ──────────────────────────────────────
    final sharedTollRatio = totalDistKmA > 0
        ? actualShared / totalDistKmA
        : 0.5;
    final sharedToll = tollAmount * sharedTollRatio;
    final soloTollA = tollAmount * (1 - sharedTollRatio);

    // ── Final shares ─────────────────────────────────────
    // Person A (the driver side of the shared route) pays:
    //   - half of the shared fuel
    //   - their own solo fuel (if any, when A is the passenger side)
    //   - half of the shared toll
    //   - their solo toll
    final shareA = (sharedFuel / 2) + soloFuelA + (sharedToll / 2) + soloTollA;

    // Person B (the passenger who joined) pays:
    //   - half of the shared fuel
    //   - their own solo fuel (if any)
    //   - half of the shared toll
    //   - the detour fuel they caused
    final shareB = (sharedFuel / 2) + soloFuelB + (sharedToll / 2) + detourCost;

    final totalCost = shareA + shareB;

    // Cost-cap verification: fuel + toll must equal the total exactly.
    // If this ever fails the calculator is broken and must not be trusted.
    assert(
      (fuelCostTotal + tollAmount - totalCost).abs() < _epsilon,
      'Cost cap violated: fuel + toll != total',
    );

    return FareSplitResult(
      shareA: shareA,
      shareB: shareB,
      totalCost: totalCost,
      fuelCostTotal: fuelCostTotal,
      tollTotal: tollAmount,
      sharedKm: actualShared,
      soloKmA: soloKmA,
      soloKmB: soloKmB,
      sharedFuel: sharedFuel,
      soloFuelA: soloFuelA,
      soloFuelB: soloFuelB,
      detourCost: detourCost,
      sharedToll: sharedToll,
      soloTollA: soloTollA,
      costCapHolds: (fuelCostTotal + tollAmount - totalCost).abs() < _epsilon,
      isProportional: soloKmA > 0 || soloKmB > 0 || detourKmForB > 0,
    );
  }
}

class FareSplitResult {
  final double shareA;
  final double shareB;
  final double totalCost;

  /// All fuel actually burned: shared + solo + detour km at cost per km.
  final double fuelCostTotal;

  /// The full toll passed in.
  final double tollTotal;

  final double sharedKm;
  final double soloKmA;
  final double soloKmB;
  final double sharedFuel;
  final double soloFuelA;
  final double soloFuelB;
  final double detourCost;
  final double sharedToll;
  final double soloTollA;

  /// True when fuel + toll equals the total within a cent.
  final bool costCapHolds;
  final bool isProportional;

  const FareSplitResult({
    required this.shareA,
    required this.shareB,
    required this.totalCost,
    required this.fuelCostTotal,
    required this.tollTotal,
    required this.sharedKm,
    required this.soloKmA,
    required this.soloKmB,
    required this.sharedFuel,
    required this.soloFuelA,
    required this.soloFuelB,
    required this.detourCost,
    required this.sharedToll,
    required this.soloTollA,
    required this.costCapHolds,
    required this.isProportional,
  });
}

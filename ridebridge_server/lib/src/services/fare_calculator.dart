import 'dart:math';

/// Proportional fare calculator for partial route overlap.
///
/// Example:
///   Person A: Kukatpally → Miyapur (8 km)
///   Person B: Kukatpally → Nizampet (4 km)
///   Shared:   Kukatpally → Nizampet (4 km)
///
///   Shared cost = (4/15) × 103 = ₹27.5 → each pays ₹13.75
///   Solo A cost = (4/15) × 103 = ₹27.5 → Person A pays alone
///   Person A total = ₹13.75 + ₹27.5 = ₹41.25
///   Person B total = ₹13.75
class ProportionalFareCalculator {
  /// Calculate fare with proportional split based on route overlap.
  ///
  /// [totalDistKmA] - full route distance of Person A
  /// [totalDistKmB] - full route distance of Person B
  /// [sharedKm]     - distance both ride together (from matching engine overlap)
  /// [fuelPrice]    - fuel price per litre in INR
  /// [mileage]      - vehicle mileage in km/litre
  /// [tollAmount]   - toll charges (split equally if shared segment has toll)
  static FareSplitResult calculate({
    required double totalDistKmA,
    required double totalDistKmB,
    required double sharedKm,
    required double fuelPrice,
    required double mileage,
    required double tollAmount,
  }) {
    // Clamp shared km to minimum of both routes
    final actualSharedKm = min(sharedKm, min(totalDistKmA, totalDistKmB));

    // Solo distances after shared segment ends
    final soloKmA = max(0.0, totalDistKmA - actualSharedKm);
    final soloKmB = max(0.0, totalDistKmB - actualSharedKm);

    // Cost per km
    final costPerKm = fuelPrice / mileage;

    // Shared segment cost (split 50/50)
    final sharedSegmentCost = actualSharedKm * costPerKm;
    final eachPaysForShared = sharedSegmentCost / 2;

    // Solo segment costs (each pays their own)
    final soloACost = soloKmA * costPerKm;
    final soloBCost = soloKmB * costPerKm;

    // Toll: split equally only for shared segment
    // If Person A continues solo, they pay remaining toll themselves
    final sharedTollRatio = totalDistKmA > 0
        ? actualSharedKm / totalDistKmA
        : 0.5;
    final sharedToll = tollAmount * sharedTollRatio;
    final soloTollA = tollAmount * (1 - sharedTollRatio);
    final eachPaysToll = sharedToll / 2;

    // Final shares
    final shareA = eachPaysForShared + soloACost + eachPaysToll + soloTollA;
    final shareB = eachPaysForShared + soloBCost + eachPaysToll;

    final totalCost = shareA + shareB;

    return FareSplitResult(
      shareA: shareA,
      shareB: shareB,
      totalCost: totalCost,
      sharedKm: actualSharedKm,
      soloKmA: soloKmA,
      soloKmB: soloKmB,
      sharedSegmentCost: sharedSegmentCost,
      soloACost: soloACost,
      soloBCost: soloBCost,
      fuelCostTotal: (totalDistKmA + soloKmB) * costPerKm,
      tollAmount: tollAmount,
    );
  }

  /// Equal split fallback (when routes are identical length).
  static FareSplitResult equalSplit({
    required double distanceKm,
    required double fuelPrice,
    required double mileage,
    required double tollAmount,
  }) {
    final fuelCost = (distanceKm / mileage) * fuelPrice;
    final total = fuelCost + tollAmount;
    return FareSplitResult(
      shareA: total / 2,
      shareB: total / 2,
      totalCost: total,
      sharedKm: distanceKm,
      soloKmA: 0,
      soloKmB: 0,
      sharedSegmentCost: fuelCost,
      soloACost: 0,
      soloBCost: 0,
      fuelCostTotal: fuelCost,
      tollAmount: tollAmount,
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
  final double sharedSegmentCost;
  final double soloACost;
  final double soloBCost;
  final double fuelCostTotal;
  final double tollAmount;

  const FareSplitResult({
    required this.shareA,
    required this.shareB,
    required this.totalCost,
    required this.sharedKm,
    required this.soloKmA,
    required this.soloKmB,
    required this.sharedSegmentCost,
    required this.soloACost,
    required this.soloBCost,
    required this.fuelCostTotal,
    required this.tollAmount,
  });
}

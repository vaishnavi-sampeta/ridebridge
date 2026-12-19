import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/fare_calculator.dart';

class FareEndpoint extends Endpoint {
  /// Calculate proportional fare split based on partial route overlap.
  ///
  /// Example: A goes 8km, B goes 4km, shared 4km
  /// → A pays more (solo segment), B pays less (only shared)
  Future<FareResult> calculateFare(
    Session session, {
    required double totalDistKmA,
    required double totalDistKmB,
    required double sharedKm,
    required double fuelPricePerLitre,
    required double mileageKmpl,
    required double tollAmount,
  }) async {
    final result = ProportionalFareCalculator.calculate(
      totalDistKmA: totalDistKmA,
      totalDistKmB: totalDistKmB,
      sharedKm: sharedKm,
      fuelPrice: fuelPricePerLitre,
      mileage: mileageKmpl,
      tollAmount: tollAmount,
    );

    return FareResult(
      fuelCost: result.fuelCostTotal,
      tollAmount: result.tollAmount,
      detourCost: 0,
      totalCost: result.totalCost,
      perPersonShare: result.totalCost / 2,
      shareA: result.shareA,
      shareB: result.shareB,
      sharedKm: result.sharedKm,
      soloKmA: result.soloKmA,
      soloKmB: result.soloKmB,
      splitType: result.soloKmA == 0 && result.soloKmB == 0
          ? 'equal'
          : 'proportional',
    );
  }

  /// Generate a UPI deep link string.
  Future<String> generateUpiLink(
    Session session, {
    required String upiId,
    required String payeeName,
    required double amount,
  }) async {
    final amountStr = amount.toStringAsFixed(2);
    return 'upi://pay'
        '?pa=$upiId'
        '&pn=${Uri.encodeComponent(payeeName)}'
        '&am=$amountStr'
        '&cu=INR'
        '&tn=${Uri.encodeComponent('RideBridge Fare')}';
  }

  /// Store fare details when a match is accepted.
  Future<RideMatch> saveFareToMatch(
    Session session, {
    required int rideAId,
    required int rideBId,
    required double overlapPercent,
    required double matchScore,
    required double fareTotal,
    required double shareA,
    required double shareB,
    required double tollAmount,
    required double detourKm,
  }) async {
    final match = RideMatch(
      rideAId: rideAId,
      rideBId: rideBId,
      overlapPercent: overlapPercent,
      matchScore: matchScore,
      status: 'accepted',
      fareTotal: fareTotal,
      fareShareA: shareA,
      fareShareB: shareB,
      tollAmount: tollAmount,
      detourKm: detourKm,
      createdAt: DateTime.now(),
    );
    await RideMatch.db.insertRow(session, match);
    return match;
  }
}

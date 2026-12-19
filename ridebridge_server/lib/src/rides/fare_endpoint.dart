import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/fare_calculator.dart';

/// Fare endpoint. The money between two matched riders is always exactly
/// fuel + toll: RideBridge adds no surge, no waiting fee and no cut.
class FareEndpoint extends Endpoint {
  /// Calculate the proportional fare split.
  ///
  /// Cost cap: totalCost == fuelCost + tollAmount, always. fuelCost includes
  /// shared fuel, each person's solo fuel and the detour fuel the passenger
  /// caused, all at the real fuel price and mileage.
  Future<FareResult> calculateFare(
    Session session, {
    required double totalDistKmA,
    required double totalDistKmB,
    required double sharedKm,
    required double detourKmForB,
    required double fuelPricePerLitre,
    required double mileageKmpl,
    required double tollAmount,
  }) async {
    final result = ProportionalFareCalculator.calculate(
      totalDistKmA: totalDistKmA,
      totalDistKmB: totalDistKmB,
      sharedKm: sharedKm,
      detourKmForB: detourKmForB,
      fuelPrice: fuelPricePerLitre,
      mileage: mileageKmpl,
      tollAmount: tollAmount,
    );

    if (!result.costCapHolds) {
      throw StateError('Cost cap violated: fuel + toll != total');
    }

    return FareResult(
      fuelCost: result.fuelCostTotal,
      tollAmount: result.tollTotal,
      detourCost: result.detourCost,
      totalCost: result.totalCost,
      perPersonShare: result.totalCost / 2,
      shareA: result.shareA,
      shareB: result.shareB,
      sharedKm: result.sharedKm,
      soloKmA: result.soloKmA,
      soloKmB: result.soloKmB,
      splitType: result.isProportional ? 'proportional' : 'equal',
    );
  }

  /// Generate UPI deep link.
  Future<String> generateUpiLink(
    Session session, {
    required String upiId,
    required String payeeName,
    required double amount,
  }) async {
    return 'upi://pay'
        '?pa=$upiId'
        '&pn=${Uri.encodeComponent(payeeName)}'
        '&am=${amount.toStringAsFixed(2)}'
        '&cu=INR'
        '&tn=${Uri.encodeComponent('RideBridge Fare')}';
  }

  /// Store fare to match record.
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

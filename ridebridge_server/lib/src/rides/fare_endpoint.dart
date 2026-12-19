import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/fare_calculator.dart';

class FareEndpoint extends Endpoint {
  /// Calculate full proportional fare split.
  ///
  /// Detour → Person B pays (they caused it)
  /// Waiting (B late) → Person B pays
  /// Waiting (A early) → Person A pays
  /// Surge → based on departure time
  Future<FareResult> calculateFare(
    Session session, {
    required double totalDistKmA,
    required double totalDistKmB,
    required double sharedKm,
    required double detourKmForB,
    required double waitingMinutesB,
    required double waitingMinutesA,
    required double fuelPricePerLitre,
    required double mileageKmpl,
    required double tollAmount,
    required DateTime departureTime,
  }) async {
    final result = ProportionalFareCalculator.calculate(
      totalDistKmA: totalDistKmA,
      totalDistKmB: totalDistKmB,
      sharedKm: sharedKm,
      detourKmForB: detourKmForB,
      waitingMinutesA: waitingMinutesA,
      waitingMinutesB: waitingMinutesB,
      fuelPrice: fuelPricePerLitre,
      mileage: mileageKmpl,
      tollAmount: tollAmount,
      departureTime: departureTime,
    );

    return FareResult(
      fuelCost: result.sharedFuel + result.soloFuelA + result.soloFuelB,
      tollAmount: tollAmount,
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

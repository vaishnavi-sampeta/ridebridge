import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class FareEndpoint extends Endpoint {
  /// Calculate fare split between two riders.
  Future<FareResult> calculateFare(
    Session session, {
    required double distanceKm,
    required double fuelPricePerLitre,
    required double mileageKmpl,
    required double tollAmount,
    required double detourKm,
  }) async {
    final fuelCost = (distanceKm / mileageKmpl) * fuelPricePerLitre;
    final detourCost = (detourKm / mileageKmpl) * fuelPricePerLitre;
    final totalCost = fuelCost + tollAmount + detourCost;
    final perPerson = totalCost / 2;

    return FareResult(
      fuelCost: fuelCost,
      tollAmount: tollAmount,
      detourCost: detourCost,
      totalCost: totalCost,
      perPersonShare: perPerson,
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
      fareShareA: fareTotal / 2,
      fareShareB: fareTotal / 2,
      tollAmount: tollAmount,
      detourKm: detourKm,
      createdAt: DateTime.now(),
    );
    await RideMatch.db.insertRow(session, match);
    return match;
  }
}

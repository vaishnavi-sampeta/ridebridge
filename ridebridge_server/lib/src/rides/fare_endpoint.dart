import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class FareEndpoint extends Endpoint {
  /// Calculate fare split between two riders.
  /// Returns a [FareResult] with each person's share.
  Future<FareResult> calculateFare(
    Session session, {
    required double distanceKm,
    required double fuelPricePerLitre,
    required double mileageKmpl,
    required double tollAmount,
    required double detourKm,
  }) async {
    // Fuel cost for main route
    final fuelCost = (distanceKm / mileageKmpl) * fuelPricePerLitre;

    // Detour extra cost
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

  /// Accept a match and store fare details.
  Future<RideMatch> acceptMatch(
    Session session, {
    required int rideAId,
    required int rideBId,
    required double fareTotal,
    required double tollAmount,
    required double detourKm,
  }) async {
    final match = RideMatch(
      rideAId: rideAId,
      rideBId: rideBId,
      overlapPercent: 0,
      matchScore: 0,
      status: 'accepted',
      fareTotal: fareTotal,
      fareShareA: fareTotal / 2,
      fareShareB: fareTotal / 2,
      tollAmount: tollAmount,
      detourKm: detourKm,
      createdAt: DateTime.now(),
    );

    await RideMatch.db.insertRow(session, match);

    // Update both rides to 'matched'
    final rideA = await Ride.db.findById(session, rideAId);
    final rideB = await Ride.db.findById(session, rideBId);
    if (rideA != null) {
      await Ride.db.updateRow(
          session, rideA.copyWith(status: 'matched'));
    }
    if (rideB != null) {
      await Ride.db.updateRow(
          session, rideB.copyWith(status: 'matched'));
    }

    return match;
  }

  /// Reject a match.
  Future<void> rejectMatch(Session session, int rideId) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride != null) {
      await Ride.db.updateRow(
          session, ride.copyWith(status: 'searching'));
    }
  }

  /// Generate UPI deep link for payment.
  Future<String> generateUpiLink(
    Session session, {
    required String upiId,
    required String payeeName,
    required double amount,
  }) async {
    final amountStr = amount.toStringAsFixed(2);
    return 'upi://pay?pa=$upiId&pn=${Uri.encodeComponent(payeeName)}&am=$amountStr&cu=INR&tn=${Uri.encodeComponent('RideBridge Fare')}';
  }
}

/// Fare breakdown returned to Flutter client.
class FareResult {
  final double fuelCost;
  final double tollAmount;
  final double detourCost;
  final double totalCost;
  final double perPersonShare;

  FareResult({
    required this.fuelCost,
    required this.tollAmount,
    required this.detourCost,
    required this.totalCost,
    required this.perPersonShare,
  });
}

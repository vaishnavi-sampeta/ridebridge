import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/geo.dart';

/// Environmental and savings dashboard for the signed-in user.
///
/// Totals across the user's accepted matches:
/// - shared km (estimated as the shorter of the two matched routes)
/// - CO2 saved at 0.12 kg per shared km (one car taken off the road)
/// - rupees saved: the solo cost of the user's own route minus the share
///   they actually paid for the pooled ride.
///
/// Returns zeros when nobody is signed in or no rides exist yet, so the
/// screen always renders.
class ImpactEndpoint extends Endpoint {
  static const double _co2KgPerKm = 0.12;
  static const double _fuelPricePerLitre = 103.0;
  static const double _mileageKmpl = 15.0;

  @override
  bool get requireLogin => false;

  Future<Map<String, double>> getMyImpact(Session session) async {
    final empty = {
      'ridesShared': 0.0,
      'sharedKm': 0.0,
      'co2SavedKg': 0.0,
      'rupeesSaved': 0.0,
    };

    final authUserId = session.authenticated?.userIdentifier;
    if (authUserId == null) return empty;

    final users = await RideUser.db.find(
      session,
      where: (u) => u.authUserId.equals(authUserId),
      limit: 1,
    );
    if (users.isEmpty) return empty;

    final myRides = await Ride.db.find(
      session,
      where: (r) => r.userId.equals(users.first.id!),
    );
    if (myRides.isEmpty) return empty;

    final myRideIds = myRides.map((r) => r.id!).toSet();

    final matches = await RideMatch.db.find(
      session,
      where: (m) =>
          (m.rideAId.inSet(myRideIds) | m.rideBId.inSet(myRideIds)) &
          m.status.equals('accepted'),
    );
    if (matches.isEmpty) return empty;

    // Load every ride involved so route lengths can be recomputed.
    final involvedRideIds = <int>{
      for (final m in matches) ...[m.rideAId, m.rideBId],
    };
    final involvedRides = await Ride.db.find(
      session,
      where: (r) => r.id.inSet(involvedRideIds),
    );
    final rideById = {for (final r in involvedRides) r.id!: r};

    final costPerKm = _fuelPricePerLitre / _mileageKmpl;

    var ridesShared = 0;
    var sharedKmTotal = 0.0;
    var rupeesSaved = 0.0;

    for (final match in matches) {
      final myRide = myRideIds.contains(match.rideAId)
          ? rideById[match.rideAId]
          : rideById[match.rideBId];
      final partnerRide = myRideIds.contains(match.rideAId)
          ? rideById[match.rideBId]
          : rideById[match.rideAId];
      if (myRide == null || partnerRide == null) continue;

      final myRouteKm = haversineKm(
        myRide.pickupLat,
        myRide.pickupLng,
        myRide.dropLat,
        myRide.dropLng,
      );
      final partnerRouteKm = haversineKm(
        partnerRide.pickupLat,
        partnerRide.pickupLng,
        partnerRide.dropLat,
        partnerRide.dropLng,
      );

      final sharedKm = myRouteKm < partnerRouteKm ? myRouteKm : partnerRouteKm;
      final detourKm = match.detourKm ?? 0.0;
      final toll = match.tollAmount ?? 0.0;

      // What this ride cost as a pool: shared fuel halved, detour fuel and
      // half the toll on the passenger side — falling back to half of the
      // estimated pooled total when no fare was stored yet.
      final pooledTotal = sharedKm * costPerKm + detourKm * costPerKm + toll;
      final storedShare = myRideIds.contains(match.rideAId)
          ? match.fareShareA
          : match.fareShareB;
      final paid = storedShare ?? pooledTotal / 2;

      // What this ride would have cost alone.
      final soloCost = myRouteKm * costPerKm + toll / 2;

      ridesShared += 1;
      sharedKmTotal += sharedKm;
      rupeesSaved += (soloCost - paid).clamp(0.0, double.infinity);
    }

    return {
      'ridesShared': ridesShared.toDouble(),
      'sharedKm': sharedKmTotal,
      'co2SavedKg': sharedKmTotal * _co2KgPerKm,
      'rupeesSaved': rupeesSaved,
    };
  }
}

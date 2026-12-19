import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/matching_engine.dart';
import '../services/rescue_engine.dart';

/// Ride Rescue endpoint.
///
/// A passenger's confirmed ride can fall through — driver cancels, vehicle
/// breaks down. This endpoint collects every alternative RideBridge can
/// offer (similar carpool, nearby available driver, metro connection, bus,
/// reposting), prices each in rupees and arrival minutes, and names the
/// recommended one so the passenger is never stranded.
class RescueEndpoint extends Endpoint {
  /// Cancels the ride and returns the rescue options for its rider.
  Future<RescueResult> rescueCancelledRide(Session session, int rideId) async {
    await _cancelRide(session, rideId);
    return getRescueOptions(session, rideId);
  }

  /// Marks a ride cancelled (driver no-show or vehicle unavailable) and
  /// returns it, or null when the ride does not exist.
  Future<Ride?> cancelRide(Session session, int rideId) async =>
      await _cancelRide(session, rideId);

  Future<Ride?> _cancelRide(Session session, int rideId) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) return null;

    await Ride.db.updateRow(session, ride.copyWith(status: 'cancelled'));

    // Any accepted match involving this ride is reopened for matching.
    final matches = await RideMatch.db.find(
      session,
      where: (m) =>
          (m.rideAId.equals(rideId) | m.rideBId.equals(rideId)) &
          m.status.equals('accepted'),
    );
    for (final match in matches) {
      final otherRideId = match.rideAId == rideId
          ? match.rideBId
          : match.rideAId;
      await RideMatch.db.updateRow(
        session,
        match.copyWith(status: 'cancelled'),
      );
      final other = await Ride.db.findById(session, otherRideId);
      if (other != null) {
        await Ride.db.updateRow(
          session,
          other.copyWith(status: 'searching'),
        );
      }
    }
    return ride.copyWith(status: 'cancelled');
  }

  /// Rescue options for a ride, compared by cost and arrival time.
  Future<RescueResult> getRescueOptions(Session session, int rideId) async {
    final ride = await Ride.db.findById(session, rideId);
    if (ride == null) {
      throw ArgumentError('Ride not found.');
    }

    final searching = await Ride.db.find(
      session,
      where: (r) => r.status.equals('searching') & r.id.notEquals(rideId),
    );

    final stranded = _toRequest(ride);
    final outcome = RescueEngine.buildOptions(
      stranded: stranded,
      searching: searching.map(_toRequest).toList(),
    );

    // Enrich carpool/driver options with partner profile details.
    final partnerUserIds = searching.map((r) => r.userId).toSet();
    final users = partnerUserIds.isEmpty
        ? <RideUser>[]
        : await RideUser.db.find(
            session,
            where: (u) => u.id.inSet(partnerUserIds),
          );
    final userById = {for (final u in users) u.id: u};
    final rideById = {for (final r in searching) r.id!: r};

    final options = outcome.options.map((o) {
      final ride = o.rideId == null ? null : rideById[o.rideId];
      final partner = ride == null ? null : userById[ride.userId];
      return RescueOption(
        kind: o.kind,
        title: o.title,
        detail: o.detail,
        costRupees: o.costRupees,
        etaMinutes: o.etaMinutes,
        rideId: o.rideId,
        partnerName: partner?.name ?? o.partnerName,
        upiId: partner?.upiId ?? o.upiId,
        availableSeats: ride?.availableSeats,
      );
    }).toList();

    final rec = outcome.recommended;
    final recRide = rec.rideId == null ? null : rideById[rec.rideId];
    final recPartner = recRide == null ? null : userById[recRide.userId];

    return RescueResult(
      rideId: rideId,
      rideLabel: '${ride.pickupAddress} → ${ride.dropAddress}',
      options: options,
      recommendedKind: rec.kind,
      recommendedTitle: recPartner == null
          ? rec.title
          : '${rec.title} · ${recPartner.name}',
      recommendedDetail: rec.detail,
      recommendedCost: rec.costRupees,
      recommendedEta: rec.etaMinutes,
    );
  }

  RideRequest _toRequest(Ride r) => RideRequest(
    id: r.id!,
    pickupLat: r.pickupLat,
    pickupLng: r.pickupLng,
    dropLat: r.dropLat,
    dropLng: r.dropLng,
    rideType: r.rideType,
    role: r.role,
    departureTime: r.departureTime,
    flexMinutes: r.flexMinutes,
    isRecurring: r.isRecurring,
    recurringDays: r.recurringDays?.split(','),
  );
}

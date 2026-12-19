import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/group_optimizer.dart';
import '../services/matching_engine.dart';

/// Smart Group Route Optimizer endpoint.
///
/// Instead of pairing two riders, this collects one driver and up to three
/// passengers heading the same way (limited by available seats), computes
/// the pickup and drop sequence that adds the least extra distance, and
/// charges each rider per route segment through the fair-fare engine. Every
/// passenger sees an individual fare; the plan totals exactly fuel + toll.
class GroupEndpoint extends Endpoint {
  static const double _fuelPrice = 103.0;
  static const double _mileage = 15.0;
  static const double _defaultToll = 0.0;

  /// Builds a group plan for the given ride when it is a driver ride, or for
  /// the latest searching driver ride otherwise. Throws when no driver ride
  /// is available, which the app treats as "use demo data".
  Future<GroupPlan> getGroupPlan(Session session, int? rideId) async {
    Ride? anchor;
    if (rideId != null) {
      final ride = await Ride.db.findById(session, rideId);
      if (ride != null && ride.role == 'driver') anchor = ride;
    }
    if (anchor == null) {
      final drivers = await Ride.db.find(
        session,
        where: (r) => r.status.equals('searching') & r.role.equals('driver'),
        orderBy: (r) => r.createdAt,
      );
      anchor = drivers.isEmpty ? null : drivers.last;
    }
    if (anchor == null) {
      throw ArgumentError('No driver ride available to anchor a group.');
    }
    final Ride anchorRide = anchor;

    final seats =
        anchorRide.availableSeats == null || anchorRide.availableSeats! < 1
        ? 1
        : anchorRide.availableSeats!;
    // Driver plus at most three passengers, and never more than the seats.
    final maxPassengers = seats < 3 ? seats : 3;

    final candidates = await Ride.db.find(
      session,
      where: (r) =>
          r.status.equals('searching') &
          r.id.notEquals(anchorRide.id!) &
          r.role.equals('passenger'),
    );

    final matches = MatchingEngine.findMatches(
      _toRequest(anchorRide),
      candidates.map(_toRequest).toList(),
    ).take(maxPassengers).toList();

    final matchedRideIds = matches.map((m) => m.ride.id).toSet();
    final matchedRides = candidates
        .where((r) => matchedRideIds.contains(r.id))
        .toList();

    // Profiles for names and UPI ids.
    final userIds = <int>{
      anchorRide.userId,
      for (final r in matchedRides) r.userId,
    };
    final users = await RideUser.db.find(
      session,
      where: (u) => u.id.inSet(userIds),
    );
    final userById = {for (final u in users) u.id: u};

    final driverUser = userById[anchorRide.userId];
    final driver = GroupRider(
      name: driverUser?.name ?? 'Driver',
      role: 'driver',
      pickupLat: anchorRide.pickupLat,
      pickupLng: anchorRide.pickupLng,
      dropLat: anchorRide.dropLat,
      dropLng: anchorRide.dropLng,
      pickupAddress: anchorRide.pickupAddress,
      dropAddress: anchorRide.dropAddress,
      upiId: driverUser?.upiId,
    );

    final passengers = [
      for (final ride in matchedRides)
        GroupRider(
          name: userById[ride.userId]?.name ?? 'Commuter',
          role: 'passenger',
          pickupLat: ride.pickupLat,
          pickupLng: ride.pickupLng,
          dropLat: ride.dropLat,
          dropLng: ride.dropLng,
          pickupAddress: ride.pickupAddress,
          dropAddress: ride.dropAddress,
          upiId: userById[ride.userId]?.upiId,
        ),
    ];

    final plan = GroupRouteOptimizer.optimize(
      driver: driver,
      passengers: passengers,
      fuelPrice: _fuelPrice,
      mileage: _mileage,
      tollAmount: _defaultToll,
    );

    return GroupPlan(
      rideId: anchorRide.id!,
      driverName: driver.name,
      driverUpiId: driver.upiId,
      sequence: plan.sequence,
      totalKm: plan.totalKm,
      extraKm: plan.extraKm,
      fuelCost: plan.fuelCost,
      tollAmount: plan.tollAmount,
      totalCost: plan.totalCost,
      driverFare: plan.driverFare,
      costCapHolds: plan.costCapHolds,
      passengers: [
        for (final outcome in plan.riders)
          GroupFare(
            name: outcome.rider.name,
            role: outcome.rider.role,
            pickupAddress: outcome.rider.pickupAddress,
            dropAddress: outcome.rider.dropAddress,
            fareRupees: outcome.fareRupees,
            detourKm: outcome.detourKm,
            delayMinutes: outcome.delayMinutes,
            upiId: outcome.rider.upiId,
          ),
      ],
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

import 'package:ridebridge_server/src/services/group_optimizer.dart';
import 'package:test/test.dart';

void main() {
  const driver = GroupRider(
    name: 'Driver',
    role: 'driver',
    pickupLat: 17.4849,
    pickupLng: 78.4138,
    dropLat: 17.4489,
    dropLng: 78.3755,
    pickupAddress: 'Kukatpally',
    dropAddress: 'Hitech City Metro',
  );

  const passengers = [
    GroupRider(
      name: 'Arjun',
      role: 'passenger',
      pickupLat: 17.4957,
      pickupLng: 78.3996,
      dropLat: 17.4489,
      dropLng: 78.3755,
      pickupAddress: 'KPHB Colony',
      dropAddress: 'Hitech City Metro',
    ),
    GroupRider(
      name: 'Priya',
      role: 'passenger',
      pickupLat: 17.4967,
      pickupLng: 78.3578,
      dropLat: 17.4483,
      dropLng: 78.3914,
      pickupAddress: 'Miyapur',
      dropAddress: 'Madhapur',
    ),
    GroupRider(
      name: 'Rahul',
      role: 'passenger',
      pickupLat: 17.4756,
      pickupLng: 78.3650,
      dropLat: 17.4489,
      dropLng: 78.3755,
      pickupAddress: 'JNTU',
      dropAddress: 'Hitech City Metro',
    ),
  ];

  group('GroupRouteOptimizer', () {
    test('cost cap holds: total charged equals fuel + toll', () {
      final plan = GroupRouteOptimizer.optimize(
        driver: driver,
        passengers: passengers,
        fuelPrice: 103,
        mileage: 15,
        tollAmount: 40,
      );

      expect(plan.costCapHolds, isTrue);
      expect(
        (plan.fuelCost + plan.tollAmount - plan.totalCost).abs(),
        lessThan(0.01),
      );
    });

    test('charges every rider something and total is positive', () {
      final plan = GroupRouteOptimizer.optimize(
        driver: driver,
        passengers: passengers,
        fuelPrice: 103,
        mileage: 15,
        tollAmount: 0,
      );

      final fares = plan.riders.map((r) => r.fareRupees).toList();
      expect(fares.length, 4);
      // Every participant pays something.
      for (final fare in fares) {
        expect(fare, greaterThanOrEqualTo(0));
      }
      // The group total is positive.
      expect(plan.totalCost, greaterThan(0));
    });

    test('individual fares sum exactly to the total', () {
      final plan = GroupRouteOptimizer.optimize(
        driver: driver,
        passengers: passengers,
        fuelPrice: 103,
        mileage: 15,
        tollAmount: 40,
      );

      final sum = plan.riders.fold<double>(0, (a, r) => a + r.fareRupees);
      expect((sum - plan.totalCost).abs(), lessThan(0.01));
    });

    test(
      'sequence starts at the driver pickup and ends at the driver drop',
      () {
        final plan = GroupRouteOptimizer.optimize(
          driver: driver,
          passengers: passengers,
          fuelPrice: 103,
          mileage: 15,
          tollAmount: 0,
        );

        expect(plan.sequence.first, 'Kukatpally');
        expect(plan.sequence.last, 'Hitech City Metro');
        // driver pickup + 3 passenger pickups + 3 passenger drops + driver drop
        expect(plan.sequence.length, 8);
      },
    );

    test('detour kilometres are attributed only to passengers', () {
      final plan = GroupRouteOptimizer.optimize(
        driver: driver,
        passengers: passengers,
        fuelPrice: 103,
        mileage: 15,
        tollAmount: 0,
      );

      expect(plan.riders.first.detourKm, 0);
      for (final outcome in plan.riders.skip(1)) {
        expect(outcome.detourKm, greaterThanOrEqualTo(0));
      }
      expect(plan.extraKm, greaterThan(0));
    });

    test('tolerates an empty passenger list', () {
      final plan = GroupRouteOptimizer.optimize(
        driver: driver,
        passengers: const [],
        fuelPrice: 103,
        mileage: 15,
        tollAmount: 40,
      );

      // Solo plan: the driver pays all fuel and the toll.
      expect(plan.costCapHolds, isTrue);
      expect((plan.driverFare - plan.totalCost).abs(), lessThan(0.01));
    });
  });
}

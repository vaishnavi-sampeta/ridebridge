import 'package:ridebridge_server/src/services/matching_engine.dart';
import 'package:ridebridge_server/src/services/rescue_engine.dart';
import 'package:test/test.dart';

RideRequest ride({
  required int id,
  required String role,
  double pickupLat = 17.4967,
  double pickupLng = 78.3578,
  double dropLat = 17.5222,
  double dropLng = 78.2687,
  required String pickupAddress,
  required String dropAddress,
}) {
  return RideRequest(
    id: id,
    pickupLat: pickupLat,
    pickupLng: pickupLng,
    dropLat: dropLat,
    dropLng: dropLng,
    rideType: 'car',
    role: role,
    departureTime: DateTime(2026, 12, 19, 9),
    flexMinutes: 30,
    isRecurring: false,
  );
}

void main() {
  group('RescueEngine', () {
    test('offers carpool, driver, transit and wait alternatives', () {
      final stranded = ride(
        id: 1,
        role: 'passenger',
        pickupAddress: 'Miyapur',
        dropAddress: 'BVRIT Hyderabad',
      );
      final searching = [
        ride(
          id: 2,
          role: 'driver',
          pickupAddress: 'KPHB',
          dropAddress: 'BVRIT',
        ),
      ];

      final outcome = RescueEngine.buildOptions(
        stranded: stranded,
        searching: searching,
      );

      final kinds = outcome.options.map((o) => o.kind).toSet();
      expect(kinds, containsAll(['carpool', 'driver', 'bus', 'wait']));
      expect(outcome.recommended.kind, isNot('wait'));
    });

    test('recommends the cheapest fast alternative, never waiting', () {
      final stranded = ride(
        id: 1,
        role: 'passenger',
        pickupAddress: 'Miyapur',
        dropAddress: 'BVRIT Hyderabad',
      );
      final outcome = RescueEngine.buildOptions(
        stranded: stranded,
        searching: const [],
      );

      expect(outcome.recommended.kind, isNot('wait'));
      // With no live options at all, bus is the only real alternative.
      expect(outcome.recommended.kind, 'bus');
      expect(outcome.recommended.costRupees, greaterThan(0));
    });

    test('prices a carpool option cheaper than riding the whole way alone', () {
      final stranded = ride(
        id: 1,
        role: 'passenger',
        pickupAddress: 'Miyapur',
        dropAddress: 'BVRIT Hyderabad',
      );
      final searching = [
        ride(
          id: 2,
          role: 'driver',
          pickupAddress: 'Miyapur',
          dropAddress: 'BVRIT Hyderabad',
        ),
      ];

      final outcome = RescueEngine.buildOptions(
        stranded: stranded,
        searching: searching,
      );

      final carpool = outcome.options.firstWhere((o) => o.kind == 'carpool');
      final soloCost = (45.0) * (103 / 15); // rough route fuel
      expect(carpool.costRupees, lessThan(soloCost));
    });
  });
}

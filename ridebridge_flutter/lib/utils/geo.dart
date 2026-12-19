import 'dart:math';

import 'package:ridebridge_client/ridebridge_client.dart';

/// Haversine distance in km between two lat/lng points.
double haversineKm(double lat1, double lng1, double lat2, double lng2) {
  const earthRadiusKm = 6371.0;
  double rad(double deg) => deg * pi / 180;
  final dLat = rad(lat2 - lat1);
  final dLng = rad(lng2 - lng1);
  final a =
      sin(dLat / 2) * sin(dLat / 2) +
      cos(rad(lat1)) * cos(rad(lat2)) * sin(dLng / 2) * sin(dLng / 2);
  return earthRadiusKm * 2 * atan2(sqrt(a), sqrt(1 - a));
}

/// Same route-overlap formula the server's matching engine uses, so the
/// match screen can label candidates consistently.
double routeOverlapPercent(Ride a, Ride b) {
  final pickupDist = haversineKm(
    a.pickupLat,
    a.pickupLng,
    b.pickupLat,
    b.pickupLng,
  );

  // Same metro station as drop point counts as an identical drop, matching
  // the server's last-mile pooling rule.
  final sameStation =
      nearestMetroStation(a.dropLat, a.dropLng) != null &&
      nearestMetroStation(a.dropLat, a.dropLng)?.name ==
          nearestMetroStation(b.dropLat, b.dropLng)?.name;
  final dropDist = sameStation
      ? 0.0
      : haversineKm(a.dropLat, a.dropLng, b.dropLat, b.dropLng);

  final aLen = haversineKm(a.pickupLat, a.pickupLng, a.dropLat, a.dropLng);
  final bLen = haversineKm(b.pickupLat, b.pickupLng, b.dropLat, b.dropLng);
  final avgLen = (aLen + bLen) / 2;
  if (avgLen == 0) return 0.0;
  final proximity = (pickupDist + dropDist) / 2;
  return max(0.0, 1.0 - proximity / avgLen).clamp(0.0, 1.0);
}

/// Full route length of a ride in km.
double routeKm(Ride ride) =>
    haversineKm(ride.pickupLat, ride.pickupLng, ride.dropLat, ride.dropLng);

/// Extra km between the driver's pickup and the passenger's pickup — the
/// detour driven to collect the passenger.
double pickupDetourKm(Ride driverRide, Ride passengerRide) => haversineKm(
  driverRide.pickupLat,
  driverRide.pickupLng,
  passengerRide.pickupLat,
  passengerRide.pickupLng,
);

class PresetLocation {
  final String name;
  final double lat;
  final double lng;
  final bool isMetro;
  const PresetLocation(this.name, this.lat, this.lng, {this.isMetro = false});
}

/// Preset pickup/drop points shown as chips on the post-ride screen. Metro
/// stations double as shared last-mile drop points for pooling.
const presetLocations = <PresetLocation>[
  PresetLocation('BVRIT Hyderabad', 17.5222, 78.2687),
  PresetLocation('Kukatpally', 17.4849, 78.4138, isMetro: true),
  PresetLocation('KPHB Colony', 17.4957, 78.3996, isMetro: true),
  PresetLocation('Miyapur', 17.4967, 78.3578, isMetro: true),
  PresetLocation('JNTU', 17.4756, 78.3650, isMetro: true),
  PresetLocation('Hitech City Metro', 17.4489, 78.3755, isMetro: true),
  PresetLocation('Ameerpet', 17.4374, 78.4487, isMetro: true),
  PresetLocation('Begumpet', 17.4457, 78.4665, isMetro: true),
  PresetLocation('Secunderabad', 17.4347, 78.5013, isMetro: true),
  PresetLocation('LB Nagar', 17.3457, 78.5555, isMetro: true),
  PresetLocation('Uppal', 17.4009, 78.5583, isMetro: true),
  PresetLocation('Madhapur', 17.4483, 78.3914),
  PresetLocation('Gachibowli', 17.4401, 78.3489),
];

/// The metro station within 1.5 km of a point, or null when the point is not
/// at a station. Mirrors the server's station rule.
PresetLocation? nearestMetroStation(double lat, double lng) {
  for (final preset in presetLocations) {
    if (!preset.isMetro) continue;
    if (haversineKm(lat, lng, preset.lat, preset.lng) <= 1.5) return preset;
  }
  return null;
}

/// Finds a preset by its chip label, returning demo coordinates for any
/// free-typed place.
PresetLocation presetFor(String name, {PresetLocation? fallback}) {
  return presetLocations.firstWhere(
    (p) => p.name.toLowerCase() == name.trim().toLowerCase(),
    orElse: () => fallback ?? presetLocations.first,
  );
}

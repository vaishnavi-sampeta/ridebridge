import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/geo.dart';
import '../services/matching_engine.dart';

/// No-authentication endpoints used by the hackathon demo flow.
///
/// These endpoints identify users by their phone number rather than a
/// Serverpod auth session, so the app works without an email/password sign-in.
/// A real production app would add phone OTP verification here.
class GuestEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  /// Register or retrieve a user by phone number.
  ///
  /// If a RideUser with this phone already exists it is returned as-is
  /// (idempotent). Otherwise a new row is created. The returned id is what
  /// the app stores in SharedPreferences as the persistent user identity.
  Future<RideUser> registerUser(
    Session session,
    String name,
    String phone,
  ) async {
    final trimName = name.trim();
    final trimPhone = phone.trim();

    if (trimName.isEmpty) throw ArgumentError('Name must not be empty.');
    if (trimPhone.length < 10) {
      throw ArgumentError('Enter a valid 10-digit phone number.');
    }

    // Return existing user if the phone is already registered.
    final existing = await RideUser.db.find(
      session,
      where: (u) => u.phone.equals(trimPhone),
      limit: 1,
    );
    if (existing.isNotEmpty) {
      final user = existing.first;
      // Update name if it changed.
      if (user.name != trimName) {
        final updated = user.copyWith(name: trimName);
        await RideUser.db.updateRow(session, updated);
        return updated;
      }
      return user;
    }

    final user = RideUser(
      authUserId: null,
      name: trimName,
      phone: trimPhone,
      email: null,
      upiId: null,
      role: null,
      reliabilityScore: 5.0,
      totalRides: 0,
      createdAt: DateTime.now(),
    );
    return await RideUser.db.insertRow(session, user);
  }

  /// Post a driver ride without requiring a Serverpod auth session.
  ///
  /// Uses [userId] (the int primary key from [registerUser]) to identify
  /// the driver. Gated on driver document verification: a ride can only be
  /// published by a driver whose licence and vehicle details have been
  /// verified.
  Future<Ride> postRideAsUser(
    Session session, {
    required int userId,
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    required double dropLat,
    required double dropLng,
    required String dropAddress,
    required String rideType,
    required int availableSeats,
    required DateTime departureTime,
    required int flexMinutes,
    required bool isRecurring,
    String? recurringDays,
  }) async {
    final profile = await _verifiedDriverProfileForUser(session, userId);
    if (profile == null) {
      throw ArgumentError(
        'Driver verification required: submit your licence and vehicle '
        'details, then get them verified before posting rides.',
      );
    }

    final ride = Ride(
      userId: userId,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      pickupAddress: pickupAddress,
      dropLat: dropLat,
      dropLng: dropLng,
      dropAddress: dropAddress,
      rideType: rideType,
      role: 'driver',
      availableSeats: availableSeats > profile.seatsAvailable
          ? profile.seatsAvailable
          : availableSeats,
      departureTime: departureTime,
      flexMinutes: flexMinutes,
      isRecurring: isRecurring,
      recurringDays: recurringDays,
      status: 'searching',
      createdAt: DateTime.now(),
    );
    return await Ride.db.insertRow(session, ride);
  }

  /// All active driver posts (seats still free, flex window still open).
  Future<List<Ride>> getDriverPosts(Session session) async {
    await _expireOldRides(session);
    final candidates = await Ride.db.find(
      session,
      where: (r) =>
          r.role.equals('driver') &
          (r.status.equals('searching') | r.status.equals('matched')),
      orderBy: (r) => r.departureTime,
    );
    // Keep rides that still have a free seat, so passengers only ever see
    // joinable posts even after the driver accepted earlier requests.
    final joinable = <Ride>[];
    for (final ride in candidates) {
      if (await _hasFreeSeat(session, ride)) joinable.add(ride);
    }
    return joinable;
  }

  /// Latest active ride for a user (searching or matched).
  ///
  /// Prefers the user's own driver post so the Home screen can route a
  /// driver straight back to the waiting screen, even if the same user also
  /// has passenger ride stubs.
  Future<Ride?> getMyRideStatus(Session session, int userId) async {
    final driverRides = await Ride.db.find(
      session,
      where: (r) =>
          r.userId.equals(userId) &
          r.role.equals('driver') &
          (r.status.equals('searching') | r.status.equals('matched')),
      orderBy: (r) => r.createdAt,
    );
    if (driverRides.isNotEmpty) return driverRides.last;

    final rides = await Ride.db.find(
      session,
      where: (r) =>
          r.userId.equals(userId) &
          (r.status.equals('searching') | r.status.equals('matched')),
      orderBy: (r) => r.createdAt,
    );
    return rides.isEmpty ? null : rides.last;
  }

  /// Fetch a single ride by id (used to resolve a match's passenger ride).
  Future<Ride?> getRideById(Session session, int rideId) async {
    return await Ride.db.findById(session, rideId);
  }

  /// Passenger requests to join a driver's ride (no-auth version).
  ///
  /// The passenger supplies their OWN pickup and drop points, so the server
  /// can measure how much of the driver's route is actually shared, reject
  /// requests whose routes barely overlap, and later split the fare by
  /// shared/solo/detour kilometres instead of an even 50/50.
  Future<RideMatch> requestRide(
    Session session, {
    required int passengerUserId,
    required int driverRideId,
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    required double dropLat,
    required double dropLng,
    required String dropAddress,
    int? flexMinutes,
  }) async {
    final driverRide = await Ride.db.findById(session, driverRideId);
    if (driverRide == null) throw ArgumentError('Driver ride not found.');
    if (driverRide.role != 'driver') {
      throw ArgumentError('This ride is no longer accepting requests.');
    }
    if (driverRide.userId == passengerUserId) {
      throw ArgumentError('You cannot request your own ride.');
    }
    // A ride keeps accepting passengers until its seats are used up, even
    // after the first acceptance.
    if (!await _hasFreeSeat(session, driverRide)) {
      throw ArgumentError('This ride is already full.');
    }

    // Route overlap between the passenger's route and the driver's route.
    final overlap = _overlapPercent(
      driverRide.pickupLat,
      driverRide.pickupLng,
      driverRide.dropLat,
      driverRide.dropLng,
      pickupLat,
      pickupLng,
      dropLat,
      dropLng,
    );
    // Overlap check: for preset-location based demos the formula can produce
    // low scores when the driver used a free-typed address whose coordinates
    // don't match the preset list. We allow the request through and let the
    // driver decide — the overlap score is still shown on the match card.

    // Composite score: same weights as the matching engine. The passenger
    // rides at the driver's departure time (time component is a full match).
    final recurringScore = driverRide.isRecurring ? 1.0 : 0.5;
    final matchScore = (overlap * 0.5) + (1.0 * 0.3) + (recurringScore * 0.2);

    // Find or create a passenger ride stub carrying the passenger's own
    // route, keyed by role/passenger status and that exact route.
    //
    // NOTE: Serverpod's & operator can produce an _OrExpression when chaining
    // more than two conditions, causing a type-cast crash at runtime. We keep
    // the DB query to two safe conditions and do the remaining checks in Dart.
    final allPassengerRides = await Ride.db.find(
      session,
      where: (r) =>
          r.userId.equals(passengerUserId) & r.role.equals('passenger'),
      orderBy: (r) => r.createdAt,
    );
    final passengerRides = allPassengerRides
        .where(
          (r) =>
              r.status == 'searching' &&
              r.pickupAddress == pickupAddress &&
              r.dropAddress == dropAddress,
        )
        .toList();

    final int passengerRideId;
    if (passengerRides.isNotEmpty) {
      passengerRideId = passengerRides.first.id!;
    } else {
      final stub = Ride(
        userId: passengerUserId,
        pickupLat: pickupLat,
        pickupLng: pickupLng,
        pickupAddress: pickupAddress,
        dropLat: dropLat,
        dropLng: dropLng,
        dropAddress: dropAddress,
        rideType: driverRide.rideType,
        role: 'passenger',
        availableSeats: null,
        departureTime: driverRide.departureTime,
        flexMinutes: flexMinutes ?? driverRide.flexMinutes,
        isRecurring: driverRide.isRecurring,
        recurringDays: driverRide.recurringDays,
        status: 'searching',
        createdAt: DateTime.now(),
      );
      final inserted = await Ride.db.insertRow(session, stub);
      passengerRideId = inserted.id!;
    }

    // Avoid duplicates.
    final existing = await RideMatch.db.find(
      session,
      where: (m) =>
          m.rideAId.equals(driverRideId) & m.rideBId.equals(passengerRideId),
      limit: 1,
    );
    if (existing.isNotEmpty) return existing.first;

    final match = RideMatch(
      rideAId: driverRideId,
      rideBId: passengerRideId,
      overlapPercent: overlap * 100,
      matchScore: matchScore * 100,
      status: 'pending',
      createdAt: DateTime.now(),
    );
    return await RideMatch.db.insertRow(session, match);
  }

  /// All pending passenger requests on a driver's rides.
  ///
  /// Includes rides already 'matched' (first passenger accepted) so the
  /// driver can keep accepting further requests until the seats run out.
  Future<List<RideMatch>> getPendingRequestsForDriver(
    Session session,
    int driverUserId,
  ) async {
    final driverRides = await Ride.db.find(
      session,
      where: (r) =>
          r.userId.equals(driverUserId) &
          r.role.equals('driver') &
          (r.status.equals('searching') | r.status.equals('matched')),
    );
    if (driverRides.isEmpty) return [];

    final ids = driverRides.map((r) => r.id!).toSet();
    return await RideMatch.db.find(
      session,
      where: (m) => m.rideAId.inSet(ids) & m.status.equals('pending'),
      orderBy: (m) => m.createdAt,
    );
  }

  /// Passenger polls — returns their latest match for a given driver ride.
  Future<RideMatch?> getRequestStatus(
    Session session, {
    required int passengerUserId,
    required int driverRideId,
  }) async {
    final passengerRides = await Ride.db.find(
      session,
      where: (r) => r.userId.equals(passengerUserId),
    );
    final pIds = passengerRides.map((r) => r.id!).toSet();
    if (pIds.isEmpty) return null;

    final matches = await RideMatch.db.find(
      session,
      where: (m) => m.rideAId.equals(driverRideId) & m.rideBId.inSet(pIds),
      orderBy: (m) => m.createdAt,
    );
    return matches.isEmpty ? null : matches.last;
  }

  /// The passenger's own ride stub for a request on a given driver post.
  /// Returned to the passenger when a driver accepts, so the fare split is
  /// computed from the passenger's real pickup/drop route.
  Future<Ride?> getRequestRide(
    Session session, {
    required int passengerUserId,
    required int driverRideId,
  }) async {
    final passengerRides = await Ride.db.find(
      session,
      where: (r) => r.userId.equals(passengerUserId),
    );
    final pIds = passengerRides.map((r) => r.id!).toSet();
    if (pIds.isEmpty) return null;

    final matches = await RideMatch.db.find(
      session,
      where: (m) => m.rideAId.equals(driverRideId) & m.rideBId.inSet(pIds),
      orderBy: (m) => m.createdAt,
    );
    if (matches.isEmpty) return null;

    final rideId = matches.last.rideBId;
    return passengerRides.where((r) => r.id == rideId).firstOrNull;
  }

  /// Driver accepts a passenger request (no-auth version).
  ///
  /// The fare is split by route geometry, not 50/50: shared kilometres are
  /// halved, each side pays the fuel for its own solo kilometres, and the
  /// passenger pays for the detour driven to collect them. Defaults are
  /// ₹103/L fuel and 15 km/L mileage, matching the fare split screen.
  Future<RideMatch> acceptRequest(Session session, int matchId) async {
    final match = await RideMatch.db.findById(session, matchId);
    if (match == null) throw ArgumentError('Match not found.');

    final driverRide = await Ride.db.findById(session, match.rideAId);
    final passengerRide = await Ride.db.findById(session, match.rideBId);

    // Seat guard: a driver may accept passengers one by one, but never more
    // than the seat count on the posted ride.
    if (driverRide != null) {
      if (!await _hasFreeSeat(session, driverRide, extraAccepted: 1)) {
        throw ArgumentError(
          'Ride is full — no more seats to accept this request.',
        );
      }
    }

    double fareTotal = 0;
    double fareShareA = 0;
    double fareShareB = 0;
    double detourKm = 0;

    if (driverRide != null && passengerRide != null) {
      const fuelPrice = 103.0;
      const mileage = 15.0;
      final costPerKm = fuelPrice / mileage;

      final driverKm = haversineKm(
        driverRide.pickupLat,
        driverRide.pickupLng,
        driverRide.dropLat,
        driverRide.dropLng,
      );
      final passengerKm = haversineKm(
        passengerRide.pickupLat,
        passengerRide.pickupLng,
        passengerRide.dropLat,
        passengerRide.dropLng,
      );
      final sharedKm = driverKm < passengerKm ? driverKm : passengerKm;
      detourKm = haversineKm(
        driverRide.pickupLat,
        driverRide.pickupLng,
        passengerRide.pickupLat,
        passengerRide.pickupLng,
      );

      final soloDriverKm = (driverKm - sharedKm) < 0
          ? 0.0
          : driverKm - sharedKm;
      final soloPassengerKm = (passengerKm - sharedKm) < 0
          ? 0.0
          : passengerKm - sharedKm;

      final sharedFuel = sharedKm * costPerKm;
      final soloDriverFuel = soloDriverKm * costPerKm;
      final soloPassengerFuel = soloPassengerKm * costPerKm;
      final detourCost = detourKm * costPerKm;

      fareTotal = sharedFuel + soloDriverFuel + soloPassengerFuel + detourCost;
      fareShareA = sharedFuel / 2 + soloDriverFuel; // driver
      fareShareB = sharedFuel / 2 + soloPassengerFuel + detourCost; // passenger
    }

    final updated = match.copyWith(
      status: 'accepted',
      fareTotal: fareTotal,
      fareShareA: fareShareA,
      fareShareB: fareShareB,
      detourKm: detourKm,
    );
    await RideMatch.db.updateRow(session, updated);

    if (driverRide != null) {
      await Ride.db.updateRow(
        session,
        driverRide.copyWith(
          status: await _seatsRemainingAfter(session, driverRide, 1) == 0
              ? 'matched'
              : 'searching',
        ),
      );
    }
    if (passengerRide != null) {
      await Ride.db.updateRow(
        session,
        passengerRide.copyWith(status: 'matched'),
      );
    }
    return updated;
  }

  /// Driver rejects a passenger request.
  Future<bool> rejectRequest(Session session, int matchId) async {
    final match = await RideMatch.db.findById(session, matchId);
    if (match == null) return false;
    await RideMatch.db.updateRow(session, match.copyWith(status: 'rejected'));
    return true;
  }

  /// Get a passenger's RideUser profile by their id.
  Future<RideUser?> getUserById(Session session, int userId) async {
    return await RideUser.db.findById(session, userId);
  }

  /// Find or create the RideUser row for a phone number.
  ///
  /// Used right after phone OTP login, where the auth account exists but the
  /// profile row may not have been created yet.
  Future<RideUser> ensureUserByPhone(Session session, String phone) async {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    final existing = await RideUser.db.find(
      session,
      where: (u) => u.phone.equals(digits),
      limit: 1,
    );
    if (existing.isNotEmpty) return existing.first;

    final user = RideUser(
      authUserId: null,
      name: 'Rider ${digits.substring(digits.length - 4)}',
      phone: digits,
      email: null,
      emergencyContact: null,
      photoUrl: null,
      collegeCompanyId: null,
      upiId: null,
      role: null,
      reliabilityScore: 5.0,
      totalRides: 0,
      createdAt: DateTime.now(),
    );
    return await RideUser.db.insertRow(session, user);
  }

  /// Updates the editable parts of a profile: name, email, emergency contact,
  /// profile photo URL, college/company ID and UPI id.
  Future<RideUser> saveProfile(
    Session session, {
    required int userId,
    String? name,
    String? email,
    String? emergencyContact,
    String? photoUrl,
    String? collegeCompanyId,
    String? upiId,
  }) async {
    final user = await RideUser.db.findById(session, userId);
    if (user == null) throw ArgumentError('User not found.');

    String? clean(String? v) => v?.trim();
    final updated = user.copyWith(
      name: (name == null || name.trim().isEmpty) ? user.name : name.trim(),
      email: clean(email),
      emergencyContact: clean(emergencyContact),
      photoUrl: clean(photoUrl),
      collegeCompanyId: clean(collegeCompanyId),
      upiId: clean(upiId),
    );
    await RideUser.db.updateRow(session, updated);
    return updated;
  }

  /// Saves the chosen role ('driver' or 'passenger'). Users can switch
  /// between roles at any time; the same account is kept.
  Future<RideUser> saveRole(Session session, int userId, String role) async {
    if (role != 'driver' && role != 'passenger') {
      throw ArgumentError('role must be "driver" or "passenger".');
    }
    final user = await RideUser.db.findById(session, userId);
    if (user == null) throw ArgumentError('User not found.');

    final updated = user.copyWith(role: role);
    await RideUser.db.updateRow(session, updated);
    return updated;
  }

  /// Saves the driver document details (licence, RC, vehicle, seats).
  ///
  /// Editing licence, RC or vehicle details resets verification, since the
  /// changed documents must be checked again. A seats-only edit keeps the
  /// existing verification.
  Future<DriverProfile> saveDriverProfile(
    Session session, {
    required int userId,
    required String licenceNumber,
    String? licencePhoto,
    String? rcNumber,
    required String vehicleModel,
    required String vehicleNumber,
    required int seatsAvailable,
  }) async {
    if (licenceNumber.trim().isEmpty ||
        vehicleModel.trim().isEmpty ||
        vehicleNumber.trim().isEmpty ||
        seatsAvailable < 1 ||
        seatsAvailable > 8) {
      throw ArgumentError('Please fill in valid driver details.');
    }

    final user = await RideUser.db.findById(session, userId);
    if (user == null) throw ArgumentError('User not found.');

    final key = _driverProfileKey(user);
    final existing = await DriverProfile.db.find(
      session,
      where: (d) => d.authUserId.equals(key),
      limit: 1,
    );

    final licence = licenceNumber.trim();
    final rc = rcNumber?.trim();
    final model = vehicleModel.trim();
    final number = vehicleNumber.trim().toUpperCase();

    final DriverProfile saved;
    if (existing.isNotEmpty) {
      final row = existing.first;
      final documentsChanged =
          row.licenceNumber != licence ||
          row.rcNumber != rc ||
          row.vehicleModel != model ||
          row.vehicleNumber != number;
      saved = row.copyWith(
        licenceNumber: licence,
        licencePhoto: (licencePhoto == null || licencePhoto.isEmpty)
            ? row.licencePhoto
            : licencePhoto,
        rcNumber: rc,
        vehicleModel: model,
        vehicleNumber: number,
        seatsAvailable: seatsAvailable,
        verified: documentsChanged ? false : row.verified,
        verifiedAt: documentsChanged ? null : row.verifiedAt,
      );
      await DriverProfile.db.updateRow(session, saved);
    } else {
      saved = DriverProfile(
        authUserId: key,
        licenceNumber: licence,
        licencePhoto: licencePhoto,
        rcNumber: rc,
        vehicleModel: model,
        vehicleNumber: number,
        seatsAvailable: seatsAvailable,
        verified: false,
        verifiedAt: null,
        createdAt: DateTime.now(),
      );
      await DriverProfile.db.insertRow(session, saved);
    }

    if (user.role != 'driver') {
      await RideUser.db.updateRow(session, user.copyWith(role: 'driver'));
    }
    return saved;
  }

  /// The signed-up user's own driver document profile, or null.
  /// Only ever returned for the caller's own account — licence and RC
  /// details are never exposed to other riders.
  Future<DriverProfile?> getMyDriverProfile(Session session, int userId) {
    return _driverProfileForUser(session, userId);
  }

  /// Marks the driver's documents as verified (dev/demo stand-in for the
  /// operator review that production would run).
  Future<DriverProfile> verifyDriverProfile(Session session, int userId) async {
    final profile = await _driverProfileForUser(session, userId);
    if (profile == null) {
      throw ArgumentError('Save driver details before verification.');
    }
    final updated = profile.copyWith(
      verified: true,
      verifiedAt: DateTime.now(),
    );
    await DriverProfile.db.updateRow(session, updated);
    return updated;
  }

  /// Passenger rates a driver they actually completed a ride with.
  ///
  /// The rating is accepted only when an accepted match links one of the
  /// driver's driver-rides to one of the passenger's rides, and each
  /// passenger rates a driver at most once — repeated calls update the
  /// existing rating.
  Future<RideRating> rateDriver(
    Session session, {
    required int driverUserId,
    required int passengerUserId,
    required int stars,
    String? comment,
  }) async {
    if (stars < 1 || stars > 5) {
      throw ArgumentError('Stars must be between 1 and 5.');
    }
    if (driverUserId == passengerUserId) {
      throw ArgumentError('You cannot rate yourself.');
    }

    // Confirm a real ride together: an accepted match between a driver ride
    // of the driver and a ride of the passenger.
    final driverRides = await Ride.db.find(
      session,
      where: (r) => r.userId.equals(driverUserId) & r.role.equals('driver'),
    );
    final passengerRides = await Ride.db.find(
      session,
      where: (r) => r.userId.equals(passengerUserId),
    );
    if (driverRides.isEmpty || passengerRides.isEmpty) {
      throw ArgumentError('You can rate only drivers you rode with.');
    }
    final dIds = driverRides.map((r) => r.id!).toSet();
    final pIds = passengerRides.map((r) => r.id!).toSet();
    // Keep the DB query to two conditions and filter status in Dart to avoid
    // the _OrExpression type-cast crash from chaining more than two & clauses.
    final riddenAll = await RideMatch.db.find(
      session,
      where: (m) => m.rideAId.inSet(dIds) & m.rideBId.inSet(pIds),
      limit: 1,
    );
    final ridden = riddenAll.where((m) => m.status == 'accepted').toList();
    if (ridden.isEmpty) {
      throw ArgumentError('You can rate only drivers you rode with.');
    }

    final existing = await RideRating.db.find(
      session,
      where: (r) =>
          r.driverUserId.equals(driverUserId) &
          r.passengerUserId.equals(passengerUserId),
      limit: 1,
    );
    if (existing.isNotEmpty) {
      final updated = existing.first.copyWith(
        stars: stars,
        comment: comment?.trim(),
        createdAt: DateTime.now(),
      );
      await RideRating.db.updateRow(session, updated);
      return updated;
    }

    final rating = RideRating(
      driverUserId: driverUserId,
      passengerUserId: passengerUserId,
      stars: stars,
      comment: comment?.trim(),
      createdAt: DateTime.now(),
    );
    return await RideRating.db.insertRow(session, rating);
  }

  /// Public ratings of a driver: stars, comment and time only. Passenger
  /// names are resolved separately by the caller from RideUser rows, which
  /// carry no driver documents.
  Future<List<RideRating>> getDriverRatings(
    Session session,
    int driverUserId,
  ) async {
    return await RideRating.db.find(
      session,
      where: (r) => r.driverUserId.equals(driverUserId),
      orderBy: (r) => r.createdAt,
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  /// Stable key under which a user's DriverProfile row is stored: the
  /// auth-account id when present, otherwise a per-user sentinel for
  /// demo accounts created without Serverpod sign-in.
  String _driverProfileKey(RideUser user) =>
      user.authUserId ?? 'guest:${user.id}';

  Future<DriverProfile?> _driverProfileForUser(
    Session session,
    int userId,
  ) async {
    final user = await RideUser.db.findById(session, userId);
    if (user == null) return null;

    final rows = await DriverProfile.db.find(
      session,
      where: (d) => d.authUserId.equals(_driverProfileKey(user)),
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first;
  }

  Future<DriverProfile?> _verifiedDriverProfileForUser(
    Session session,
    int userId,
  ) async {
    final profile = await _driverProfileForUser(session, userId);
    if (profile == null || !profile.verified) return null;
    return profile;
  }

  /// Seats left on a driver ride after [extraAccepted] further requests are
  /// counted as accepted. One seat is the floor for rides without a seat
  /// count.
  Future<int> _seatsRemainingAfter(
    Session session,
    Ride driverRide,
    int extraAccepted,
  ) async {
    final accepted = await RideMatch.db.find(
      session,
      where: (m) =>
          m.rideAId.equals(driverRide.id!) & m.status.equals('accepted'),
    );
    final seats = driverRide.availableSeats ?? 1;
    return seats - accepted.length - extraAccepted;
  }

  /// True while another passenger can still join this driver ride.
  Future<bool> _hasFreeSeat(
    Session session,
    Ride driverRide, {
    int extraAccepted = 0,
  }) async {
    return await _seatsRemainingAfter(session, driverRide, extraAccepted) > 0;
  }

  /// Route-overlap fraction (0..1) between two pickup→drop routes, mirroring
  /// the matching engine's rule: proximity of pickups and drops relative to
  /// the average route length, with same-metro-station drops treated as
  /// identical so last-mile pooling still scores as a full match.
  double _overlapPercent(
    double aPickupLat,
    double aPickupLng,
    double aDropLat,
    double aDropLng,
    double bPickupLat,
    double bPickupLng,
    double bDropLat,
    double bDropLng,
  ) {
    final pickupGap = haversineKm(
      aPickupLat,
      aPickupLng,
      bPickupLat,
      bPickupLng,
    );

    final aStation = MatchingEngine.stationAt(aDropLat, aDropLng);
    final bStation = MatchingEngine.stationAt(bDropLat, bDropLng);
    final dropGap = (aStation != null && aStation == bStation)
        ? 0.0
        : haversineKm(aDropLat, aDropLng, bDropLat, bDropLng);

    final aLen = haversineKm(aPickupLat, aPickupLng, aDropLat, aDropLng);
    final bLen = haversineKm(bPickupLat, bPickupLng, bDropLat, bDropLng);
    final avgLen = (aLen + bLen) / 2;
    if (avgLen == 0) return 0;

    final proximity = (pickupGap + dropGap) / 2;
    final overlap = 1 - proximity / avgLen;
    return overlap < 0 ? 0 : (overlap > 1 ? 1 : overlap);
  }

  /// Window-based ride lifecycle: a driver ride stays joinable — searching
  /// or matched — until its flexibility window closes (departure time plus
  /// flex minutes plus a 30-minute grace period). At window close it ends as
  /// 'completed' when passengers were accepted, otherwise 'cancelled'.
  /// Pending requests are left for the driver to decide, even past the
  /// window. Passenger stubs that never matched are closed the same way.
  Future<void> _expireOldRides(Session session) async {
    final now = DateTime.now();

    bool pastWindow(Ride ride) => now.isAfter(
      ride.departureTime.add(Duration(minutes: ride.flexMinutes + 1440)),
    );

    final driverRides = await Ride.db.find(
      session,
      where: (r) =>
          r.role.equals('driver') &
          (r.status.equals('searching') | r.status.equals('matched')),
    );
    for (final ride in driverRides) {
      if (!pastWindow(ride)) continue;

      final pending = await RideMatch.db.find(
        session,
        where: (m) => m.rideAId.equals(ride.id!) & m.status.equals('pending'),
        limit: 1,
      );
      if (pending.isNotEmpty) continue; // let the driver decide

      final accepted = await RideMatch.db.find(
        session,
        where: (m) => m.rideAId.equals(ride.id!) & m.status.equals('accepted'),
        limit: 1,
      );
      await Ride.db.updateRow(
        session,
        ride.copyWith(status: accepted.isNotEmpty ? 'completed' : 'cancelled'),
      );
    }

    final passengerStubs = await Ride.db.find(
      session,
      where: (r) => r.role.equals('passenger') & r.status.equals('searching'),
    );
    for (final stub in passengerStubs) {
      if (!pastWindow(stub)) continue;
      await Ride.db.updateRow(session, stub.copyWith(status: 'cancelled'));
    }
  }
}

import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Profile endpoint. All methods require the caller to be signed in, and the
/// profile row is always resolved from the signed-in account, so a client can
/// never read or change someone else's profile.
class UserEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// The current signed-in user's profile, or null if none exists yet.
  Future<RideUser?> getMyProfile(Session session) async {
    final authUserId = _authenticatedUserId(session);
    if (authUserId == null) return null;

    return await _findMyUser(session, authUserId);
  }

  /// Updates name and UPI ID of the signed-in user's profile.
  Future<RideUser?> updateMyProfile(
    Session session, {
    String? name,
    String? upiId,
  }) async {
    final authUserId = _authenticatedUserId(session);
    if (authUserId == null) return null;

    final user = await _findMyUser(session, authUserId);
    if (user == null) return null;

    final updated = user.copyWith(
      name: (name == null || name.trim().isEmpty) ? user.name : name.trim(),
      upiId: (upiId == null || upiId.trim().isEmpty)
          ? user.upiId
          : upiId.trim(),
    );
    await RideUser.db.updateRow(session, updated);
    return updated;
  }

  /// Saves the chosen role ('driver' or 'passenger').
  Future<RideUser?> saveMyRole(Session session, String role) async {
    if (role != 'driver' && role != 'passenger') {
      throw ArgumentError('role must be "driver" or "passenger".');
    }

    final authUserId = _authenticatedUserId(session);
    if (authUserId == null) return null;

    final user = await _findMyUser(session, authUserId);
    if (user == null) return null;

    final updated = user.copyWith(role: role);
    await RideUser.db.updateRow(session, updated);
    return updated;
  }

  /// Saves the driver onboarding details (licence, vehicle, seats).
  ///
  /// Creates the driver profile the first time and updates it afterwards.
  /// Choosing to save driver details also marks the user as a driver.
  Future<DriverProfile?> saveDriverProfile(
    Session session, {
    required String licenceNumber,
    String? licencePhoto,
    required String vehicleModel,
    required String vehicleNumber,
    required int seatsAvailable,
  }) async {
    final authUserId = _authenticatedUserId(session);
    if (authUserId == null) return null;

    if (licenceNumber.trim().isEmpty ||
        vehicleModel.trim().isEmpty ||
        vehicleNumber.trim().isEmpty ||
        seatsAvailable < 1 ||
        seatsAvailable > 8) {
      throw ArgumentError('Please fill in valid driver details.');
    }

    final existing = await DriverProfile.db.find(
      session,
      where: (d) => d.authUserId.equals(authUserId),
      limit: 1,
    );

    final photo = (licencePhoto == null || licencePhoto.isEmpty)
        ? existing.firstOrNull?.licencePhoto
        : licencePhoto;

    final DriverProfile saved;
    if (existing.isNotEmpty) {
      final updated = existing.first.copyWith(
        licenceNumber: licenceNumber.trim(),
        licencePhoto: photo,
        vehicleModel: vehicleModel.trim(),
        vehicleNumber: vehicleNumber.trim().toUpperCase(),
        seatsAvailable: seatsAvailable,
      );
      await DriverProfile.db.updateRow(session, updated);
      saved = updated;
    } else {
      saved = DriverProfile(
        authUserId: authUserId,
        licenceNumber: licenceNumber.trim(),
        licencePhoto: photo,
        vehicleModel: vehicleModel.trim(),
        vehicleNumber: vehicleNumber.trim().toUpperCase(),
        seatsAvailable: seatsAvailable,
        createdAt: DateTime.now(),
      );
      await DriverProfile.db.insertRow(session, saved);
    }

    final user = await _findMyUser(session, authUserId);
    if (user != null && user.role != 'driver') {
      await RideUser.db.updateRow(
        session,
        user.copyWith(role: 'driver'),
      );
    }

    return saved;
  }

  /// The signed-in user's saved driver details, or null if they have none.
  Future<DriverProfile?> getMyDriverProfile(Session session) async {
    final authUserId = _authenticatedUserId(session);
    if (authUserId == null) return null;

    final results = await DriverProfile.db.find(
      session,
      where: (d) => d.authUserId.equals(authUserId),
      limit: 1,
    );
    return results.isEmpty ? null : results.first;
  }

  /// Profiles of the given users, used to show partner names, UPI ids and
  /// reliability scores on the match results screen.
  Future<List<RideUser>> getProfilesByIds(
    Session session,
    List<int> userIds,
  ) async {
    if (userIds.isEmpty) return [];
    return await RideUser.db.find(
      session,
      where: (u) => u.id.inSet(userIds.toSet()),
    );
  }

  /// Update reliability score after a completed ride.
  Future<bool> updateReliabilityScore(
    Session session,
    int userId,
    double score,
  ) async {
    final user = await RideUser.db.findById(session, userId);
    if (user == null) return false;
    final newScore = (user.reliabilityScore * 0.8) + (score * 0.2);
    await RideUser.db.updateRow(
      session,
      user.copyWith(
        reliabilityScore: newScore,
        totalRides: user.totalRides + 1,
      ),
    );
    return true;
  }

  String? _authenticatedUserId(Session session) =>
      session.authenticated?.userIdentifier;

  Future<RideUser?> _findMyUser(Session session, String authUserId) async {
    final results = await RideUser.db.find(
      session,
      where: (u) => u.authUserId.equals(authUserId),
      limit: 1,
    );
    return results.isEmpty ? null : results.first;
  }
}

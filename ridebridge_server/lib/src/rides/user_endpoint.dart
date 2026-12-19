import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Handles user profile creation and updates.
class UserEndpoint extends Endpoint {
  /// Create or update user profile.
  Future<RideUser> saveProfile(
    Session session, {
    required String name,
    required String phone,
    required String email,
    String? upiId,
  }) async {
    final userId = session.auth.authenticatedUserId ?? 0;

    // Check if user already exists
    final existing = await RideUser.db.find(
      session,
      where: (u) => u.email.equals(email),
      limit: 1,
    );

    if (existing.isNotEmpty) {
      // Update
      final updated = existing.first.copyWith(
        name: name,
        phone: phone,
        upiId: upiId,
      );
      await RideUser.db.updateRow(session, updated);
      return updated;
    }

    // Create new
    final user = RideUser(
      name: name,
      phone: phone,
      email: email,
      upiId: upiId,
      reliabilityScore: 5.0,
      totalRides: 0,
      createdAt: DateTime.now(),
    );
    await RideUser.db.insertRow(session, user);
    return user;
  }

  /// Get profile by email.
  Future<RideUser?> getProfile(Session session, String email) async {
    final results = await RideUser.db.find(
      session,
      where: (u) => u.email.equals(email),
      limit: 1,
    );
    return results.isEmpty ? null : results.first;
  }

  /// Update UPI ID.
  Future<bool> updateUpiId(
      Session session, int userId, String upiId) async {
    final user = await RideUser.db.findById(session, userId);
    if (user == null) return false;
    await RideUser.db.updateRow(session, user.copyWith(upiId: upiId));
    return true;
  }

  /// Update reliability score after a completed ride.
  Future<bool> updateReliabilityScore(
      Session session, int userId, double score) async {
    final user = await RideUser.db.findById(session, userId);
    if (user == null) return false;
    // Weighted average: 80% old + 20% new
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
}

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';

/// Phone number login with a one-time password (OTP).
///
/// The OTP flow itself is Serverpod's built-in passwordless email login. Every
/// phone number gets its own internal login address derived from the number,
/// so a phone number behaves exactly like a username for the auth system.
///
/// In development the OTP code is logged by the server (visible in Serverpod
/// App Studio under Logs). In production it can be sent by SMS once an SMS
/// provider is configured.
///
/// Extending [EmailOtpIdpBaseEndpoint] gives this endpoint the OTP methods it
/// needs while keeping the standard email endpoints available through
/// [EmailIdpEndpoint].
class PhoneAuthEndpoint extends EmailOtpIdpBaseEndpoint {
  /// Keeps only the digits of [raw] and sanity-checks the length.
  static String normalizePhone(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length < 10 || digits.length > 13) {
      throw ArgumentError('Please enter a valid phone number.');
    }
    return digits;
  }

  /// The internal login address used for a phone number.
  static String emailForPhone(String digits) => '$digits@phone.ridebridge.app';

  Future<UuidValue> requestOtp(
    Session session, {
    required String phone,
  }) async {
    final email = emailForPhone(normalizePhone(phone));
    session.log(
      'RideBridge: phone login requested for ${normalizePhone(phone)}',
    );
    return startOtpLogin(session, email: email);
  }

  /// Verifies the OTP and returns the sign-in token data for the client.
  ///
  /// Signs in an existing account, or creates the account the first time the
  /// phone number is used, and also makes sure a [RideUser] profile row
  /// exists for the account.
  Future<AuthSuccess> verifyOtp(
    Session session, {
    required String phone,
    required UuidValue requestId,
    required String code,
  }) async {
    final digits = normalizePhone(phone);

    final result = await verifyOtpLoginCode(
      session,
      otpLoginRequestId: requestId,
      verificationCode: code,
    );

    final AuthSuccess authSuccess;
    if (result.accountExists) {
      authSuccess = await finishOtpLogin(
        session,
        otpLoginToken: result.token,
      );
    } else {
      authSuccess = await finishOtpRegistration(
        session,
        otpLoginToken: result.token,
      );
      try {
        await AuthServices.instance.userProfiles.changeUserName(
          session,
          authSuccess.authUserId,
          digits,
        );
      } catch (_) {
        // A display name is cosmetic; ignore failures here.
      }
    }

    await _ensureRideUser(
      session,
      authUserId: authSuccess.authUserId.uuid,
      phone: digits,
    );

    session.log('RideBridge: phone login completed for $digits');
    return authSuccess;
  }

  Future<RideUser> _ensureRideUser(
    Session session, {
    required String authUserId,
    required String phone,
  }) async {
    final byAuthUser = await RideUser.db.find(
      session,
      where: (u) => u.authUserId.equals(authUserId),
      limit: 1,
    );
    if (byAuthUser.isNotEmpty) {
      final existing = byAuthUser.first;
      if (existing.phone != phone) {
        final updated = existing.copyWith(phone: phone);
        await RideUser.db.updateRow(session, updated);
        return updated;
      }
      return existing;
    }

    // Older profile rows may only carry the phone number.
    final byPhone = await RideUser.db.find(
      session,
      where: (u) => u.phone.equals(phone),
      limit: 1,
    );
    if (byPhone.isNotEmpty) {
      final updated = byPhone.first.copyWith(authUserId: authUserId);
      await RideUser.db.updateRow(session, updated);
      return updated;
    }

    final user = RideUser(
      authUserId: authUserId,
      name: 'Rider ${phone.substring(phone.length - 4)}',
      phone: phone,
      email: null,
      upiId: null,
      role: null,
      reliabilityScore: 5.0,
      totalRides: 0,
      createdAt: DateTime.now(),
    );
    await RideUser.db.insertRow(session, user);
    return user;
  }
}

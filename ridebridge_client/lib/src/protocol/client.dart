/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:ridebridge_client/src/protocol/greetings/greeting.dart'
    as _iei0b1ew;
import 'package:ridebridge_client/src/protocol/rides/driver_profile.dart'
    as _ic04i7z7;
import 'package:ridebridge_client/src/protocol/rides/fare_result.dart'
    as _ig89l8iu;
import 'package:ridebridge_client/src/protocol/rides/group_plan.dart'
    as _ixrzqidr;
import 'package:ridebridge_client/src/protocol/rides/rescue_result.dart'
    as _iyrhssm1;
import 'package:ridebridge_client/src/protocol/rides/ride.dart' as _i5hljgy8;
import 'package:ridebridge_client/src/protocol/rides/ride_match.dart'
    as _ibpwrue2;
import 'package:ridebridge_client/src/protocol/rides/ride_rating.dart'
    as _i4wgz2ok;
import 'package:ridebridge_client/src/protocol/rides/ride_user.dart'
    as _iri47bt8;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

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
/// {@category Endpoint}
class EndpointPhoneAuth extends _iaic.EndpointEmailOtpIdpBase {
  EndpointPhoneAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'phoneAuth';

  _ida.Future<_isc.UuidValue> requestOtp({required String phone}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'phoneAuth',
        'requestOtp',
        {'phone': phone},
      );

  /// Verifies the OTP and returns the sign-in token data for the client.
  ///
  /// Signs in an existing account, or creates the account the first time the
  /// phone number is used, and also makes sure a [RideUser] profile row
  /// exists for the account.
  _ida.Future<_iacc.AuthSuccess> verifyOtp({
    required String phone,
    required _isc.UuidValue requestId,
    required String code,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'phoneAuth',
    'verifyOtp',
    {
      'phone': phone,
      'requestId': requestId,
      'code': code,
    },
  );

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'phoneAuth',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'phoneAuth',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'phoneAuth',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'phoneAuth',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'phoneAuth',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'phoneAuth',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'phoneAuth',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'phoneAuth',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'phoneAuth',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'phoneAuth',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'phoneAuth',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'phoneAuth',
    'hasAccount',
    {},
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_iei0b1ew.Greeting> hello(String name) =>
      caller.callServerEndpoint<_iei0b1ew.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Fare endpoint. The money between two matched riders is always exactly
/// fuel + toll: RideBridge adds no surge, no waiting fee and no cut.
/// {@category Endpoint}
class EndpointFare extends _isc.EndpointRef {
  EndpointFare(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'fare';

  /// Calculate the proportional fare split.
  ///
  /// Cost cap: totalCost == fuelCost + tollAmount, always. fuelCost includes
  /// shared fuel, each person's solo fuel and the detour fuel the passenger
  /// caused, all at the real fuel price and mileage.
  _ida.Future<_ig89l8iu.FareResult> calculateFare({
    required double totalDistKmA,
    required double totalDistKmB,
    required double sharedKm,
    required double detourKmForB,
    required double fuelPricePerLitre,
    required double mileageKmpl,
    required double tollAmount,
  }) => caller.callServerEndpoint<_ig89l8iu.FareResult>(
    'fare',
    'calculateFare',
    {
      'totalDistKmA': totalDistKmA,
      'totalDistKmB': totalDistKmB,
      'sharedKm': sharedKm,
      'detourKmForB': detourKmForB,
      'fuelPricePerLitre': fuelPricePerLitre,
      'mileageKmpl': mileageKmpl,
      'tollAmount': tollAmount,
    },
  );

  /// Generate UPI deep link.
  _ida.Future<String> generateUpiLink({
    required String upiId,
    required String payeeName,
    required double amount,
  }) => caller.callServerEndpoint<String>(
    'fare',
    'generateUpiLink',
    {
      'upiId': upiId,
      'payeeName': payeeName,
      'amount': amount,
    },
  );

  /// Store fare to match record.
  _ida.Future<_ibpwrue2.RideMatch> saveFareToMatch({
    required int rideAId,
    required int rideBId,
    required double overlapPercent,
    required double matchScore,
    required double fareTotal,
    required double shareA,
    required double shareB,
    required double tollAmount,
    required double detourKm,
  }) => caller.callServerEndpoint<_ibpwrue2.RideMatch>(
    'fare',
    'saveFareToMatch',
    {
      'rideAId': rideAId,
      'rideBId': rideBId,
      'overlapPercent': overlapPercent,
      'matchScore': matchScore,
      'fareTotal': fareTotal,
      'shareA': shareA,
      'shareB': shareB,
      'tollAmount': tollAmount,
      'detourKm': detourKm,
    },
  );
}

/// Smart Group Route Optimizer endpoint.
///
/// Instead of pairing two riders, this collects one driver and up to three
/// passengers heading the same way (limited by available seats), computes
/// the pickup and drop sequence that adds the least extra distance, and
/// charges each rider per route segment through the fair-fare engine. Every
/// passenger sees an individual fare; the plan totals exactly fuel + toll.
/// {@category Endpoint}
class EndpointGroup extends _isc.EndpointRef {
  EndpointGroup(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'group';

  /// Builds a group plan for the given ride when it is a driver ride, or for
  /// the latest searching driver ride otherwise. Throws when no driver ride
  /// is available, which the app treats as "use demo data".
  _ida.Future<_ixrzqidr.GroupPlan> getGroupPlan(int? rideId) =>
      caller.callServerEndpoint<_ixrzqidr.GroupPlan>(
        'group',
        'getGroupPlan',
        {'rideId': rideId},
      );
}

/// No-authentication endpoints used by the hackathon demo flow.
///
/// These endpoints identify users by their phone number rather than a
/// Serverpod auth session, so the app works without an email/password sign-in.
/// A real production app would add phone OTP verification here.
/// {@category Endpoint}
class EndpointGuest extends _isc.EndpointRef {
  EndpointGuest(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'guest';

  /// Register or retrieve a user by phone number.
  ///
  /// If a RideUser with this phone already exists it is returned as-is
  /// (idempotent). Otherwise a new row is created. The returned id is what
  /// the app stores in SharedPreferences as the persistent user identity.
  _ida.Future<_iri47bt8.RideUser> registerUser(
    String name,
    String phone,
  ) => caller.callServerEndpoint<_iri47bt8.RideUser>(
    'guest',
    'registerUser',
    {
      'name': name,
      'phone': phone,
    },
  );

  /// Post a driver ride without requiring a Serverpod auth session.
  ///
  /// Uses [userId] (the int primary key from [registerUser]) to identify
  /// the driver. Gated on driver document verification: a ride can only be
  /// published by a driver whose licence and vehicle details have been
  /// verified.
  _ida.Future<_i5hljgy8.Ride> postRideAsUser({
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
  }) => caller.callServerEndpoint<_i5hljgy8.Ride>(
    'guest',
    'postRideAsUser',
    {
      'userId': userId,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'pickupAddress': pickupAddress,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'dropAddress': dropAddress,
      'rideType': rideType,
      'availableSeats': availableSeats,
      'departureTime': departureTime,
      'flexMinutes': flexMinutes,
      'isRecurring': isRecurring,
      'recurringDays': recurringDays,
    },
  );

  /// All active driver posts (seats still free, flex window still open).
  _ida.Future<List<_i5hljgy8.Ride>> getDriverPosts() =>
      caller.callServerEndpoint<List<_i5hljgy8.Ride>>(
        'guest',
        'getDriverPosts',
        {},
      );

  /// Latest active ride for a user (searching or matched).
  ///
  /// Prefers the user's own driver post so the Home screen can route a
  /// driver straight back to the waiting screen, even if the same user also
  /// has passenger ride stubs.
  _ida.Future<_i5hljgy8.Ride?> getMyRideStatus(int userId) =>
      caller.callServerEndpoint<_i5hljgy8.Ride?>(
        'guest',
        'getMyRideStatus',
        {'userId': userId},
      );

  /// Fetch a single ride by id (used to resolve a match's passenger ride).
  _ida.Future<_i5hljgy8.Ride?> getRideById(int rideId) =>
      caller.callServerEndpoint<_i5hljgy8.Ride?>(
        'guest',
        'getRideById',
        {'rideId': rideId},
      );

  /// Passenger requests to join a driver's ride (no-auth version).
  ///
  /// The passenger supplies their OWN pickup and drop points, so the server
  /// can measure how much of the driver's route is actually shared, reject
  /// requests whose routes barely overlap, and later split the fare by
  /// shared/solo/detour kilometres instead of an even 50/50.
  _ida.Future<_ibpwrue2.RideMatch> requestRide({
    required int passengerUserId,
    required int driverRideId,
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    required double dropLat,
    required double dropLng,
    required String dropAddress,
    int? flexMinutes,
  }) => caller.callServerEndpoint<_ibpwrue2.RideMatch>(
    'guest',
    'requestRide',
    {
      'passengerUserId': passengerUserId,
      'driverRideId': driverRideId,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'pickupAddress': pickupAddress,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'dropAddress': dropAddress,
      'flexMinutes': flexMinutes,
    },
  );

  /// All pending passenger requests on a driver's rides.
  ///
  /// Includes rides already 'matched' (first passenger accepted) so the
  /// driver can keep accepting further requests until the seats run out.
  _ida.Future<List<_ibpwrue2.RideMatch>> getPendingRequestsForDriver(
    int driverUserId,
  ) => caller.callServerEndpoint<List<_ibpwrue2.RideMatch>>(
    'guest',
    'getPendingRequestsForDriver',
    {'driverUserId': driverUserId},
  );

  /// Passenger polls — returns their latest match for a given driver ride.
  _ida.Future<_ibpwrue2.RideMatch?> getRequestStatus({
    required int passengerUserId,
    required int driverRideId,
  }) => caller.callServerEndpoint<_ibpwrue2.RideMatch?>(
    'guest',
    'getRequestStatus',
    {
      'passengerUserId': passengerUserId,
      'driverRideId': driverRideId,
    },
  );

  /// The passenger's own ride stub for a request on a given driver post.
  /// Returned to the passenger when a driver accepts, so the fare split is
  /// computed from the passenger's real pickup/drop route.
  _ida.Future<_i5hljgy8.Ride?> getRequestRide({
    required int passengerUserId,
    required int driverRideId,
  }) => caller.callServerEndpoint<_i5hljgy8.Ride?>(
    'guest',
    'getRequestRide',
    {
      'passengerUserId': passengerUserId,
      'driverRideId': driverRideId,
    },
  );

  /// Driver accepts a passenger request (no-auth version).
  ///
  /// The fare is split by route geometry, not 50/50: shared kilometres are
  /// halved, each side pays the fuel for its own solo kilometres, and the
  /// passenger pays for the detour driven to collect them. Defaults are
  /// ₹103/L fuel and 15 km/L mileage, matching the fare split screen.
  _ida.Future<_ibpwrue2.RideMatch> acceptRequest(int matchId) =>
      caller.callServerEndpoint<_ibpwrue2.RideMatch>(
        'guest',
        'acceptRequest',
        {'matchId': matchId},
      );

  /// Driver rejects a passenger request.
  _ida.Future<bool> rejectRequest(int matchId) =>
      caller.callServerEndpoint<bool>(
        'guest',
        'rejectRequest',
        {'matchId': matchId},
      );

  /// Get a passenger's RideUser profile by their id.
  _ida.Future<_iri47bt8.RideUser?> getUserById(int userId) =>
      caller.callServerEndpoint<_iri47bt8.RideUser?>(
        'guest',
        'getUserById',
        {'userId': userId},
      );

  /// Find or create the RideUser row for a phone number.
  ///
  /// Used right after phone OTP login, where the auth account exists but the
  /// profile row may not have been created yet.
  _ida.Future<_iri47bt8.RideUser> ensureUserByPhone(String phone) =>
      caller.callServerEndpoint<_iri47bt8.RideUser>(
        'guest',
        'ensureUserByPhone',
        {'phone': phone},
      );

  /// Updates the editable parts of a profile: name, email, emergency contact,
  /// profile photo URL, college/company ID and UPI id.
  _ida.Future<_iri47bt8.RideUser> saveProfile({
    required int userId,
    String? name,
    String? email,
    String? emergencyContact,
    String? photoUrl,
    String? collegeCompanyId,
    String? upiId,
  }) => caller.callServerEndpoint<_iri47bt8.RideUser>(
    'guest',
    'saveProfile',
    {
      'userId': userId,
      'name': name,
      'email': email,
      'emergencyContact': emergencyContact,
      'photoUrl': photoUrl,
      'collegeCompanyId': collegeCompanyId,
      'upiId': upiId,
    },
  );

  /// Saves the chosen role ('driver' or 'passenger'). Users can switch
  /// between roles at any time; the same account is kept.
  _ida.Future<_iri47bt8.RideUser> saveRole(
    int userId,
    String role,
  ) => caller.callServerEndpoint<_iri47bt8.RideUser>(
    'guest',
    'saveRole',
    {
      'userId': userId,
      'role': role,
    },
  );

  /// Saves the driver document details (licence, RC, vehicle, seats).
  ///
  /// Editing licence, RC or vehicle details resets verification, since the
  /// changed documents must be checked again. A seats-only edit keeps the
  /// existing verification.
  _ida.Future<_ic04i7z7.DriverProfile> saveDriverProfile({
    required int userId,
    required String licenceNumber,
    String? licencePhoto,
    String? rcNumber,
    required String vehicleModel,
    required String vehicleNumber,
    required int seatsAvailable,
  }) => caller.callServerEndpoint<_ic04i7z7.DriverProfile>(
    'guest',
    'saveDriverProfile',
    {
      'userId': userId,
      'licenceNumber': licenceNumber,
      'licencePhoto': licencePhoto,
      'rcNumber': rcNumber,
      'vehicleModel': vehicleModel,
      'vehicleNumber': vehicleNumber,
      'seatsAvailable': seatsAvailable,
    },
  );

  /// The signed-up user's own driver document profile, or null.
  /// Only ever returned for the caller's own account — licence and RC
  /// details are never exposed to other riders.
  _ida.Future<_ic04i7z7.DriverProfile?> getMyDriverProfile(int userId) =>
      caller.callServerEndpoint<_ic04i7z7.DriverProfile?>(
        'guest',
        'getMyDriverProfile',
        {'userId': userId},
      );

  /// Marks the driver's documents as verified (dev/demo stand-in for the
  /// operator review that production would run).
  _ida.Future<_ic04i7z7.DriverProfile> verifyDriverProfile(int userId) =>
      caller.callServerEndpoint<_ic04i7z7.DriverProfile>(
        'guest',
        'verifyDriverProfile',
        {'userId': userId},
      );

  /// Passenger rates a driver they actually completed a ride with.
  ///
  /// The rating is accepted only when an accepted match links one of the
  /// driver's driver-rides to one of the passenger's rides, and each
  /// passenger rates a driver at most once — repeated calls update the
  /// existing rating.
  _ida.Future<_i4wgz2ok.RideRating> rateDriver({
    required int driverUserId,
    required int passengerUserId,
    required int stars,
    String? comment,
  }) => caller.callServerEndpoint<_i4wgz2ok.RideRating>(
    'guest',
    'rateDriver',
    {
      'driverUserId': driverUserId,
      'passengerUserId': passengerUserId,
      'stars': stars,
      'comment': comment,
    },
  );

  /// Public ratings of a driver: stars, comment and time only. Passenger
  /// names are resolved separately by the caller from RideUser rows, which
  /// carry no driver documents.
  _ida.Future<List<_i4wgz2ok.RideRating>> getDriverRatings(int driverUserId) =>
      caller.callServerEndpoint<List<_i4wgz2ok.RideRating>>(
        'guest',
        'getDriverRatings',
        {'driverUserId': driverUserId},
      );
}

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
/// {@category Endpoint}
class EndpointImpact extends _isc.EndpointRef {
  EndpointImpact(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'impact';

  _ida.Future<Map<String, double>> getMyImpact() =>
      caller.callServerEndpoint<Map<String, double>>(
        'impact',
        'getMyImpact',
        {},
      );
}

/// Handles the passenger-request → driver-accept flow and fare computation.
/// {@category Endpoint}
class EndpointMatch extends _isc.EndpointRef {
  EndpointMatch(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'match';

  /// Passenger requests to join a driver's ride.
  ///
  /// Creates a RideMatch row with status='pending'. If the passenger already
  /// has a pending request on this driver ride it returns that existing row
  /// instead of creating a duplicate.
  _ida.Future<_ibpwrue2.RideMatch> requestRide(int driverRideId) =>
      caller.callServerEndpoint<_ibpwrue2.RideMatch>(
        'match',
        'requestRide',
        {'driverRideId': driverRideId},
      );

  /// Passenger polls this to find out if their request was accepted/rejected.
  ///
  /// Returns the latest RideMatch between the passenger's rides and the given
  /// driver ride, or null if none exists.
  _ida.Future<_ibpwrue2.RideMatch?> getMyPendingRequest(int driverRideId) =>
      caller.callServerEndpoint<_ibpwrue2.RideMatch?>(
        'match',
        'getMyPendingRequest',
        {'driverRideId': driverRideId},
      );

  /// Driver polls this to get all pending passenger requests on their rides.
  _ida.Future<List<_ibpwrue2.RideMatch>> getPendingRequests() =>
      caller.callServerEndpoint<List<_ibpwrue2.RideMatch>>(
        'match',
        'getPendingRequests',
        {},
      );

  /// Driver accepts a passenger request.
  ///
  /// Sets status to 'accepted', marks both rides 'matched', computes fare.
  _ida.Future<_ibpwrue2.RideMatch> acceptRequest(int matchId) =>
      caller.callServerEndpoint<_ibpwrue2.RideMatch>(
        'match',
        'acceptRequest',
        {'matchId': matchId},
      );

  /// Driver rejects a passenger request.
  _ida.Future<bool> rejectRequest(int matchId) =>
      caller.callServerEndpoint<bool>(
        'match',
        'rejectRequest',
        {'matchId': matchId},
      );

  _ida.Future<_ibpwrue2.RideMatch> acceptMatch({
    required int rideAId,
    required int rideBId,
    required double overlapPercent,
    required double matchScore,
  }) => caller.callServerEndpoint<_ibpwrue2.RideMatch>(
    'match',
    'acceptMatch',
    {
      'rideAId': rideAId,
      'rideBId': rideBId,
      'overlapPercent': overlapPercent,
      'matchScore': matchScore,
    },
  );

  _ida.Future<bool> rejectMatch(int rideId) => caller.callServerEndpoint<bool>(
    'match',
    'rejectMatch',
    {'rideId': rideId},
  );

  _ida.Future<_ibpwrue2.RideMatch?> getActiveMatch(int rideId) =>
      caller.callServerEndpoint<_ibpwrue2.RideMatch?>(
        'match',
        'getActiveMatch',
        {'rideId': rideId},
      );

  _ida.Future<bool> completeRide(int rideId) => caller.callServerEndpoint<bool>(
    'match',
    'completeRide',
    {'rideId': rideId},
  );
}

/// Ride Rescue endpoint.
///
/// A passenger's confirmed ride can fall through — driver cancels, vehicle
/// breaks down. This endpoint collects every alternative RideBridge can
/// offer (similar carpool, nearby available driver, metro connection, bus,
/// reposting), prices each in rupees and arrival minutes, and names the
/// recommended one so the passenger is never stranded.
/// {@category Endpoint}
class EndpointRescue extends _isc.EndpointRef {
  EndpointRescue(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'rescue';

  /// Cancels the ride and returns the rescue options for its rider.
  _ida.Future<_iyrhssm1.RescueResult> rescueCancelledRide(int rideId) =>
      caller.callServerEndpoint<_iyrhssm1.RescueResult>(
        'rescue',
        'rescueCancelledRide',
        {'rideId': rideId},
      );

  /// Marks a ride cancelled (driver no-show or vehicle unavailable) and
  /// returns it, or null when the ride does not exist.
  _ida.Future<_i5hljgy8.Ride?> cancelRide(int rideId) =>
      caller.callServerEndpoint<_i5hljgy8.Ride?>(
        'rescue',
        'cancelRide',
        {'rideId': rideId},
      );

  /// Rescue options for a ride, compared by cost and arrival time.
  _ida.Future<_iyrhssm1.RescueResult> getRescueOptions(int rideId) =>
      caller.callServerEndpoint<_iyrhssm1.RescueResult>(
        'rescue',
        'getRescueOptions',
        {'rideId': rideId},
      );
}

/// {@category Endpoint}
class EndpointRide extends _isc.EndpointRef {
  EndpointRide(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ride';

  /// Post a new **driver** ride.
  ///
  /// The signed-in user is always the driver. Role is fixed to 'driver' so
  /// passengers never accidentally post a driver ride, and drivers never
  /// accidentally post a passenger request.
  _ida.Future<_i5hljgy8.Ride> postRide({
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
  }) => caller.callServerEndpoint<_i5hljgy8.Ride>(
    'ride',
    'postRide',
    {
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'pickupAddress': pickupAddress,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'dropAddress': dropAddress,
      'rideType': rideType,
      'availableSeats': availableSeats,
      'departureTime': departureTime,
      'flexMinutes': flexMinutes,
      'isRecurring': isRecurring,
      'recurringDays': recurringDays,
    },
  );

  /// All active driver posts visible to passengers.
  ///
  /// Returns every ride with role='driver', status='searching', whose
  /// flexibility window has not yet closed (departureTime + flexMinutes is
  /// still in the future). Auto-expires stale posts as a side effect.
  _ida.Future<List<_i5hljgy8.Ride>> getDriverPosts() =>
      caller.callServerEndpoint<List<_i5hljgy8.Ride>>(
        'ride',
        'getDriverPosts',
        {},
      );

  /// Expire driver posts whose flexibility window has passed.
  ///
  /// A post expires when now > departureTime + flexMinutes. Expired posts are
  /// set to 'cancelled' so they no longer appear to passengers.
  _ida.Future<void> expireOldRides() => caller.callServerEndpoint<void>(
    'ride',
    'expireOldRides',
    {},
  );

  /// Find top 3 matching rides for a given ride ID (used by scoring engine).
  _ida.Future<List<_i5hljgy8.Ride>> findMatches(int rideId) =>
      caller.callServerEndpoint<List<_i5hljgy8.Ride>>(
        'ride',
        'findMatches',
        {'rideId': rideId},
      );

  /// Match scores for a list of candidate ride IDs relative to a base ride.
  _ida.Future<List<double>> getMatchScores(
    int rideId,
    List<int> candidateIds,
  ) => caller.callServerEndpoint<List<double>>(
    'ride',
    'getMatchScores',
    {
      'rideId': rideId,
      'candidateIds': candidateIds,
    },
  );

  /// All rides posted by the signed-in user.
  _ida.Future<List<_i5hljgy8.Ride>> myRides() =>
      caller.callServerEndpoint<List<_i5hljgy8.Ride>>(
        'ride',
        'myRides',
        {},
      );
}

/// Profile endpoint. All methods require the caller to be signed in, and the
/// profile row is always resolved from the signed-in account, so a client can
/// never read or change someone else's profile.
/// {@category Endpoint}
class EndpointUser extends _isc.EndpointRef {
  EndpointUser(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user';

  /// The current signed-in user's profile, or null if none exists yet.
  _ida.Future<_iri47bt8.RideUser?> getMyProfile() =>
      caller.callServerEndpoint<_iri47bt8.RideUser?>(
        'user',
        'getMyProfile',
        {},
      );

  /// Updates name and UPI ID of the signed-in user's profile.
  _ida.Future<_iri47bt8.RideUser?> updateMyProfile({
    String? name,
    String? upiId,
  }) => caller.callServerEndpoint<_iri47bt8.RideUser?>(
    'user',
    'updateMyProfile',
    {
      'name': name,
      'upiId': upiId,
    },
  );

  /// Saves the chosen role ('driver' or 'passenger').
  _ida.Future<_iri47bt8.RideUser?> saveMyRole(String role) =>
      caller.callServerEndpoint<_iri47bt8.RideUser?>(
        'user',
        'saveMyRole',
        {'role': role},
      );

  /// Saves the driver document details (licence, RC, vehicle, seats).
  ///
  /// Editing licence, RC or vehicle details resets verification, since the
  /// changed documents must be checked again; a seats-only edit keeps it.
  /// Saving driver details also marks the user as a driver.
  _ida.Future<_ic04i7z7.DriverProfile?> saveDriverProfile({
    required String licenceNumber,
    String? licencePhoto,
    String? rcNumber,
    required String vehicleModel,
    required String vehicleNumber,
    required int seatsAvailable,
  }) => caller.callServerEndpoint<_ic04i7z7.DriverProfile?>(
    'user',
    'saveDriverProfile',
    {
      'licenceNumber': licenceNumber,
      'licencePhoto': licencePhoto,
      'rcNumber': rcNumber,
      'vehicleModel': vehicleModel,
      'vehicleNumber': vehicleNumber,
      'seatsAvailable': seatsAvailable,
    },
  );

  /// The signed-in user's saved driver details, or null if they have none.
  /// Returned only for the caller's own account; licence and RC details are
  /// never exposed to other riders.
  _ida.Future<_ic04i7z7.DriverProfile?> getMyDriverProfile() =>
      caller.callServerEndpoint<_ic04i7z7.DriverProfile?>(
        'user',
        'getMyDriverProfile',
        {},
      );

  /// Profiles of the given users, used to show partner names, UPI ids and
  /// reliability scores on the match results screen. RideUser rows carry no
  /// driver documents, so this list is safe to expose.
  _ida.Future<List<_iri47bt8.RideUser>> getProfilesByIds(List<int> userIds) =>
      caller.callServerEndpoint<List<_iri47bt8.RideUser>>(
        'user',
        'getProfilesByIds',
        {'userIds': userIds},
      );

  /// Update reliability score after a completed ride.
  _ida.Future<bool> updateReliabilityScore(
    int userId,
    double score,
  ) => caller.callServerEndpoint<bool>(
    'user',
    'updateReliabilityScore',
    {
      'userId': userId,
      'score': score,
    },
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointPhoneAuth phoneAuth = EndpointPhoneAuth(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointFare fare = EndpointFare(this);

  late final EndpointGroup group = EndpointGroup(this);

  late final EndpointGuest guest = EndpointGuest(this);

  late final EndpointImpact impact = EndpointImpact(this);

  late final EndpointMatch match = EndpointMatch(this);

  late final EndpointRescue rescue = EndpointRescue(this);

  late final EndpointRide ride = EndpointRide(this);

  late final EndpointUser user = EndpointUser(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'phoneAuth': phoneAuth,
    'greeting': greeting,
    'fare': fare,
    'group': group,
    'guest': guest,
    'impact': impact,
    'match': match,
    'rescue': rescue,
    'ride': ride,
    'user': user,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}

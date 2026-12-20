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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../auth/phone_auth_endpoint.dart' as _iztnxqg5;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../rides/fare_endpoint.dart' as _ixa73ok1;
import '../rides/group_endpoint.dart' as _i5jkzohl;
import '../rides/guest_endpoint.dart' as _i529aeu8;
import '../rides/impact_endpoint.dart' as _igp356c6;
import '../rides/match_endpoint.dart' as _i5matult;
import '../rides/rescue_endpoint.dart' as _i97lovbm;
import '../rides/ride_endpoint.dart' as _i0vzvy2z;
import '../rides/user_endpoint.dart' as _ieffyyt6;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'phoneAuth': _iztnxqg5.PhoneAuthEndpoint()
        ..initialize(
          server,
          'phoneAuth',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'fare': _ixa73ok1.FareEndpoint()
        ..initialize(
          server,
          'fare',
          null,
        ),
      'group': _i5jkzohl.GroupEndpoint()
        ..initialize(
          server,
          'group',
          null,
        ),
      'guest': _i529aeu8.GuestEndpoint()
        ..initialize(
          server,
          'guest',
          null,
        ),
      'impact': _igp356c6.ImpactEndpoint()
        ..initialize(
          server,
          'impact',
          null,
        ),
      'match': _i5matult.MatchEndpoint()
        ..initialize(
          server,
          'match',
          null,
        ),
      'rescue': _i97lovbm.RescueEndpoint()
        ..initialize(
          server,
          'rescue',
          null,
        ),
      'ride': _i0vzvy2z.RideEndpoint()
        ..initialize(
          server,
          'ride',
          null,
        ),
      'user': _ieffyyt6.UserEndpoint()
        ..initialize(
          server,
          'user',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['phoneAuth'] = _is.EndpointConnector(
      name: 'phoneAuth',
      endpoint: endpoints['phoneAuth']!,
      methodConnectors: {
        'requestOtp': _is.MethodConnector(
          name: 'requestOtp',
          params: {
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .requestOtp(
                    session,
                    phone: params['phone'],
                  ),
        ),
        'verifyOtp': _is.MethodConnector(
          name: 'verifyOtp',
          params: {
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .verifyOtp(
                    session,
                    phone: params['phone'],
                    requestId: params['requestId'],
                    code: params['code'],
                  ),
        ),
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['phoneAuth'] as _iztnxqg5.PhoneAuthEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['fare'] = _is.EndpointConnector(
      name: 'fare',
      endpoint: endpoints['fare']!,
      methodConnectors: {
        'calculateFare': _is.MethodConnector(
          name: 'calculateFare',
          params: {
            'totalDistKmA': _is.ParameterDescription(
              name: 'totalDistKmA',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'totalDistKmB': _is.ParameterDescription(
              name: 'totalDistKmB',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'sharedKm': _is.ParameterDescription(
              name: 'sharedKm',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'detourKmForB': _is.ParameterDescription(
              name: 'detourKmForB',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'fuelPricePerLitre': _is.ParameterDescription(
              name: 'fuelPricePerLitre',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'mileageKmpl': _is.ParameterDescription(
              name: 'mileageKmpl',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'tollAmount': _is.ParameterDescription(
              name: 'tollAmount',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['fare'] as _ixa73ok1.FareEndpoint).calculateFare(
                    session,
                    totalDistKmA: params['totalDistKmA'],
                    totalDistKmB: params['totalDistKmB'],
                    sharedKm: params['sharedKm'],
                    detourKmForB: params['detourKmForB'],
                    fuelPricePerLitre: params['fuelPricePerLitre'],
                    mileageKmpl: params['mileageKmpl'],
                    tollAmount: params['tollAmount'],
                  ),
        ),
        'generateUpiLink': _is.MethodConnector(
          name: 'generateUpiLink',
          params: {
            'upiId': _is.ParameterDescription(
              name: 'upiId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'payeeName': _is.ParameterDescription(
              name: 'payeeName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amount': _is.ParameterDescription(
              name: 'amount',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['fare'] as _ixa73ok1.FareEndpoint).generateUpiLink(
                    session,
                    upiId: params['upiId'],
                    payeeName: params['payeeName'],
                    amount: params['amount'],
                  ),
        ),
        'saveFareToMatch': _is.MethodConnector(
          name: 'saveFareToMatch',
          params: {
            'rideAId': _is.ParameterDescription(
              name: 'rideAId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'rideBId': _is.ParameterDescription(
              name: 'rideBId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'overlapPercent': _is.ParameterDescription(
              name: 'overlapPercent',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'matchScore': _is.ParameterDescription(
              name: 'matchScore',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'fareTotal': _is.ParameterDescription(
              name: 'fareTotal',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'shareA': _is.ParameterDescription(
              name: 'shareA',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'shareB': _is.ParameterDescription(
              name: 'shareB',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'tollAmount': _is.ParameterDescription(
              name: 'tollAmount',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'detourKm': _is.ParameterDescription(
              name: 'detourKm',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['fare'] as _ixa73ok1.FareEndpoint).saveFareToMatch(
                    session,
                    rideAId: params['rideAId'],
                    rideBId: params['rideBId'],
                    overlapPercent: params['overlapPercent'],
                    matchScore: params['matchScore'],
                    fareTotal: params['fareTotal'],
                    shareA: params['shareA'],
                    shareB: params['shareB'],
                    tollAmount: params['tollAmount'],
                    detourKm: params['detourKm'],
                  ),
        ),
      },
    );
    connectors['group'] = _is.EndpointConnector(
      name: 'group',
      endpoint: endpoints['group']!,
      methodConnectors: {
        'getGroupPlan': _is.MethodConnector(
          name: 'getGroupPlan',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['group'] as _i5jkzohl.GroupEndpoint).getGroupPlan(
                    session,
                    params['rideId'],
                  ),
        ),
      },
    );
    connectors['guest'] = _is.EndpointConnector(
      name: 'guest',
      endpoint: endpoints['guest']!,
      methodConnectors: {
        'registerUser': _is.MethodConnector(
          name: 'registerUser',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guest'] as _i529aeu8.GuestEndpoint).registerUser(
                    session,
                    params['name'],
                    params['phone'],
                  ),
        ),
        'postRideAsUser': _is.MethodConnector(
          name: 'postRideAsUser',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupLat': _is.ParameterDescription(
              name: 'pickupLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupLng': _is.ParameterDescription(
              name: 'pickupLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupAddress': _is.ParameterDescription(
              name: 'pickupAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'dropLat': _is.ParameterDescription(
              name: 'dropLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLng': _is.ParameterDescription(
              name: 'dropLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropAddress': _is.ParameterDescription(
              name: 'dropAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rideType': _is.ParameterDescription(
              name: 'rideType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'availableSeats': _is.ParameterDescription(
              name: 'availableSeats',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'departureTime': _is.ParameterDescription(
              name: 'departureTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'flexMinutes': _is.ParameterDescription(
              name: 'flexMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isRecurring': _is.ParameterDescription(
              name: 'isRecurring',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'recurringDays': _is.ParameterDescription(
              name: 'recurringDays',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .postRideAsUser(
                    session,
                    userId: params['userId'],
                    pickupLat: params['pickupLat'],
                    pickupLng: params['pickupLng'],
                    pickupAddress: params['pickupAddress'],
                    dropLat: params['dropLat'],
                    dropLng: params['dropLng'],
                    dropAddress: params['dropAddress'],
                    rideType: params['rideType'],
                    availableSeats: params['availableSeats'],
                    departureTime: params['departureTime'],
                    flexMinutes: params['flexMinutes'],
                    isRecurring: params['isRecurring'],
                    recurringDays: params['recurringDays'],
                  ),
        ),
        'getDriverPosts': _is.MethodConnector(
          name: 'getDriverPosts',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .getDriverPosts(session),
        ),
        'getMyRideStatus': _is.MethodConnector(
          name: 'getMyRideStatus',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .getMyRideStatus(
                    session,
                    params['userId'],
                  ),
        ),
        'getRideById': _is.MethodConnector(
          name: 'getRideById',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guest'] as _i529aeu8.GuestEndpoint).getRideById(
                    session,
                    params['rideId'],
                  ),
        ),
        'requestRide': _is.MethodConnector(
          name: 'requestRide',
          params: {
            'passengerUserId': _is.ParameterDescription(
              name: 'passengerUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'driverRideId': _is.ParameterDescription(
              name: 'driverRideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupLat': _is.ParameterDescription(
              name: 'pickupLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupLng': _is.ParameterDescription(
              name: 'pickupLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupAddress': _is.ParameterDescription(
              name: 'pickupAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'dropLat': _is.ParameterDescription(
              name: 'dropLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLng': _is.ParameterDescription(
              name: 'dropLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropAddress': _is.ParameterDescription(
              name: 'dropAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'flexMinutes': _is.ParameterDescription(
              name: 'flexMinutes',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guest'] as _i529aeu8.GuestEndpoint).requestRide(
                    session,
                    passengerUserId: params['passengerUserId'],
                    driverRideId: params['driverRideId'],
                    pickupLat: params['pickupLat'],
                    pickupLng: params['pickupLng'],
                    pickupAddress: params['pickupAddress'],
                    dropLat: params['dropLat'],
                    dropLng: params['dropLng'],
                    dropAddress: params['dropAddress'],
                    flexMinutes: params['flexMinutes'],
                  ),
        ),
        'getPendingRequestsForDriver': _is.MethodConnector(
          name: 'getPendingRequestsForDriver',
          params: {
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .getPendingRequestsForDriver(
                    session,
                    params['driverUserId'],
                  ),
        ),
        'getRequestStatus': _is.MethodConnector(
          name: 'getRequestStatus',
          params: {
            'passengerUserId': _is.ParameterDescription(
              name: 'passengerUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'driverRideId': _is.ParameterDescription(
              name: 'driverRideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .getRequestStatus(
                    session,
                    passengerUserId: params['passengerUserId'],
                    driverRideId: params['driverRideId'],
                  ),
        ),
        'getRequestRide': _is.MethodConnector(
          name: 'getRequestRide',
          params: {
            'passengerUserId': _is.ParameterDescription(
              name: 'passengerUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'driverRideId': _is.ParameterDescription(
              name: 'driverRideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .getRequestRide(
                    session,
                    passengerUserId: params['passengerUserId'],
                    driverRideId: params['driverRideId'],
                  ),
        ),
        'acceptRequest': _is.MethodConnector(
          name: 'acceptRequest',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guest'] as _i529aeu8.GuestEndpoint).acceptRequest(
                    session,
                    params['matchId'],
                  ),
        ),
        'rejectRequest': _is.MethodConnector(
          name: 'rejectRequest',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guest'] as _i529aeu8.GuestEndpoint).rejectRequest(
                    session,
                    params['matchId'],
                  ),
        ),
        'getUserById': _is.MethodConnector(
          name: 'getUserById',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guest'] as _i529aeu8.GuestEndpoint).getUserById(
                    session,
                    params['userId'],
                  ),
        ),
        'ensureUserByPhone': _is.MethodConnector(
          name: 'ensureUserByPhone',
          params: {
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .ensureUserByPhone(
                    session,
                    params['phone'],
                  ),
        ),
        'saveProfile': _is.MethodConnector(
          name: 'saveProfile',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'emergencyContact': _is.ParameterDescription(
              name: 'emergencyContact',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'photoUrl': _is.ParameterDescription(
              name: 'photoUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'collegeCompanyId': _is.ParameterDescription(
              name: 'collegeCompanyId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'upiId': _is.ParameterDescription(
              name: 'upiId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guest'] as _i529aeu8.GuestEndpoint).saveProfile(
                    session,
                    userId: params['userId'],
                    name: params['name'],
                    email: params['email'],
                    emergencyContact: params['emergencyContact'],
                    photoUrl: params['photoUrl'],
                    collegeCompanyId: params['collegeCompanyId'],
                    upiId: params['upiId'],
                  ),
        ),
        'saveRole': _is.MethodConnector(
          name: 'saveRole',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guest'] as _i529aeu8.GuestEndpoint).saveRole(
                    session,
                    params['userId'],
                    params['role'],
                  ),
        ),
        'saveDriverProfile': _is.MethodConnector(
          name: 'saveDriverProfile',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'licenceNumber': _is.ParameterDescription(
              name: 'licenceNumber',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'licencePhoto': _is.ParameterDescription(
              name: 'licencePhoto',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'rcNumber': _is.ParameterDescription(
              name: 'rcNumber',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'vehicleModel': _is.ParameterDescription(
              name: 'vehicleModel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'vehicleNumber': _is.ParameterDescription(
              name: 'vehicleNumber',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'seatsAvailable': _is.ParameterDescription(
              name: 'seatsAvailable',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .saveDriverProfile(
                    session,
                    userId: params['userId'],
                    licenceNumber: params['licenceNumber'],
                    licencePhoto: params['licencePhoto'],
                    rcNumber: params['rcNumber'],
                    vehicleModel: params['vehicleModel'],
                    vehicleNumber: params['vehicleNumber'],
                    seatsAvailable: params['seatsAvailable'],
                  ),
        ),
        'getMyDriverProfile': _is.MethodConnector(
          name: 'getMyDriverProfile',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .getMyDriverProfile(
                    session,
                    params['userId'],
                  ),
        ),
        'verifyDriverProfile': _is.MethodConnector(
          name: 'verifyDriverProfile',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .verifyDriverProfile(
                    session,
                    params['userId'],
                  ),
        ),
        'rateDriver': _is.MethodConnector(
          name: 'rateDriver',
          params: {
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'passengerUserId': _is.ParameterDescription(
              name: 'passengerUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'stars': _is.ParameterDescription(
              name: 'stars',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'comment': _is.ParameterDescription(
              name: 'comment',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guest'] as _i529aeu8.GuestEndpoint).rateDriver(
                    session,
                    driverUserId: params['driverUserId'],
                    passengerUserId: params['passengerUserId'],
                    stars: params['stars'],
                    comment: params['comment'],
                  ),
        ),
        'getDriverRatings': _is.MethodConnector(
          name: 'getDriverRatings',
          params: {
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guest'] as _i529aeu8.GuestEndpoint)
                  .getDriverRatings(
                    session,
                    params['driverUserId'],
                  ),
        ),
      },
    );
    connectors['impact'] = _is.EndpointConnector(
      name: 'impact',
      endpoint: endpoints['impact']!,
      methodConnectors: {
        'getMyImpact': _is.MethodConnector(
          name: 'getMyImpact',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['impact'] as _igp356c6.ImpactEndpoint)
                  .getMyImpact(session),
        ),
      },
    );
    connectors['match'] = _is.EndpointConnector(
      name: 'match',
      endpoint: endpoints['match']!,
      methodConnectors: {
        'requestRide': _is.MethodConnector(
          name: 'requestRide',
          params: {
            'driverRideId': _is.ParameterDescription(
              name: 'driverRideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['match'] as _i5matult.MatchEndpoint).requestRide(
                    session,
                    params['driverRideId'],
                  ),
        ),
        'getMyPendingRequest': _is.MethodConnector(
          name: 'getMyPendingRequest',
          params: {
            'driverRideId': _is.ParameterDescription(
              name: 'driverRideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['match'] as _i5matult.MatchEndpoint)
                  .getMyPendingRequest(
                    session,
                    params['driverRideId'],
                  ),
        ),
        'getPendingRequests': _is.MethodConnector(
          name: 'getPendingRequests',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['match'] as _i5matult.MatchEndpoint)
                  .getPendingRequests(session),
        ),
        'acceptRequest': _is.MethodConnector(
          name: 'acceptRequest',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['match'] as _i5matult.MatchEndpoint).acceptRequest(
                    session,
                    params['matchId'],
                  ),
        ),
        'rejectRequest': _is.MethodConnector(
          name: 'rejectRequest',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['match'] as _i5matult.MatchEndpoint).rejectRequest(
                    session,
                    params['matchId'],
                  ),
        ),
        'acceptMatch': _is.MethodConnector(
          name: 'acceptMatch',
          params: {
            'rideAId': _is.ParameterDescription(
              name: 'rideAId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'rideBId': _is.ParameterDescription(
              name: 'rideBId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'overlapPercent': _is.ParameterDescription(
              name: 'overlapPercent',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'matchScore': _is.ParameterDescription(
              name: 'matchScore',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['match'] as _i5matult.MatchEndpoint).acceptMatch(
                    session,
                    rideAId: params['rideAId'],
                    rideBId: params['rideBId'],
                    overlapPercent: params['overlapPercent'],
                    matchScore: params['matchScore'],
                  ),
        ),
        'rejectMatch': _is.MethodConnector(
          name: 'rejectMatch',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['match'] as _i5matult.MatchEndpoint).rejectMatch(
                    session,
                    params['rideId'],
                  ),
        ),
        'getActiveMatch': _is.MethodConnector(
          name: 'getActiveMatch',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['match'] as _i5matult.MatchEndpoint)
                  .getActiveMatch(
                    session,
                    params['rideId'],
                  ),
        ),
        'completeRide': _is.MethodConnector(
          name: 'completeRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['match'] as _i5matult.MatchEndpoint).completeRide(
                    session,
                    params['rideId'],
                  ),
        ),
      },
    );
    connectors['rescue'] = _is.EndpointConnector(
      name: 'rescue',
      endpoint: endpoints['rescue']!,
      methodConnectors: {
        'rescueCancelledRide': _is.MethodConnector(
          name: 'rescueCancelledRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rescue'] as _i97lovbm.RescueEndpoint)
                  .rescueCancelledRide(
                    session,
                    params['rideId'],
                  ),
        ),
        'cancelRide': _is.MethodConnector(
          name: 'cancelRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rescue'] as _i97lovbm.RescueEndpoint).cancelRide(
                    session,
                    params['rideId'],
                  ),
        ),
        'getRescueOptions': _is.MethodConnector(
          name: 'getRescueOptions',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rescue'] as _i97lovbm.RescueEndpoint)
                  .getRescueOptions(
                    session,
                    params['rideId'],
                  ),
        ),
      },
    );
    connectors['ride'] = _is.EndpointConnector(
      name: 'ride',
      endpoint: endpoints['ride']!,
      methodConnectors: {
        'postRide': _is.MethodConnector(
          name: 'postRide',
          params: {
            'pickupLat': _is.ParameterDescription(
              name: 'pickupLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupLng': _is.ParameterDescription(
              name: 'pickupLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupAddress': _is.ParameterDescription(
              name: 'pickupAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'dropLat': _is.ParameterDescription(
              name: 'dropLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLng': _is.ParameterDescription(
              name: 'dropLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropAddress': _is.ParameterDescription(
              name: 'dropAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rideType': _is.ParameterDescription(
              name: 'rideType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'availableSeats': _is.ParameterDescription(
              name: 'availableSeats',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'departureTime': _is.ParameterDescription(
              name: 'departureTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'flexMinutes': _is.ParameterDescription(
              name: 'flexMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isRecurring': _is.ParameterDescription(
              name: 'isRecurring',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'recurringDays': _is.ParameterDescription(
              name: 'recurringDays',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint).postRide(
                session,
                pickupLat: params['pickupLat'],
                pickupLng: params['pickupLng'],
                pickupAddress: params['pickupAddress'],
                dropLat: params['dropLat'],
                dropLng: params['dropLng'],
                dropAddress: params['dropAddress'],
                rideType: params['rideType'],
                availableSeats: params['availableSeats'],
                departureTime: params['departureTime'],
                flexMinutes: params['flexMinutes'],
                isRecurring: params['isRecurring'],
                recurringDays: params['recurringDays'],
              ),
        ),
        'getDriverPosts': _is.MethodConnector(
          name: 'getDriverPosts',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint)
                  .getDriverPosts(session),
        ),
        'expireOldRides': _is.MethodConnector(
          name: 'expireOldRides',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint)
                  .expireOldRides(session),
        ),
        'findMatches': _is.MethodConnector(
          name: 'findMatches',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _i0vzvy2z.RideEndpoint).findMatches(
                    session,
                    params['rideId'],
                  ),
        ),
        'getMatchScores': _is.MethodConnector(
          name: 'getMatchScores',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'candidateIds': _is.ParameterDescription(
              name: 'candidateIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _i0vzvy2z.RideEndpoint).getMatchScores(
                    session,
                    params['rideId'],
                    params['candidateIds'],
                  ),
        ),
        'myRides': _is.MethodConnector(
          name: 'myRides',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint).myRides(
                session,
              ),
        ),
      },
    );
    connectors['user'] = _is.EndpointConnector(
      name: 'user',
      endpoint: endpoints['user']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['user'] as _ieffyyt6.UserEndpoint)
                  .getMyProfile(session),
        ),
        'updateMyProfile': _is.MethodConnector(
          name: 'updateMyProfile',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'upiId': _is.ParameterDescription(
              name: 'upiId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['user'] as _ieffyyt6.UserEndpoint).updateMyProfile(
                    session,
                    name: params['name'],
                    upiId: params['upiId'],
                  ),
        ),
        'saveMyRole': _is.MethodConnector(
          name: 'saveMyRole',
          params: {
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['user'] as _ieffyyt6.UserEndpoint).saveMyRole(
                    session,
                    params['role'],
                  ),
        ),
        'saveDriverProfile': _is.MethodConnector(
          name: 'saveDriverProfile',
          params: {
            'licenceNumber': _is.ParameterDescription(
              name: 'licenceNumber',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'licencePhoto': _is.ParameterDescription(
              name: 'licencePhoto',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'rcNumber': _is.ParameterDescription(
              name: 'rcNumber',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'vehicleModel': _is.ParameterDescription(
              name: 'vehicleModel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'vehicleNumber': _is.ParameterDescription(
              name: 'vehicleNumber',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'seatsAvailable': _is.ParameterDescription(
              name: 'seatsAvailable',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['user'] as _ieffyyt6.UserEndpoint)
                  .saveDriverProfile(
                    session,
                    licenceNumber: params['licenceNumber'],
                    licencePhoto: params['licencePhoto'],
                    rcNumber: params['rcNumber'],
                    vehicleModel: params['vehicleModel'],
                    vehicleNumber: params['vehicleNumber'],
                    seatsAvailable: params['seatsAvailable'],
                  ),
        ),
        'getMyDriverProfile': _is.MethodConnector(
          name: 'getMyDriverProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['user'] as _ieffyyt6.UserEndpoint)
                  .getMyDriverProfile(session),
        ),
        'getProfilesByIds': _is.MethodConnector(
          name: 'getProfilesByIds',
          params: {
            'userIds': _is.ParameterDescription(
              name: 'userIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['user'] as _ieffyyt6.UserEndpoint)
                  .getProfilesByIds(
                    session,
                    params['userIds'],
                  ),
        ),
        'updateReliabilityScore': _is.MethodConnector(
          name: 'updateReliabilityScore',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'score': _is.ParameterDescription(
              name: 'score',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['user'] as _ieffyyt6.UserEndpoint)
                  .updateReliabilityScore(
                    session,
                    params['userId'],
                    params['score'],
                  ),
        ),
      },
    );
  }
}

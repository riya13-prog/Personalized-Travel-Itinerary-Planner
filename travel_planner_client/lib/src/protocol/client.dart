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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:travel_planner_client/src/protocol/create_trip_input.dart'
    as _ix212qt0;
import 'package:travel_planner_client/src/protocol/dashboard_summary.dart'
    as _ixvdiqyn;
import 'package:travel_planner_client/src/protocol/destination_info.dart'
    as _iywl9tms;
import 'package:travel_planner_client/src/protocol/greetings/greeting.dart'
    as _ie104qx4;
import 'package:travel_planner_client/src/protocol/itinerary_day.dart'
    as _ivxiqpge;
import 'package:travel_planner_client/src/protocol/preference.dart'
    as _ib80olx4;
import 'package:travel_planner_client/src/protocol/regenerate_day_input.dart'
    as _icit21ut;
import 'package:travel_planner_client/src/protocol/saved_place.dart'
    as _ire2lsep;
import 'package:travel_planner_client/src/protocol/trip.dart' as _izstin9l;
import 'package:travel_planner_client/src/protocol/trip_with_itinerary.dart'
    as _id3eh0lp;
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

/// Authenticated endpoint aggregating workspace KPIs, recent trips, and activity.
/// {@category Endpoint}
class EndpointDashboard extends _isc.EndpointRef {
  EndpointDashboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dashboard';

  /// Returns an overview summary for the authenticated traveler's workspace.
  _ida.Future<_ixvdiqyn.DashboardSummary> getDashboardSummary() =>
      caller.callServerEndpoint<_ixvdiqyn.DashboardSummary>(
        'dashboard',
        'getDashboardSummary',
        {},
      );
}

/// Public endpoint serving curated destination recommendations by vibe.
/// {@category Endpoint}
class EndpointDestination extends _isc.EndpointRef {
  EndpointDestination(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'destination';

  /// Returns curated destinations optionally filtered by [vibe] and [query].
  _ida.Future<List<_iywl9tms.DestinationInfo>> listDestinations({
    String? vibe,
    String? query,
  }) => caller.callServerEndpoint<List<_iywl9tms.DestinationInfo>>(
    'destination',
    'listDestinations',
    {
      'vibe': vibe,
      'query': query,
    },
  );
}

/// Authenticated endpoint for storing and retrieving traveler planning defaults.
/// {@category Endpoint}
class EndpointPreference extends _isc.EndpointRef {
  EndpointPreference(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'preference';

  /// Returns the current user's saved [Preference], or default values if unset.
  _ida.Future<_ib80olx4.Preference> getPreferences() =>
      caller.callServerEndpoint<_ib80olx4.Preference>(
        'preference',
        'getPreferences',
        {},
      );

  /// Creates or updates the current user's [Preference].
  _ida.Future<_ib80olx4.Preference> savePreferences(
    _ib80olx4.Preference input,
  ) => caller.callServerEndpoint<_ib80olx4.Preference>(
    'preference',
    'savePreferences',
    {'input': input},
  );
}

/// Public endpoint allowing anyone with a valid share token to view a shared trip.
/// {@category Endpoint}
class EndpointPublicTrip extends _isc.EndpointRef {
  EndpointPublicTrip(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'publicTrip';

  /// Returns the shared [TripWithItinerary] for [shareToken], if public.
  _ida.Future<_id3eh0lp.TripWithItinerary> getSharedTrip(String shareToken) =>
      caller.callServerEndpoint<_id3eh0lp.TripWithItinerary>(
        'publicTrip',
        'getSharedTrip',
        {'shareToken': shareToken},
      );
}

/// Authenticated endpoint for managing bookmarked places across trips.
/// {@category Endpoint}
class EndpointSavedPlace extends _isc.EndpointRef {
  EndpointSavedPlace(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'savedPlace';

  /// Lists all saved places for the authenticated user.
  _ida.Future<List<_ire2lsep.SavedPlace>> listSavedPlaces() =>
      caller.callServerEndpoint<List<_ire2lsep.SavedPlace>>(
        'savedPlace',
        'listSavedPlaces',
        {},
      );

  /// Bookmarks a place for the authenticated user and records trip history.
  _ida.Future<_ire2lsep.SavedPlace> savePlace(_ire2lsep.SavedPlace place) =>
      caller.callServerEndpoint<_ire2lsep.SavedPlace>(
        'savedPlace',
        'savePlace',
        {'place': place},
      );

  /// Removes a saved place owned by the authenticated user.
  _ida.Future<bool> removeSavedPlace(int placeId) =>
      caller.callServerEndpoint<bool>(
        'savedPlace',
        'removeSavedPlace',
        {'placeId': placeId},
      );
}

/// Authenticated endpoint managing trips, AI itinerary generation,
/// day-level regeneration, editing, sharing, and exporting.
/// {@category Endpoint}
class EndpointTrip extends _isc.EndpointRef {
  EndpointTrip(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'trip';

  /// Creates a new trip from [input], generates its initial AI itinerary,
  /// stores both in PostgreSQL, and logs activity history.
  _ida.Future<_id3eh0lp.TripWithItinerary> createTrip(
    _ix212qt0.CreateTripInput input,
  ) => caller.callServerEndpoint<_id3eh0lp.TripWithItinerary>(
    'trip',
    'createTrip',
    {'input': input},
  );

  /// Regenerates the full itinerary for an existing [tripId].
  _ida.Future<_id3eh0lp.TripWithItinerary> generateItinerary(int tripId) =>
      caller.callServerEndpoint<_id3eh0lp.TripWithItinerary>(
        'trip',
        'generateItinerary',
        {'tripId': tripId},
      );

  /// Regenerates a single day of the trip itinerary with optional vibe feedback.
  _ida.Future<_id3eh0lp.TripWithItinerary> regenerateDay(
    _icit21ut.RegenerateDayInput input,
  ) => caller.callServerEndpoint<_id3eh0lp.TripWithItinerary>(
    'trip',
    'regenerateDay',
    {'input': input},
  );

  /// Persists user edits to activities or notes across [days].
  _ida.Future<_id3eh0lp.TripWithItinerary> updateItinerary(
    int tripId,
    List<_ivxiqpge.ItineraryDay> days,
  ) => caller.callServerEndpoint<_id3eh0lp.TripWithItinerary>(
    'trip',
    'updateItinerary',
    {
      'tripId': tripId,
      'days': days,
    },
  );

  /// Lists all trips belonging to the authenticated user, newest first.
  _ida.Future<List<_izstin9l.Trip>> listTrips() =>
      caller.callServerEndpoint<List<_izstin9l.Trip>>(
        'trip',
        'listTrips',
        {},
      );

  /// Fetches a single owned [Trip] together with its latest [Itinerary].
  _ida.Future<_id3eh0lp.TripWithItinerary> getTripDetail(int tripId) =>
      caller.callServerEndpoint<_id3eh0lp.TripWithItinerary>(
        'trip',
        'getTripDetail',
        {'tripId': tripId},
      );

  /// Deletes an owned trip (cascades to itineraries) and logs history.
  _ida.Future<bool> deleteTrip(int tripId) => caller.callServerEndpoint<bool>(
    'trip',
    'deleteTrip',
    {'tripId': tripId},
  );

  /// Generates (or reuses) a public share token for [tripId].
  _ida.Future<String> createShareLink(int tripId) =>
      caller.callServerEndpoint<String>(
        'trip',
        'createShareLink',
        {'tripId': tripId},
      );

  /// Exports [tripId] as a formatted Markdown document.
  _ida.Future<String> exportItineraryMarkdown(int tripId) =>
      caller.callServerEndpoint<String>(
        'trip',
        'exportItineraryMarkdown',
        {'tripId': tripId},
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
  _ida.Future<_ie104qx4.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ie104qx4.Greeting>(
        'greeting',
        'hello',
        {'name': name},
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

  late final EndpointDashboard dashboard = EndpointDashboard(this);

  late final EndpointDestination destination = EndpointDestination(this);

  late final EndpointPreference preference = EndpointPreference(this);

  late final EndpointPublicTrip publicTrip = EndpointPublicTrip(this);

  late final EndpointSavedPlace savedPlace = EndpointSavedPlace(this);

  late final EndpointTrip trip = EndpointTrip(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'dashboard': dashboard,
    'destination': destination,
    'preference': preference,
    'publicTrip': publicTrip,
    'savedPlace': savedPlace,
    'trip': trip,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}

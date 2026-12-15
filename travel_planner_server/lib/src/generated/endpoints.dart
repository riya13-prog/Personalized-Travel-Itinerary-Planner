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
import 'package:travel_planner_server/src/generated/create_trip_input.dart'
    as _ihr7et12;
import 'package:travel_planner_server/src/generated/itinerary_day.dart'
    as _ioisw5b2;
import 'package:travel_planner_server/src/generated/preference.dart'
    as _i7p1mssu;
import 'package:travel_planner_server/src/generated/regenerate_day_input.dart'
    as _iub5z8vg;
import 'package:travel_planner_server/src/generated/saved_place.dart'
    as _irlh5v7j;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/dashboard_endpoint.dart' as _ibmx856o;
import '../endpoints/destination_endpoint.dart' as _ill25f1c;
import '../endpoints/preference_endpoint.dart' as _ig27em9u;
import '../endpoints/public_trip_endpoint.dart' as _ibqe6eaq;
import '../endpoints/saved_place_endpoint.dart' as _ix5h6qgj;
import '../endpoints/trip_endpoint.dart' as _itae4hos;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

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
      'dashboard': _ibmx856o.DashboardEndpoint()
        ..initialize(
          server,
          'dashboard',
          null,
        ),
      'destination': _ill25f1c.DestinationEndpoint()
        ..initialize(
          server,
          'destination',
          null,
        ),
      'preference': _ig27em9u.PreferenceEndpoint()
        ..initialize(
          server,
          'preference',
          null,
        ),
      'publicTrip': _ibqe6eaq.PublicTripEndpoint()
        ..initialize(
          server,
          'publicTrip',
          null,
        ),
      'savedPlace': _ix5h6qgj.SavedPlaceEndpoint()
        ..initialize(
          server,
          'savedPlace',
          null,
        ),
      'trip': _itae4hos.TripEndpoint()
        ..initialize(
          server,
          'trip',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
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
    connectors['dashboard'] = _is.EndpointConnector(
      name: 'dashboard',
      endpoint: endpoints['dashboard']!,
      methodConnectors: {
        'getDashboardSummary': _is.MethodConnector(
          name: 'getDashboardSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _ibmx856o.DashboardEndpoint)
                  .getDashboardSummary(session),
        ),
      },
    );
    connectors['destination'] = _is.EndpointConnector(
      name: 'destination',
      endpoint: endpoints['destination']!,
      methodConnectors: {
        'listDestinations': _is.MethodConnector(
          name: 'listDestinations',
          params: {
            'vibe': _is.ParameterDescription(
              name: 'vibe',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['destination'] as _ill25f1c.DestinationEndpoint)
                      .listDestinations(
                        session,
                        vibe: params['vibe'],
                        query: params['query'],
                      ),
        ),
      },
    );
    connectors['preference'] = _is.EndpointConnector(
      name: 'preference',
      endpoint: endpoints['preference']!,
      methodConnectors: {
        'getPreferences': _is.MethodConnector(
          name: 'getPreferences',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['preference'] as _ig27em9u.PreferenceEndpoint)
                      .getPreferences(session),
        ),
        'savePreferences': _is.MethodConnector(
          name: 'savePreferences',
          params: {
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is.getType<_i7p1mssu.Preference>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['preference'] as _ig27em9u.PreferenceEndpoint)
                      .savePreferences(
                        session,
                        params['input'],
                      ),
        ),
      },
    );
    connectors['publicTrip'] = _is.EndpointConnector(
      name: 'publicTrip',
      endpoint: endpoints['publicTrip']!,
      methodConnectors: {
        'getSharedTrip': _is.MethodConnector(
          name: 'getSharedTrip',
          params: {
            'shareToken': _is.ParameterDescription(
              name: 'shareToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['publicTrip'] as _ibqe6eaq.PublicTripEndpoint)
                      .getSharedTrip(
                        session,
                        params['shareToken'],
                      ),
        ),
      },
    );
    connectors['savedPlace'] = _is.EndpointConnector(
      name: 'savedPlace',
      endpoint: endpoints['savedPlace']!,
      methodConnectors: {
        'listSavedPlaces': _is.MethodConnector(
          name: 'listSavedPlaces',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['savedPlace'] as _ix5h6qgj.SavedPlaceEndpoint)
                      .listSavedPlaces(session),
        ),
        'savePlace': _is.MethodConnector(
          name: 'savePlace',
          params: {
            'place': _is.ParameterDescription(
              name: 'place',
              type: _is.getType<_irlh5v7j.SavedPlace>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['savedPlace'] as _ix5h6qgj.SavedPlaceEndpoint)
                      .savePlace(
                        session,
                        params['place'],
                      ),
        ),
        'removeSavedPlace': _is.MethodConnector(
          name: 'removeSavedPlace',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['savedPlace'] as _ix5h6qgj.SavedPlaceEndpoint)
                      .removeSavedPlace(
                        session,
                        params['placeId'],
                      ),
        ),
      },
    );
    connectors['trip'] = _is.EndpointConnector(
      name: 'trip',
      endpoint: endpoints['trip']!,
      methodConnectors: {
        'createTrip': _is.MethodConnector(
          name: 'createTrip',
          params: {
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is.getType<_ihr7et12.CreateTripInput>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trip'] as _itae4hos.TripEndpoint).createTrip(
                    session,
                    params['input'],
                  ),
        ),
        'generateItinerary': _is.MethodConnector(
          name: 'generateItinerary',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _itae4hos.TripEndpoint)
                  .generateItinerary(
                    session,
                    params['tripId'],
                  ),
        ),
        'regenerateDay': _is.MethodConnector(
          name: 'regenerateDay',
          params: {
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is.getType<_iub5z8vg.RegenerateDayInput>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trip'] as _itae4hos.TripEndpoint).regenerateDay(
                    session,
                    params['input'],
                  ),
        ),
        'updateItinerary': _is.MethodConnector(
          name: 'updateItinerary',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'days': _is.ParameterDescription(
              name: 'days',
              type: _is.getType<List<_ioisw5b2.ItineraryDay>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trip'] as _itae4hos.TripEndpoint).updateItinerary(
                    session,
                    params['tripId'],
                    params['days'],
                  ),
        ),
        'listTrips': _is.MethodConnector(
          name: 'listTrips',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _itae4hos.TripEndpoint)
                  .listTrips(session),
        ),
        'getTripDetail': _is.MethodConnector(
          name: 'getTripDetail',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trip'] as _itae4hos.TripEndpoint).getTripDetail(
                    session,
                    params['tripId'],
                  ),
        ),
        'deleteTrip': _is.MethodConnector(
          name: 'deleteTrip',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trip'] as _itae4hos.TripEndpoint).deleteTrip(
                    session,
                    params['tripId'],
                  ),
        ),
        'createShareLink': _is.MethodConnector(
          name: 'createShareLink',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trip'] as _itae4hos.TripEndpoint).createShareLink(
                    session,
                    params['tripId'],
                  ),
        ),
        'exportItineraryMarkdown': _is.MethodConnector(
          name: 'exportItineraryMarkdown',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _itae4hos.TripEndpoint)
                  .exportItineraryMarkdown(
                    session,
                    params['tripId'],
                  ),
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
  }
}

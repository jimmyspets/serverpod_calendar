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
import 'package:calendar_example_server/src/generated/future_calls.dart'
    as _ilebb88e;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:serverpod_calendar_feed_server/serverpod_calendar_feed_server.dart'
    as _i3lfs3vf;
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart'
    as _ipn35bcd;
import 'package:serverpod_notifications_server/serverpod_notifications_server.dart'
    as _ik9lwgjh;

import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/refresh_jwt_tokens_endpoint.dart' as _ih79u0oj;
import '../endpoints/free_busy_demo_endpoint.dart' as _iak2lljh;
import '../endpoints/invitation_demo_endpoint.dart' as _i9j0zg07;
import '../endpoints/notification_stream_endpoint.dart' as _ixiz6tz4;
import '../endpoints/publication_demo_endpoint.dart' as _i7uwgavh;
import '../endpoints/scheduling_demo_endpoint.dart' as _ik68ors2;
import '../endpoints/smoke_endpoint.dart' as _ivabzmjp;
export 'future_calls.dart' show ServerpodFutureCallsGetter;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_calendar'] = _ipn35bcd.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_calendar_feed'] = _i3lfs3vf.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_notifications'] = _ik9lwgjh.Endpoints()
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
      'refreshJwtTokens': _ih79u0oj.RefreshJwtTokensEndpoint()
        ..initialize(
          server,
          'refreshJwtTokens',
          null,
        ),
      'freeBusyDemo': _iak2lljh.FreeBusyDemoEndpoint()
        ..initialize(
          server,
          'freeBusyDemo',
          null,
        ),
      'invitationDemo': _i9j0zg07.InvitationDemoEndpoint()
        ..initialize(
          server,
          'invitationDemo',
          null,
        ),
      'notificationStream': _ixiz6tz4.NotificationStreamEndpoint()
        ..initialize(
          server,
          'notificationStream',
          null,
        ),
      'publicationDemo': _i7uwgavh.PublicationDemoEndpoint()
        ..initialize(
          server,
          'publicationDemo',
          null,
        ),
      'schedulingDemo': _ik68ors2.SchedulingDemoEndpoint()
        ..initialize(
          server,
          'schedulingDemo',
          null,
        ),
      'smoke': _ivabzmjp.SmokeEndpoint()
        ..initialize(
          server,
          'smoke',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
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
    connectors['refreshJwtTokens'] = _is.EndpointConnector(
      name: 'refreshJwtTokens',
      endpoint: endpoints['refreshJwtTokens']!,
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
                  (endpoints['refreshJwtTokens']
                          as _ih79u0oj.RefreshJwtTokensEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['freeBusyDemo'] = _is.EndpointConnector(
      name: 'freeBusyDemo',
      endpoint: endpoints['freeBusyDemo']!,
      methodConnectors: {
        'simulate': _is.MethodConnector(
          name: 'simulate',
          params: {
            'calendarId': _is.ParameterDescription(
              name: 'calendarId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'fromUtc': _is.ParameterDescription(
              name: 'fromUtc',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'untilUtc': _is.ParameterDescription(
              name: 'untilUtc',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'publish': _is.ParameterDescription(
              name: 'publish',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['freeBusyDemo'] as _iak2lljh.FreeBusyDemoEndpoint)
                      .simulate(
                        session,
                        params['calendarId'],
                        params['commandId'],
                        params['fromUtc'],
                        params['untilUtc'],
                        publish: params['publish'],
                      ),
        ),
        'simulateReply': _is.MethodConnector(
          name: 'simulateReply',
          params: {
            'outgoingId': _is.ParameterDescription(
              name: 'outgoingId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['freeBusyDemo'] as _iak2lljh.FreeBusyDemoEndpoint)
                      .simulateReply(
                        session,
                        params['outgoingId'],
                        params['commandId'],
                      ),
        ),
      },
    );
    connectors['invitationDemo'] = _is.EndpointConnector(
      name: 'invitationDemo',
      endpoint: endpoints['invitationDemo']!,
      methodConnectors: {
        'simulateAddition': _is.MethodConnector(
          name: 'simulateAddition',
          params: {
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'deliveryId': _is.ParameterDescription(
              name: 'deliveryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sequence': _is.ParameterDescription(
              name: 'sequence',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['invitationDemo']
                          as _i9j0zg07.InvitationDemoEndpoint)
                      .simulateAddition(
                        session,
                        params['invitationId'],
                        params['deliveryId'],
                        params['sequence'],
                      ),
        ),
        'simulateOccurrence': _is.MethodConnector(
          name: 'simulateOccurrence',
          params: {
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sequence': _is.ParameterDescription(
              name: 'sequence',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cancel': _is.ParameterDescription(
              name: 'cancel',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['invitationDemo']
                          as _i9j0zg07.InvitationDemoEndpoint)
                      .simulateOccurrence(
                        session,
                        params['invitationId'],
                        params['commandId'],
                        params['sequence'],
                        params['cancel'],
                      ),
        ),
        'simulateRange': _is.MethodConnector(
          name: 'simulateRange',
          params: {
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sequence': _is.ParameterDescription(
              name: 'sequence',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cancel': _is.ParameterDescription(
              name: 'cancel',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['invitationDemo']
                          as _i9j0zg07.InvitationDemoEndpoint)
                      .simulateRange(
                        session,
                        params['invitationId'],
                        params['commandId'],
                        params['sequence'],
                        params['cancel'],
                      ),
        ),
        'simulate': _is.MethodConnector(
          name: 'simulate',
          params: {
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sequence': _is.ParameterDescription(
              name: 'sequence',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'summary': _is.ParameterDescription(
              name: 'summary',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['invitationDemo']
                          as _i9j0zg07.InvitationDemoEndpoint)
                      .simulate(
                        session,
                        params['invitationId'],
                        params['commandId'],
                        params['sequence'],
                        params['summary'],
                      ),
        ),
        'simulateRecurring': _is.MethodConnector(
          name: 'simulateRecurring',
          params: {
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sequence': _is.ParameterDescription(
              name: 'sequence',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'summary': _is.ParameterDescription(
              name: 'summary',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['invitationDemo']
                          as _i9j0zg07.InvitationDemoEndpoint)
                      .simulateRecurring(
                        session,
                        params['invitationId'],
                        params['commandId'],
                        params['sequence'],
                        params['summary'],
                      ),
        ),
        'simulateBundle': _is.MethodConnector(
          name: 'simulateBundle',
          params: {
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sequence': _is.ParameterDescription(
              name: 'sequence',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'summary': _is.ParameterDescription(
              name: 'summary',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['invitationDemo']
                          as _i9j0zg07.InvitationDemoEndpoint)
                      .simulateBundle(
                        session,
                        params['invitationId'],
                        params['commandId'],
                        params['sequence'],
                        params['summary'],
                      ),
        ),
        'simulateBundleUpdate': _is.MethodConnector(
          name: 'simulateBundleUpdate',
          params: {
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'childSequence': _is.ParameterDescription(
              name: 'childSequence',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'masterSequence': _is.ParameterDescription(
              name: 'masterSequence',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'summary': _is.ParameterDescription(
              name: 'summary',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['invitationDemo']
                          as _i9j0zg07.InvitationDemoEndpoint)
                      .simulateBundleUpdate(
                        session,
                        params['invitationId'],
                        params['commandId'],
                        params['childSequence'],
                        params['masterSequence'],
                        params['summary'],
                      ),
        ),
        'simulateSingleComponentBundle': _is.MethodConnector(
          name: 'simulateSingleComponentBundle',
          params: {
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'originalDay': _is.ParameterDescription(
              name: 'originalDay',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'childSequence': _is.ParameterDescription(
              name: 'childSequence',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'detached': _is.ParameterDescription(
              name: 'detached',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['invitationDemo']
                          as _i9j0zg07.InvitationDemoEndpoint)
                      .simulateSingleComponentBundle(
                        session,
                        params['invitationId'],
                        params['commandId'],
                        params['originalDay'],
                        params['childSequence'],
                        params['detached'],
                      ),
        ),
        'simulateCancellation': _is.MethodConnector(
          name: 'simulateCancellation',
          params: {
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sequence': _is.ParameterDescription(
              name: 'sequence',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['invitationDemo']
                          as _i9j0zg07.InvitationDemoEndpoint)
                      .simulateCancellation(
                        session,
                        params['invitationId'],
                        params['commandId'],
                        params['sequence'],
                      ),
        ),
      },
    );
    connectors['notificationStream'] = _is.EndpointConnector(
      name: 'notificationStream',
      endpoint: endpoints['notificationStream']!,
      methodConnectors: {
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) =>
                  (endpoints['notificationStream']
                          as _ixiz6tz4.NotificationStreamEndpoint)
                      .watch(session),
        ),
      },
    );
    connectors['publicationDemo'] = _is.EndpointConnector(
      name: 'publicationDemo',
      endpoint: endpoints['publicationDemo']!,
      methodConnectors: {
        'simulate': _is.MethodConnector(
          name: 'simulate',
          params: {
            'publicationId': _is.ParameterDescription(
              name: 'publicationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sequence': _is.ParameterDescription(
              name: 'sequence',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cancel': _is.ParameterDescription(
              name: 'cancel',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'recurring': _is.ParameterDescription(
              name: 'recurring',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'summary': _is.ParameterDescription(
              name: 'summary',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bundled': _is.ParameterDescription(
              name: 'bundled',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'occurrenceSequence': _is.ParameterDescription(
              name: 'occurrenceSequence',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['publicationDemo']
                          as _i7uwgavh.PublicationDemoEndpoint)
                      .simulate(
                        session,
                        params['publicationId'],
                        params['commandId'],
                        params['sequence'],
                        params['cancel'],
                        params['recurring'],
                        params['summary'],
                        bundled: params['bundled'],
                        occurrenceSequence: params['occurrenceSequence'],
                      ),
        ),
      },
    );
    connectors['schedulingDemo'] = _is.EndpointConnector(
      name: 'schedulingDemo',
      endpoint: endpoints['schedulingDemo']!,
      methodConnectors: {
        'simulateReplyBatch': _is.MethodConnector(
          name: 'simulateReplyBatch',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'deliveryId': _is.ParameterDescription(
              name: 'deliveryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'attendeeAddress': _is.ParameterDescription(
              name: 'attendeeAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'firstOriginal': _is.ParameterDescription(
              name: 'firstOriginal',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'lastOriginal': _is.ParameterDescription(
              name: 'lastOriginal',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'sourceStamp': _is.ParameterDescription(
              name: 'sourceStamp',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['schedulingDemo']
                          as _ik68ors2.SchedulingDemoEndpoint)
                      .simulateReplyBatch(
                        session,
                        params['eventId'],
                        params['deliveryId'],
                        params['attendeeAddress'],
                        params['firstOriginal'],
                        params['lastOriginal'],
                        params['sourceStamp'],
                      ),
        ),
        'processSchedulingForDemo': _is.MethodConnector(
          name: 'processSchedulingForDemo',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'recipientAddress': _is.ParameterDescription(
              name: 'recipientAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['schedulingDemo']
                          as _ik68ors2.SchedulingDemoEndpoint)
                      .processSchedulingForDemo(
                        session,
                        params['eventId'],
                        params['recipientAddress'],
                      ),
        ),
        'receivePublishedInvitationForDemo': _is.MethodConnector(
          name: 'receivePublishedInvitationForDemo',
          params: {
            'deliveryId': _is.ParameterDescription(
              name: 'deliveryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['schedulingDemo']
                          as _ik68ors2.SchedulingDemoEndpoint)
                      .receivePublishedInvitationForDemo(
                        session,
                        params['deliveryId'],
                      ),
        ),
        'receiveAttendeeRefreshForDemo': _is.MethodConnector(
          name: 'receiveAttendeeRefreshForDemo',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'deliveryId': _is.ParameterDescription(
              name: 'deliveryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['schedulingDemo']
                          as _ik68ors2.SchedulingDemoEndpoint)
                      .receiveAttendeeRefreshForDemo(
                        session,
                        params['eventId'],
                        params['deliveryId'],
                      ),
        ),
        'receiveAttendeeCounterForDemo': _is.MethodConnector(
          name: 'receiveAttendeeCounterForDemo',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'deliveryId': _is.ParameterDescription(
              name: 'deliveryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['schedulingDemo']
                          as _ik68ors2.SchedulingDemoEndpoint)
                      .receiveAttendeeCounterForDemo(
                        session,
                        params['eventId'],
                        params['deliveryId'],
                      ),
        ),
        'receiveCorrelatedDeclineForDemo': _is.MethodConnector(
          name: 'receiveCorrelatedDeclineForDemo',
          params: {
            'declineId': _is.ParameterDescription(
              name: 'declineId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'proposalId': _is.ParameterDescription(
              name: 'proposalId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['schedulingDemo']
                          as _ik68ors2.SchedulingDemoEndpoint)
                      .receiveCorrelatedDeclineForDemo(
                        session,
                        params['declineId'],
                        params['proposalId'],
                      ),
        ),
        'simulateCounter': _is.MethodConnector(
          name: 'simulateCounter',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'deliveryId': _is.ParameterDescription(
              name: 'deliveryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'attendee': _is.ParameterDescription(
              name: 'attendee',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['schedulingDemo']
                          as _ik68ors2.SchedulingDemoEndpoint)
                      .simulateCounter(
                        session,
                        params['eventId'],
                        params['deliveryId'],
                        params['attendee'],
                      ),
        ),
        'simulateRefresh': _is.MethodConnector(
          name: 'simulateRefresh',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'attendeeAddress': _is.ParameterDescription(
              name: 'attendeeAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'originalStart': _is.ParameterDescription(
              name: 'originalStart',
              type: _is.getType<_ipn35bcd.CalendarEventTiming?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['schedulingDemo']
                          as _ik68ors2.SchedulingDemoEndpoint)
                      .simulateRefresh(
                        session,
                        params['eventId'],
                        params['commandId'],
                        params['attendeeAddress'],
                        params['originalStart'],
                      ),
        ),
        'simulateReply': _is.MethodConnector(
          name: 'simulateReply',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'attendeeAddress': _is.ParameterDescription(
              name: 'attendeeAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'participation': _is.ParameterDescription(
              name: 'participation',
              type: _is.getType<_ipn35bcd.CalendarSchedulingParticipation>(),
              nullable: false,
            ),
            'sequence': _is.ParameterDescription(
              name: 'sequence',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'sourceStamp': _is.ParameterDescription(
              name: 'sourceStamp',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'comment': _is.ParameterDescription(
              name: 'comment',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'originalStart': _is.ParameterDescription(
              name: 'originalStart',
              type: _is.getType<_ipn35bcd.CalendarEventTiming?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['schedulingDemo']
                          as _ik68ors2.SchedulingDemoEndpoint)
                      .simulateReply(
                        session,
                        params['eventId'],
                        params['commandId'],
                        params['attendeeAddress'],
                        params['participation'],
                        params['sequence'],
                        params['sourceStamp'],
                        params['comment'],
                        params['originalStart'],
                      ),
        ),
      },
    );
    connectors['smoke'] = _is.EndpointConnector(
      name: 'smoke',
      endpoint: endpoints['smoke']!,
      methodConnectors: {
        'whoAmI': _is.MethodConnector(
          name: 'whoAmI',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['smoke'] as _ivabzmjp.SmokeEndpoint).whoAmI(
                session,
              ),
        ),
      },
    );
  }

  @override
  _is.FutureCallDispatch? get futureCalls {
    return _ilebb88e.FutureCalls();
  }
}

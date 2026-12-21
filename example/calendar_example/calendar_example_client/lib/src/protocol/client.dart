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
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as _imrxcdin;
import 'package:serverpod_calendar_feed_client/serverpod_calendar_feed_client.dart'
    as _ithfap9s;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:serverpod_notifications_client/serverpod_notifications_client.dart'
    as _i9wvmat7;

import 'protocol.dart' as _il2as5qe;

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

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

/// Exposes Serverpod's standard JWT refresh and rotation endpoint.
/// {@category Endpoint}
class EndpointRefreshJwtTokens extends _iacc.EndpointRefreshJwtTokens {
  EndpointRefreshJwtTokens(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'refreshJwtTokens';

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
        'refreshJwtTokens',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Synthetic fixtures only. Callers cannot supply sender proof or raw mail.
/// {@category Endpoint}
class EndpointFreeBusyDemo extends _isc.EndpointRef {
  EndpointFreeBusyDemo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'freeBusyDemo';

  _ida.Future<_imrxcdin.CalendarFreeBusyIngressReceipt> simulate(
    _isc.UuidValue calendarId,
    _isc.UuidValue commandId,
    DateTime fromUtc,
    DateTime untilUtc, {
    required bool publish,
  }) => caller.callServerEndpoint<_imrxcdin.CalendarFreeBusyIngressReceipt>(
    'freeBusyDemo',
    'simulate',
    {
      'calendarId': calendarId,
      'commandId': commandId,
      'fromUtc': fromUtc,
      'untilUtc': untilUtc,
      'publish': publish,
    },
  );

  _ida.Future<_imrxcdin.CalendarFreeBusyIngressReceipt> simulateReply(
    _isc.UuidValue outgoingId,
    _isc.UuidValue commandId,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarFreeBusyIngressReceipt>(
    'freeBusyDemo',
    'simulateReply',
    {
      'outgoingId': outgoingId,
      'commandId': commandId,
    },
  );
}

/// Development/test simulator. No untrusted sender proof or bytes are accepted.
/// {@category Endpoint}
class EndpointInvitationDemo extends _isc.EndpointRef {
  EndpointInvitationDemo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'invitationDemo';

  /// Build one fixed synthetic inherited addition for the user's adopted demo.
  _ida.Future<_imrxcdin.CalendarInvitationAddIngressReceipt> simulateAddition(
    _isc.UuidValue invitationId,
    _isc.UuidValue deliveryId,
    int sequence,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarInvitationAddIngressReceipt>(
    'invitationDemo',
    'simulateAddition',
    {
      'invitationId': invitationId,
      'deliveryId': deliveryId,
      'sequence': sequence,
    },
  );

  /// Fixed synthetic original from the recurring demo; no sender proof input.
  _ida.Future<_imrxcdin.CalendarInvitationReceipt> simulateOccurrence(
    _isc.UuidValue invitationId,
    _isc.UuidValue commandId,
    int sequence,
    bool cancel,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarInvitationReceipt>(
    'invitationDemo',
    'simulateOccurrence',
    {
      'invitationId': invitationId,
      'commandId': commandId,
      'sequence': sequence,
      'cancel': cancel,
    },
  );

  /// Synthetic review-only range; never applies native future cancellation.
  _ida.Future<_imrxcdin.CalendarInvitationReceipt> simulateRange(
    _isc.UuidValue invitationId,
    _isc.UuidValue commandId,
    int sequence,
    bool cancel,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarInvitationReceipt>(
    'invitationDemo',
    'simulateRange',
    {
      'invitationId': invitationId,
      'commandId': commandId,
      'sequence': sequence,
      'cancel': cancel,
    },
  );

  _ida.Future<_imrxcdin.CalendarInvitationReceipt> simulate(
    _isc.UuidValue invitationId,
    _isc.UuidValue commandId,
    int? sequence,
    String summary,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarInvitationReceipt>(
    'invitationDemo',
    'simulate',
    {
      'invitationId': invitationId,
      'commandId': commandId,
      'sequence': sequence,
      'summary': summary,
    },
  );

  _ida.Future<_imrxcdin.CalendarInvitationReceipt> simulateRecurring(
    _isc.UuidValue invitationId,
    _isc.UuidValue commandId,
    int? sequence,
    String summary,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarInvitationReceipt>(
    'invitationDemo',
    'simulateRecurring',
    {
      'invitationId': invitationId,
      'commandId': commandId,
      'sequence': sequence,
      'summary': summary,
    },
  );

  /// Complete whole-series example; no real transport or sender proof input.
  _ida.Future<_imrxcdin.CalendarInvitationReceipt> simulateBundle(
    _isc.UuidValue invitationId,
    _isc.UuidValue commandId,
    int? sequence,
    String summary,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarInvitationReceipt>(
    'invitationDemo',
    'simulateBundle',
    {
      'invitationId': invitationId,
      'commandId': commandId,
      'sequence': sequence,
      'summary': summary,
    },
  );

  _ida.Future<_imrxcdin.CalendarInvitationReceipt> simulateBundleUpdate(
    _isc.UuidValue invitationId,
    _isc.UuidValue commandId,
    int childSequence,
    int? masterSequence,
    String summary,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarInvitationReceipt>(
    'invitationDemo',
    'simulateBundleUpdate',
    {
      'invitationId': invitationId,
      'commandId': commandId,
      'childSequence': childSequence,
      'masterSequence': masterSequence,
      'summary': summary,
    },
  );

  _ida.Future<_imrxcdin.CalendarInvitationReceipt>
  simulateSingleComponentBundle(
    _isc.UuidValue invitationId,
    _isc.UuidValue commandId,
    int originalDay,
    int childSequence,
    bool detached,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarInvitationReceipt>(
    'invitationDemo',
    'simulateSingleComponentBundle',
    {
      'invitationId': invitationId,
      'commandId': commandId,
      'originalDay': originalDay,
      'childSequence': childSequence,
      'detached': detached,
    },
  );

  _ida.Future<_imrxcdin.CalendarInvitationReceipt> simulateCancellation(
    _isc.UuidValue invitationId,
    _isc.UuidValue commandId,
    int sequence,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarInvitationReceipt>(
    'invitationDemo',
    'simulateCancellation',
    {
      'invitationId': invitationId,
      'commandId': commandId,
      'sequence': sequence,
    },
  );
}

/// Transient authorized hints only. Recovery reads the durable generic module.
/// {@category Endpoint}
class EndpointNotificationStream extends _isc.EndpointRef {
  EndpointNotificationStream(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notificationStream';

  _ida.Stream<_i9wvmat7.NotificationHint> watch() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i9wvmat7.NotificationHint>,
        _i9wvmat7.NotificationHint
      >(
        'notificationStream',
        'watch',
        {},
        {},
      );
}

/// Only fixed synthetic source data; callers cannot submit a trusted origin.
/// {@category Endpoint}
class EndpointPublicationDemo extends _isc.EndpointRef {
  EndpointPublicationDemo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'publicationDemo';

  _ida.Future<_imrxcdin.CalendarIncomingPublicationIngressReceipt> simulate(
    _isc.UuidValue publicationId,
    _isc.UuidValue commandId,
    int sequence,
    bool cancel,
    bool recurring,
    String summary, {
    required bool bundled,
    int? occurrenceSequence,
  }) => caller
      .callServerEndpoint<_imrxcdin.CalendarIncomingPublicationIngressReceipt>(
        'publicationDemo',
        'simulate',
        {
          'publicationId': publicationId,
          'commandId': commandId,
          'sequence': sequence,
          'cancel': cancel,
          'recurring': recurring,
          'summary': summary,
          'bundled': bundled,
          'occurrenceSequence': occurrenceSequence,
        },
      );
}

/// Synthetic private-owner test ingress, deliberately unavailable in production.
/// {@category Endpoint}
class EndpointSchedulingDemo extends _isc.EndpointRef {
  EndpointSchedulingDemo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'schedulingDemo';

  /// Exercises the trusted batch path with test-owned organizer and sender
  /// evidence. The selected dates are original UTC starts in this fixture.
  _ida.Future<_isc.UuidValue> simulateReplyBatch(
    _isc.UuidValue eventId,
    _isc.UuidValue deliveryId,
    String attendeeAddress,
    DateTime firstOriginal,
    DateTime lastOriginal,
    DateTime sourceStamp,
  ) => caller.callServerEndpoint<_isc.UuidValue>(
    'schedulingDemo',
    'simulateReplyBatch',
    {
      'eventId': eventId,
      'deliveryId': deliveryId,
      'attendeeAddress': attendeeAddress,
      'firstOriginal': firstOriginal,
      'lastOriginal': lastOriginal,
      'sourceStamp': sourceStamp,
    },
  );

  _ida.Future<_isc.UuidValue?> processSchedulingForDemo(
    _isc.UuidValue eventId,
    String recipientAddress,
  ) => caller.callServerEndpoint<_isc.UuidValue?>(
    'schedulingDemo',
    'processSchedulingForDemo',
    {
      'eventId': eventId,
      'recipientAddress': recipientAddress,
    },
  );

  /// Import an actual accepted synthetic delivery addressed to this demo user.
  _ida.Future<_imrxcdin.CalendarInvitationReceipt>
  receivePublishedInvitationForDemo(_isc.UuidValue deliveryId) =>
      caller.callServerEndpoint<_imrxcdin.CalendarInvitationReceipt>(
        'schedulingDemo',
        'receivePublishedInvitationForDemo',
        {'deliveryId': deliveryId},
      );

  _ida.Future<_isc.UuidValue> receiveAttendeeRefreshForDemo(
    _isc.UuidValue eventId,
    _isc.UuidValue deliveryId,
  ) => caller.callServerEndpoint<_isc.UuidValue>(
    'schedulingDemo',
    'receiveAttendeeRefreshForDemo',
    {
      'eventId': eventId,
      'deliveryId': deliveryId,
    },
  );

  _ida.Future<_isc.UuidValue> receiveAttendeeCounterForDemo(
    _isc.UuidValue eventId,
    _isc.UuidValue deliveryId,
  ) => caller.callServerEndpoint<_isc.UuidValue>(
    'schedulingDemo',
    'receiveAttendeeCounterForDemo',
    {
      'eventId': eventId,
      'deliveryId': deliveryId,
    },
  );

  _ida.Future<_isc.UuidValue> receiveCorrelatedDeclineForDemo(
    _isc.UuidValue declineId,
    _isc.UuidValue proposalId,
  ) => caller.callServerEndpoint<_isc.UuidValue>(
    'schedulingDemo',
    'receiveCorrelatedDeclineForDemo',
    {
      'declineId': declineId,
      'proposalId': proposalId,
    },
  );

  /// Synthetic development/test timing proposal with a fixed verified origin.
  _ida.Future<_isc.UuidValue> simulateCounter(
    _isc.UuidValue eventId,
    _isc.UuidValue deliveryId,
    String attendee,
  ) => caller.callServerEndpoint<_isc.UuidValue>(
    'schedulingDemo',
    'simulateCounter',
    {
      'eventId': eventId,
      'deliveryId': deliveryId,
      'attendee': attendee,
    },
  );

  _ida.Future<_isc.UuidValue> simulateRefresh(
    _isc.UuidValue eventId,
    _isc.UuidValue commandId,
    String attendeeAddress,
    _imrxcdin.CalendarEventTiming? originalStart,
  ) => caller.callServerEndpoint<_isc.UuidValue>(
    'schedulingDemo',
    'simulateRefresh',
    {
      'eventId': eventId,
      'commandId': commandId,
      'attendeeAddress': attendeeAddress,
      'originalStart': originalStart,
    },
  );

  _ida.Future<_imrxcdin.CalendarSchedulingReplyReceipt> simulateReply(
    _isc.UuidValue eventId,
    _isc.UuidValue commandId,
    String attendeeAddress,
    _imrxcdin.CalendarSchedulingParticipation participation,
    int? sequence,
    DateTime sourceStamp,
    String? comment,
    _imrxcdin.CalendarEventTiming? originalStart,
  ) => caller.callServerEndpoint<_imrxcdin.CalendarSchedulingReplyReceipt>(
    'schedulingDemo',
    'simulateReply',
    {
      'eventId': eventId,
      'commandId': commandId,
      'attendeeAddress': attendeeAddress,
      'participation': participation,
      'sequence': sequence,
      'sourceStamp': sourceStamp,
      'comment': comment,
      'originalStart': originalStart,
    },
  );
}

/// Host-side authenticated identity check, separate from calendar storage.
/// {@category Endpoint}
class EndpointSmoke extends _isc.EndpointRef {
  EndpointSmoke(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'smoke';

  _ida.Future<String> whoAmI() => caller.callServerEndpoint<String>(
    'smoke',
    'whoAmI',
    {},
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _imrxcdin.Caller serverpod_calendar = _imrxcdin.Caller(_client);

  late final _ithfap9s.Caller serverpod_calendar_feed = _ithfap9s.Caller(
    _client,
  );

  late final _i9wvmat7.Caller serverpod_notifications = _i9wvmat7.Caller(
    _client,
  );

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

  late final EndpointRefreshJwtTokens refreshJwtTokens =
      EndpointRefreshJwtTokens(this);

  late final EndpointFreeBusyDemo freeBusyDemo = EndpointFreeBusyDemo(this);

  late final EndpointInvitationDemo invitationDemo = EndpointInvitationDemo(
    this,
  );

  late final EndpointNotificationStream notificationStream =
      EndpointNotificationStream(this);

  late final EndpointPublicationDemo publicationDemo = EndpointPublicationDemo(
    this,
  );

  late final EndpointSchedulingDemo schedulingDemo = EndpointSchedulingDemo(
    this,
  );

  late final EndpointSmoke smoke = EndpointSmoke(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'refreshJwtTokens': refreshJwtTokens,
    'freeBusyDemo': freeBusyDemo,
    'invitationDemo': invitationDemo,
    'notificationStream': notificationStream,
    'publicationDemo': publicationDemo,
    'schedulingDemo': schedulingDemo,
    'smoke': smoke,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_calendar': modules.serverpod_calendar,
    'serverpod_calendar_feed': modules.serverpod_calendar_feed,
    'serverpod_notifications': modules.serverpod_notifications,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}

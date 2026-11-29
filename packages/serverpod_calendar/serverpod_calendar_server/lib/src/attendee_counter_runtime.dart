import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import 'calendar_authorization.dart';
import 'generated/protocol.dart';
import 'invitation_response_runtime.dart';
import 'invitation_runtime.dart';

enum CalendarAttendeeCounterOperation {
  read,
  readSource,
  send,
  dispatch,
  receiveDecline,
}

/// Only the trusted host integration can call the intake boundary.
final class CalendarAttendeeDeclineDelivery {
  CalendarAttendeeDeclineDelivery({
    required this.ingressKey,
    required this.originReference,
    required Uint8List bytes,
  }) : _bytes = Uint8List.fromList(bytes);

  final String ingressKey, originReference;
  final Uint8List _bytes;
  Uint8List get bytes => Uint8List.fromList(_bytes);
}

/// Host evidence must bind this authenticated organizer to the original
/// proposal through independently trusted metadata.
final class CalendarAttendeeDeclineProof {
  const CalendarAttendeeDeclineProof({
    required this.recipient,
    required this.proposalId,
    required this.organizerAddress,
    required this.authorityRef,
    required this.originRouteRef,
    required this.correlationRef,
  });

  final CalendarInvitationRecipient recipient;
  final UuidValue proposalId;
  final String organizerAddress, authorityRef, originRouteRef, correlationRef;
}

final class CalendarAttendeeCounterContext {
  const CalendarAttendeeCounterContext({
    required this.operation,
    required this.recipient,
    required this.invitation,
    this.actor,
    this.sourceId,
    this.sourceRevision,
    this.sourceDigest,
    this.sourceMessage,
    this.outgoingMessage,
    this.payloadDigest,
    this.authority,
    this.proposalId,
    this.declineMessage,
    this.declineProof,
    this.isRetry = false,
  });

  final CalendarAttendeeCounterOperation operation;
  final CalendarInvitationRecipient recipient;
  final CalendarInvitationView invitation;
  final CalendarHostContext? actor;
  final UuidValue? sourceId, proposalId;
  final int? sourceRevision;
  final String? sourceDigest, payloadDigest;
  final IcalendarSchedulingMessage? sourceMessage,
      outgoingMessage,
      declineMessage;
  final CalendarInvitationResponseAuthority? authority;
  final CalendarAttendeeDeclineProof? declineProof;
  final bool isRetry;
}

abstract interface class CalendarAttendeeCounterHost {
  CalendarAuthorizationGuarantee get guarantee;

  Future<CalendarInvitationResponseAuthority> resolve(
    Session session,
    CalendarAttendeeCounterContext context,
    Transaction transaction,
  );

  Future<CalendarAttendeeDeclineProof> correlateDecline(
    Session session,
    CalendarAttendeeDeclineDelivery delivery,
    IcalendarSchedulingMessage decline,
  );

  /// Check source access, complete message and route under the declared
  /// guarantee. Dispatch and intake contexts have no native actor.
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarAttendeeCounterContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  );
}

final class CalendarAttendeeCounterRuntime {
  const CalendarAttendeeCounterRuntime({
    required this.host,
    required this.transport,
  });

  final CalendarAttendeeCounterHost host;
  final CalendarInvitationResponseTransport transport;
}

import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import 'calendar_authorization.dart';
import 'scheduling_runtime.dart';

enum CalendarEventCounterOperation {
  receive,
  read,
  readSource,
  dismiss,
  accept,
  decline,
  dispatchDecline,
}

/// The integration supplies the target and origin from trusted delivery context.
final class CalendarEventCounterDelivery {
  CalendarEventCounterDelivery({
    required this.scopeKey,
    required this.eventId,
    required this.namespace,
    required this.deliveryKey,
    required this.originReference,
    required Uint8List bytes,
  }) : _bytes = Uint8List.fromList(bytes);

  final String scopeKey, namespace, deliveryKey, originReference;
  final UuidValue eventId;
  final Uint8List _bytes;
  Uint8List get bytes => Uint8List.fromList(_bytes);
}

final class CalendarEventCounterContext {
  const CalendarEventCounterContext({
    required this.operation,
    required this.scopeKey,
    required this.current,
    required this.proposal,
    required this.sourceDigest,
    required this.publicationId,
    required this.generation,
    required this.published,
    required this.attendeeAddress,
    required this.originReference,
    this.actor,
    this.delivery,
    this.proposalId,
    this.proposed,
    this.outgoing,
    this.outgoingDigest,
    this.authority,
    this.retry = false,
  });

  final CalendarEventCounterOperation operation;
  final String scopeKey, sourceDigest, attendeeAddress, originReference;
  final CalendarEventPolicySnapshot current;
  final IcalendarSchedulingMessage proposal, published;
  final UuidValue publicationId;
  final int generation;
  final CalendarHostContext? actor;
  final CalendarEventCounterDelivery? delivery;
  final UuidValue? proposalId;
  final CalendarEventPolicySnapshot? proposed;
  final IcalendarSchedulingMessage? outgoing;
  final String? outgoingDigest;
  final CalendarSchedulingAuthority? authority;
  final bool retry;
}

abstract interface class CalendarEventCounterHost {
  CalendarAuthorizationGuarantee get guarantee;

  /// Verify the actual proposer independently from optional source attendees.
  Future<String> resolveAttendee(
    Session session,
    CalendarEventCounterDelivery delivery,
    IcalendarSchedulingMessage proposal,
  );

  /// Worker contexts are actor-free and must verify the exact retained route.
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarEventCounterContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  );
}

final class CalendarEventCounterRuntime {
  const CalendarEventCounterRuntime({
    required this.host,
    required this.transport,
  });

  final CalendarEventCounterHost host;
  final CalendarSchedulingTransport transport;
}

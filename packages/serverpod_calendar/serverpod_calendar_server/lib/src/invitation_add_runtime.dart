import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import 'calendar_authorization.dart';
import 'invitation_runtime.dart';

enum CalendarInvitationAddOperation { receive, read, dismiss, apply, absorb }

final class CalendarInvitationAddTarget {
  const CalendarInvitationAddTarget(this.recipient, this.linkId);

  final CalendarInvitationRecipient recipient;
  final UuidValue linkId;
}

final class CalendarInvitationAddContext {
  const CalendarInvitationAddContext({
    required this.operation,
    required this.recipient,
    required this.linkId,
    required this.link,
    required this.current,
    required this.basisSourceId,
    required this.basisMessage,
    required this.source,
    required this.sourceDigest,
    required this.originReference,
    this.noticeId,
    this.actor,
    this.proposed,
    this.retry = false,
  });

  final CalendarInvitationAddOperation operation;
  final CalendarInvitationRecipient recipient;
  final UuidValue linkId;
  final CalendarInvitationLinkSource link;
  final CalendarEventPolicySnapshot current;
  final UuidValue basisSourceId;
  final IcalendarSchedulingMessage basisMessage;
  final IcalendarSchedulingMessage source;
  final String sourceDigest;
  final String originReference;
  final UuidValue? noticeId;
  final CalendarHostContext? actor;
  final CalendarEventPolicySnapshot? proposed;
  final bool retry;
}

/// The host verifies the actual organizer, delivery purpose and recipient.
/// The pure ADD's participant claims never resolve the trusted target.
abstract interface class CalendarInvitationAddHost {
  CalendarAuthorizationGuarantee get guarantee;

  Future<CalendarInvitationAddTarget> resolveDelivery(
    Session session,
    CalendarInvitationDelivery delivery,
    IcalendarSchedulingMessage message,
  );

  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarInvitationAddContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  );
}

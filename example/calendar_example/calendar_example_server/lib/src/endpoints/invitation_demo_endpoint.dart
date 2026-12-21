import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import '../imip_ingress.dart';
import '../synthetic_imip_input.dart';

/// Development/test simulator. No untrusted sender proof or bytes are accepted.
class InvitationDemoEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Build one fixed synthetic inherited addition for the user's adopted demo.
  Future<CalendarInvitationAddIngressReceipt> simulateAddition(
    Session session,
    UuidValue invitationId,
    UuidValue deliveryId,
    int sequence,
  ) async {
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        sequence < 1 ||
        sequence > 2147483647) {
      throw CalendarException(
        code: CalendarFailureCode.validation,
        message: 'Invalid simulation',
      );
    }
    final user = session.authenticated!.userIdentifier;
    final service = CalendarModule.service(session);
    final invitation = await service.getInvitation(invitationId);
    final link = await service.invitationLink(invitationId);
    if (link == null ||
        !invitation.recurring ||
        !invitation.uid.startsWith('synthetic-invitation:$user:')) {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'Addition access denied',
      );
    }
    final source = [
      'BEGIN:VCALENDAR',
      'VERSION:2.0',
      'PRODID:-//Synthetic invitation//EN',
      'METHOD:ADD',
      'BEGIN:VEVENT',
      'UID:${encodeIcalendarText(invitation.uid)}',
      'DTSTAMP:20260102T000000Z',
      'SEQUENCE:$sequence',
      'DTSTART:20300107T090000Z',
      'DTEND:20300107T100000Z',
      'SUMMARY:${encodeIcalendarText(invitation.summary ?? '')}',
      'ORGANIZER:mailto:organizer@example.invalid',
      'END:VEVENT',
      'END:VCALENDAR',
      '',
    ].join('\r\n');
    return receiveHostImipInvitationAdd(
      session,
      raw: composeSyntheticIngressMime(
        utf8.encode(source),
        method: IcalendarSchedulingMethod.add,
      ),
      outerProtection: ImipProtection.none,
      namespace: 'example.invitation.add:${link.id}',
      deliveryKey: deliveryId.toString(),
      originReference: 'synthetic-add:$user',
    );
  }

  /// Fixed synthetic original from the recurring demo; no sender proof input.
  Future<CalendarInvitationReceipt> simulateOccurrence(
    Session session,
    UuidValue invitationId,
    UuidValue commandId,
    int sequence,
    bool cancel,
  ) => _simulateOccurrence(
    session,
    invitationId,
    commandId,
    sequence,
    cancel,
    false,
  );

  /// Synthetic review-only range; never applies native future cancellation.
  Future<CalendarInvitationReceipt> simulateRange(
    Session session,
    UuidValue invitationId,
    UuidValue commandId,
    int sequence,
    bool cancel,
  ) => _simulateOccurrence(
    session,
    invitationId,
    commandId,
    sequence,
    cancel,
    true,
  );

  Future<CalendarInvitationReceipt> _simulateOccurrence(
    Session session,
    UuidValue invitationId,
    UuidValue commandId,
    int sequence,
    bool cancel,
    bool range,
  ) async {
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        sequence < 1 ||
        sequence > 2147483647) {
      throw CalendarException(
        code: CalendarFailureCode.validation,
        message: 'Invalid simulation',
      );
    }
    final user = session.authenticated!.userIdentifier;
    final method = cancel
        ? IcalendarSchedulingMethod.cancel
        : IcalendarSchedulingMethod.request;
    final source = [
      'BEGIN:VCALENDAR',
      'VERSION:2.0',
      'PRODID:-//Synthetic invitation//EN',
      'METHOD:${cancel ? 'CANCEL' : 'REQUEST'}',
      'BEGIN:VEVENT',
      'UID:synthetic-invitation:$user:$invitationId',
      'DTSTAMP:20260101T000000Z',
      'SEQUENCE:$sequence',
      // Keep single demos on the PERIOD original, separate from range anchors.
      'RECURRENCE-ID${range ? ';RANGE=THISANDFUTURE' : ''}:203001${range ? '03' : '05'}T090000Z',
      if (cancel)
        'STATUS:CANCELLED'
      else ...[
        'DTSTART:20300103T110000Z',
        'DTEND:20300103T120000Z',
        'SUMMARY:Synthetic occurrence update',
      ],
      'ORGANIZER:mailto:organizer@example.invalid',
      'ATTENDEE:mailto:demo-$user@example.invalid',
      'END:VEVENT',
      'END:VCALENDAR',
      '',
    ].join('\r\n');
    return receiveHostImipInvitation(
      session,
      namespace: 'example.invitation',
      deliveryKey: commandId.toString(),
      originReference: 'synthetic:$user',
      outerProtection: ImipProtection.none,
      raw: composeSyntheticIngressMime(utf8.encode(source), method: method),
    );
  }

  Future<CalendarInvitationReceipt> simulate(
    Session session,
    UuidValue invitationId,
    UuidValue commandId,
    int? sequence,
    String summary,
  ) => _simulate(session, invitationId, commandId, sequence, summary, false);

  Future<CalendarInvitationReceipt> simulateRecurring(
    Session session,
    UuidValue invitationId,
    UuidValue commandId,
    int? sequence,
    String summary,
  ) => _simulate(session, invitationId, commandId, sequence, summary, true);

  /// Complete whole-series example; no real transport or sender proof input.
  Future<CalendarInvitationReceipt> simulateBundle(
    Session session,
    UuidValue invitationId,
    UuidValue commandId,
    int? sequence,
    String summary,
  ) => _simulate(
    session,
    invitationId,
    commandId,
    sequence,
    summary,
    true,
    bundle: true,
  );

  Future<CalendarInvitationReceipt> simulateBundleUpdate(
    Session session,
    UuidValue invitationId,
    UuidValue commandId,
    int childSequence,
    int? masterSequence,
    String summary,
  ) => _simulate(
    session,
    invitationId,
    commandId,
    masterSequence,
    summary,
    true,
    bundle: true,
    bundleChildSequence: childSequence,
  );

  Future<CalendarInvitationReceipt> simulateSingleComponentBundle(
    Session session,
    UuidValue invitationId,
    UuidValue commandId,
    int originalDay,
    int childSequence,
    bool detached,
  ) => _simulate(
    session,
    invitationId,
    commandId,
    null,
    'Synthetic single-component bundle',
    true,
    bundle: true,
    bundleChildSequence: childSequence,
    singleBundleDay: originalDay,
    detachedBundle: detached,
  );

  Future<CalendarInvitationReceipt> _simulate(
    Session session,
    UuidValue invitationId,
    UuidValue commandId,
    int? sequence,
    String summary,
    bool recurring, {
    bool bundle = false,
    int? bundleChildSequence,
    int? singleBundleDay,
    bool detachedBundle = false,
  }) async {
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        summary.runes.length > 256 ||
        singleBundleDay != null && !{3, 5}.contains(singleBundleDay) ||
        sequence != null && (sequence < 0 || sequence > 2147483647) ||
        bundleChildSequence != null &&
            (bundleChildSequence < 0 || bundleChildSequence > 2147483647)) {
      throw CalendarException(
        code: CalendarFailureCode.validation,
        message: 'Invalid simulation',
      );
    }
    final user = session.authenticated!.userIdentifier;
    final source = [
      'BEGIN:VCALENDAR',
      'VERSION:2.0',
      'PRODID:-//Synthetic invitation//EN',
      'METHOD:REQUEST',
      if (!detachedBundle) ...[
        'BEGIN:VEVENT',
        'UID:synthetic-invitation:$user:$invitationId',
        'DTSTAMP:20260101T000000Z',
        if (sequence != null) 'SEQUENCE:$sequence',
        'DTSTART:20300101T090000Z',
        if (recurring) ...[
          'DTEND:20300101T100000Z',
          'RRULE:FREQ=DAILY;COUNT=3',
          'EXDATE:20300102T090000Z',
          'RDATE;VALUE=PERIOD:20300105T090000Z/PT2H',
        ],
        'SUMMARY:${encodeIcalendarText(summary)}',
        'ORGANIZER:mailto:organizer@example.invalid',
        'ATTENDEE:mailto:demo-$user@example.invalid',
        'END:VEVENT',
      ],
      if (bundle && singleBundleDay != null) ...[
        for (final day in [3, 5])
          if (!detachedBundle || day == singleBundleDay) ...[
            'BEGIN:VEVENT',
            'UID:synthetic-invitation:$user:$invitationId',
            'DTSTAMP:20260102T000000Z',
            'SEQUENCE:${day == singleBundleDay ? bundleChildSequence : 1}',
            'RECURRENCE-ID:2030010${day}T090000Z',
            'DTSTART:2030010${day}T110000Z',
            'DTEND:2030010${day}T120000Z',
            'SUMMARY:Synthetic single $day version ${day == singleBundleDay ? bundleChildSequence : 1}',
            'ORGANIZER:mailto:organizer@example.invalid',
            'ATTENDEE:mailto:demo-$user@example.invalid',
            'END:VEVENT',
          ],
      ] else if (bundle)
        for (final future in [false, true]) ...[
          'BEGIN:VEVENT',
          'UID:synthetic-invitation:$user:$invitationId',
          'DTSTAMP:20260102T000000Z',
          if (future)
            'SEQUENCE:12'
          else if (bundleChildSequence != null)
            'SEQUENCE:$bundleChildSequence',
          'RECURRENCE-ID${future ? ';RANGE=THISANDFUTURE' : ''}:2030010${future ? '5' : '3'}T090000Z',
          'DTSTART:2030010${future ? '5' : '3'}T110000Z',
          'DTEND:2030010${future ? '5' : '3'}T120000Z',
          'SUMMARY:${future
              ? 'Synthetic future timing'
              : bundleChildSequence == null
              ? 'Synthetic single timing'
              : 'Synthetic single timing $bundleChildSequence'}',
          'ORGANIZER:mailto:organizer@example.invalid',
          'ATTENDEE:mailto:demo-$user@example.invalid',
          'END:VEVENT',
        ],
      'END:VCALENDAR',
      '',
    ].join('\r\n');
    return receiveHostImipInvitation(
      session,
      namespace: 'example.invitation',
      deliveryKey: commandId.toString(),
      originReference: 'synthetic:$user',
      outerProtection: ImipProtection.none,
      raw: composeSyntheticIngressMime(
        utf8.encode(source),
        method: IcalendarSchedulingMethod.request,
      ),
    );
  }

  Future<CalendarInvitationReceipt> simulateCancellation(
    Session session,
    UuidValue invitationId,
    UuidValue commandId,
    int sequence,
  ) async {
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        sequence < 1 ||
        sequence > 2147483647) {
      throw CalendarException(
        code: CalendarFailureCode.validation,
        message: 'Invalid simulation',
      );
    }
    final user = session.authenticated!.userIdentifier;
    final source = [
      'BEGIN:VCALENDAR',
      'VERSION:2.0',
      'PRODID:-//Synthetic invitation//EN',
      'METHOD:CANCEL',
      'BEGIN:VEVENT',
      'UID:synthetic-invitation:$user:$invitationId',
      'DTSTAMP:20260101T000000Z',
      'SEQUENCE:$sequence',
      'STATUS:CANCELLED',
      'ORGANIZER:mailto:organizer@example.invalid',
      'ATTENDEE:mailto:demo-$user@example.invalid',
      'END:VEVENT',
      'END:VCALENDAR',
      '',
    ].join('\r\n');
    return receiveHostImipInvitation(
      session,
      namespace: 'example.invitation',
      deliveryKey: commandId.toString(),
      originReference: 'synthetic:$user',
      outerProtection: ImipProtection.none,
      raw: composeSyntheticIngressMime(
        utf8.encode(source),
        method: IcalendarSchedulingMethod.cancel,
      ),
    );
  }
}

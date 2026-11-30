import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_core/serverpod_calendar_core.dart'
    show TimedValue;
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import '../imip_ingress.dart';
import '../attendee_counter_runtime.dart';
import '../synthetic_imip_input.dart';

/// Synthetic private-owner test ingress, deliberately unavailable in production.
class SchedulingDemoEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  void _requireSynthetic(Session session) {
    if (!{'development', 'test'}.contains(session.serverpod.runMode)) {
      throw demoCounterDenied();
    }
  }

  /// Exercises the trusted batch path with test-owned organizer and sender
  /// evidence. The selected dates are original UTC starts in this fixture.
  Future<UuidValue> simulateReplyBatch(
    Session session,
    UuidValue eventId,
    UuidValue deliveryId,
    String attendeeAddress,
    DateTime firstOriginal,
    DateTime lastOriginal,
    DateTime sourceStamp,
  ) async {
    _requireSynthetic(session);
    final service = CalendarModule.service(session);
    await service.schedulingResponses(eventId);
    final status = await service.schedulingStatus(eventId);
    final id = session.authenticated!.userIdentifier;
    final scope = 'demo:user:$id';
    final publicationId = status.publicationId;
    final publication = publicationId == null
        ? null
        : await CalendarSchedulingPublicationRecord.db.findById(
            session,
            publicationId,
          );
    if (publication == null ||
        publication.scopeKey != scope ||
        !publication.recipients.contains(attendeeAddress)) {
      throw demoCounterDenied();
    }
    final batch = projectIcalendarOccurrenceReplyBatch(
      request: parseIcalendarSchedulingMessage(
        utf8.encode(publication.payload),
      ),
      firstOriginal: TimedValue.utc(firstOriginal),
      lastOriginal: TimedValue.utc(lastOriginal),
      attendee: attendeeAddress,
      stamp: sourceStamp,
      choice: IcalendarOccurrenceReplyChoice.accepted,
    );
    final receipt = await receiveHostImipReplyBatch(
      session,
      scopeKey: scope,
      eventId: eventId,
      namespace: 'demo-synthetic-reply-batch',
      deliveryKey: deliveryId.toString(),
      originReference: 'demo-owner:$id:$attendeeAddress',
      outerProtection: ImipProtection.none,
      raw: composeSyntheticIngressMime(
        batch.bytes,
        method: IcalendarSchedulingMethod.reply,
      ),
    );
    return receipt.receiptId;
  }

  Future<UuidValue?> processSchedulingForDemo(
    Session session,
    UuidValue eventId,
    String recipientAddress,
  ) async {
    _requireSynthetic(session);
    final status = await CalendarModule.service(session)
        .schedulingStatus(eventId);
    final publicationId = status.publicationId;
    if (publicationId == null) throw demoCounterDenied();
    await CalendarModule.runSchedulingMaintenance(session);
    await CalendarModule.runInvitationResponseMaintenance(session);
    final row = await CalendarSchedulingDeliveryRecord.db.findFirstRow(
      session,
      where: (row) =>
          row.publicationId.equals(publicationId) &
          row.recipientAddress.equals(recipientAddress),
    );
    return row?.state == CalendarSchedulingDeliveryState.accepted
        ? row!.deliveryKey
        : null;
  }

  /// Import an actual accepted synthetic delivery addressed to this demo user.
  Future<CalendarInvitationReceipt> receivePublishedInvitationForDemo(
    Session session,
    UuidValue deliveryId,
  ) async {
    _requireSynthetic(session);
    final user = session.authenticated!.userIdentifier;
    final row = await CalendarSchedulingDeliveryRecord.db.findFirstRow(
      session,
      where: (row) => row.deliveryKey.equals(deliveryId),
    );
    final resend = row == null
        ? await CalendarRefreshResendRecord.db.findById(session, deliveryId)
        : null;
    final basis = row?.publicationId ?? resend?.publicationId;
    if (basis == null ||
        (row?.state ?? resend?.state) !=
            CalendarSchedulingDeliveryState.accepted ||
        (row?.recipientAddress ?? resend?.recipientAddress) !=
            'mailto:demo-$user@example.invalid') {
      throw demoCounterDenied();
    }
    final publication = await CalendarSchedulingPublicationRecord.db.findById(
      session,
      basis,
    );
    if (publication == null || publication.method != 'REQUEST') {
      throw demoCounterDenied();
    }
    return receiveHostImipInvitation(
      session,
      namespace: 'example.invitation.native',
      deliveryKey: deliveryId.toString(),
      originReference: 'synthetic-published:${publication.id}',
      outerProtection: ImipProtection.none,
      raw: composeSyntheticIngressMime(
        utf8.encode(resend?.instancePayload ?? publication.payload),
        method: IcalendarSchedulingMethod.request,
      ),
    );
  }

  Future<UuidValue> receiveAttendeeRefreshForDemo(
    Session session,
    UuidValue eventId,
    UuidValue deliveryId,
  ) async {
    _requireSynthetic(session);
    final user = session.authenticated!.userIdentifier;
    final status = await CalendarModule.service(session)
        .schedulingStatus(eventId);
    final row = await CalendarAttendeeRefreshRecord.db.findById(
      session,
      deliveryId,
    );
    if (row == null ||
        row.state != CalendarInvitationResponseDeliveryState.accepted ||
        demoOrganizerId(row.organizerAddress) != user ||
        status.organizerAddress != row.organizerAddress) {
      throw demoCounterDenied();
    }
    return receiveHostImipRefresh(
      session,
      eventId: eventId,
      scopeKey: 'demo:user:$user',
      namespace: 'demo-synthetic-refresh',
      deliveryKey: deliveryId.toString(),
      originReference: 'demo-refresh:$user:${row.attendeeAddress}',
      outerProtection: ImipProtection.none,
      raw: composeSyntheticIngressMime(
        utf8.encode(row.payload),
        method: IcalendarSchedulingMethod.refresh,
      ),
    );
  }

  Future<UuidValue> receiveAttendeeCounterForDemo(
    Session session,
    UuidValue eventId,
    UuidValue deliveryId,
  ) async {
    _requireSynthetic(session);
    final user = session.authenticated!.userIdentifier;
    final status = await CalendarModule.service(session)
        .schedulingStatus(eventId);
    final row = await CalendarAttendeeCounterRecord.db.findById(
      session,
      deliveryId,
    );
    if (row == null ||
        row.state != CalendarInvitationResponseDeliveryState.accepted ||
        demoOrganizerId(row.organizerAddress) != user ||
        status.organizerAddress != row.organizerAddress) {
      throw demoCounterDenied();
    }
    return receiveHostImipCounter(
      session,
      eventId: eventId,
      scopeKey: 'demo:user:$user',
      namespace: demoAttendeeCounterNamespace,
      deliveryKey: deliveryId.toString(),
      originReference: 'demo-counter:$user:${row.attendeeAddress}',
      outerProtection: ImipProtection.none,
      raw: composeSyntheticIngressMime(
        utf8.encode(row.payload),
        method: IcalendarSchedulingMethod.counter,
      ),
    );
  }

  Future<UuidValue> receiveCorrelatedDeclineForDemo(
    Session session,
    UuidValue declineId,
    UuidValue proposalId,
  ) async {
    _requireSynthetic(session);
    final user = session.authenticated!.userIdentifier;
    final row = await CalendarCounterDeclineRecord.db.findById(
      session,
      declineId,
    );
    if (row == null ||
        row.state != CalendarSchedulingDeliveryState.accepted ||
        row.attendeeAddress != 'mailto:demo-$user@example.invalid') {
      throw demoCounterDenied();
    }
    return receiveHostImipAttendeeDecline(
      session,
      ingressKey: 'demo-decline:$declineId',
      originReference: 'demo-decline:$declineId:$proposalId',
      outerProtection: ImipProtection.none,
      raw: composeSyntheticIngressMime(
        utf8.encode(row.payload),
        method: IcalendarSchedulingMethod.declineCounter,
      ),
    );
  }

  /// Synthetic development/test timing proposal with a fixed verified origin.
  Future<UuidValue> simulateCounter(
    Session session,
    UuidValue eventId,
    UuidValue deliveryId,
    String attendee,
  ) async {
    final user = session.authenticated!.userIdentifier;
    final service = CalendarModule.service(session);
    final status = await service.schedulingStatus(eventId);
    final publicationId = status.publicationId;
    final publication = publicationId == null
        ? null
        : await CalendarSchedulingPublicationRecord.db.findById(
            session,
            publicationId,
          );
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        publication == null ||
        publication.scopeKey != 'demo:user:$user' ||
        publication.method != 'REQUEST' ||
        !publication.recipients.contains(attendee)) {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'Counter simulation denied',
      );
    }
    final message = parseIcalendarSchedulingMessage(
      utf8.encode(publication.payload),
    );
    final master = message.events.single;
    if (master.recurrence != null ||
        master.startTime == null ||
        master.startTime!.zoneId != null) {
      throw CalendarException(
        code: CalendarFailureCode.validation,
        message: 'Counter simulation requires a UTC event',
      );
    }
    final body = [
      'BEGIN:VCALENDAR',
      'VERSION:2.0',
      'PRODID:-//Synthetic counter//EN',
      'METHOD:COUNTER',
      'BEGIN:VEVENT',
      'UID:${encodeIcalendarText(message.uid)}',
      'DTSTAMP:20260102T000000Z',
      if (publication.sequence != 0) 'SEQUENCE:${publication.sequence}',
      'DTSTART:20300115T110000Z',
      'DTEND:20300115T120000Z',
      'SUMMARY:${encodeIcalendarText(master.summary?.value ?? '')}',
      'ORGANIZER:${status.organizerAddress}',
      'COMMENT:Synthetic alternative',
      'END:VEVENT',
      'END:VCALENDAR',
      '',
    ].join('\r\n');
    return receiveHostImipCounter(
      session,
      raw: composeSyntheticIngressMime(
        utf8.encode(body),
        method: IcalendarSchedulingMethod.counter,
      ),
      outerProtection: ImipProtection.none,
      scopeKey: publication.scopeKey,
      eventId: eventId,
      namespace: 'demo-synthetic-counter',
      deliveryKey: deliveryId.toString(),
      originReference: 'demo-counter:$user:$attendee',
    );
  }

  Future<UuidValue> simulateRefresh(
    Session session,
    UuidValue eventId,
    UuidValue commandId,
    String attendeeAddress,
    CalendarEventTiming? originalStart,
  ) async {
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        !RegExp(r'^mailto:[A-Za-z0-9._+\-]+@example\.invalid$')
            .hasMatch(attendeeAddress)) {
      throw CalendarException(
        code: CalendarFailureCode.validation,
        message: 'Invalid simulation',
      );
    }
    final service = CalendarModule.service(session);
    await service.listEventRefresh(eventId, 1, null);
    final event = await service.getEvent(
      eventId,
      CalendarEventFieldGroup.values,
    );
    final published = await service.schedulingStatus(eventId);
    final original = originalStart?.start;
    String two(int value) => value.toString().padLeft(2, '0');
    final date = original == null
        ? null
        : '${original.year}${two(original.month)}${two(original.day)}';
    final bytes = serializeIcalendarSyntax(
      IcalendarSyntaxDocument([
        IcalendarSyntaxComponent('VCALENDAR', [
          IcalendarSyntaxProperty('VERSION', '2.0'),
          IcalendarSyntaxProperty(
            'PRODID',
            '-//Synthetic refresh simulation//EN',
          ),
          IcalendarSyntaxProperty('METHOD', 'REFRESH'),
          if (originalStart?.zoneId != null)
            createIcalendarTimeZone(originalStart!.zoneId!),
          IcalendarSyntaxComponent('VEVENT', [
            IcalendarSyntaxProperty(
              'UID',
              encodeIcalendarText(event.protocolUid!),
            ),
            IcalendarSyntaxProperty('DTSTAMP', '20261128T120000Z'),
            IcalendarSyntaxProperty('ORGANIZER', published.organizerAddress!),
            IcalendarSyntaxProperty('ATTENDEE', attendeeAddress),
            if (original != null)
              IcalendarSyntaxProperty(
                'RECURRENCE-ID',
                originalStart!.kind == CalendarEventTimeKind.date
                    ? date!
                    : '${date}T${two(original.hour)}${two(original.minute)}${two(original.second)}'
                          '${originalStart.kind == CalendarEventTimeKind.utc ? 'Z' : ''}',
                parameters: [
                  if (originalStart.kind == CalendarEventTimeKind.date)
                    IcalendarSyntaxParameter('VALUE', ['DATE']),
                  if (originalStart.zoneId case final zone?)
                    IcalendarSyntaxParameter('TZID', [zone]),
                ],
              ),
          ]),
        ]),
      ]),
    );
    final id = session.authenticated!.userIdentifier;
    return receiveHostImipRefresh(
      session,
      scopeKey: 'demo:user:$id',
      eventId: eventId,
      namespace: 'demo-synthetic-refresh',
      deliveryKey: commandId.toString(),
      originReference: 'demo-refresh:$id:$attendeeAddress',
      outerProtection: ImipProtection.none,
      raw: composeSyntheticIngressMime(
        bytes,
        method: IcalendarSchedulingMethod.refresh,
      ),
    );
  }

  Future<CalendarSchedulingReplyReceipt> simulateReply(
    Session session,
    UuidValue eventId,
    UuidValue commandId,
    String attendeeAddress,
    CalendarSchedulingParticipation participation,
    int? sequence,
    DateTime sourceStamp,
    String? comment,
    CalendarEventTiming? originalStart,
  ) async {
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        !RegExp(r'^mailto:[A-Za-z0-9._+\-]+@example\.invalid$')
            .hasMatch(attendeeAddress) ||
        !sourceStamp.isUtc ||
        sourceStamp.microsecond != 0 ||
        sourceStamp.millisecond != 0 ||
        sourceStamp.year < 1970 ||
        sourceStamp.year >= 2100 ||
        (comment?.runes.length ?? 0) > 4096) {
      throw CalendarException(
        code: CalendarFailureCode.validation,
        message: 'Invalid simulation',
      );
    }
    final service = CalendarModule.service(session);
    // Actual object/parent rights checked before constructing trusted test evidence.
    if (originalStart == null) {
      await service.schedulingResponses(eventId);
    } else {
      await service.schedulingInstanceResponses(eventId, originalStart);
    }
    final event = await service.getEvent(
      eventId,
      CalendarEventFieldGroup.values,
    );
    final status = await service.schedulingStatus(eventId);
    String two(int n) => n.toString().padLeft(2, '0');
    final stamp =
        '${sourceStamp.year}${two(sourceStamp.month)}${two(sourceStamp.day)}T'
        '${two(sourceStamp.hour)}${two(sourceStamp.minute)}${two(sourceStamp.second)}Z';
    final state = switch (participation) {
      CalendarSchedulingParticipation.needsAction => 'NEEDS-ACTION',
      CalendarSchedulingParticipation.accepted => 'ACCEPTED',
      CalendarSchedulingParticipation.declined => 'DECLINED',
      CalendarSchedulingParticipation.tentative => 'TENTATIVE',
    };
    final c = originalStart?.start;
    final date = c == null ? null : '${c.year}${two(c.month)}${two(c.day)}';
    final original = c == null
        ? null
        : IcalendarSyntaxProperty(
            'RECURRENCE-ID',
            originalStart!.kind == CalendarEventTimeKind.date
                ? date!
                : '$date'
                      'T${two(c.hour)}${two(c.minute)}${two(c.second)}${originalStart.kind == CalendarEventTimeKind.utc ? 'Z' : ''}',
            parameters: [
              if (originalStart.kind == CalendarEventTimeKind.date)
                IcalendarSyntaxParameter('VALUE', ['DATE']),
              if (originalStart.zoneId != null)
                IcalendarSyntaxParameter('TZID', [originalStart.zoneId!]),
            ],
          );
    final bytes = serializeIcalendarSyntax(
      IcalendarSyntaxDocument([
        IcalendarSyntaxComponent('VCALENDAR', [
          IcalendarSyntaxProperty('VERSION', '2.0'),
          IcalendarSyntaxProperty(
            'PRODID',
            '-//Synthetic reply simulation//EN',
          ),
          IcalendarSyntaxProperty('METHOD', 'REPLY'),
          if (originalStart?.zoneId != null)
            createIcalendarTimeZone(originalStart!.zoneId!),
          IcalendarSyntaxComponent('VEVENT', [
            IcalendarSyntaxProperty(
              'UID',
              encodeIcalendarText(event.protocolUid!),
            ),
            IcalendarSyntaxProperty('DTSTAMP', stamp),
            ?original,
            if (sequence != null)
              IcalendarSyntaxProperty('SEQUENCE', '$sequence'),
            IcalendarSyntaxProperty('ORGANIZER', status.organizerAddress!),
            IcalendarSyntaxProperty(
              'ATTENDEE',
              attendeeAddress,
              parameters: [
                IcalendarSyntaxParameter('PARTSTAT', [state]),
              ],
            ),
            if (comment != null)
              IcalendarSyntaxProperty('COMMENT', encodeIcalendarText(comment)),
          ]),
        ]),
      ]),
    );
    final id = session.authenticated!.userIdentifier;
    return receiveHostImipReply(
      session,
      scopeKey: 'demo:user:$id',
      eventId: eventId,
      namespace: 'demo-synthetic-reply',
      deliveryKey: commandId.toString(),
      originReference: 'demo-owner:$id',
      outerProtection: ImipProtection.none,
      raw: composeSyntheticIngressMime(
        bytes,
        method: IcalendarSchedulingMethod.reply,
      ),
    );
  }
}

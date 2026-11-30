import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:test/test.dart';

import 'attendee_event_refresh_test.dart' show AttendeeRefreshTestHost;
import 'calendar_test.dart' show TestPolicy, createInput, eventInput, failure;
import 'invitation_responses_test.dart'
    show LoopbackInvitationHost, ResponseTransport;
import 'scheduling_test.dart' show SchedulingHost, SchedulingTransport;
import 'test_tools/serverpod_test_tools.dart';

final class _RefreshHost implements CalendarRefreshHost {
  bool denyFinalReceipt = false;
  bool denyWorker = false;

  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;

  @override
  Future<CalendarAuthorizationVerdict> authorizeReceipt(
    Session session,
    CalendarRefreshDelivery delivery,
    CalendarEventPolicySnapshot event,
    String attendeeAddress,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  ) async =>
      delivery.originReference == 'verified:$attendeeAddress' &&
          !(denyFinalReceipt && phase == CalendarAuthorizationPhase.finalWrite)
      ? CalendarAuthorizationVerdict.allow
      : CalendarAuthorizationVerdict.deny;

  @override
  Future<CalendarAuthorizationVerdict> authorizeResend(
    Session session,
    CalendarSchedulingPolicyContext context,
    String originReference,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  ) async =>
      context.recipient != null &&
          originReference == 'verified:${context.recipient!.address}' &&
          !(denyWorker && context.actor == null)
      ? CalendarAuthorizationVerdict.allow
      : CalendarAuthorizationVerdict.deny;
}

void main() {
  withServerpod('authenticated event refresh', (builder, endpoints) {
    const recipient = 'mailto:bob@example.invalid';
    late Session session;
    late CalendarService service;
    late _RefreshHost host;
    late SchedulingTransport transport;
    late UuidValue eventId;
    late CalendarSchedulingPublicationRecord publication;
    late CalendarEventContent content;
    late ResponseTransport attendeeTransport;

    setUp(() async {
      session = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'alice',
              {},
            ),
          )
          .build();
      host = _RefreshHost();
      transport = SchedulingTransport();
      attendeeTransport = ResponseTransport();
      CalendarModule.install(
        session.serverpod,
        policy: TestPolicy()..scopeOverride = 'test:alice',
        options: const CalendarModuleOptions(
          requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
        ),
        scheduling: CalendarSchedulingRuntime(
          host: SchedulingHost(),
          transport: transport,
          refresh: host,
          addTransport: SchedulingTransport(),
        ),
        invitations: CalendarInvitationRuntime(
          host: LoopbackInvitationHost(),
          attendeeRefresh: CalendarAttendeeRefreshRuntime(
            host: AttendeeRefreshTestHost(),
            transport: attendeeTransport,
          ),
        ),
      );
      service = CalendarModule.service(session);
      final calendar = (await service.create(createInput()))!.calendarId;
      content = eventInput(summary: 'Published content');
      eventId = (await service.createEvent(
        CalendarEventCreateRequest(calendarId: calendar, content: content),
      ))!.eventId;
      final receipt = await service.saveAndNotify(
        CalendarSchedulingSaveRequest(
          eventId: eventId,
          expectedRevision: 1,
          commandId: const Uuid().v4obj(),
          content: content,
          recipients: [recipient, 'mailto:carol@example.invalid'],
        ),
      );
      publication = (await CalendarSchedulingPublicationRecord.db.findById(
        session,
        receipt.publicationId,
      ))!;
    });

    CalendarRefreshDelivery input(
      String key, {
      String? origin,
      String comment = 'Latest copy please',
      String? recurrenceId,
      String? zone,
    }) => CalendarRefreshDelivery(
      scopeKey: 'test:alice',
      eventId: eventId,
      namespace: 'synthetic',
      deliveryKey: key,
      originReference: origin ?? 'verified:$recipient',
      bytes: Uint8List.fromList(
        utf8.encode(
          [
            'BEGIN:VCALENDAR',
            'VERSION:2.0',
            'PRODID:-//Synthetic refresh//EN',
            'METHOD:REFRESH',
            if (zone != null)
              utf8
                  .decode(
                    serializeIcalendarSyntax(
                      IcalendarSyntaxDocument([createIcalendarTimeZone(zone)]),
                    ),
                  )
                  .trimRight(),
            'BEGIN:VEVENT',
            'UID:${publication.protocolUid}',
            'DTSTAMP:20261128T100000Z',
            'ORGANIZER:mailto:alice@example.invalid',
            'ATTENDEE:$recipient',
            ?recurrenceId,
            'COMMENT:$comment',
            'END:VEVENT',
            'END:VCALENDAR',
            '',
          ].join('\r\n'),
        ),
      ),
    );

    CalendarRefreshResendCommand command(UuidValue requestId) =>
        CalendarRefreshResendCommand(
          eventId: eventId,
          requestId: requestId,
          commandId: const Uuid().v4obj(),
          publicationId: publication.id!,
          generation: publication.generation,
        );

    test('attendee origin, verified organizer resend and normal receipt form a round trip', () async {
      final attendee = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'bob',
              {},
            ),
          )
          .build();
      final attendeeService = CalendarModule.service(attendee);
      Future<CalendarInvitationReceipt> receive(
        String deliveryKey,
        String payload,
      ) => CalendarModule.receiveSchedulingInvitation(
        attendee,
        CalendarInvitationDelivery(
          namespace: 'synthetic-loopback',
          deliveryKey: deliveryKey,
          originReference: 'verified-alice',
          bytes: Uint8List.fromList(utf8.encode(payload)),
        ),
      );
      await CalendarModule.runSchedulingMaintenance(session);
      final initial = transport.submissions.singleWhere(
        (row) => row.recipient.address == recipient,
      );
      final invitation = await receive('published', initial.payload);
      final queued = await attendeeService.requestAttendeeRefresh(
        CalendarAttendeeRefreshCommand(
          invitationId: invitation.entryId,
          expectedInvitationRevision: invitation.entryRevision,
          commandId: const Uuid().v4obj(),
        ),
      );
      await CalendarModule.runInvitationResponseMaintenance(session);
      final refresh = attendeeTransport.submissions.single;
      expect(refresh.deliveryKey, queued.deliveryId);
      final refreshId = await CalendarModule.receiveEventRefresh(
        session,
        CalendarRefreshDelivery(
          scopeKey: 'test:alice',
          eventId: eventId,
          namespace: 'synthetic-loopback',
          deliveryKey: refresh.deliveryKey.toString(),
          originReference: 'verified:$recipient',
          bytes: Uint8List.fromList(utf8.encode(refresh.payload)),
        ),
      );
      expect(transport.submissions, hasLength(2));
      final resend = await service.resendEventRefresh(command(refreshId));
      await CalendarModule.runSchedulingMaintenance(session);
      final returned = transport.submissions.last;
      expect(returned.deliveryKey, resend.resendId);
      expect(returned.payload, initial.payload);
      final reviewed = await receive('returned', returned.payload);
      expect(reviewed.entryId, invitation.entryId);
      expect(reviewed.sourceId, invitation.sourceId);
      expect(await CalendarInvitationLinkRecord.db.count(session), 0);
      expect(await CalendarInvitationResponseStateRecord.db.count(session), 0);
    });

    test('exact recurring master resend preserves PERIOD and exclusions and waits for explicit application', () async {
      const uuid = Uuid();
      final attendee = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'bob',
              {},
            ),
          )
          .build();
      final attendeeService = CalendarModule.service(attendee);
      final calendar = (await service.create(createInput('Recurring source')))!;
      final start = CalendarEventTiming(
        kind: CalendarEventTimeKind.zoned,
        zoneId: 'Europe/Stockholm',
        start: CalendarEventCivil(year: 2030, month: 1, day: 1, hour: 9),
      );
      final recurring = CalendarEventContent(
        summary: 'Recurring invitation',
        timing: start.copyWith(duration: CalendarEventDuration(hours: 1)),
        recurrence: CalendarEventRecurrence(
          rule: const CalendarEventRule(
            frequency: CalendarEventFrequency.daily,
            count: 3,
            byDay: [],
            byMonthDay: [],
            byYearDay: [],
            byWeekNo: [],
            byMonth: [],
            byHour: [],
            byMinute: [],
            bySetPosition: [],
          ),
          inclusions: [start.copyWith(start: start.start.copyWith(day: 8))],
          exclusions: [start.copyWith(start: start.start.copyWith(day: 3))],
        ),
        periods: [
          start.copyWith(
            start: start.start.copyWith(day: 9),
            duration: CalendarEventDuration(hours: 2),
          ),
        ],
      );
      final event = (await service.createEvent(
        CalendarEventCreateRequest(
          calendarId: calendar.calendarId,
          content: recurring,
        ),
      ))!;
      Future<CalendarSchedulingReceipt> publish(
        CalendarEventContent value,
        int revision,
      ) => service.saveAndNotify(
        CalendarSchedulingSaveRequest(
          eventId: event.eventId,
          expectedRevision: revision,
          commandId: uuid.v4obj(),
          content: value,
          recipients: [recipient],
        ),
      );
      Future<CalendarInvitationReceipt> receive(String key, String payload) =>
          CalendarModule.receiveSchedulingInvitation(
            attendee,
            CalendarInvitationDelivery(
              namespace: 'synthetic-loopback',
              deliveryKey: key,
              originReference: 'verified-alice',
              bytes: Uint8List.fromList(utf8.encode(payload)),
            ),
          );
      final first = await publish(recurring, 1);
      await CalendarModule.runSchedulingMaintenance(session);
      final firstBytes = transport.submissions
          .singleWhere((row) => row.publicationId == first.publicationId)
          .payload;
      final invitation = await receive('recurring-first', firstBytes);
      final destination = (await attendeeService.create(
        createInput('Attendee calendar'),
      ))!;
      final link = await attendeeService.adoptInvitation(
        CalendarInvitationAdoptionRequest(
          invitationId: invitation.entryId,
          expectedRevision: invitation.entryRevision,
          sourceId: invitation.sourceId,
          calendarId: destination.calendarId,
          expectedCalendarRevision: destination.revision,
        ),
      );
      final reviewed = await attendeeService.getInvitation(invitation.entryId);
      final request = await attendeeService.requestAttendeeRefresh(
        CalendarAttendeeRefreshCommand(
          invitationId: invitation.entryId,
          expectedInvitationRevision: reviewed.revision,
          commandId: uuid.v4obj(),
        ),
      );
      await CalendarModule.runInvitationResponseMaintenance(session);
      final outgoing = attendeeTransport.submissions.single;
      expect(outgoing.deliveryKey, request.deliveryId);
      final second = await publish(
        recurring.copyWith(summary: 'Current recurring invitation'),
        first.eventRevision,
      );
      await CalendarModule.runSchedulingMaintenance(session);
      final exact = transport.submissions
          .singleWhere((row) => row.publicationId == second.publicationId)
          .payload;
      final refreshId = await CalendarModule.receiveEventRefresh(
        session,
        CalendarRefreshDelivery(
          scopeKey: 'test:alice',
          eventId: event.eventId,
          namespace: 'synthetic-loopback',
          deliveryKey: outgoing.deliveryKey.toString(),
          originReference: 'verified:$recipient',
          bytes: Uint8List.fromList(utf8.encode(outgoing.payload)),
        ),
      );
      final page = await service.listEventRefresh(event.eventId, 1, null);
      final resend = CalendarRefreshResendCommand(
        eventId: event.eventId,
        requestId: refreshId,
        publicationId: page.publicationId!,
        generation: page.generation!,
        commandId: uuid.v4obj(),
      );
      final receipt = await service.resendEventRefresh(resend);
      await CalendarModule.runSchedulingMaintenance(session);
      expect(transport.submissions.last.deliveryKey, receipt.resendId);
      expect(transport.submissions.last.payload, exact);
      expect((await service.resendEventRefresh(resend)).unchanged, isTrue);
      final message = parseIcalendarSchedulingMessage(utf8.encode(exact));
      expect(message.timeZones.keys, ['Europe/Stockholm']);
      final properties = message.events.single.source.entries
          .whereType<IcalendarSyntaxProperty>()
          .toList();
      expect(properties.any((p) => p.canonicalName == 'EXDATE'), isTrue);
      expect(
        properties.any(
          (p) =>
              p.canonicalName == 'RDATE' &&
              p.parameters.any((param) => param.values.contains('PERIOD')),
        ),
        isTrue,
      );
      final incoming = await receive('recurring-returned', exact);
      expect(incoming.entryId, invitation.entryId);
      final unchanged = await attendeeService.getEvent(
        link.eventId,
        CalendarEventFieldGroup.values,
      );
      expect(unchanged.summary, recurring.summary);
      final application = await attendeeService.invitationApplication(
        invitation.entryId,
      );
      await attendeeService.applyInvitationUpdate(
        CalendarInvitationApplyRequest(
          invitationId: application.invitationId,
          expectedInvitationRevision: application.invitationRevision!,
          sourceId: application.incomingSourceId!,
          linkId: application.linkId,
          expectedEventRevision: application.eventRevision,
          expectedCalendarRevision: application.calendarRevision,
          expectedApplicationRevision: application.applicationRevision,
        ),
      );
      expect(
        (await attendeeService.getEvent(
          link.eventId,
          CalendarEventFieldGroup.values,
        )).summary,
        'Current recurring invitation',
      );

      final laterDelivery = CalendarRefreshDelivery(
        scopeKey: 'test:alice',
        eventId: event.eventId,
        namespace: 'synthetic-loopback',
        deliveryKey: 'pending-for-add',
        originReference: 'verified:$recipient',
        bytes: Uint8List.fromList(utf8.encode(outgoing.payload)),
      );
      final later = await CalendarModule.receiveEventRefresh(
        session,
        laterDelivery,
      );
      final waiting = await service.resendEventRefresh(
        CalendarRefreshResendCommand(
          eventId: event.eventId,
          requestId: later,
          publicationId: second.publicationId,
          generation: page.generation!,
          commandId: uuid.v4obj(),
        ),
      );
      await service.addOccurrenceAndNotify(
        CalendarOrganizerAddCommand(
          eventId: event.eventId,
          expectedRevision: second.eventRevision,
          basisId: second.publicationId,
          generation: page.generation!,
          commandId: uuid.v4obj(),
          original: start.copyWith(start: start.start.copyWith(day: 11)),
        ),
      );
      expect(
        (await service.listEventRefresh(event.eventId, 2, null)).publicationId,
        isNull,
      );
      expect(
        await CalendarModule.receiveEventRefresh(session, laterDelivery),
        later,
      );
      await expectLater(
        CalendarModule.receiveEventRefresh(
          session,
          CalendarRefreshDelivery(
            scopeKey: 'test:alice',
            eventId: event.eventId,
            namespace: 'synthetic-loopback',
            deliveryKey: 'blocked-by-add',
            originReference: 'verified:$recipient',
            bytes: Uint8List.fromList(utf8.encode(outgoing.payload)),
          ),
        ),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await CalendarModule.runSchedulingMaintenance(session);
      expect(
        (await CalendarRefreshResendRecord.db.findById(
          session,
          waiting.resendId,
        ))!.state,
        CalendarSchedulingDeliveryState.blocked,
      );
    });

    for (final kind in [
      CalendarEventTimeKind.date,
      CalendarEventTimeKind.utc,
      CalendarEventTimeKind.zoned,
    ]) {
      test(
        'one adopted ${kind.name} original recovers its exact moved REQUEST and waits for Apply',
        () async {
          const uuid = Uuid();
          final date = kind == CalendarEventTimeKind.date;
          final zone = kind == CalendarEventTimeKind.zoned
              ? 'Europe/Stockholm'
              : null;
          final duration = date
              ? CalendarEventDuration(days: 1)
              : CalendarEventDuration(hours: 1);
          final attendee = builder
              .copyWith(
                authentication: AuthenticationOverride.authenticationInfo(
                  'bob',
                  {},
                ),
              )
              .build();
          final attendeeService = CalendarModule.service(attendee);
          final calendar = (await service.create(
            createInput('Detached source'),
          ))!;
          final start = CalendarEventTiming(
            kind: kind,
            zoneId: zone,
            start: CalendarEventCivil(
              year: 2030,
              month: 1,
              day: 1,
              hour: date ? 0 : 9,
            ),
          );
          final original = start.copyWith(start: start.start.copyWith(day: 2));
          final recurring = CalendarEventContent(
            summary: 'Series discussion',
            timing: start.copyWith(duration: duration),
            recurrence: CalendarEventRecurrence(
              inclusions: [],
              exclusions: [],
              rule: const CalendarEventRule(
                frequency: CalendarEventFrequency.daily,
                count: 4,
                byDay: [],
                byMonthDay: [],
                byYearDay: [],
                byWeekNo: [],
                byMonth: [],
                byHour: [],
                byMinute: [],
                bySetPosition: [],
              ),
            ),
          );
          eventId = (await service.createEvent(
            CalendarEventCreateRequest(
              calendarId: calendar.calendarId,
              content: recurring,
            ),
          ))!.eventId;
          Future<void> publish(int revision) async {
            final receipt = await service.saveAndNotify(
              CalendarSchedulingSaveRequest(
                eventId: eventId,
                expectedRevision: revision,
                commandId: uuid.v4obj(),
                content: recurring,
                recipients: [recipient],
              ),
            );
            publication = (await CalendarSchedulingPublicationRecord.db
                .findById(
                  session,
                  receipt.publicationId,
                ))!;
            await CalendarModule.runSchedulingMaintenance(session);
          }

          Future<void> moveAndPublish(int hour) async {
            final revision = (await service.getEvent(
              eventId,
              CalendarEventFieldGroup.values,
            )).revision;
            await service.changeOccurrence(
              CalendarEventOccurrenceChange(
                eventId: eventId,
                expectedRevision: revision,
                originalStart: original,
                action: CalendarEventOccurrenceAction.replaceSingleTiming,
                replacement: original.copyWith(
                  start: date
                      ? original.start.copyWith(day: hour)
                      : original.start.copyWith(hour: hour),
                  duration: duration,
                ),
              ),
            );
            await publish(revision + 1);
          }

          Future<CalendarInvitationReceipt> receive(
            String key,
            String payload,
          ) => CalendarModule.receiveSchedulingInvitation(
            attendee,
            CalendarInvitationDelivery(
              namespace: 'synthetic-loopback',
              deliveryKey: key,
              originReference: 'verified-alice',
              bytes: Uint8List.fromList(utf8.encode(payload)),
            ),
          );
          await publish(1);
          final master = await receive('instance-master', publication.payload);
          final destination = (await attendeeService.create(
            createInput('Occurrence destination'),
          ))!;
          final link = await attendeeService.adoptInvitation(
            CalendarInvitationAdoptionRequest(
              invitationId: master.entryId,
              expectedRevision: master.entryRevision,
              sourceId: master.sourceId,
              calendarId: destination.calendarId,
              expectedCalendarRevision: destination.revision,
            ),
          );
          await moveAndPublish(11);
          String rid(int day) => date
              ? 'RECURRENCE-ID;VALUE=DATE:2030010$day'
              : zone == null
              ? 'RECURRENCE-ID:2030010${day}T090000Z'
              : 'RECURRENCE-ID;TZID=$zone:2030010${day}T090000';
          await expectLater(
            CalendarModule.receiveEventRefresh(session, input('whole-bundle')),
            failure(CalendarFailureCode.accessDenied),
          );
          await expectLater(
            CalendarModule.receiveEventRefresh(
              session,
              input('generated', recurrenceId: rid(3), zone: zone),
            ),
            failure(CalendarFailureCode.accessDenied),
          );
          await expectLater(
            CalendarModule.receiveEventRefresh(
              session,
              input(
                'range',
                recurrenceId: rid(2).replaceFirst(':', ';RANGE=THISANDFUTURE:'),
                zone: zone,
              ),
            ),
            failure(CalendarFailureCode.validation),
          );
          final initial = await CalendarModule.receiveEventRefresh(
            session,
            input('initial-detached', recurrenceId: rid(2), zone: zone),
          );
          final initialResend = await service.resendEventRefresh(
            command(initial),
          );
          await CalendarModule.runSchedulingMaintenance(session);
          expect(
            transport.submissions.last.deliveryKey,
            initialResend.resendId,
          );
          final instance = await receive(
            'instance-first',
            transport.submissions.last.payload,
          );
          expect(instance.entryId, isNot(master.entryId));
          expect(
            (await attendeeService.attendeeRefresh(master.entryId)).canRequest,
            isFalse,
          );
          expect(
            (await attendeeService.attendeeRefresh(instance.entryId))
                .canRequest,
            isTrue,
          );
          final outgoingCommand = CalendarAttendeeRefreshCommand(
            invitationId: instance.entryId,
            expectedInvitationRevision: instance.entryRevision,
            commandId: uuid.v4obj(),
          );
          final queued = await attendeeService.requestAttendeeRefresh(
            outgoingCommand,
          );
          await CalendarModule.runInvitationResponseMaintenance(session);
          final outgoing = attendeeTransport.submissions.single;
          expect(outgoing.deliveryKey, queued.deliveryId);
          expect(outgoing.payload, contains(rid(2)));
          final requested = parseIcalendarSchedulingMessage(
            utf8.encode(outgoing.payload),
          );
          expect(requested.events.single.startDate, isNull);
          expect(requested.events.single.startTime, isNull);
          await moveAndPublish(13);
          final refreshId = await CalendarModule.receiveEventRefresh(
            session,
            CalendarRefreshDelivery(
              scopeKey: 'test:alice',
              eventId: eventId,
              namespace: 'synthetic-loopback',
              deliveryKey: outgoing.deliveryKey.toString(),
              originReference: 'verified:$recipient',
              bytes: Uint8List.fromList(utf8.encode(outgoing.payload)),
            ),
          );
          final page = await service.listEventRefresh(eventId, 8, null);
          final review = page.entries.singleWhere(
            (entry) => entry.requestId == refreshId,
          );
          expect(review.originalStart?.toJson(), original.toJson());
          expect(page.publicationId, publication.id);
          final resend = command(refreshId);
          final receipt = await service.resendEventRefresh(resend);
          await CalendarModule.runSchedulingMaintenance(session);
          final delivery = transport.submissions.last;
          expect(delivery.deliveryKey, receipt.resendId);
          expect(
            delivery.payload,
            contains(
              date
                  ? 'DTSTART;VALUE=DATE:20300113'
                  : zone == null
                  ? 'DTSTART:20300102T130000Z'
                  : 'DTSTART;TZID=$zone:20300102T130000',
            ),
          );
          final full = parseIcalendarSchedulingMessage(
            utf8.encode(publication.payload),
          );
          final detached = parseIcalendarSchedulingMessage(
            utf8.encode(delivery.payload),
          );
          expect(detached.timeZones.keys, zone == null ? isEmpty : [zone]);
          expect(
            serializeIcalendarSyntax(
              IcalendarSyntaxDocument([detached.events.single.source]),
            ),
            serializeIcalendarSyntax(
              IcalendarSyntaxDocument([
                full.events.singleWhere((event) => event.isOverride).source,
              ]),
            ),
          );
          expect(
            detached.events.single.stamp,
            full.events.singleWhere((event) => event.isOverride).stamp,
          );
          expect(
            detached.events.single.sequence,
            full.events.singleWhere((event) => event.isOverride).sequence,
          );
          expect((await service.resendEventRefresh(resend)).unchanged, isTrue);
          final returned = await receive('instance-current', delivery.payload);
          expect(returned.entryId, instance.entryId);
          expect(
            (await attendeeService.requestAttendeeRefresh(outgoingCommand))
                .unchanged,
            isTrue,
          );
          final view = await attendeeService.invitationOccurrenceApplication(
            instance.entryId,
          );
          expect(view.eventRevision, link.eventRevision);
          expect(view.canApply, isTrue);
          await attendeeService.applyInvitationOccurrenceUpdate(
            CalendarInvitationOccurrenceApplyRequest(
              invitationId: view.invitationId,
              sourceId: view.incomingSourceId!,
              linkId: view.linkId,
              expectedInvitationRevision: view.invitationRevision,
              expectedEventRevision: view.eventRevision,
              expectedCalendarRevision: view.calendarRevision,
              expectedApplicationRevision: view.applicationRevision,
              expectedOccurrenceRevision: view.occurrenceRevision,
            ),
          );
          final applied = await attendeeService.invitationOccurrenceApplication(
            instance.entryId,
          );
          final appliedStart = applied.currentOccurrence?.timing.start;
          expect(date ? appliedStart?.day : appliedStart?.hour, 13);
        },
      );
    }

    test('intake is idempotent and explicit resend preserves bytes, recipients and generation', () async {
      final delivery = input('one');
      final id = await CalendarModule.receiveEventRefresh(session, delivery);
      expect(await CalendarModule.receiveEventRefresh(session, delivery), id);
      expect(transport.submissions, isEmpty);
      final resend = command(id);
      await expectLater(
        service.resendEventRefresh(resend),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await CalendarModule.runSchedulingMaintenance(session);
      expect(transport.submissions, hasLength(2));
      final page = await service.listEventRefresh(eventId, 1, null);
      expect(page.entries.single.comments, ['Latest copy please']);
      expect(page.publicationId, publication.id);
      await service.updateEvent(
        CalendarEventUpdateRequest(
          eventId: eventId,
          expectedRevision: publication.eventRevision,
          content: content.copyWith(summary: 'Private draft'),
        ),
      );
      final receipt = await service.resendEventRefresh(resend);
      expect(receipt.unchanged, isFalse);
      final retry = await service.resendEventRefresh(resend);
      expect(retry.resendId, receipt.resendId);
      expect(retry.unchanged, isTrue);
      await CalendarModule.runSchedulingMaintenance(session);
      expect(transport.submissions, hasLength(3));
      final sent = transport.submissions.last;
      expect(sent.recipient.address, recipient);
      expect(sent.payload, publication.payload);
      expect(sent.deliveryKey, receipt.resendId);
      expect(sent.publicationId, publication.id);
      final after = await service.listEventRefresh(eventId, 1, null);
      expect(after.generation, publication.generation);
      expect(
        after.entries.single.resendState,
        CalendarSchedulingDeliveryState.accepted,
      );
    });

    test(
      'origin and final denial roll back, and dismissal invalidates the cursor',
      () async {
        await expectLater(
          CalendarModule.receiveEventRefresh(
            session,
            input('denied', origin: 'unknown'),
          ),
          failure(CalendarFailureCode.accessDenied),
        );
        host.denyFinalReceipt = true;
        await expectLater(
          CalendarModule.receiveEventRefresh(session, input('final-denial')),
          failure(CalendarFailureCode.accessDenied),
        );
        expect(await CalendarRefreshRequestRecord.db.count(session), 0);
        host.denyFinalReceipt = false;
        await CalendarModule.receiveEventRefresh(session, input('one'));
        await CalendarModule.receiveEventRefresh(session, input('two'));
        final page = await service.listEventRefresh(eventId, 1, null);
        expect(
          (await service.listEventRefresh(eventId, 1, page.nextCursor)).entries,
          hasLength(1),
        );
        await service.dismissEventRefresh(
          eventId,
          page.entries.single.requestId,
        );
        await expectLater(
          service.listEventRefresh(eventId, 1, page.nextCursor),
          failure(CalendarFailureCode.invalidCursor),
        );
        await expectLater(
          CalendarModule.receiveEventRefresh(
            session,
            input('one', comment: 'Changed'),
          ),
          failure(CalendarFailureCode.validation),
        );
      },
    );

    test('publication changes fence queued work and retained receipts pin the source', () async {
      await CalendarModule.runSchedulingMaintenance(session);
      final id = await CalendarModule.receiveEventRefresh(
        session,
        input('one'),
      );
      final request = command(id);
      final receipt = await service.resendEventRefresh(request);
      await service.saveAndNotify(
        CalendarSchedulingSaveRequest(
          eventId: eventId,
          expectedRevision: publication.eventRevision,
          commandId: const Uuid().v4obj(),
          content: content.copyWith(summary: 'New published content'),
          recipients: publication.recipients,
        ),
      );
      final old = (await CalendarSchedulingPublicationRecord.db.findById(
        session,
        publication.id!,
      ))!;
      old.completedAt = DateTime.utc(2000);
      await CalendarSchedulingPublicationRecord.db.updateRow(session, old);
      await CalendarModule.runSchedulingMaintenance(session);
      final resend = (await CalendarRefreshResendRecord.db.findById(
        session,
        receipt.resendId,
      ))!;
      expect(resend.state, CalendarSchedulingDeliveryState.superseded);
      expect(
        transport.submissions.map((row) => row.deliveryKey),
        isNot(contains(resend.id)),
      );
      expect(
        await CalendarSchedulingPublicationRecord.db.findById(
          session,
          publication.id!,
        ),
        isNotNull,
      );
      final retry = await service.resendEventRefresh(request);
      expect(retry.resendId, receipt.resendId);
      expect(retry.unchanged, isTrue);
      resend.terminalAt = DateTime.utc(2000);
      await CalendarRefreshResendRecord.db.updateRow(session, resend);
      await CalendarModule.runSchedulingMaintenance(session);
      expect(
        await CalendarRefreshResendRecord.db.findById(
          session,
          receipt.resendId,
        ),
        isNull,
      );
      expect(
        await CalendarSchedulingPublicationRecord.db.findById(
          session,
          publication.id!,
        ),
        isNull,
      );
    });

    test('actor-free denial blocks a queued resend and preserves the original deliveries', () async {
      await CalendarModule.runSchedulingMaintenance(session);
      final id = await CalendarModule.receiveEventRefresh(
        session,
        input('one'),
      );
      final receipt = await service.resendEventRefresh(command(id));
      host.denyWorker = true;
      await CalendarModule.runSchedulingMaintenance(session);
      expect(transport.submissions, hasLength(2));
      final row = await CalendarRefreshResendRecord.db.findById(
        session,
        receipt.resendId,
      );
      expect(row!.state, CalendarSchedulingDeliveryState.blocked);
      expect(
        (await service.schedulingStatus(eventId)).deliveries
            .map((row) => row.state),
        everyElement(CalendarSchedulingDeliveryState.accepted),
      );
    });
  });
}

import 'dart:convert';
import 'dart:typed_data';

import 'package:calendar_example_server/src/imip_ingress.dart';
import 'package:calendar_example_server/src/scheduling_mime.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:test/test.dart';

import 'calendar_test.dart' show TestPolicy, createInput, failure;
import 'invitation_test.dart' show InvitationTestHost, invitationDelivery;
import 'scheduling_test.dart' show SchedulingHost, SchedulingTransport;
import 'test_tools/serverpod_test_tools.dart';

const _attendee = 'mailto:bob@example.invalid';
const _organizer = 'mailto:organizer@example.invalid';

final class _SchedulingHost implements CalendarSchedulingHost {
  final controls = SchedulingHost();
  @override
  CalendarAuthorizationGuarantee get guarantee => controls.guarantee;

  @override
  Future<CalendarSchedulingAuthority> resolve(
    Session session,
    CalendarHostContext actor,
    CalendarEventPolicySnapshot current,
    List<String> recipients,
    Transaction tx,
  ) async {
    final route = await controls.resolve(
      session,
      actor,
      current,
      recipients,
      tx,
    );
    return CalendarSchedulingAuthority(
      organizerAddress: _organizer,
      authorityRef: route.authorityRef,
      routes: route.routes,
    );
  }

  @override
  Future<CalendarAuthorizationVerdict> authorizeMessage(
    Session session,
    CalendarSchedulingPolicyContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) => controls.authorizeMessage(session, context, tx, phase);
}

final class _AddHost implements CalendarInvitationAddHost {
  _AddHost(this.recipient);
  final CalendarInvitationRecipient recipient;
  late UuidValue linkId;
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;

  @override
  Future<CalendarInvitationAddTarget> resolveDelivery(
    Session session,
    CalendarInvitationDelivery delivery,
    IcalendarSchedulingMessage message,
  ) async {
    expect(delivery.originReference, 'verified-organizer');
    expect(message.events.single.participants.organizer?.address, _organizer);
    return CalendarInvitationAddTarget(recipient, linkId);
  }

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarInvitationAddContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async => CalendarAuthorizationVerdict.allow;
}

void main() {
  withServerpod('explicit organizer ADD', (builder, endpoints) {
    late Session session, recipient;
    late CalendarService organizer, attendee;
    late _SchedulingHost host;
    late _AddHost inbound;
    late SchedulingTransport scheduling, additions;
    late UuidValue eventId;
    late CalendarSchedulingReceipt initial;
    late CalendarEventContent content;
    const uuid = Uuid();

    Future<CalendarSchedulingReceipt> publish(
      CalendarEventContent input,
      int revision,
    ) => organizer.saveAndNotify(
      CalendarSchedulingSaveRequest(
        eventId: eventId,
        expectedRevision: revision,
        commandId: uuid.v4obj(),
        content: input,
        recipients: [_attendee],
      ),
    );

    Future<void> install({
      CalendarEventTimeKind kind = CalendarEventTimeKind.utc,
      String? zone,
    }) async {
      session = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'alice',
              {},
            ),
          )
          .build();
      recipient = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'bob',
              {},
            ),
          )
          .build();
      host = _SchedulingHost();
      scheduling = SchedulingTransport();
      additions = SchedulingTransport();
      final invitations = InvitationTestHost()
        ..target = const CalendarInvitationRecipient(
          scopeKey: 'test:bob',
          key: 'bob',
          calendarAddress: _attendee,
        );
      inbound = _AddHost(invitations.target);
      CalendarModule.install(
        session.serverpod,
        policy: TestPolicy(),
        options: const CalendarModuleOptions(
          requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
        ),
        scheduling: CalendarSchedulingRuntime(
          host: host,
          transport: scheduling,
          addTransport: additions,
        ),
        invitations: CalendarInvitationRuntime(
          host: invitations,
          addHost: inbound,
        ),
      );
      organizer = CalendarModule.service(session);
      attendee = CalendarModule.service(recipient);
      final dates = kind == CalendarEventTimeKind.date;
      content = CalendarEventContent(
        summary: 'Recurring organizer ADD',
        timing: CalendarEventTiming(
          kind: kind,
          zoneId: zone,
          start: CalendarEventCivil(
            year: 2030,
            month: 1,
            day: 1,
            hour: dates ? 0 : 9,
          ),
          end: CalendarEventCivil(
            year: 2030,
            month: 1,
            day: dates ? 2 : 1,
            hour: dates ? 0 : 10,
          ),
        ),
        recurrence: CalendarEventRecurrence(
          inclusions: [],
          exclusions: [],
          rule: CalendarEventRule(
            frequency: CalendarEventFrequency.daily,
            count: 2,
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
      final calendar = (await organizer.create(createInput()))!;
      eventId = (await organizer.createEvent(
        CalendarEventCreateRequest(
          calendarId: calendar.calendarId,
          content: content,
        ),
      ))!.eventId;
      initial = await publish(content, 1);
    }

    Future<void> work() => CalendarModule.runSchedulingMaintenance(session);

    CalendarOrganizerAddCommand command({int day = 7}) =>
        CalendarOrganizerAddCommand(
          eventId: eventId,
          expectedRevision: initial.eventRevision,
          basisId: initial.publicationId,
          generation: 1,
          commandId: uuid.v4obj(),
          original: CalendarEventTiming(
            kind: content.timing.kind,
            zoneId: content.timing.zoneId,
            start: content.timing.start.copyWith(day: day),
          ),
        );

    Future<CalendarEventView> current() =>
        organizer.getEvent(eventId, CalendarEventFieldGroup.values);

    test('explicit ADD round trip keeps the old REQUEST until later exact absorption in both calendars', () async {
      await install();
      await expectLater(
        organizer.addOccurrenceAndNotify(command()),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await work();
      final originalRequest = await CalendarModule.receiveSchedulingInvitation(
        recipient,
        invitationDelivery(
          key: 'base',
          bytes: Uint8List.fromList(
            utf8.encode(scheduling.submissions.single.payload),
          ),
        ),
      );
      final calendar = (await attendee.create(createInput()))!;
      final link = await attendee.adoptInvitation(
        CalendarInvitationAdoptionRequest(
          invitationId: originalRequest.entryId,
          expectedRevision: originalRequest.entryRevision,
          sourceId: originalRequest.sourceId,
          calendarId: calendar.calendarId,
          expectedCalendarRevision: calendar.revision,
        ),
      );
      inbound.linkId = link.id;
      final input = command();
      final result = await organizer.addOccurrenceAndNotify(input);
      expect((await organizer.addOccurrenceAndNotify(input)).unchanged, isTrue);
      expect(
        (await organizer.schedulingStatus(eventId)).publicationId,
        initial.publicationId,
      );
      expect((await current()).recurrence!.inclusions.single.start.day, 7);
      final augmented = content.copyWith(
        recurrence: content.recurrence!.copyWith(inclusions: [input.original]),
      );
      await expectLater(
        publish(augmented, result.eventRevision),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await expectLater(
        organizer.cancelAndNotify(
          CalendarSchedulingCancelRequest(
            eventId: eventId,
            expectedRevision: result.eventRevision,
            commandId: uuid.v4obj(),
          ),
        ),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await work();
      final sent = additions.submissions.single;
      final mime = composeSyntheticSchedulingMime(
        sent,
        requireProtection: false,
        organizerAdd: true,
      );
      final ingress = await receiveHostImipInvitationAdd(
        recipient,
        raw: utf8.encode(mime),
        outerProtection: ImipProtection.none,
        namespace: 'fixture',
        deliveryKey: sent.deliveryKey.toString(),
        originReference: 'verified-organizer',
      );
      final notice = (await attendee.invitationAdds(originalRequest.entryId))
          .single;
      expect(notice.noticeId, ingress.noticeId);
      await attendee.applyInvitationAdd(
        CalendarInvitationAddCommand(
          noticeId: notice.noticeId,
          sourceDigest: notice.sourceDigest,
          expectedEventRevision: notice.eventRevision,
          expectedCalendarRevision: notice.calendarRevision,
          expectedApplicationRevision: notice.applicationRevision,
          expectedInvitationRevision: notice.invitationRevision,
          commandId: uuid.v4obj(),
        ),
      );
      await expectLater(
        publish(content, result.eventRevision),
        failure(CalendarFailureCode.dependencyConflict),
      );
      host.controls.denyFinal = true;
      await expectLater(
        publish(augmented, result.eventRevision),
        failure(CalendarFailureCode.accessDenied),
      );
      expect(
        (await organizer.organizerAddStatus(eventId)).activeOriginal,
        isNotNull,
      );
      host.controls.denyFinal = false;
      final absorbing = await publish(augmented, result.eventRevision);
      expect(absorbing.publicationId, isNot(initial.publicationId));
      await work();
      final body = scheduling.submissions.last.payload;
      expect(
        parseIcalendarSchedulingMessage(utf8.encode(body))
            .events
            .single
            .sequence,
        greaterThan(result.sequence),
      );
      await CalendarModule.receiveSchedulingInvitation(
        recipient,
        invitationDelivery(
          key: 'full',
          bytes: Uint8List.fromList(utf8.encode(body)),
        ),
      );
      final view = await attendee.invitationApplication(
        originalRequest.entryId,
      );
      await attendee.applyInvitationUpdate(
        CalendarInvitationApplyRequest(
          invitationId: view.invitationId,
          sourceId: view.incomingSourceId!,
          expectedInvitationRevision: view.invitationRevision!,
          linkId: view.linkId,
          expectedEventRevision: view.eventRevision,
          expectedCalendarRevision: view.calendarRevision,
          expectedApplicationRevision: view.applicationRevision,
        ),
      );
      expect(
        (await organizer.addOccurrenceAndNotify(input)).additionId,
        result.additionId,
      );
      expect(
        (await organizer.organizerAddStatus(eventId)).activeOriginal,
        isNull,
      );
      final basis = (await CalendarSchedulingPublicationRecord.db.findById(
        session,
        initial.publicationId,
      ))!..completedAt = DateTime.utc(2000);
      await CalendarSchedulingPublicationRecord.db.updateRow(session, basis);
      await work();
      expect(
        await CalendarSchedulingPublicationRecord.db.findById(
          session,
          basis.id!,
        ),
        isNotNull,
      );
      final history = (await CalendarOrganizerAddRecord.db.findById(
        session,
        result.additionId,
      ))!..absorbedAt = DateTime.utc(2000);
      await CalendarOrganizerAddRecord.db.updateRow(session, history);
      await work();
      expect(await CalendarOrganizerAddAttemptRecord.db.count(session), 0);
      expect(await CalendarOrganizerAddDeliveryRecord.db.count(session), 0);
      expect(
        await CalendarOrganizerAddRecord.db.findById(
          session,
          result.additionId,
        ),
        isNull,
      );
      expect(
        await CalendarSchedulingPublicationRecord.db.findById(
          session,
          basis.id!,
        ),
        isNull,
      );
    });

    test('conflicting identities, final policy denial and changed routes preserve the original state', () async {
      await install();
      await work();
      await expectLater(
        organizer.addOccurrenceAndNotify(command(day: 2)),
        failure(CalendarFailureCode.dependencyConflict),
      );
      host.controls.denyFinal = true;
      final input = command();
      await expectLater(
        organizer.addOccurrenceAndNotify(input),
        failure(CalendarFailureCode.accessDenied),
      );
      expect(await CalendarOrganizerAddRecord.db.count(session), 0);
      expect((await current()).revision, initial.eventRevision);
      host.controls.denyFinal = false;
      final row = await organizer.addOccurrenceAndNotify(input);
      host.controls.badRoutes = true;
      await expectLater(
        organizer.addOccurrenceAndNotify(input),
        failure(CalendarFailureCode.accessDenied),
      );
      await work();
      expect(additions.submissions, isEmpty);
      expect(
        (await organizer.organizerAddStatus(eventId)).deliveries.single.state,
        CalendarSchedulingDeliveryState.blocked,
      );
      expect((await current()).revision, row.eventRevision);
    });

    for (final (kind, zone) in [
      (CalendarEventTimeKind.date, null),
      (CalendarEventTimeKind.zoned, 'Europe/Stockholm'),
    ]) {
      test('preserves inherited timing in ${zone ?? kind.name}', () async {
        await install(kind: kind, zone: zone);
        await work();
        await organizer.addOccurrenceAndNotify(command());
        await work();
        final parsed = parseIcalendarSchedulingMessage(
          utf8.encode(additions.submissions.single.payload),
        );
        expect(
          parsed.events.single.startDate != null,
          kind == CalendarEventTimeKind.date,
        );
        expect(parsed.events.single.startTime?.zoneId, zone);
        expect(
          parsed.events.single.endDate?.day,
          kind == CalendarEventTimeKind.date ? 8 : null,
        );
      });
    }
  });
}

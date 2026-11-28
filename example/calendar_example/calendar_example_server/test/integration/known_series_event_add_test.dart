import 'dart:convert';

import 'package:calendar_example_server/src/imip_ingress.dart';
import 'package:calendar_example_server/src/synthetic_imip_input.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:test/test.dart';

import 'calendar_test.dart' show TestPolicy, createInput, failure;
import 'invitation_test.dart'
    show InvitationTestHost, invitationBytes, invitationDelivery;
import 'invitation_cancellation_test.dart' show cancellationBytes;
import 'test_tools/serverpod_test_tools.dart';

final class _AddHost implements CalendarInvitationAddHost {
  _AddHost(this.recipient);

  final CalendarInvitationRecipient recipient;
  late UuidValue linkId;
  bool denyFinalApply = false;
  bool denyFinalAbsorb = false;

  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;

  @override
  Future<CalendarInvitationAddTarget> resolveDelivery(
    Session session,
    CalendarInvitationDelivery delivery,
    IcalendarSchedulingMessage message,
  ) async {
    if (delivery.originReference != 'verified-organizer') {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'Synthetic origin denied',
      );
    }
    return CalendarInvitationAddTarget(recipient, linkId);
  }

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarInvitationAddContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  ) async {
    expect(context.recipient.same(recipient), isTrue);
    expect(context.source.method, IcalendarSchedulingMethod.add);
    expect(context.basisMessage.method, IcalendarSchedulingMethod.request);
    if (context.operation == CalendarInvitationAddOperation.receive) {
      expect(context.actor, isNull);
    } else {
      expect(context.actor?.principalId, 'alice');
    }
    if (phase == CalendarAuthorizationPhase.finalWrite &&
        (denyFinalApply &&
                context.operation == CalendarInvitationAddOperation.apply ||
            denyFinalAbsorb &&
                context.operation == CalendarInvitationAddOperation.absorb)) {
      return CalendarAuthorizationVerdict.deny;
    }
    return CalendarAuthorizationVerdict.allow;
  }
}

void main() {
  withServerpod('known recurring invitation ADD', (builder, endpoints) {
    late Session session;
    late CalendarService service;
    late _AddHost host;
    late InvitationTestHost invitations;
    late CalendarInvitationReceipt request;
    late CalendarInvitationAdoptionReceipt adopted;

    Future<CalendarInvitationReceipt> master(
      String delivery,
      int sequence, {
      bool includeAddition = false,
      bool replaceWithPeriod = false,
      String summary = 'Review',
    }) => CalendarModule.receiveSchedulingInvitation(
      session,
      invitationDelivery(
        key: delivery,
        bytes: invitationBytes(
          sequence: sequence,
          summary: summary,
          extra: [
            'DTEND:20300101T100000Z',
            'RRULE:FREQ=DAILY;COUNT=2',
            'EXDATE:20300102T090000Z',
            if (includeAddition) 'RDATE:20300107T090000Z',
            if (replaceWithPeriod) 'RDATE;VALUE=PERIOD:20300107T090000Z/PT2H',
          ],
        ),
      ),
    );

    Future<CalendarInvitationAddIngressReceipt> add({
      String key = 'add',
      String origin = 'verified-organizer',
      String attendee = '',
      int sequence = 1,
      String day = '07',
      String summary = 'Review',
      String organizer = 'mailto:organizer@example.invalid',
      String uid = 'meeting',
      List<String>? timing,
      String? zone,
    }) {
      final definition = zone == null
          ? null
          : utf8
                .decode(
                  serializeIcalendarSyntax(
                    IcalendarSyntaxDocument([createIcalendarTimeZone(zone)]),
                  ),
                )
                .trimRight();
      final payload = [
        'BEGIN:VCALENDAR',
        'VERSION:2.0',
        'PRODID:-//ADD fixture//EN',
        'METHOD:ADD',
        ?definition,
        'BEGIN:VEVENT',
        'UID:$uid',
        'DTSTAMP:20260102T000000Z',
        'SEQUENCE:$sequence',
        ...?timing,
        if (timing == null) 'DTSTART:203001${day}T090000Z',
        if (timing == null) 'DTEND:203001${day}T100000Z',
        'SUMMARY:$summary',
        'ORGANIZER:$organizer',
        if (attendee.isNotEmpty) 'ATTENDEE:$attendee',
        'END:VEVENT',
        'END:VCALENDAR',
        '',
      ].join('\r\n');
      return receiveHostImipInvitationAdd(
        session,
        raw: composeSyntheticIngressMime(
          utf8.encode(payload),
          method: IcalendarSchedulingMethod.add,
        ),
        outerProtection: ImipProtection.none,
        namespace: 'add-fixture',
        deliveryKey: key,
        originReference: origin,
      );
    }

    setUp(() async {
      session = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'alice',
              {},
            ),
          )
          .build();
      invitations = InvitationTestHost();
      host = _AddHost(invitations.target);
      CalendarModule.install(
        session.serverpod,
        policy: TestPolicy(),
        options: const CalendarModuleOptions(
          requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
        ),
        invitations: CalendarInvitationRuntime(
          host: invitations,
          addHost: host,
        ),
      );
      service = CalendarModule.service(session);
      request = await master('master', 0);
      final calendar = (await service.create(createInput()))!;
      adopted = await service.adoptInvitation(
        CalendarInvitationAdoptionRequest(
          invitationId: request.entryId,
          sourceId: request.sourceId,
          expectedRevision: request.entryRevision,
          calendarId: calendar.calendarId,
          expectedCalendarRevision: calendar.revision,
        ),
      );
      host.linkId = adopted.id;
    });

    CalendarInvitationAddCommand command(CalendarInvitationAddView view) =>
        CalendarInvitationAddCommand(
          noticeId: view.noticeId,
          sourceDigest: view.sourceDigest,
          expectedEventRevision: view.eventRevision,
          expectedCalendarRevision: view.calendarRevision,
          expectedApplicationRevision: view.applicationRevision,
          expectedInvitationRevision: view.invitationRevision,
          commandId: const Uuid().v4obj(),
        );

    CalendarInvitationApplyRequest apply(
      CalendarInvitationApplicationView view,
    ) => CalendarInvitationApplyRequest(
      invitationId: view.invitationId,
      sourceId: view.incomingSourceId!,
      expectedInvitationRevision: view.invitationRevision!,
      linkId: view.linkId,
      expectedEventRevision: view.eventRevision,
      expectedCalendarRevision: view.calendarRevision,
      expectedApplicationRevision: view.applicationRevision,
    );

    Future<CalendarEventDataRecord> event() async =>
        (await CalendarEventDataRecord.db.findFirstRow(
          session,
          where: (t) => t.eventId.equals(adopted.eventId),
        ))!;

    test('MIME receipt is private and exact Apply adds one RDATE, then a full REQUEST absorbs it', () async {
      final before = await event();
      final received = await add();
      expect((await add()).id, received.id);
      expect((await add(key: 'duplicate')).noticeId, received.noticeId);
      expect((await event()).toJson(), before.toJson());
      final view = (await service.invitationAdds(null)).single;
      expect(view.noticeId, received.noticeId);
      expect(view.canApply, isTrue);
      expect(view.original.start.day, 7);
      final input = command(view);
      final saved = await service.applyInvitationAdd(input);
      expect(saved.eventRevision, view.eventRevision + 1);
      expect((await service.applyInvitationAdd(input)).id, saved.id);
      final changed = await event();
      expect(changed.content.recurrence!.inclusions.single.start.day, 7);
      expect(changed.importBaseline, before.importBaseline);
      expect(changed.protocolState, before.protocolState);
      expect(await service.invitationAdds(null), isEmpty);
      expect(await CalendarInvitationResponseRecord.db.count(session), 0);
      expect(await CalendarAlarmRecord.db.count(session), 0);
      await master('absorbing-master', 2, includeAddition: true);
      final review = await service.invitationApplication(request.entryId);
      expect(review.hasLocalChanges, isFalse);
      expect(review.canApply, isTrue);
      host.denyFinalAbsorb = true;
      await expectLater(
        service.applyInvitationUpdate(apply(review)),
        failure(CalendarFailureCode.accessDenied),
      );
      expect(
        (await CalendarInvitationAddedOriginalRecord.db.findFirstRow(session))!
            .absorbedAt,
        isNull,
      );
      host.denyFinalAbsorb = false;
      await service.applyInvitationUpdate(apply(review));
      expect(
        (await CalendarInvitationAddedOriginalRecord.db.findFirstRow(session))!
            .absorbedAt,
        isNotNull,
      );
      expect((await service.applyInvitationAdd(input)).id, saved.id);
      expect(
        (await event()).content.recurrence!.inclusions.single.start.day,
        7,
      );
    });

    test('wrong origin, recipients, excluded originals and unrepresentable content reject', () async {
      await expectLater(
        add(origin: 'untrusted'),
        failure(CalendarFailureCode.accessDenied),
      );
      await expectLater(
        add(organizer: 'mailto:wrong@example.invalid'),
        failure(CalendarFailureCode.accessDenied),
      );
      await expectLater(
        add(attendee: 'mailto:bob@example.invalid'),
        failure(CalendarFailureCode.accessDenied),
      );
      await expectLater(
        add(day: '01'),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await expectLater(
        add(day: '02'),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await expectLater(
        add(summary: 'Different occurrence'),
        failure(CalendarFailureCode.validation),
      );
      expect(await CalendarInvitationAddRecord.db.count(session), 0);
    });

    test('final denial rolls back, local edits block Apply, and dismissal leaves the draft intact', () async {
      final receipt = await add();
      final first = (await service.invitationAdds(request.entryId)).single;
      host.denyFinalApply = true;
      await expectLater(
        service.applyInvitationAdd(command(first)),
        failure(CalendarFailureCode.accessDenied),
      );
      expect(await CalendarInvitationAddedOriginalRecord.db.count(session), 0);
      host.denyFinalApply = false;
      final previous = (await event()).content;
      await service.updateEvent(
        CalendarEventUpdateRequest(
          eventId: adopted.eventId,
          expectedRevision: first.eventRevision,
          content: previous.copyWith(summary: 'Local draft'),
        ),
      );
      final draft = (await service.invitationAdds(null)).single;
      expect(draft.canApply, isFalse);
      await expectLater(
        service.applyInvitationAdd(command(draft)),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await service.dismissInvitationAdd(receipt.noticeId);
      expect(await service.invitationAdds(null), isEmpty);
      expect((await event()).content.summary, 'Local draft');
    });

    test('a conflicting full REQUEST and subsequent whole CANCEL cannot discard an active addition', () async {
      await add();
      await service.applyInvitationAdd(
        command((await service.invitationAdds(null)).single),
      );
      await master('missing-rdate', 2);
      final update = await service.invitationApplication(request.entryId);
      expect(update.canApply, isFalse);
      await expectLater(
        service.applyInvitationUpdate(apply(update)),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await master('period-instead', 3, replaceWithPeriod: true);
      final period = await service.invitationApplication(request.entryId);
      expect(period.canApply, isFalse);
      await expectLater(
        service.applyInvitationUpdate(apply(period)),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await CalendarModule.receiveSchedulingInvitation(
        session,
        invitationDelivery(
          key: 'cancel',
          bytes: cancellationBytes(sequence: 4),
        ),
      );
      final cancel = await service.invitationApplication(request.entryId);
      expect(cancel.canApplyCancellation, isFalse);
      await expectLater(
        service.applyInvitationCancellation(apply(cancel)),
        failure(CalendarFailureCode.dependencyConflict),
      );
      expect(
        (await event()).content.recurrence!.inclusions.single.start.day,
        7,
      );
    });
    test(
      'DATE and named-zone additions preserve exact original profiles',
      () async {
        for (final zone in [null, 'Europe/Stockholm']) {
          final uid = zone == null ? 'date-series' : 'zoned-series';
          final received = await CalendarModule.receiveSchedulingInvitation(
            session,
            invitationDelivery(
              key: uid,
              bytes: invitationBytes(
                uid: uid,
                date: zone == null,
                zone: zone,
                extra: [
                  if (zone == null)
                    'DTEND;VALUE=DATE:20300102'
                  else
                    'DTEND;TZID=$zone:20300101T100000',
                  'RRULE:FREQ=DAILY;COUNT=2',
                ],
              ),
            ),
          );
          final target = await service.adoptInvitation(
            CalendarInvitationAdoptionRequest(
              invitationId: received.entryId,
              sourceId: received.sourceId,
              expectedRevision: received.entryRevision,
              calendarId: adopted.calendarId,
              expectedCalendarRevision: 1,
            ),
          );
          host.linkId = target.id;
          await add(
            key: '$uid-add',
            uid: uid,
            zone: zone,
            timing: [
              if (zone == null) ...[
                'DTSTART;VALUE=DATE:20300707',
                'DTEND;VALUE=DATE:20300708',
              ] else ...[
                'DTSTART;TZID=$zone:20300707T090000',
                'DTEND;TZID=$zone:20300707T100000',
              ],
            ],
          );
          final converted = (await service.invitationAdds(received.entryId))
              .single;
          expect(
            converted.original.kind,
            zone == null
                ? CalendarEventTimeKind.date
                : CalendarEventTimeKind.zoned,
          );
          expect(converted.original.zoneId, zone);
          expect(converted.original.start.month, 7);
          expect(converted.original.start.day, 7);
          await service.applyInvitationAdd(command(converted));
        }
      },
    );
    test(
      'native source revocation hides ADD review and blocks Apply',
      () async {
        final received = await add();
        final reviewed = (await service.invitationAdds(null)).single;
        expect(reviewed.noticeId, received.noticeId);
        invitations.denied.add(CalendarInvitationOperation.readSource);
        expect(await service.invitationAdds(null), isEmpty);
        await expectLater(
          service.applyInvitationAdd(command(reviewed)),
          failure(CalendarFailureCode.accessDenied),
        );
        expect(
          await CalendarInvitationAddedOriginalRecord.db.count(session),
          0,
        );
      },
    );
    test('one pending notice, increasing applied versions and source pins survive cleanup', () async {
      final first = await add();
      await expectLater(
        add(key: 'next', sequence: 2, day: '08'),
        failure(CalendarFailureCode.dependencyConflict),
      );
      await expectLater(
        add(day: '08'),
        failure(CalendarFailureCode.validation),
      );
      await service.applyInvitationAdd(
        command((await service.invitationAdds(null)).single),
      );
      await add(key: 'next', sequence: 2, day: '08');
      await service.applyInvitationAdd(
        command((await service.invitationAdds(null)).single),
      );
      await expectLater(
        add(key: 'stale', sequence: 1, day: '09'),
        failure(CalendarFailureCode.dependencyConflict),
      );
      final current = await event();
      expect(
        current.content.recurrence!.inclusions.map((point) => point.start.day),
        [7, 8],
      );
      final oldBasis = (await CalendarInvitationSourceRecord.db.findById(
        session,
        request.sourceId,
      ))!;
      oldBasis.inactiveAt = DateTime.utc(2000);
      await CalendarInvitationSourceRecord.db.updateRow(session, oldBasis);
      final oldReceipt = (await CalendarInvitationReceiptRecord.db.findById(
        session,
        request.id,
      ))!;
      oldReceipt.expiresAt = DateTime.utc(2000);
      await CalendarInvitationReceiptRecord.db.updateRow(session, oldReceipt);
      final oldAdd = (await CalendarInvitationAddRecord.db.findById(
        session,
        first.noticeId,
      ))!;
      final applied = (await CalendarInvitationAddedOriginalRecord.db
          .findFirstRow(
            session,
            where: (row) => row.noticeId.equals(first.noticeId),
          ))!;
      oldAdd.resolvedAt = DateTime.utc(2000);
      applied.appliedAt = oldAdd.resolvedAt!;
      await CalendarInvitationAddRecord.db.updateRow(session, oldAdd);
      await CalendarInvitationAddedOriginalRecord.db.updateRow(
        session,
        applied,
      );
      await service.listInvitations();
      expect(
        await CalendarInvitationAddIngressRecord.db.findById(session, first.id),
        isNull,
      );
      expect(
        await CalendarInvitationSourceRecord.db.findById(
          session,
          request.sourceId,
        ),
        isNotNull,
      );
      expect(await CalendarInvitationAddedOriginalRecord.db.count(session), 2);
      await service.deleteEvent(adopted.eventId, 3);
      expect(await CalendarInvitationAddRecord.db.count(session), 0);
      expect(await CalendarInvitationAddedOriginalRecord.db.count(session), 0);
    });
  });
}

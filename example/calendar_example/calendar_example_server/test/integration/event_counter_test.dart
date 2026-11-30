import 'dart:convert';

import 'package:calendar_example_server/src/imip_ingress.dart';
import 'package:calendar_example_server/src/scheduling_mime.dart';
import 'package:calendar_example_server/src/synthetic_imip_input.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:test/test.dart';

import 'calendar_test.dart' show TestPolicy, createInput, eventInput, failure;
import 'scheduling_test.dart' show SchedulingHost, SchedulingTransport;
import 'test_tools/serverpod_test_tools.dart';

const _attendee = 'mailto:bob@example.invalid';

final class _CounterHost implements CalendarEventCounterHost {
  final denied = <CalendarEventCounterOperation>{};
  bool denyFinalAccept = false;
  bool denyFinalDecline = false;

  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;

  @override
  Future<String> resolveAttendee(
    Session session,
    CalendarEventCounterDelivery delivery,
    IcalendarSchedulingMessage proposal,
  ) async {
    if (delivery.originReference != 'verified:$_attendee') {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'Origin denied',
      );
    }
    return _attendee;
  }

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarEventCounterContext c,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    expect(c.published.method, IcalendarSchedulingMethod.request);
    expect(c.proposal.method, IcalendarSchedulingMethod.counter);
    expect(c.attendeeAddress, _attendee);
    if (c.operation == CalendarEventCounterOperation.dispatchDecline ||
        c.operation == CalendarEventCounterOperation.receive) {
      expect(c.actor, isNull);
    } else {
      expect(c.actor!.principalId, 'alice');
    }
    if (c.operation == CalendarEventCounterOperation.dispatchDecline ||
        c.operation == CalendarEventCounterOperation.decline) {
      expect(c.outgoing!.method, IcalendarSchedulingMethod.declineCounter);
      expect(c.authority!.routes.single.address, _attendee);
    }
    if (denied.contains(c.operation) ||
        phase == CalendarAuthorizationPhase.finalWrite &&
            (denyFinalAccept &&
                    c.operation == CalendarEventCounterOperation.accept ||
                denyFinalDecline &&
                    c.operation == CalendarEventCounterOperation.decline)) {
      return CalendarAuthorizationVerdict.deny;
    }
    return CalendarAuthorizationVerdict.allow;
  }
}

void main() {
  withServerpod('authenticated event counterproposals', (builder, endpoints) {
    late Session session;
    late CalendarService service;
    late _CounterHost counter;
    late SchedulingTransport normal, declines;
    late CalendarSchedulingPublicationRecord published;
    late CalendarEventContent content;
    late UuidValue eventId;

    setUp(() async {
      session = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'alice',
              {},
            ),
          )
          .build();
      counter = _CounterHost();
      normal = SchedulingTransport();
      declines = SchedulingTransport();
      CalendarModule.install(
        session.serverpod,
        policy: TestPolicy(),
        options: const CalendarModuleOptions(
          requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
        ),
        scheduling: CalendarSchedulingRuntime(
          host: SchedulingHost(),
          transport: normal,
          counters: CalendarEventCounterRuntime(
            host: counter,
            transport: declines,
          ),
        ),
      );
      service = CalendarModule.service(session);
      content = eventInput(summary: 'Published meeting');
      final calendar = (await service.create(createInput()))!.calendarId;
      eventId = (await service.createEvent(
        CalendarEventCreateRequest(
          calendarId: calendar,
          content: content,
        ),
      ))!.eventId;
      final initial = await service.saveAndNotify(
        CalendarSchedulingSaveRequest(
          eventId: eventId,
          expectedRevision: 1,
          commandId: const Uuid().v4obj(),
          content: content,
          recipients: [_attendee, 'mailto:carol@example.invalid'],
        ),
      );
      published = (await CalendarSchedulingPublicationRecord.db.findById(
        session,
        initial.publicationId,
      ))!;
    });

    Future<UuidValue> receive({
      String key = 'one',
      int? sequence,
      bool omitSequence = false,
      String next = '20260402',
      String summary = 'Published meeting',
      String origin = 'verified:$_attendee',
      String? attendee,
      String? zone,
      String? recurrenceId,
      String? duration,
      bool utc = false,
    }) async {
      final definition = zone == null
          ? null
          : utf8
                .decode(
                  serializeIcalendarSyntax(
                    IcalendarSyntaxDocument([createIcalendarTimeZone(zone)]),
                  ),
                )
                .trimRight();
      final text = [
        'BEGIN:VCALENDAR',
        'VERSION:2.0',
        'PRODID:-//Synthetic counter//EN',
        'METHOD:COUNTER',
        ?definition,
        'BEGIN:VEVENT',
        'UID:${encodeIcalendarText(published.protocolUid)}',
        'DTSTAMP:20260102T000000Z',
        if (!omitSequence) 'SEQUENCE:${sequence ?? published.sequence}',
        ?recurrenceId,
        if (utc)
          'DTSTART:$next'
        else if (zone == null)
          'DTSTART;VALUE=DATE:$next'
        else
          'DTSTART;TZID=$zone:$next',
        if (duration != null) 'DURATION:$duration',
        'SUMMARY:${encodeIcalendarText(summary)}',
        'ORGANIZER:mailto:alice@example.invalid',
        if (attendee != null) 'ATTENDEE:$attendee',
        'COMMENT:Proposed date',
        'END:VEVENT',
        'END:VCALENDAR',
        '',
      ].join('\r\n');
      return receiveHostImipCounter(
        session,
        raw: composeSyntheticIngressMime(
          utf8.encode(text),
          method: IcalendarSchedulingMethod.counter,
        ),
        outerProtection: ImipProtection.none,
        scopeKey: published.scopeKey,
        eventId: eventId,
        namespace: 'verified-counter-test',
        deliveryKey: key,
        originReference: origin,
      );
    }

    Future<CalendarEventCounterView> review(UuidValue id) async =>
        (await service.listEventCounters(eventId))
            .singleWhere((row) => row.proposalId == id);

    CalendarEventCounterDecision command(
      CalendarEventCounterView view, {
      required bool accept,
    }) => CalendarEventCounterDecision(
      eventId: eventId,
      proposalId: view.proposalId,
      publicationId: view.publicationId,
      generation: view.publicationGeneration,
      expectedEventRevision: view.eventRevision,
      sourceDigest: view.sourceDigest,
      commandId: const Uuid().v4obj(),
      accept: accept,
    );

    Future<CalendarEventDataRecord> event() async =>
        (await CalendarEventDataRecord.db.findFirstRow(
          session,
          where: (row) => row.eventId.equals(eventId),
        ))!;
    Future<void> work() => CalendarModule.runSchedulingMaintenance(session);

    for (final (accept, kind) in [
      (false, CalendarEventTimeKind.date),
      (true, CalendarEventTimeKind.date),
      (true, CalendarEventTimeKind.utc),
      (true, CalendarEventTimeKind.zoned),
    ]) {
      test(
        'detached ${kind.name} COUNTER uses its independent version with ${accept ? 'acceptance and absorption' : 'decline'}',
        () async {
          const uuid = Uuid();
          final date = kind == CalendarEventTimeKind.date;
          final utc = kind == CalendarEventTimeKind.utc;
          final zone = kind == CalendarEventTimeKind.zoned
              ? 'Europe/Stockholm'
              : null;
          final calendar = (await service.create(
            createInput('Counter series'),
          ))!.calendarId;
          final timing = CalendarEventTiming(
            kind: kind,
            zoneId: zone,
            start: CalendarEventCivil(
              year: 2026,
              month: 4,
              day: 1,
              hour: date ? 0 : 9,
            ),
            duration: date
                ? CalendarEventDuration(days: 1)
                : CalendarEventDuration(hours: 1),
          );
          final original = timing.copyWith(
            start: timing.start.copyWith(day: 2),
            duration: null,
          );
          final series = content.copyWith(
            timing: timing,
            recurrence: CalendarEventRecurrence(
              inclusions: [],
              exclusions: [],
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
            ),
          );
          eventId = (await service.createEvent(
            CalendarEventCreateRequest(calendarId: calendar, content: series),
          ))!.eventId;
          Future<CalendarSchedulingReceipt> publish(int revision) =>
              service.saveAndNotify(
                CalendarSchedulingSaveRequest(
                  eventId: eventId,
                  expectedRevision: revision,
                  commandId: uuid.v4obj(),
                  content: series,
                  recipients: [_attendee, 'mailto:carol@example.invalid'],
                ),
              );
          final master = await publish(1);
          await service.changeOccurrence(
            CalendarEventOccurrenceChange(
              eventId: eventId,
              expectedRevision: master.eventRevision,
              originalStart: original,
              action: CalendarEventOccurrenceAction.replaceSingleTiming,
              replacement: timing.copyWith(
                start: timing.start.copyWith(day: 6),
              ),
            ),
          );
          if (accept) {
            await service.changeOccurrence(
              CalendarEventOccurrenceChange(
                eventId: eventId,
                expectedRevision: master.eventRevision + 1,
                originalStart: original.copyWith(
                  start: original.start.copyWith(day: 3),
                ),
                action: CalendarEventOccurrenceAction.replaceSingleTiming,
                replacement: timing.copyWith(
                  start: timing.start.copyWith(day: 8),
                ),
              ),
            );
          }
          final receipt = await publish(
            master.eventRevision + (accept ? 2 : 1),
          );
          published = (await CalendarSchedulingPublicationRecord.db.findById(
            session,
            receipt.publicationId,
          ))!;
          final full = parseIcalendarSchedulingMessage(
            utf8.encode(published.payload),
          );
          int? originalDay(IcalendarSchedulingEvent event) =>
              event.originalDate?.day ?? event.originalTime?.civil.date.day;
          final detached = full.events.singleWhere(
            (event) => originalDay(event) == 2,
          );
          final version = detached.sequence ?? 0;
          String rid(int day) => date
              ? 'RECURRENCE-ID;VALUE=DATE:2026040$day'
              : utc
              ? 'RECURRENCE-ID:2026040${day}T090000Z'
              : 'RECURRENCE-ID;TZID=$zone:2026040${day}T090000';
          final next = date ? '20260407' : '20260407T140000${utc ? 'Z' : ''}';
          final duration = date ? 'P1D' : 'PT1H';
          await expectLater(
            receive(
              key: 'wrong-version',
              next: next,
              sequence: version + 1,
              recurrenceId: rid(2),
              zone: zone,
              utc: utc,
            ),
            failure(CalendarFailureCode.validation),
          );
          await expectLater(
            receive(
              key: 'wrong-original',
              next: next,
              sequence: version,
              recurrenceId: rid(accept ? 1 : 3),
              zone: zone,
              utc: utc,
            ),
            failure(CalendarFailureCode.accessDenied),
          );
          final proposal = await receive(
            next: next,
            sequence: version,
            recurrenceId: rid(2),
            duration: duration,
            zone: zone,
            utc: utc,
          );
          expect(
            await receive(
              next: next,
              sequence: version,
              recurrenceId: rid(2),
              duration: duration,
              zone: zone,
              utc: utc,
            ),
            proposal,
          );
          final view = await review(proposal);
          expect(view.originalStart?.toJson(), original.toJson());
          expect(view.publishedSequence, version);
          expect(view.timing.start.day, 7);
          expect(view.canAccept, isFalse);
          expect(view.canDecline, isTrue);
          await expectLater(
            service.decideEventCounter(command(view, accept: true)),
            failure(CalendarFailureCode.dependencyConflict),
          );
          if (accept) {
            await CalendarModule.runSchedulingMaintenance(session);
            final ready = await review(proposal);
            expect(ready.canAccept, isTrue);
            final decision = command(ready, accept: true);
            counter.denyFinalAccept = true;
            await expectLater(
              service.decideEventCounter(decision),
              failure(CalendarFailureCode.accessDenied),
            );
            counter.denyFinalAccept = false;
            expect((await review(proposal)).canAccept, isTrue);
            final accepted = await service.decideEventCounter(decision);
            final publication = (await CalendarSchedulingPublicationRecord.db
                .findById(session, accepted.publicationId!))!;
            final instance = parseIcalendarSchedulingMessage(
              utf8.encode(publication.payload),
            ).events.single;
            expect(instance.originalStart, detached.originalStart);
            expect(
              instance.startDate?.day ?? instance.startTime?.civil.date.day,
              7,
            );
            expect(instance.sequence, greaterThan(version));
            expect(publication.recipients, [
              _attendee,
              'mailto:carol@example.invalid',
            ]);
            expect(
              (await service.schedulingStatus(eventId)).publicationKind,
              CalendarSchedulingPublicationKind.occurrenceTimingUpdate,
            );
            expect(
              (await service.decideEventCounter(decision)).unchanged,
              isTrue,
            );
            await expectLater(
              publish(accepted.eventRevision),
              failure(CalendarFailureCode.dependencyConflict),
            );
            await CalendarModule.runSchedulingMaintenance(session);
            final sends = normal.submissions.where(
              (item) => item.publicationId == publication.id,
            );
            expect(
              sends.map((item) => item.recipient.address),
              unorderedEquals(publication.recipients),
            );
            expect(
              sends.every((item) => item.payload == publication.payload),
              isTrue,
            );
            final absorption = await publish(accepted.eventRevision);
            final absorbed = (await CalendarSchedulingPublicationRecord.db
                .findById(session, absorption.publicationId))!;
            final complete = parseIcalendarSchedulingMessage(
              utf8.encode(absorbed.payload),
            );
            expect(
              complete.events.singleWhere((item) => !item.isOverride).sequence,
              full.events.first.sequence,
            );
            expect(
              complete.events
                  .singleWhere((item) => originalDay(item) == 2)
                  .sequence,
              instance.sequence,
            );
            expect(
              complete.events
                      .singleWhere((item) => originalDay(item) == 2)
                      .startDate ??
                  complete.events
                      .singleWhere((item) => originalDay(item) == 2)
                      .startTime,
              instance.startDate ?? instance.startTime,
            );
            final sibling = complete.events.singleWhere(
              (item) => originalDay(item) == 3,
            );
            final priorSibling = full.events.singleWhere(
              (item) => originalDay(item) == 3,
            );
            expect(sibling.sequence, priorSibling.sequence);
            expect(sibling.stamp, priorSibling.stamp);
            expect(
              (await service.decideEventCounter(decision)).unchanged,
              isTrue,
            );
            return;
          }
          final decline = command(view, accept: false);
          final resolved = await service.decideEventCounter(decline);
          await CalendarModule.runSchedulingMaintenance(session);
          expect(
            declines.submissions.single.deliveryKey,
            resolved.declineDeliveryId,
          );
          final result = parseIcalendarSchedulingMessage(
            utf8.encode(declines.submissions.single.payload),
          );
          expect(result.events.single.sequence, version);
          expect(result.events.single.originalDate, detached.originalDate);
          expect(result.events.single.startDate, isNull);
          expect((await service.decideEventCounter(decline)).unchanged, isTrue);
          expect(
            (await service.schedulingStatus(eventId)).publicationId,
            published.id,
          );
          expect(
            (await service.getEvent(
              eventId,
              CalendarEventFieldGroup.values,
            )).revision,
            receipt.eventRevision,
          );
        },
      );
    }

    test('verified private receipt and dismissal do not publish or change the native event', () async {
      final before = (await event()).toJson();
      final received = await receive();
      expect(await receive(), received);
      expect(await receive(key: 'same-body'), received);
      final view = await review(received);
      expect(view.comments, ['Proposed date']);
      expect(view.timing.start.day, 2);
      expect(view.canAccept, isTrue);
      counter.denied.add(CalendarEventCounterOperation.readSource);
      expect((await review(received)).proposalId, received);
      await expectLater(
        service.eventCounterSource(eventId, received),
        failure(CalendarFailureCode.accessDenied),
      );
      counter.denied.clear();
      expect(
        await service.eventCounterSource(eventId, received),
        contains('METHOD:COUNTER'),
      );
      counter.denied.add(CalendarEventCounterOperation.read);
      expect(await service.listEventCounters(eventId), isEmpty);
      counter.denied.clear();
      await service.dismissEventCounter(eventId, received);
      expect(
        (await review(received)).disposition,
        CalendarEventCounterDisposition.dismissed,
      );
      expect((await event()).toJson(), before);
      expect(await CalendarSchedulingPublicationRecord.db.count(session), 1);
      expect(normal.submissions, isEmpty);
      expect(declines.submissions, isEmpty);
    });

    test('origin and proposal scope require exact participants, content and source version', () async {
      await expectLater(
        receive(origin: 'wrong'),
        failure(CalendarFailureCode.accessDenied),
      );
      await expectLater(
        receive(sequence: published.sequence + 1),
        failure(CalendarFailureCode.validation),
      );
      await expectLater(
        receive(summary: 'A replacement title'),
        failure(CalendarFailureCode.validation),
      );
      await expectLater(
        receive(attendee: 'mailto:uninvited@example.invalid'),
        failure(CalendarFailureCode.validation),
      );
      final explicit = await receive(attendee: _attendee);
      expect((await review(explicit)).sourceSequence, published.sequence);
      if (published.sequence == 0) {
        final omitted = await receive(key: 'omitted', omitSequence: true);
        expect((await review(omitted)).sourceSequence, isNull);
      } else {
        await expectLater(
          receive(key: 'omitted', omitSequence: true),
          failure(CalendarFailureCode.validation),
        );
      }
    });

    test('accepted proposal uses one normal REQUEST and rolls back on final decision denial', () async {
      final id = await receive();
      final input = command(await review(id), accept: true);
      counter.denyFinalAccept = true;
      await expectLater(
        service.decideEventCounter(input),
        failure(CalendarFailureCode.accessDenied),
      );
      expect(
        (await event()).content.timing.start.day,
        content.timing.start.day,
      );
      expect(await CalendarSchedulingPublicationRecord.db.count(session), 1);
      expect(
        (await review(id)).disposition,
        CalendarEventCounterDisposition.pending,
      );
      counter.denyFinalAccept = false;
      final receipt = await service.decideEventCounter(input);
      expect(receipt.decision, CalendarEventCounterDisposition.accepted);
      expect((await event()).content.timing.start.day, 2);
      final newPublication = (await CalendarSchedulingPublicationRecord.db
          .findById(session, receipt.publicationId!))!;
      expect(newPublication.sequence, greaterThan(published.sequence));
      expect(newPublication.recipients, published.recipients);
      expect((await service.decideEventCounter(input)).id, receipt.id);
      await work();
      expect(
        normal.submissions.map((item) => item.recipient.address),
        containsAll(published.recipients),
      );
      expect(declines.submissions, isEmpty);
    });

    test('decline preserves draft and publication, and uncertain dispatch reuses bytes and key', () async {
      final id = await receive();
      await service.updateEvent(
        CalendarEventUpdateRequest(
          eventId: eventId,
          expectedRevision: published.eventRevision,
          content: content.copyWith(summary: 'Private draft'),
        ),
      );
      final view = await review(id);
      expect(view.canAccept, isFalse);
      expect(view.canDecline, isTrue);
      await expectLater(
        service.decideEventCounter(command(view, accept: true)),
        failure(CalendarFailureCode.dependencyConflict),
      );
      final input = command(view, accept: false);
      counter.denyFinalDecline = true;
      await expectLater(
        service.decideEventCounter(input),
        failure(CalendarFailureCode.accessDenied),
      );
      expect(await CalendarCounterDeclineRecord.db.count(session), 0);
      counter.denyFinalDecline = false;
      final receipt = await service.decideEventCounter(input);
      declines.outcome = CalendarSchedulingTransportOutcome.uncertain;
      await work();
      final first = declines.submissions.single;
      expect(first.deliveryKey, receipt.declineDeliveryId);
      expect(first.recipient.address, _attendee);
      final message = parseIcalendarSchedulingMessage(
        utf8.encode(first.payload),
      );
      expect(message.events.single.sequence, published.sequence);
      expect(message.events.single.startDate, isNull);
      expect(
        composeSyntheticSchedulingMime(
          first,
          requireProtection: false,
          declineCounter: true,
        ),
        contains('method=DECLINECOUNTER'),
      );
      final queued = (await CalendarCounterDeclineRecord.db.findById(
        session,
        receipt.declineDeliveryId!,
      ))!;
      queued.nextAttemptAt = DateTime.utc(2000);
      await CalendarCounterDeclineRecord.db.updateRow(session, queued);
      declines.outcome = CalendarSchedulingTransportOutcome.accepted;
      await work();
      expect(declines.submissions.last.deliveryKey, first.deliveryKey);
      expect(declines.submissions.last.payload, first.payload);
      expect(
        (await review(id)).declineState,
        CalendarSchedulingDeliveryState.accepted,
      );
      expect((await service.decideEventCounter(input)).id, receipt.id);
      expect((await event()).content.summary, 'Private draft');
      expect(await CalendarSchedulingPublicationRecord.db.count(session), 1);
    });

    test(
      'a new REQUEST guards stale decisions and supersedes queued decline',
      () async {
        final old = await receive();
        final stillPending = command(await review(old), accept: true);
        final other = await receive(key: 'two', next: '20260403');
        final decline = await service.decideEventCounter(
          command(await review(other), accept: false),
        );
        await service.decideEventCounter(stillPending);
        await work();
        expect(declines.submissions, isEmpty);
        final saved = await CalendarCounterDeclineRecord.db.findById(
          session,
          decline.declineDeliveryId!,
        );
        expect(saved!.state, CalendarSchedulingDeliveryState.superseded);
        expect(await receive(), old);
        await expectLater(
          service.decideEventCounter(
            command(await review(other), accept: false),
          ),
          failure(CalendarFailureCode.staleRevision),
        );
      },
    );
    test(
      'expired proposals close without scheduling or decline work',
      () async {
        final id = await receive();
        final input = command(await review(id), accept: false);
        final proposal = (await CalendarCounterProposalRecord.db.findById(
          session,
          id,
        ))!;
        proposal.expiresAt = DateTime.utc(2000);
        await CalendarCounterProposalRecord.db.updateRow(session, proposal);
        final expired = await review(id);
        expect(expired.disposition, CalendarEventCounterDisposition.expired);
        expect(expired.canDecline, isFalse);
        await expectLater(
          service.decideEventCounter(input),
          failure(CalendarFailureCode.dependencyConflict),
        );
        await work();
        final saved = (await CalendarCounterProposalRecord.db.findById(
          session,
          id,
        ))!;
        expect(saved.resolvedAt, proposal.expiresAt);
        expect(declines.submissions, isEmpty);
        expect(await CalendarSchedulingPublicationRecord.db.count(session), 1);
      },
    );

    test('accepted receipt retains original publication proof until terminal pruning', () async {
      await work();
      final proposal = await receive();
      final input = command(await review(proposal), accept: true);
      final result = await service.decideEventCounter(input);
      await work();
      final old = (await CalendarSchedulingPublicationRecord.db.findById(
        session,
        published.id!,
      ))!;
      old.completedAt = DateTime.utc(2000);
      await CalendarSchedulingPublicationRecord.db.updateRow(session, old);
      await work();
      expect(
        await CalendarSchedulingPublicationRecord.db.findById(session, old.id!),
        isNotNull,
      );
      expect((await service.decideEventCounter(input)).id, result.id);
      final record = (await CalendarCounterProposalRecord.db.findById(
        session,
        proposal,
      ))!;
      record.resolvedAt = DateTime.utc(2000);
      await CalendarCounterProposalRecord.db.updateRow(session, record);
      await work();
      expect(
        await CalendarCounterProposalRecord.db.findById(session, proposal),
        isNull,
      );
      expect(await CalendarCounterIngressRecord.db.count(session), 0);
      expect(
        await CalendarSchedulingPublicationRecord.db.findById(session, old.id!),
        isNull,
      );
      expect(
        await CalendarSchedulingPublicationRecord.db.findById(
          session,
          result.publicationId!,
        ),
        isNotNull,
      );
    });

    test('named-zone proposals retain exact civil timing and reject a different zone', () async {
      final zone = 'Europe/Stockholm';
      final existing = await event();
      final candidate = content.copyWith(
        timing: CalendarEventTiming(
          kind: CalendarEventTimeKind.zoned,
          zoneId: zone,
          start: CalendarEventCivil(year: 2026, month: 3, day: 28, hour: 9),
        ),
      );
      eventId = (await service.createEvent(
        CalendarEventCreateRequest(
          calendarId: existing.calendarId,
          content: candidate,
        ),
      ))!.eventId;
      final initial = await service.saveAndNotify(
        CalendarSchedulingSaveRequest(
          eventId: eventId,
          expectedRevision: 1,
          commandId: const Uuid().v4obj(),
          content: candidate,
          recipients: [_attendee],
        ),
      );
      published = (await CalendarSchedulingPublicationRecord.db.findById(
        session,
        initial.publicationId,
      ))!;
      await expectLater(
        receive(
          key: 'wrong-zone',
          next: '20260402T090000',
          zone: 'Europe/Helsinki',
        ),
        failure(CalendarFailureCode.validation),
      );
      final id = await receive(
        key: 'zoned',
        next: '20260402T090000',
        zone: zone,
      );
      final timing = (await review(id)).timing;
      expect(timing.zoneId, zone);
      expect(timing.start.hour, 9);
      expect(timing.start.day, 2);
      await service.decideEventCounter(command(await review(id), accept: true));
      expect((await event()).content.timing, timing);
    });
  });
}

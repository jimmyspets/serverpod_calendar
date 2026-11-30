import 'dart:convert';
import 'dart:typed_data';

import 'package:calendar_example_server/src/invitation_response_mime.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:test/test.dart';

import 'calendar_test.dart' show TestPolicy, createInput, failure;
import 'invitation_responses_test.dart' show ResponseTransport;
import 'invitation_test.dart'
    show InvitationTestHost, invitationBytes, invitationDelivery;
import 'test_tools/serverpod_test_tools.dart';

final class _CounterHost implements CalendarAttendeeCounterHost {
  _CounterHost(this.recipient);
  final CalendarInvitationRecipient recipient;
  String route = 'verified-organizer';
  CalendarAttendeeCounterOperation? denyFinal;
  UuidValue? correlated;

  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;

  @override
  Future<CalendarInvitationResponseAuthority> resolve(
    Session session,
    CalendarAttendeeCounterContext context,
    Transaction tx,
  ) async => CalendarInvitationResponseAuthority(
    attendeeAddress: context.recipient.calendarAddress,
    authorityRef: 'verified-attendee',
    organizer: CalendarSchedulingRoute(context.invitation.organizer, route),
  );

  @override
  Future<CalendarAttendeeDeclineProof> correlateDecline(
    Session session,
    CalendarAttendeeDeclineDelivery delivery,
    IcalendarSchedulingMessage decline,
  ) async {
    if (correlated == null ||
        delivery.originReference != 'trusted-correlation') {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'No verified correlation',
      );
    }
    return CalendarAttendeeDeclineProof(
      recipient: recipient,
      proposalId: correlated!,
      organizerAddress: 'mailto:organizer@example.invalid',
      authorityRef: 'verified-origin',
      originRouteRef: 'verified-inbound-route',
      correlationRef: 'proof-of-$correlated',
    );
  }

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarAttendeeCounterContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if ({
      CalendarAttendeeCounterOperation.dispatch,
      CalendarAttendeeCounterOperation.receiveDecline,
    }.contains(context.operation)) {
      expect(context.actor, isNull);
      expect(
        context.outgoingMessage?.method,
        IcalendarSchedulingMethod.counter,
      );
      expect(context.sourceMessage?.method, IcalendarSchedulingMethod.request);
    }
    if (context.operation == denyFinal &&
            phase == CalendarAuthorizationPhase.finalWrite ||
        context.operation == CalendarAttendeeCounterOperation.dispatch &&
            context.authority?.organizer.routeRef != route) {
      return CalendarAuthorizationVerdict.deny;
    }
    return CalendarAuthorizationVerdict.allow;
  }
}

void main() {
  withServerpod('private attendee counterproposals', (builder, endpoints) {
    late Session session;
    late InvitationTestHost invitations;
    late _CounterHost host;
    late ResponseTransport transport;
    late CalendarService service;

    Future<CalendarInvitationReceipt> receive({
      String uid = 'meeting',
      int? sequence,
      String key = 'first',
      String? zone,
      bool date = false,
    }) => CalendarModule.receiveSchedulingInvitation(
      session,
      invitationDelivery(
        key: key,
        bytes: invitationBytes(
          uid: uid,
          sequence: sequence,
          zone: zone,
          date: date,
        ),
      ),
    );

    CalendarAttendeeCounterCommand command(
      CalendarInvitationReceipt receipt, {
      String? zone,
      bool date = false,
    }) => CalendarAttendeeCounterCommand(
      invitationId: receipt.entryId,
      expectedInvitationRevision: receipt.entryRevision,
      commandId: const Uuid().v4obj(),
      timing: CalendarEventTiming(
        kind: date
            ? CalendarEventTimeKind.date
            : zone == null
            ? CalendarEventTimeKind.utc
            : CalendarEventTimeKind.zoned,
        zoneId: zone,
        start: CalendarEventCivil(
          year: 2030,
          month: 1,
          day: 2,
          hour: date ? 0 : 11,
        ),
        duration: CalendarEventDuration(
          days: date ? 1 : 0,
          hours: date ? 0 : 1,
        ),
      ),
      comment: 'Would this time work?',
    );

    Future<UuidValue> decline({
      String key = 'decline',
      int sequence = 0,
      String origin = 'trusted-correlation',
      String? recurrenceId,
      String? zone,
    }) => CalendarModule.receiveAttendeeDecline(
      session,
      CalendarAttendeeDeclineDelivery(
        ingressKey: key,
        originReference: origin,
        bytes: Uint8List.fromList(
          utf8.encode(
            [
              'BEGIN:VCALENDAR',
              'VERSION:2.0',
              'PRODID:-//Synthetic decline//EN',
              'METHOD:DECLINECOUNTER',
              if (zone != null)
                utf8
                    .decode(
                      serializeIcalendarSyntax(
                        IcalendarSyntaxDocument([
                          createIcalendarTimeZone(zone),
                        ]),
                      ),
                    )
                    .trimRight(),
              'BEGIN:VEVENT',
              'UID:meeting',
              'DTSTAMP:20260101T000000Z',
              'SEQUENCE:$sequence',
              ?recurrenceId,
              'ORGANIZER:mailto:organizer@example.invalid',
              'ATTENDEE:mailto:alice@example.invalid',
              'END:VEVENT',
              'END:VCALENDAR',
              '',
            ].join('\r\n'),
          ),
        ),
      ),
    );

    Future<void> work() =>
        CalendarModule.runInvitationResponseMaintenance(session);

    setUp(() {
      session = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'alice',
              {},
            ),
          )
          .build();
      invitations = InvitationTestHost();
      host = _CounterHost(invitations.target);
      transport = ResponseTransport();
      CalendarModule.install(
        session.serverpod,
        policy: TestPolicy(),
        options: const CalendarModuleOptions(
          requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
        ),
        invitations: CalendarInvitationRuntime(
          host: invitations,
          attendeeCounter: CalendarAttendeeCounterRuntime(
            host: host,
            transport: transport,
          ),
        ),
      );
      service = CalendarModule.service(session);
    });

    for (final profile in ['DATE', 'UTC', 'Europe/Stockholm']) {
      test(
        'detached $profile proposal and correlated decline preserve the original',
        () async {
          final date = profile == 'DATE';
          final zone = profile == 'Europe/Stockholm' ? profile : null;
          final int? version = date ? null : 0;
          String rid(int day) => date
              ? 'RECURRENCE-ID;VALUE=DATE:2030010$day'
              : zone == null
              ? 'RECURRENCE-ID:2030010${day}T090000Z'
              : 'RECURRENCE-ID;TZID=$zone:2030010${day}T090000';
          final master = await CalendarModule.receiveSchedulingInvitation(
            session,
            invitationDelivery(
              key: 'master',
              bytes: invitationBytes(
                zone: zone,
                date: date,
                sequence: 1,
                extra: ['RRULE:FREQ=DAILY;COUNT=3'],
              ),
            ),
          );
          final instance = await CalendarModule.receiveSchedulingInvitation(
            session,
            invitationDelivery(
              key: 'detached',
              bytes: invitationBytes(
                zone: zone,
                date: date,
                sequence: version,
                extra: [rid(2)],
              ),
            ),
          );
          expect(
            (await service.attendeeCounters(instance.entryId)).canPropose,
            isFalse,
          );
          final calendar = (await service.create(createInput()))!;
          final link = await service.adoptInvitation(
            CalendarInvitationAdoptionRequest(
              invitationId: master.entryId,
              expectedRevision: master.entryRevision,
              sourceId: master.sourceId,
              calendarId: calendar.calendarId,
              expectedCalendarRevision: calendar.revision,
            ),
          );
          final input = command(instance, date: date, zone: zone);
          final proposal = await service.proposeAttendeeCounter(input);
          expect(proposal.sourceSequence, version);
          await work();
          final submission = transport.submissions.single;
          final outgoing = parseIcalendarSchedulingMessage(
            utf8.encode(submission.payload),
          );
          expect(outgoing.events.single.sequence, version);
          expect(outgoing.events.single.isOverride, isTrue);
          expect(outgoing.timeZones.keys, zone == null ? isEmpty : [zone]);
          expect(submission.payload, contains(rid(2)));
          expect(
            composeSyntheticInvitationResponseMime(
              submission,
              requireProtection: false,
              counter: true,
            ),
            contains('method=COUNTER'),
          );
          host.correlated = proposal.proposalId;
          await expectLater(
            decline(recurrenceId: rid(3), zone: zone),
            failure(CalendarFailureCode.validation),
          );
          expect(
            await decline(recurrenceId: rid(2), zone: zone),
            proposal.proposalId,
          );
          expect(
            await decline(recurrenceId: rid(2), zone: zone),
            proposal.proposalId,
          );
          expect(
            (await service.attendeeCounters(instance.entryId))
                .proposals
                .single
                .declinedAt,
            isNotNull,
          );
          expect(
            (await service.getInvitation(instance.entryId)).revision,
            instance.entryRevision,
          );
          expect(
            (await service.getEvent(
              link.eventId,
              CalendarEventFieldGroup.values,
            )).revision,
            link.eventRevision,
          );
        },
      );
    }

    test('sole proposal, exact authorized retries and decline keep invitation state independent', () async {
      final request = await receive();
      final input = command(request);
      final proposal = await service.proposeAttendeeCounter(input);
      expect(proposal.sourceSequence, isNull);
      expect(
        (await service.proposeAttendeeCounter(input)).proposalId,
        proposal.proposalId,
      );
      await expectLater(
        service.proposeAttendeeCounter(input.copyWith(comment: 'different')),
        failure(CalendarFailureCode.validation),
      );
      await expectLater(
        service.proposeAttendeeCounter(command(request)),
        failure(CalendarFailureCode.dependencyConflict),
      );
      host.correlated = proposal.proposalId;
      await expectLater(decline(), failure(CalendarFailureCode.unavailable));
      await work();
      expect(transport.submissions.single.deliveryKey, proposal.proposalId);
      final parsed = parseIcalendarSchedulingMessage(
        utf8.encode(transport.submissions.single.payload),
      );
      expect(parsed.events.single.sequence, isNull);
      expect(
        parsed.events.single.participants.attendees.single.address,
        invitations.target.calendarAddress,
      );
      expect(
        transport.submissions.single.payload,
        isNot(contains('PRIVATE CONTACT')),
      );
      expect(
        composeSyntheticInvitationResponseMime(
          transport.submissions.single,
          requireProtection: false,
          counter: true,
        ),
        contains('method=COUNTER'),
      );
      expect(
        (await service.attendeeCounters(request.entryId)).canPropose,
        isFalse,
      );
      await expectLater(
        decline(origin: 'mail-header'),
        failure(CalendarFailureCode.accessDenied),
      );
      await expectLater(
        decline(sequence: 1),
        failure(CalendarFailureCode.validation),
      );
      expect(await decline(), proposal.proposalId);
      expect(await decline(), proposal.proposalId);
      await expectLater(
        decline(key: 'different'),
        failure(CalendarFailureCode.dependencyConflict),
      );
      final review = await service.attendeeCounters(request.entryId);
      expect(review.canPropose, isTrue);
      expect(review.proposals.single.declinedAt, isNotNull);
      expect(
        review.proposals.single.state,
        CalendarInvitationResponseDeliveryState.accepted,
      );
      final exact = await service.attendeeCounterSource(
        request.entryId,
        proposal.proposalId,
      );
      expect(exact.proposal, transport.submissions.single.payload);
      expect(exact.decline, contains('SEQUENCE:0\r\n'));
      expect(
        (await service.getInvitation(request.entryId)).revision,
        request.entryRevision,
      );
      expect(await CalendarInvitationLinkRecord.db.count(session), 0);
      expect(await CalendarInvitationResponseStateRecord.db.count(session), 0);
    });

    test('older decline is independently correlated after a replacement of the same sequence', () async {
      final first = await receive(sequence: 0);
      final input = command(first);
      final older = await service.proposeAttendeeCounter(input);
      await work();
      final replacement = await CalendarModule.receiveSchedulingInvitation(
        session,
        invitationDelivery(
          key: 'second',
          bytes: invitationBytes(
            sequence: 0,
            stamp: '20260101T000001Z',
            summary: 'Replacement',
          ),
        ),
      );
      final newer = await service.proposeAttendeeCounter(command(replacement));
      host.correlated = older.proposalId;
      expect(await decline(), older.proposalId);
      final review = await service.attendeeCounters(first.entryId);
      expect(
        review.proposals
            .singleWhere((row) => row.proposalId == newer.proposalId)
            .declinedAt,
        isNull,
      );
      host.route = 'changed-route';
      await expectLater(
        service.proposeAttendeeCounter(input),
        failure(CalendarFailureCode.accessDenied),
      );
      await work();
      final row = (await CalendarAttendeeCounterRecord.db.findById(
        session,
        newer.proposalId,
      ))!;
      expect(row.state, CalendarInvitationResponseDeliveryState.withdrawn);
      expect(transport.submissions.length, 1);
    });

    test('final denial rolls back command and an uncertain delivery can be declined', () async {
      final request = await receive();
      host.denyFinal = CalendarAttendeeCounterOperation.send;
      await expectLater(
        service.proposeAttendeeCounter(command(request)),
        failure(CalendarFailureCode.accessDenied),
      );
      expect(await CalendarAttendeeCounterRecord.db.count(session), 0);
      host.denyFinal = null;
      final proposal = await service.proposeAttendeeCounter(command(request));
      transport.outcome = CalendarSchedulingTransportOutcome.uncertain;
      await work();
      host.correlated = proposal.proposalId;
      host.denyFinal = CalendarAttendeeCounterOperation.receiveDecline;
      await expectLater(decline(), failure(CalendarFailureCode.accessDenied));
      expect(await CalendarAttendeeCounterDeclineRecord.db.count(session), 0);
      expect(
        (await service.attendeeCounters(request.entryId))
            .proposals
            .single
            .state,
        CalendarInvitationResponseDeliveryState.retrying,
      );
      host.denyFinal = null;
      await decline();
      await work();
      expect(transport.submissions.length, 1);
      final attempt = (await CalendarAttendeeCounterAttemptRecord.db.find(
        session,
      )).single;
      expect(attempt.submissionEligibleAt, isNotNull);
      expect(attempt.outcome, 'uncertain');
    });

    for (final (zone, date) in [('Europe/Stockholm', false), (null, true)]) {
      test('preserves the exact timing profile ${zone ?? 'DATE'}', () async {
        final request = await receive(sequence: 0, zone: zone, date: date);
        final input = command(request, zone: zone, date: date);
        final proposal = await service.proposeAttendeeCounter(input);
        await work();
        final parsed = parseIcalendarSchedulingMessage(
          utf8.encode(transport.submissions.single.payload),
        );
        expect(parsed.events.single.sequence, 0);
        expect(proposal.timing.zoneId, zone);
        expect(parsed.events.single.startTime?.zoneId, zone);
        expect(parsed.events.single.startDate != null, date);
      });
    }

    test('adopted and dismissed invitation preserves the applied event and separate exact-source authority', () async {
      final source = await receive();
      final calendar = (await service.create(
        createInput('Counterproposal calendar'),
      ))!;
      final link = await service.adoptInvitation(
        CalendarInvitationAdoptionRequest(
          invitationId: source.entryId,
          expectedRevision: source.entryRevision,
          sourceId: source.sourceId,
          calendarId: calendar.calendarId,
          expectedCalendarRevision: calendar.revision,
        ),
      );
      final before = await service.getEvent(
        link.eventId,
        CalendarEventFieldGroup.values,
      );
      final invitation = await service.getInvitation(source.entryId);
      final proposal = await service.proposeAttendeeCounter(
        command(source).copyWith(
          expectedInvitationRevision: invitation.revision,
        ),
      );
      await work();
      host.correlated = proposal.proposalId;
      await decline();
      expect(
        (await service.getEvent(
          link.eventId,
          CalendarEventFieldGroup.values,
        )).toJson(),
        before.toJson(),
      );
      expect(
        (await service.getInvitation(source.entryId)).revision,
        invitation.revision,
      );
      invitations.denied.add(CalendarInvitationOperation.readSource);
      await expectLater(
        service.attendeeCounterSource(source.entryId, proposal.proposalId),
        failure(CalendarFailureCode.accessDenied),
      );
    });

    test('maintenance releases an expired source pin only after removing private decline and attempt evidence', () async {
      final first = await receive();
      final input = command(first);
      final proposal = await service.proposeAttendeeCounter(input);
      await work();
      host.correlated = proposal.proposalId;
      await decline();
      await receive(key: 'newer', sequence: 1);
      final oldSource = (await CalendarInvitationSourceRecord.db.findById(
        session,
        first.sourceId,
      ))!;
      oldSource.inactiveAt = DateTime.utc(2000);
      await CalendarInvitationSourceRecord.db.updateRow(session, oldSource);
      final ingress = (await CalendarInvitationReceiptRecord.db.findById(
        session,
        first.id,
      ))!;
      ingress.expiresAt = DateTime.utc(2000);
      await CalendarInvitationReceiptRecord.db.updateRow(session, ingress);
      await receive(key: 'newest', sequence: 2);
      expect(
        (await service.proposeAttendeeCounter(input)).proposalId,
        proposal.proposalId,
      );
      final row = (await CalendarAttendeeCounterRecord.db.findById(
        session,
        proposal.proposalId,
      ))!;
      final declineRow = (await CalendarAttendeeCounterDeclineRecord.db.find(
        session,
      )).single;
      row.terminalAt = row.declinedAt = declineRow.receivedAt = DateTime.utc(
        2000,
      );
      await CalendarAttendeeCounterDeclineRecord.db.updateRow(
        session,
        declineRow,
      );
      await CalendarAttendeeCounterRecord.db.updateRow(session, row);
      await work();
      expect(await CalendarAttendeeCounterAttemptRecord.db.count(session), 0);
      expect(await CalendarAttendeeCounterDeclineRecord.db.count(session), 0);
      expect(await CalendarAttendeeCounterRecord.db.count(session), 0);
      expect(
        await CalendarInvitationSourceRecord.db.findById(
          session,
          first.sourceId,
        ),
        isNull,
      );
    });
  });
}

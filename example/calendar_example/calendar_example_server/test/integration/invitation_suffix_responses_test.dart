import 'dart:convert';
import 'dart:typed_data';

import 'package:calendar_example_server/src/invitation_response_mime.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:test/test.dart';

import 'calendar_test.dart' show TestPolicy, failure;
import 'invitation_bundles_test.dart' show bundleBytes;
import 'invitation_responses_test.dart' show ResponseHost, ResponseTransport;
import 'invitation_test.dart'
    show InvitationTestHost, invitationBytes, invitationDelivery;
import 'range_invitations_test.dart' show rangeInvitationBytes;
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('finite-suffix attendee delivery', (builder, endpoints) {
    late Session session;
    late ResponseHost host;
    late ResponseTransport transport;
    late CalendarService service;

    void install({int maxResponses = 32}) {
      CalendarModule.install(
        session.serverpod,
        policy: TestPolicy(),
        options: const CalendarModuleOptions(
          requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
        ),
        invitations: CalendarInvitationRuntime(
          host: InvitationTestHost(),
          responses: CalendarInvitationResponseRuntime(
            host: host,
            transport: transport,
            options: CalendarInvitationResponseOptions(
              maxResponsesPerState: maxResponses,
              recurringOccurrences: CalendarRecurringResponseOptions(
                enabled: true,
              ),
            ),
          ),
        ),
      );
      service = CalendarModule.service(session);
    }

    setUp(() {
      session = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'alice',
              {},
            ),
          )
          .build();
      host = ResponseHost();
      transport = ResponseTransport();
      install();
    });
    tearDown(() => session.close());

    Future<CalendarInvitationReceipt> receive(Uint8List bytes) =>
        CalendarModule.receiveSchedulingInvitation(
          session,
          invitationDelivery(key: const Uuid().v4(), bytes: bytes),
        );

    Uint8List ordinary({int? sequence, bool date = false, String? zone}) =>
        invitationBytes(
          sequence: sequence,
          date: date,
          zone: zone,
          extra: ['RRULE:FREQ=DAILY;COUNT=8'],
        );

    CalendarEventTiming point(int day, {bool date = false, String? zone}) =>
        CalendarEventTiming(
          kind: date
              ? CalendarEventTimeKind.date
              : zone == null
              ? CalendarEventTimeKind.utc
              : CalendarEventTimeKind.zoned,
          zoneId: zone,
          start: CalendarEventCivil(
            year: 2030,
            month: 1,
            day: day,
            hour: date ? 0 : 9,
          ),
        );

    CalendarInvitationSuffixResponseRequest command(
      CalendarInvitationSuffixResponsePreview preview,
    ) => CalendarInvitationSuffixResponseRequest(
      commandId: const Uuid().v4obj(),
      invitationId: preview.invitationId,
      expectedInvitationRevision: preview.invitationRevision,
      sourceId: preview.sourceId,
      evidenceId: preview.evidenceId,
      evidenceRevision: preview.evidenceRevision,
      evidenceDigest: preview.evidenceDigest,
      firstOriginal: preview.targets.first.current.originalStart!,
      lastOriginal: preview.targets.last.current.originalStart!,
      expectedRevisions: preview.targets
          .map((t) => t.current.revision)
          .toList(),
      choice: CalendarInvitationResponseChoice.tentative,
    );

    for (final (date, zone) in [
      (true, null),
      (false, null),
      (false, 'Europe/Stockholm'),
    ]) {
      test(
        'projects and sends finite targets for ${date ? 'DATE' : zone ?? 'UTC'}',
        () async {
          final root = await receive(ordinary(date: date, zone: zone));
          final first = point(7, date: date, zone: zone),
              last = point(8, date: date, zone: zone);
          final preview = await service.occurrenceSuffixResponse(
            root.entryId,
            first,
            last,
          );
          expect(preview.targets.map((t) => t.version.sequence), [null, null]);
          final request = command(preview);
          final receipt = await service.sendOccurrenceSuffixResponse(request);
          expect(receipt.targets.map((t) => t.revision), [1, 1]);
          expect(
            (await service.sendOccurrenceSuffixResponse(request)).id,
            receipt.id,
          );
          final scalar = await service.recurringOccurrenceResponse(
            root.entryId,
            last,
          );
          expect(scalar.response.responseId, receipt.id);
          expect(scalar.response.choice, request.choice);
          expect((await service.invitationResponse(root.entryId)).revision, 0);
          await CalendarModule.runInvitationResponseMaintenance(session);
          final submission = transport.submissions.single;
          expect(submission.deliveryKey, receipt.id);
          expect(submission.isOccurrenceSuffix, isTrue);
          final packet = parseIcalendarSchedulingMessage(
            utf8.encode(submission.payload),
          );
          expect(
            packet.events.map(
              (e) => e.originalDate?.day ?? e.originalTime!.civil.date.day,
            ),
            [7, 8],
          );
          expect(packet.events.map((e) => e.sequence), [null, null]);
          expect(
            packet.events.every((e) => !e.isThisAndFuture && e.isOverride),
            isTrue,
          );
          expect(
            composeSyntheticInvitationResponseMime(
              submission,
              requireProtection: false,
            ),
            contains('text/calendar'),
          );
          final activity = await service.recurringOccurrenceResponseActivity(
            root.entryId,
            last,
          );
          expect(
            activity.single.deliveryState,
            CalendarInvitationResponseDeliveryState.accepted,
          );
          expect(await CalendarEventDataRecord.db.count(session), 0);
        },
      );
    }

    test('complete bundle preserves mixed versions and shares existing bundle state', () async {
      final root = await receive(bundleBytes());
      final preview = await service.occurrenceSuffixResponse(
        root.entryId,
        point(2),
        point(8),
      );
      expect(preview.evidenceId, isNull);
      expect(preview.targets.map((t) => t.version.sequence), [
        null,
        2,
        2,
        12,
        12,
        12,
        12,
      ]);
      final receipt = await service.sendOccurrenceSuffixResponse(
        command(preview),
      );
      final scalar = await service.invitationBundleOccurrenceResponse(
        root.entryId,
        point(2),
      );
      expect(scalar.response.responseId, receipt.id);
      expect(scalar.response.sourceSequence, isNull);
      final activity = await service.invitationBundleOccurrenceResponseActivity(
        root.entryId,
        point(2),
      );
      expect(activity.single.id, receipt.id);
    });

    test(
      'terminal proof, last-target denial and aggregate capacity are atomic',
      () async {
        final root = await receive(ordinary(sequence: 0));
        await expectLater(
          service.occurrenceSuffixResponse(root.entryId, point(6), point(7)),
          failure(CalendarFailureCode.validation),
        );
        final preview = await service.occurrenceSuffixResponse(
          root.entryId,
          point(6),
          point(8),
        );
        expect(preview.targets.map((t) => t.version.sequence), [0, 0, 0]);
        install(maxResponses: 2);
        await expectLater(
          service.sendOccurrenceSuffixResponse(command(preview)),
          failure(CalendarFailureCode.limitExceeded),
        );
        install();
        host.onCheck = (c, _, phase) async {
          host.denyFinal =
              c.operation ==
                  CalendarInvitationResponseOperation.sendRecurringOccurrence &&
              phase == CalendarAuthorizationPhase.finalWrite &&
              c.responseOriginalStart?.start.day == 8;
        };
        await expectLater(
          service.sendOccurrenceSuffixResponse(command(preview)),
          failure(CalendarFailureCode.accessDenied),
        );
        expect(
          await CalendarInvitationResponseStateRecord.db.count(session),
          0,
        );
        expect(
          await CalendarInvitationSuffixResponseRecord.db.count(session),
          0,
        );
      },
    );

    test(
      'scalar overlap withdraws one packet and retains untouched choices',
      () async {
        final root = await receive(ordinary(sequence: 1));
        final preview = await service.occurrenceSuffixResponse(
          root.entryId,
          point(7),
          point(8),
        );
        final request = command(preview);
        final receipt = await service.sendOccurrenceSuffixResponse(request);
        final scalar = await service.recurringOccurrenceResponse(
          root.entryId,
          point(7),
        );
        final replacement =
            CalendarInvitationRecurringOccurrenceResponseRequest(
              request: CalendarInvitationResponseRequest(
                invitationId: root.entryId,
                expectedInvitationRevision: scalar.masterInvitationRevision,
                sourceId: scalar.membershipSourceId!,
                expectedResponseRevision: scalar.response.revision,
                commandId: const Uuid().v4obj(),
                choice: CalendarInvitationResponseChoice.declined,
              ),
              openedInvitationId: root.entryId,
              originalStart: point(7),
              selectionHeadId: scalar.selectionHeadId,
              expectedSelectionRevision: scalar.selectionRevision,
              selectionEvidenceId: scalar.selectionEvidenceId!,
              selectionDigest: scalar.selectionDigest!,
            );
        await expectLater(
          service.sendRecurringOccurrenceResponse(
            replacement.copyWith(
              request: replacement.request.copyWith(
                commandId: request.commandId,
              ),
            ),
          ),
          failure(CalendarFailureCode.validation),
        );
        await Future<void>.delayed(const Duration(seconds: 1));
        await service.sendRecurringOccurrenceResponse(replacement);
        final untouched = await service.recurringOccurrenceResponse(
          root.entryId,
          point(8),
        );
        expect(untouched.response.choice, request.choice);
        expect(
          untouched.response.deliveryState,
          CalendarInvitationResponseDeliveryState.withdrawn,
        );
        expect(
          (await service.sendOccurrenceSuffixResponse(request)).id,
          receipt.id,
        );
        await CalendarModule.runInvitationResponseMaintenance(session);
        expect(transport.submissions.single.isOccurrenceSuffix, isFalse);
      },
    );

    test('source change withdraws a packet and exact historical retry returns its receipt', () async {
      final root = await receive(ordinary(sequence: 1));
      final request = command(
        await service.occurrenceSuffixResponse(
          root.entryId,
          point(7),
          point(8),
        ),
      );
      final receipt = await service.sendOccurrenceSuffixResponse(request);
      await receive(ordinary(sequence: 2));
      expect(
        (await service.sendOccurrenceSuffixResponse(request)).id,
        receipt.id,
      );
      await expectLater(
        service.sendOccurrenceSuffixResponse(
          request.copyWith(
            choice: CalendarInvitationResponseChoice.declined,
          ),
        ),
        failure(CalendarFailureCode.validation),
      );
      final row = await CalendarInvitationSuffixResponseRecord.db.findById(
        session,
        receipt.id,
      );
      expect(row!.state, CalendarInvitationResponseDeliveryState.withdrawn);
      await CalendarModule.runInvitationResponseMaintenance(session);
      expect(transport.submissions, isEmpty);
      await receive(rangeInvitationBytes(sequence: 3, cancel: true));
      await expectLater(
        service.occurrenceSuffixResponse(root.entryId, point(7), point(8)),
        failure(CalendarFailureCode.validation),
      );
    });

    test(
      'terminal pruning releases retired proof and retains private choices',
      () async {
        final root = await receive(ordinary(sequence: 1));
        final request = command(
          await service.occurrenceSuffixResponse(
            root.entryId,
            point(7),
            point(8),
          ),
        );
        final receipt = await service.sendOccurrenceSuffixResponse(request);
        await CalendarModule.runInvitationResponseMaintenance(session);
        await receive(ordinary(sequence: 2));
        final retired = (await CalendarInvitationResponseSelectionEvidenceRecord
            .db
            .findById(session, request.evidenceId!))!;
        retired.retiredAt = DateTime.utc(2000);
        await CalendarInvitationResponseSelectionEvidenceRecord.db.updateRow(
          session,
          retired,
        );
        await CalendarModule.runInvitationResponseMaintenance(session);
        expect(
          await CalendarInvitationResponseSelectionEvidenceRecord.db.findById(
            session,
            retired.id!,
          ),
          isNotNull,
        );
        final row = (await CalendarInvitationSuffixResponseRecord.db.findById(
          session,
          receipt.id,
        ))!;
        row.terminalAt = DateTime.utc(2000);
        await CalendarInvitationSuffixResponseRecord.db.updateRow(session, row);
        await CalendarModule.runInvitationResponseMaintenance(session);
        expect(
          await CalendarInvitationSuffixResponseRecord.db.findById(
            session,
            receipt.id,
          ),
          isNull,
        );
        expect(
          await CalendarInvitationSuffixAttemptRecord.db.count(session),
          0,
        );
        expect(
          await CalendarInvitationResponseSelectionEvidenceRecord.db.findById(
            session,
            retired.id!,
          ),
          isNull,
        );
        final current = await service.recurringOccurrenceResponse(
          root.entryId,
          point(8),
        );
        expect(current.response.revision, 1);
        expect(current.response.choice, request.choice);
        expect(current.response.appliesToCurrentSource, isFalse);
      },
    );

    test('uncertain retry submits the identical packet using the original delivery key', () async {
      final root = await receive(ordinary(sequence: 1));
      final request = command(
        await service.occurrenceSuffixResponse(
          root.entryId,
          point(7),
          point(8),
        ),
      );
      final receipt = await service.sendOccurrenceSuffixResponse(request);
      transport.outcome = CalendarSchedulingTransportOutcome.uncertain;
      await CalendarModule.runInvitationResponseMaintenance(session);
      final row = (await CalendarInvitationSuffixResponseRecord.db.findById(
        session,
        receipt.id,
      ))!;
      expect(row.state, CalendarInvitationResponseDeliveryState.retrying);
      row.nextAttemptAt = DateTime.utc(2000);
      await CalendarInvitationSuffixResponseRecord.db.updateRow(session, row);
      transport.outcome = CalendarSchedulingTransportOutcome.accepted;
      await CalendarModule.runInvitationResponseMaintenance(session);
      expect(transport.submissions.map((s) => s.deliveryKey).toSet(), {
        receipt.id,
      });
      expect(transport.submissions.map((s) => s.payload).toSet(), {
        row.payload,
      });
      expect(transport.submissions, hasLength(2));
    });
  });
}

import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:test/test.dart';

import 'calendar_test.dart' show TestPolicy, createInput, failure;
import 'event_future_cancellation_test.dart' show daily, timing;
import 'test_tools/serverpod_test_tools.dart';

ByteData _bytes(String source) =>
    ByteData.sublistView(Uint8List.fromList(utf8.encode(source)));

String _text(ByteData bytes) => utf8.decode(
  bytes.buffer.asUint8List(
    bytes.offsetInBytes,
    bytes.lengthInBytes,
  ),
);

void main() {
  withServerpod('equivalent source adoption', (builder, _) {
    late Session session;
    late TestPolicy policy;
    late CalendarService api;
    late CalendarMutationReceipt parent;
    setUp(() async {
      session = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'alice',
              {},
            ),
          )
          .build();
      policy = TestPolicy();
      CalendarModule.install(
        session.serverpod,
        policy: policy,
        options: const CalendarModuleOptions(
          policyBatchSize: 2,
          requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
        ),
      );
      api = CalendarModule.service(session);
      parent = (await api.create(createInput()))!;
    });

    Future<CalendarTaskReceipt> task() async => (await api.createTask(
      CalendarTaskCreateRequest(
        calendarId: parent.calendarId,
        content: CalendarTaskContent(
          summary: 'Synthetic task',
          timing: CalendarTaskTiming(kind: CalendarTaskTimeKind.undated),
        ),
        assignees: [
          CalendarTaskAssignee(
            namespace: 'test',
            kind: 'person',
            externalId: 'owner',
          ),
        ],
      ),
    ))!;

    Future<CalendarAvailabilityReceipt> rule({bool organizer = false}) async =>
        (await api.createAvailability(
          CalendarAvailabilityCreateRequest(
            calendarId: parent.calendarId,
            content: CalendarAvailabilityContent(
              summary: 'Synthetic hours',
              organizer: organizer
                  ? CalendarAvailabilityOrganizer(
                      address: 'mailto:organizer@example.invalid',
                    )
                  : null,
              openings: [
                CalendarAvailabilityOpening(
                  timing: timing(1, CalendarEventTimeKind.utc, span: true),
                ),
              ],
            ),
          ),
        ))!;

    Future<CalendarTaskDataRecord> taskData(UuidValue id) async =>
        (await CalendarTaskDataRecord.db.findFirstRow(
          session,
          where: (t) => t.taskId.equals(id),
        ))!;
    Future<CalendarAvailabilityDataRecord> ruleData(UuidValue id) async =>
        (await CalendarAvailabilityDataRecord.db.findFirstRow(
          session,
          where: (t) => t.availabilityId.equals(id),
        ))!;
    Future<int> generation() async =>
        (await CalendarScopeRecord.db.findFirstRow(
          session,
          where: (t) => t.scopeKey.equals('test:alice'),
        ))!.revision;

    List<CalendarTaskExportSelection> taskSelection(
      UuidValue id,
      int revision,
    ) => [
      CalendarTaskExportSelection(taskId: id, expectedRevision: revision),
    ];
    List<CalendarAvailabilityExportSelection> ruleSelection(
      UuidValue id,
      int revision,
    ) => [
      CalendarAvailabilityExportSelection(
        availabilityId: id,
        expectedRevision: revision,
      ),
    ];
    Future<ByteData> taskBytes(UuidValue id, int revision) => api.exportTasks(
      CalendarTaskExportRequest(
        calendarId: parent.calendarId,
        expectedRevision: parent.revision,
        selection: taskSelection(id, revision),
      ),
    );
    Future<ByteData> ruleBytes(UuidValue id, int revision) =>
        api.exportAvailability(
          CalendarAvailabilityExportRequest(
            calendarId: parent.calendarId,
            expectedRevision: parent.revision,
            selection: ruleSelection(id, revision),
          ),
        );
    CalendarSourceAdoptionRequest request(
      UuidValue id,
      int revision,
      ByteData bytes,
    ) => CalendarSourceAdoptionRequest(
      calendarId: parent.calendarId,
      expectedCalendarRevision: parent.revision,
      itemId: id,
      expectedItemRevision: revision,
      bytes: bytes,
    );

    test(
      'native task adopts its exact export and ordinary replacement can follow',
      () async {
        final created = await task();
        final original = await taskData(created.taskId);
        final bytes = await taskBytes(created.taskId, created.revision);
        final gen = await generation();
        final adopted = (await api.adoptTaskSource(
          request(created.taskId, created.revision, bytes),
        ))!;
        final saved = await taskData(created.taskId);
        expect(adopted.revision, created.revision + 1);
        expect(
          saved.importBaseline!.sourceSequence,
          original.protocolVersion.sequence,
        );
        expect(saved.sourceState, original.sourceState);
        expect(saved.content, original.content);
        expect(saved.progress, original.progress);
        expect(saved.protocolVersion, original.protocolVersion);
        expect(saved.assignees, original.assignees);
        expect(saved.hasRecordedProgress, original.hasRecordedProgress);
        expect(await generation(), gen + 1);
        expect(
          _text(await taskBytes(adopted.taskId, adopted.revision)),
          _text(bytes),
        );
        await expectLater(
          api.adoptTaskSource(
            request(adopted.taskId, created.revision, bytes),
          ),
          failure(CalendarFailureCode.staleRevision),
        );
        await expectLater(
          api.adoptTaskSource(
            request(adopted.taskId, adopted.revision, bytes),
          ),
          failure(CalendarFailureCode.dependencyConflict),
        );

        final noOp = await api.replaceTasksFromImport(
          CalendarTaskReplaceRequest(
            calendarId: parent.calendarId,
            expectedRevision: parent.revision,
            selection: taskSelection(adopted.taskId, adopted.revision),
            bytes: bytes,
          ),
        );
        expect(noOp.receipts.single.changed, isFalse);
        final replaced = await api.replaceTasksFromImport(
          CalendarTaskReplaceRequest(
            calendarId: parent.calendarId,
            expectedRevision: parent.revision,
            selection: taskSelection(adopted.taskId, adopted.revision),
            bytes: _bytes(
              _text(bytes).replaceAll('Synthetic task', 'Source update'),
            ),
          ),
        );
        expect(replaced.receipts.single.changed, isTrue);
        expect((await taskData(adopted.taskId)).assignees, original.assignees);
      },
    );

    test(
      'task adoption preserves recorded progress and later native edits',
      () async {
        final created = await task();
        final progressed = (await api.changeTaskProgress(
          CalendarTaskProgressRequest(
            taskId: created.taskId,
            expectedRevision: created.revision,
            action: CalendarTaskProgressAction.setPercentage,
            percentComplete: 25,
          ),
        ))!;
        final id = progressed.taskId;
        final alarm = (await api.createPersonalAlarm(
          CalendarAlarmCreateRequest(
            parent: CalendarAlarmParent(
              kind: CalendarAlarmParentKind.task,
              id: id,
            ),
            definition: CalendarAlarmDefinition(
              absoluteUtc: DateTime.utc(2027, 1, 1),
            ),
          ),
        ))!;
        final alarmBefore = await CalendarAlarmRecord.db.findById(
          session,
          alarm.id,
        );
        final rows = await CalendarTaskHistoryRecord.db.find(
          session,
          where: (t) => t.taskId.equals(id),
        );
        expect(rows, isEmpty);
        final before = await taskData(id);
        final bytes = await taskBytes(id, progressed.revision);
        final adopted = (await api.adoptTaskSource(
          request(id, progressed.revision, bytes),
        ))!;
        final after = await taskData(id);
        expect(after.progress, before.progress);
        expect(after.hasRecordedProgress, isTrue);
        expect(
          (await CalendarAlarmRecord.db.findById(session, alarm.id))!.toJson(),
          alarmBefore!.toJson(),
        );
        expect(
          (await CalendarTaskHistoryRecord.db.find(
            session,
            where: (t) => t.taskId.equals(id),
          )).map((row) => row.toJson()),
          rows.map((row) => row.toJson()),
        );
        final updated = (await api.updateTask(
          CalendarTaskUpdateRequest(
            taskId: id,
            expectedRevision: adopted.revision,
            content: after.content.copyWith(summary: 'Local edit'),
          ),
        ))!;
        final local = await taskData(id);
        expect(local.sourceState, before.sourceState);
        expect(local.progress, before.progress);
        expect(
          local.importBaseline!.canonicalValue,
          after.importBaseline!.canonicalValue,
        );
        await expectLater(
          api.replaceTasksFromImport(
            CalendarTaskReplaceRequest(
              calendarId: parent.calendarId,
              expectedRevision: parent.revision,
              selection: taskSelection(id, updated.revision),
              bytes: bytes,
            ),
          ),
          failure(CalendarFailureCode.dependencyConflict),
        );
      },
    );

    test('a native detached occurrence blocks initial adoption', () async {
      final created = (await api.createTask(
        CalendarTaskCreateRequest(
          calendarId: parent.calendarId,
          assignees: [],
          content: CalendarTaskContent(
            summary: 'Synthetic series',
            timing: CalendarTaskTiming(
              kind: CalendarTaskTimeKind.date,
              start: CalendarEventCivil(year: 2026, month: 1, day: 1),
            ),
            recurrence: CalendarEventRecurrence(
              rule: daily(),
              inclusions: [],
              exclusions: [],
            ),
          ),
        ),
      ))!;
      final changed = (await api.changeTaskOccurrenceProgress(
        CalendarTaskOccurrenceProgressRequest(
          taskId: created.taskId,
          expectedRevision: created.revision,
          originalStart: timing(1, CalendarEventTimeKind.date),
          action: CalendarTaskProgressAction.setPercentage,
          percentComplete: 25,
        ),
      ))!;
      final id = created.taskId;
      final bytes = await taskBytes(id, changed.revision);
      final history = await CalendarTaskHistoryRecord.db.find(
        session,
        where: (t) => t.taskId.equals(id),
      );
      expect(history, hasLength(1));
      await expectLater(
        api.adoptTaskSource(request(id, changed.revision, bytes)),
        failure(CalendarFailureCode.dependencyConflict),
      );
      expect((await taskData(id)).importBaseline, isNull);
      expect(
        (await CalendarTaskHistoryRecord.db.find(
          session,
          where: (t) => t.taskId.equals(id),
        )).single.toJson(),
        history.single.toJson(),
      );
    });

    test(
      'task equivalence requires exact UID, content and source version',
      () async {
        final created = await task();
        final id = created.taskId;
        final row = await taskData(id);
        final text = _text(await taskBytes(id, created.revision));
        for (final mismatch in [
          text.replaceAll(row.protocolUid, 'foreign@example.invalid'),
          text.replaceAll('Synthetic task', 'Different task'),
          text.replaceAll('SEQUENCE:0', 'SEQUENCE:10'),
          text.replaceAll('STATUS:NEEDS-ACTION\r\n', ''),
        ]) {
          expect(mismatch, isNot(text));
          await expectLater(
            api.adoptTaskSource(
              request(id, created.revision, _bytes(mismatch)),
            ),
            failure(CalendarFailureCode.dependencyConflict),
          );
        }
        expect((await taskData(id)).toJson(), row.toJson());
      },
    );

    test('task adoption checks independent authority, complete reads and final write', () async {
      final created = await task();
      final id = created.taskId;
      final before = await taskData(id);
      final command = request(
        id,
        created.revision,
        await taskBytes(id, created.revision),
      );
      final gen = await generation();
      for (final blocked in [
        CalendarPermission.adoptTaskSource,
        CalendarPermission.importTasks,
        CalendarPermission.readTaskSource,
        CalendarPermission.readTask,
      ]) {
        policy.denied.add(blocked);
        await expectLater(
          api.adoptTaskSource(command),
          failure(CalendarFailureCode.accessDenied),
        );
        policy.denied.clear();
      }
      policy.taskGrants.remove(CalendarTaskFieldGroup.progress);
      await expectLater(
        api.adoptTaskSource(command),
        failure(CalendarFailureCode.accessDenied),
      );
      policy.taskGrants.add(CalendarTaskFieldGroup.progress);
      policy.denyFinal = true;
      await expectLater(
        api.adoptTaskSource(command),
        failure(CalendarFailureCode.accessDenied),
      );
      expect((await taskData(id)).toJson(), before.toJson());
      expect(await generation(), gen);
    });

    test(
      'a withheld receipt commits without disclosing the new revision',
      () async {
        final created = await task();
        final id = created.taskId;
        final bytes = await taskBytes(id, created.revision);
        policy.hideAlarmReceipt = true;
        expect(
          await api.adoptTaskSource(request(id, created.revision, bytes)),
          isNull,
        );
        expect((await taskData(id)).importBaseline, isNotNull);
        final view = await api.getTask(id, CalendarTaskFieldGroup.values);
        expect(view.revision, created.revision + 1);
      },
    );

    test('availability adoption preserves opening identities and enables replacement', () async {
      final created = await rule();
      final id = created.availabilityId;
      final before = await ruleData(id);
      final bytes = await ruleBytes(id, created.revision);
      final gen = await generation();
      final adopted = (await api.adoptAvailabilitySource(
        request(id, created.revision, bytes),
      ))!;
      final saved = await ruleData(id);
      expect(adopted.revision, created.revision + 1);
      expect(saved.content, before.content);
      expect(saved.protocolState, before.protocolState);
      expect(
        saved.importBaseline!.sourceSequence,
        before.protocolState!.sequence,
      );
      expect(await generation(), gen + 1);
      expect(_text(await ruleBytes(id, adopted.revision)), _text(bytes));
      final result = await api.replaceAvailabilityFromImport(
        CalendarAvailabilityReplaceRequest(
          calendarId: parent.calendarId,
          expectedRevision: parent.revision,
          selection: ruleSelection(id, adopted.revision),
          bytes: _bytes(
            _text(bytes).replaceAll('Synthetic hours', 'Source hours'),
          ),
        ),
      );
      expect(result.receipts.single.changed, isTrue);
      expect(
        (await ruleData(id)).content.openings.single.uid,
        before.content.openings.single.uid,
      );
    });

    test('availability adoption repeats final organizer approval and rejects mismatched openings', () async {
      final created = await rule(organizer: true);
      final id = created.availabilityId;
      final before = await ruleData(id);
      final bytes = await ruleBytes(id, created.revision);
      final command = request(id, created.revision, bytes);
      for (final blocked in [
        CalendarPermission.adoptAvailabilitySource,
        CalendarPermission.importAvailability,
        CalendarPermission.readAvailability,
      ]) {
        policy.denied.add(blocked);
        await expectLater(
          api.adoptAvailabilitySource(command),
          failure(CalendarFailureCode.accessDenied),
        );
        policy.denied.clear();
      }
      final openingUid = before.content.openings.single.protocolUid!;
      final wrongOpening = _bytes(
        _text(bytes).replaceAll(openingUid, 'foreign-opening'),
      );
      await expectLater(
        api.adoptAvailabilitySource(
          request(id, created.revision, wrongOpening),
        ),
        failure(CalendarFailureCode.dependencyConflict),
      );
      policy.organizerPhases.clear();
      policy.denyFinalOrganizer = true;
      await expectLater(
        api.adoptAvailabilitySource(command),
        failure(CalendarFailureCode.accessDenied),
      );
      expect(policy.organizerPhases, [
        CalendarAuthorizationPhase.preliminaryWrite,
        CalendarAuthorizationPhase.finalWrite,
      ]);
      expect((await ruleData(id)).toJson(), before.toJson());
    });
  });
}

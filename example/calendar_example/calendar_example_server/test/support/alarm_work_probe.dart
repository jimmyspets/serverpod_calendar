import 'dart:convert';
import 'dart:io';

import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_server/src/alarm_work_store.dart';
import 'package:serverpod_calendar_server/src/task_recurrence_values.dart'
    show taskOriginalKey;

import 'package:calendar_example_server/src/generated/serverpod.dart';

final class _TaskProbePolicy implements CalendarHostPolicy {
  String scope = '';
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw StateError('Unexpected synthetic task alarm permission');
  @override
  Future<CalendarHostContext> resolveContext(Session session) async =>
      CalendarHostContext(
        principalId: 'synthetic',
        scopeKey: scope,
        policyRevision: 'task-cutoff-probe-v1',
      );
  @override
  Future<List<CalendarAuthorizationDecision>> authorizeBatch(
    Session session,
    CalendarHostContext context,
    List<CalendarAuthorizationRequest> requests,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async => [
    for (final request in requests)
      CalendarAuthorizationDecision(
        key: request.key,
        verdict:
            context.scopeKey == scope && scope.startsWith('alarm-work-probe:')
            ? CalendarAuthorizationVerdict.allow
            : CalendarAuthorizationVerdict.deny,
        discloseMutationReceipt: true,
        disclosedGroups: CalendarFieldGroup.values,
        taskDisclosedGroups: CalendarTaskFieldGroup.values,
        eventDisclosedGroups: CalendarEventFieldGroup.values,
      ),
  ];
}

CalendarEventTiming _cutoffOriginal(int day) => CalendarEventTiming(
  kind: CalendarEventTimeKind.utc,
  start: CalendarEventCivil(year: 2026, month: 11, day: day, hour: 9),
);

/// Internal synthetic process harness only; never installed as an endpoint.
Future<void> main(List<String> args) async {
  final pod = Serverpod([
    '--mode=test',
    '--server-id=alarm-work-probe-${args[1]}',
    '--apply-migrations',
  ]);
  final session = await pod.createSession(enableLogging: false);
  try {
    final database = (await session.db.unsafeQuery('SELECT current_database()'))
        .single
        .single;
    final taskProbe = args.contains('--task-cutoff');
    final eventProbe = args.contains('--event-future-content');
    final managedProbe = taskProbe || eventProbe;
    if (database != 'calendar_example_test' &&
        !(eventProbe &&
            database == 'calendar_example_test_event_alarm_206' &&
            database == Platform.environment['SERVERPOD_DATABASE_NAME']) &&
        !(taskProbe &&
            (database == 'calendar_example_test_task_cutoff' ||
                database == 'calendar_example_test_task_content_probe_205') &&
            database == Platform.environment['SERVERPOD_DATABASE_NAME'])) {
      throw StateError('Synthetic test storage required');
    }
    // Start the real independent host only after checking the database name.
    // This applies the pinned generated migrations outside rollback fixtures.
    await pod.start();
    final taskPolicy = _TaskProbePolicy();
    if (managedProbe) {
      CalendarModule.install(
        pod,
        policy: taskPolicy,
        options: const CalendarModuleOptions(
          requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
        ),
      );
      session.updateAuthenticated(
        AuthenticationInfo('synthetic', {}, authId: 'task-cutoff-probe'),
      );
    }
    final store = AlarmWorkStore(
      session,
      CalendarAlarmWorkOptions(
        leaseDuration: const Duration(seconds: 5),
        maxClaims: 1,
      ),
    );
    stdout.writeln('ALARM_WORK_READY');
    final channel = File(args.first);
    var nonce = 0;
    while (true) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
      Map<String, dynamic> input;
      try {
        if (!await channel.exists()) continue;
        input =
            jsonDecode(await channel.readAsString()) as Map<String, dynamic>;
      } on FormatException {
        continue;
      }
      if (input['nonce'] == nonce) continue;
      nonce = input['nonce'] as int;
      Object result;
      switch (input['command']) {
        case 'seed':
          final id = const Uuid().v4obj();
          final scope = 'alarm-work-probe:$id';
          final now = DateTime.utc(2026);
          final UuidValue calendarId;
          UuidValue? taskId, eventId;
          if (managedProbe) {
            taskPolicy.scope = scope;
            final service = CalendarModule.service(session);
            calendarId = (await service.create(
              CalendarCreateRequest(
                displayName: 'Synthetic calendar alarm recovery',
                availabilityZoneId: 'UTC',
                noRuleFallback: CalendarNoRuleFallback.free,
              ),
            ))!.calendarId;
            if (taskProbe) {
              taskId = (await service.createTask(
                CalendarTaskCreateRequest(
                  calendarId: calendarId,
                  assignees: [],
                  content: CalendarTaskContent(
                    timing: CalendarTaskTiming(
                      kind: CalendarTaskTimeKind.utc,
                      start: _cutoffOriginal(1).start,
                    ),
                    recurrence: CalendarEventRecurrence(
                      rule: CalendarEventRule(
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
                      inclusions: [],
                      exclusions: [],
                    ),
                  ),
                ),
              ))!.taskId;
            } else {
              eventId = (await service.createEvent(
                CalendarEventCreateRequest(
                  calendarId: calendarId,
                  content: CalendarEventContent(
                    summary: 'Initial event title',
                    timing: _cutoffOriginal(1)
                        .copyWith(duration: CalendarEventDuration(hours: 1)),
                    recurrence: CalendarEventRecurrence(
                      rule: CalendarEventRule(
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
                      inclusions: [],
                      exclusions: [],
                    ),
                  ),
                ),
              ))!.eventId;
            }
          } else {
            calendarId = (await CalendarIdentityRecord.db.insertRow(
              session,
              CalendarIdentityRecord(scopeKey: scope, revision: 1),
            )).id!;
          }
          final alarm = await CalendarAlarmRecord.db.insertRow(
            session,
            CalendarAlarmRecord(
              scopeKey: scope,
              calendarId: calendarId,
              parentKind: taskProbe
                  ? CalendarAlarmParentKind.task
                  : CalendarAlarmParentKind.event,
              parentId: taskId ?? eventId ?? id,
              recipientNamespace: 'synthetic',
              recipientKey: 'probe',
              revision: 1,
              definition: managedProbe
                  ? CalendarAlarmDefinition(
                      anchor: CalendarAlarmAnchor.start,
                      relativeDuration: CalendarAlarmDuration(
                        sign: -1,
                        minutes: 5,
                      ),
                    )
                  : CalendarAlarmDefinition(absoluteUtc: now),
              createdAt: now,
              updatedAt: now,
            ),
          );
          await CalendarAlarmPlanRecord.db.insertRow(
            session,
            CalendarAlarmPlanRecord(
              alarmId: alarm.id!,
              scopeKey: scope,
              generation: 1,
              nextScanAt: DateTime.utc(2020),
            ),
          );
          if (managedProbe) {
            await CalendarAlarmFiringRecord.db.insertRow(
              session,
              CalendarAlarmFiringRecord(
                alarmId: alarm.id!,
                generation: 1,
                originalKey: taskOriginalKey(_cutoffOriginal(2)),
                kind: CalendarAlarmFiringKind.automatic,
                repeatOrdinal: 0,
                dueAt: now,
                expiresAt: now.add(const Duration(days: 1)),
                nextAttemptAt: now,
                createdAt: now,
                updatedAt: now,
              ),
            );
          }
          result = {
            'alarmId': alarm.id.toString(),
            'calendarId': calendarId.toString(),
            if (taskId != null) 'taskId': taskId.toString(),
            if (eventId != null) 'eventId': eventId.toString(),
            'scopeKey': scope,
          };
        case 'claim':
          result = [
            for (final lease in await store.claimPlans())
              {
                'planId': lease.planId.toString(),
                'alarmId': lease.alarmId.toString(),
                'scopeKey': lease.scopeKey,
                'generation': lease.generation,
                'owner': lease.owner.toString(),
                'fence': lease.fence,
              },
          ];
        case 'validate':
          final value = input['lease'] as Map<String, dynamic>;
          final lease = AlarmPlanLease(
            planId: UuidValue.fromString(value['planId']),
            alarmId: UuidValue.fromString(value['alarmId']),
            scopeKey: value['scopeKey'],
            generation: value['generation'],
            owner: UuidValue.fromString(value['owner']),
            fence: value['fence'],
          );
          result = await session.db.transaction(
            (tx) async => await store.ownedPlan(lease, tx) != null,
          );
        case 'event-future-content':
        case 'task-future-content':
        case 'task-cutoff':
          final fixture = input['fixture'] as Map<String, dynamic>;
          taskPolicy.scope = fixture['scopeKey'] as String;
          if (!managedProbe ||
              !taskPolicy.scope.startsWith('alarm-work-probe:')) {
            throw StateError('Foreign task cutoff fixture');
          }
          final service = CalendarModule.service(session);
          final restore = input['restore'] == true;
          final isEvent = input['command'] == 'event-future-content';
          if (isEvent != eventProbe) throw StateError('Wrong fixture type');
          final Object? saved;
          if (isEvent) {
            saved = await service.changeEventFutureContent(
              CalendarEventFutureContentRequest(
                eventId: UuidValue.fromString(fixture['eventId']),
                expectedRevision: 1,
                originalStart: _cutoffOriginal(2),
                changes: [
                  CalendarEventFutureContentChange(
                    field: CalendarEventContentField.summary,
                    action: CalendarEventFutureContentAction.setValue,
                    text: 'Recovered event title',
                  ),
                ],
              ),
            );
          } else {
            final taskId = UuidValue.fromString(fixture['taskId']);
            final request = CalendarTaskOccurrenceCutoffRequest(
              taskId: taskId,
              expectedRevision: input['revision'] as int? ?? (restore ? 2 : 1),
              originalStart: _cutoffOriginal(2),
            );
            saved = input['command'] == 'task-future-content'
                ? await service.changeTaskFutureContent(
                    CalendarTaskFutureContentRequest(
                      taskId: taskId,
                      expectedRevision: 1,
                      originalStart: _cutoffOriginal(2),
                      changes: [
                        CalendarTaskFutureContentChange(
                          field: CalendarTaskContentField.summary,
                          action: CalendarTaskFutureContentAction.setValue,
                          text: 'Recovered task title',
                        ),
                      ],
                    ),
                  )
                : restore
                ? await service.restoreTaskFuture(request)
                : await service.cancelTaskFuture(request);
          }
          final alarmId = UuidValue.fromString(fixture['alarmId']);
          final firing = (await CalendarAlarmFiringRecord.db.find(
            session,
            where: (r) => r.alarmId.equals(alarmId),
          )).single;
          final plan = (await CalendarAlarmPlanRecord.db.find(
            session,
            where: (r) => r.alarmId.equals(alarmId),
          )).single;
          result = {
            'saved': saved != null,
            'generation': plan.generation,
            'dirty': plan.dirty,
            'state': firing.state.name,
          };
        case 'cleanup':
          final fixture = input['fixture'] as Map<String, dynamic>;
          if (!(fixture['scopeKey'] as String).startsWith(
            'alarm-work-probe:',
          )) {
            throw StateError('Foreign fixture');
          }
          final alarmId = UuidValue.fromString(fixture['alarmId']);
          final alarm = await CalendarAlarmRecord.db.findById(session, alarmId);
          if (alarm == null || alarm.scopeKey != fixture['scopeKey']) {
            throw StateError('Fixture mismatch');
          }
          if (managedProbe) {
            taskPolicy.scope = alarm.scopeKey;
            final service = CalendarModule.service(session);
            if (taskProbe) {
              final task = await service.getTask(alarm.parentId, []);
              await service.deleteTask(task.id, task.revision);
            } else {
              final event = await service.getEvent(alarm.parentId, []);
              await service.deleteEvent(event.id, event.revision);
            }
            final calendar = await service.get(alarm.calendarId, []);
            await service.delete(alarm.calendarId, calendar.revision);
            result = true;
            break;
          }
          await CalendarAlarmPlanRecord.db.deleteWhere(
            session,
            where: (t) => t.alarmId.equals(alarmId),
          );
          await CalendarAlarmRecord.db.deleteRow(session, alarm);
          await CalendarIdentityRecord.db.deleteWhere(
            session,
            where: (t) =>
                t.id.equals(alarm.calendarId) &
                t.scopeKey.equals(alarm.scopeKey),
          );
          result = true;
        default:
          throw ArgumentError('Unknown probe command');
      }
      stdout.writeln('ALARM_WORK_RESULT ${jsonEncode(result)}');
    }
  } catch (error, stack) {
    stderr.writeln('Synthetic worker probe failed: $error\n$stack');
    rethrow;
  } finally {
    await session.close();
    await pod.shutdown();
  }
}

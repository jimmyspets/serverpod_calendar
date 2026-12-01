@TestOn('vm')
library;

import 'package:test/test.dart';
import 'package:serverpod/serverpod.dart' show UuidValue;
import 'package:serverpod_calendar_core/serverpod_calendar_core.dart'
    show
        AlarmAnchor,
        AlarmTiming,
        CalendarDuration,
        RecurrenceLimitException,
        UtcWindow;
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_server/src/task_recurrence_values.dart'
    show taskAlarmCandidates, taskAnchor, taskOriginalKey;
import 'package:serverpod_calendar_server/src/task_values.dart';

CalendarEventCivil civil(int day, {int hour = 0, int microsecond = 0}) =>
    CalendarEventCivil(
      year: 2026,
      month: 3,
      day: day,
      hour: hour,
      microsecond: microsecond,
    );
CalendarTaskContent content(CalendarTaskTiming timing) =>
    CalendarTaskContent(timing: timing);
void main() {
  for (final kind in [
    CalendarTaskTimeKind.date,
    CalendarTaskTimeKind.utc,
    CalendarTaskTimeKind.zoned,
  ]) {
    test(
      'task $kind relative reminders use the cutoff original and preserve absolute intent',
      () {
        final timing = CalendarTaskTiming(
          kind: kind,
          start: civil(28, hour: kind == CalendarTaskTimeKind.date ? 0 : 9),
          zoneId: kind == CalendarTaskTimeKind.zoned
              ? 'Europe/Stockholm'
              : null,
        );
        final task = CalendarTaskContent(
          timing: timing,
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
        );
        final first = taskAnchor(timing);
        final cutoff = first.copyWith(start: first.start.copyWith(day: 29));
        final moved = CalendarTaskOccurrence(
          originalStart: cutoff,
          replacementTiming: timing.copyWith(
            start: timing.start!.copyWith(day: 27),
          ),
          progress: CalendarTaskProgress(
            status: CalendarTaskStatus.needsAction,
            percentComplete: 0,
          ),
        );
        final range = UtcWindow(
          start: DateTime.utc(2026, 3, 26),
          end: DateTime.utc(2026, 4),
        );
        final relative = AlarmTiming.relative(
          offset: CalendarDuration(sign: -1, minutes: 5),
          anchor: AlarmAnchor.start,
          dateZoneId: kind == CalendarTaskTimeKind.date
              ? 'Europe/Stockholm'
              : null,
        );
        final baseline = taskAlarmCandidates(
          task,
          [moved],
          relative,
          range,
        ).toList();
        expect(baseline, hasLength(3));
        final masked = taskAlarmCandidates(
          task,
          [moved],
          relative,
          range,
          cancelledFrom: cutoff,
        );
        expect(masked.map((r) => r.originalKey), [taskOriginalKey(first)]);
        final absolute = taskAlarmCandidates(
          task,
          [moved],
          AlarmTiming.absolute(utc: DateTime.utc(2026, 3, 29)),
          range,
          cancelledFrom: cutoff,
        );
        expect(absolute.single.originalKey, 'item');
      },
    );
  }
  test(
    'undated and independent start-only due-only task values remain milestones',
    () {
      final undated = CalendarTaskTiming(kind: CalendarTaskTimeKind.undated);
      expect(validateTaskContent(content(undated)).timing.start, isNull);
      expect(
        () => validateTaskContent(content(undated.copyWith(zoneId: 'UTC'))),
        throwsArgumentError,
      );
      final due = CalendarTaskTiming(
        kind: CalendarTaskTimeKind.date,
        due: civil(29),
      );
      expect(validateTaskContent(content(due)).timing.start, isNull);
      expect(
        validateTaskContent(
          content(
            CalendarTaskTiming(
              kind: CalendarTaskTimeKind.utc,
              start: civil(29, hour: 9),
            ),
          ),
        ).timing.due,
        isNull,
      );
    },
  );
  test('DATE due constraints and ordinary year boundary reject invalid native values', () {
    for (final value in [
      CalendarTaskTiming(kind: CalendarTaskTimeKind.date),
      CalendarTaskTiming(
        kind: CalendarTaskTimeKind.date,
        due: civil(29, hour: 1),
      ),
      CalendarTaskTiming(
        kind: CalendarTaskTimeKind.date,
        start: civil(29),
        due: civil(29),
      ),
      CalendarTaskTiming(
        kind: CalendarTaskTimeKind.date,
        due: CalendarEventCivil(year: 2100, month: 1, day: 1),
      ),
      CalendarTaskTiming(
        kind: CalendarTaskTimeKind.date,
        start: CalendarEventCivil(year: 2099, month: 12, day: 31),
        duration: CalendarEventDuration(days: 1),
      ),
    ]) {
      expect(() => validateTaskContent(content(value)), throwsArgumentError);
    }
  });
  test(
    'positive nominal units and explicit due preserve native source forms',
    () {
      final nominal = CalendarTaskTiming(
        kind: CalendarTaskTimeKind.zoned,
        start: civil(28, hour: 12),
        zoneId: 'Europe/Stockholm',
        duration: CalendarEventDuration(days: 1),
      );
      expect(validateTaskContent(content(nominal)).timing.duration!.days, 1);
      expect(
        validateTaskContent(
          content(nominal.copyWith(duration: CalendarEventDuration(hours: 24))),
        ).timing.duration!.hours,
        24,
      );
      expect(
        () => validateTaskContent(
          content(nominal.copyWith(due: civil(30, hour: 12))),
        ),
        throwsArgumentError,
      );
      expect(
        () => validateTaskContent(
          content(
            CalendarTaskTiming(
              kind: CalendarTaskTimeKind.utc,
              due: civil(29),
              duration: CalendarEventDuration(hours: 1),
            ),
          ),
        ),
        throwsArgumentError,
      );
      expect(
        () => validateTaskContent(
          content(nominal.copyWith(duration: CalendarEventDuration())),
        ),
        throwsArgumentError,
      );
    },
  );
  test(
    'UTC named profiles and whole-second precision reject malformed input',
    () {
      for (final t in [
        CalendarTaskTiming(
          kind: CalendarTaskTimeKind.utc,
          start: civil(29, microsecond: 1),
        ),
        CalendarTaskTiming(
          kind: CalendarTaskTimeKind.utc,
          start: civil(29),
          zoneId: 'UTC',
        ),
        CalendarTaskTiming(kind: CalendarTaskTimeKind.zoned, due: civil(29)),
        CalendarTaskTiming(
          kind: CalendarTaskTimeKind.zoned,
          due: civil(29),
          zoneId: 'europe/stockholm',
        ),
        CalendarTaskTiming(
          kind: CalendarTaskTimeKind.date,
          start: civil(29),
          duration: CalendarEventDuration(hours: 1),
        ),
      ]) {
        expect(() => validateTaskContent(content(t)), throwsArgumentError);
      }
    },
  );
  test(
    'priority text and unsupported recurrence are validated without trimming',
    () {
      final c = content(CalendarTaskTiming(kind: CalendarTaskTimeKind.undated))
          .copyWith(summary: '', description: '  Notes\n', priority: 0);
      expect(validateTaskContent(c).description, '  Notes\n');
      expect(
        () => validateTaskContent(c.copyWith(priority: 10)),
        throwsArgumentError,
      );
      expect(
        () => validateTaskContent(
          c.copyWith(
            recurrence: CalendarEventRecurrence(inclusions: [], exclusions: []),
          ),
        ),
        throwsArgumentError,
      );
    },
  );
  test(
    'completion reopen and cancellation use selected native transitions',
    () {
      final id = UuidValue.fromString('11111111-1111-4111-8111-111111111111');
      CalendarTaskProgressRequest request(
        CalendarTaskProgressAction action, {
        int? percent,
      }) => CalendarTaskProgressRequest(
        taskId: id,
        expectedRevision: 1,
        action: action,
        percentComplete: percent,
      );
      final initial = CalendarTaskProgress(
        status: CalendarTaskStatus.needsAction,
        percentComplete: 0,
      );
      final progress = changeTaskProgressValue(
        initial,
        request(CalendarTaskProgressAction.setPercentage, percent: 63),
        DateTime.utc(2026),
      );
      expect(progress.status, CalendarTaskStatus.inProcess);
      final complete = changeTaskProgressValue(
        progress,
        request(CalendarTaskProgressAction.complete),
        DateTime.utc(2026, 3, 29, 12, 0, 0, 999),
      );
      expect(complete.percentComplete, 100);
      expect(complete.completedAt, DateTime.utc(2026, 3, 29, 12));
      expect(
        changeTaskProgressValue(
          complete,
          request(CalendarTaskProgressAction.complete),
          DateTime.utc(2026, 4),
        ).completedAt,
        complete.completedAt,
      );
      final cancelled = changeTaskProgressValue(
        complete,
        request(CalendarTaskProgressAction.cancel),
        DateTime.utc(2026),
      );
      expect(cancelled.percentComplete, 100);
      expect(cancelled.completedAt, isNull);
      final reopened = changeTaskProgressValue(
        cancelled,
        request(CalendarTaskProgressAction.reopen),
        DateTime.utc(2026),
      );
      expect(reopened.status, CalendarTaskStatus.needsAction);
      expect(reopened.percentComplete, 0);
      expect(reopened.completedAt, isNull);
      expect(
        () => changeTaskProgressValue(
          cancelled,
          request(CalendarTaskProgressAction.complete),
          DateTime.utc(2026),
        ),
        throwsArgumentError,
      );
      expect(
        () => changeTaskProgressValue(
          complete,
          request(CalendarTaskProgressAction.setPercentage, percent: 20),
          DateTime.utc(2026),
        ),
        throwsArgumentError,
      );
      expect(
        () => changeTaskProgressValue(
          initial,
          request(CalendarTaskProgressAction.setPercentage, percent: 100),
          DateTime.utc(2026),
        ),
        throwsArgumentError,
      );
      expect(
        () => changeTaskProgressValue(
          initial,
          request(CalendarTaskProgressAction.complete, percent: 10),
          DateTime.utc(2026),
        ),
        throwsArgumentError,
      );
    },
  );
  test('source progress retains independently optional fields and unusual combinations', () {
    for (final status in <CalendarTaskStatus?>[
      null,
      ...CalendarTaskStatus.values,
    ]) {
      for (final percent in <int?>[null, 0, 37, 100]) {
        for (final completion in <DateTime?>[null, DateTime.utc(2026)]) {
          final source = CalendarTaskProgress(
            status: status,
            percentComplete: percent,
            completedAt: completion,
          );
          final value = validateTaskProgress(
            CalendarTaskProgress.fromJson(source.toJson()),
          );
          expect(value.status, status);
          expect(value.percentComplete, percent);
          expect(value.completedAt, completion);
        }
      }
    }
    final absent = CalendarTaskProgress.fromJson({});
    expect(absent.status, isNull);
    expect(absent.percentComplete, isNull);
    expect(absent.completedAt, isNull);
    for (final p in [
      CalendarTaskProgress(percentComplete: -1),
      CalendarTaskProgress(percentComplete: 101),
      CalendarTaskProgress(completedAt: DateTime(2026)),
      CalendarTaskProgress(completedAt: DateTime.utc(2100)),
      CalendarTaskProgress(
        completedAt: DateTime.utc(2026).add(const Duration(microseconds: 1)),
      ),
    ]) {
      expect(() => validateTaskProgress(p), throwsArgumentError);
    }
  });
  test('native commands explicitly replace unusual source progress without fabricated past history', () {
    final now = DateTime.utc(2026, 10, 23, 12),
        id = UuidValue.fromString('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa');
    CalendarTaskProgress change(
      CalendarTaskProgress before,
      CalendarTaskProgressAction action, {
      int? percent,
    }) => changeTaskProgressValue(
      before,
      CalendarTaskProgressRequest(
        taskId: id,
        expectedRevision: 1,
        action: action,
        percentComplete: percent,
      ),
      now,
    );
    final sparse = CalendarTaskProgress(
      status: CalendarTaskStatus.completed,
      percentComplete: 37,
    );
    final completed = change(sparse, CalendarTaskProgressAction.complete);
    expect(completed.status, CalendarTaskStatus.completed);
    expect(completed.percentComplete, 100);
    expect(completed.completedAt, now);
    expect(
      identical(
        change(completed, CalendarTaskProgressAction.complete),
        completed,
      ),
      isTrue,
    );
    final cancelled = change(
      CalendarTaskProgress(completedAt: DateTime.utc(2020)),
      CalendarTaskProgressAction.cancel,
    );
    expect(cancelled.status, CalendarTaskStatus.cancelled);
    expect(cancelled.percentComplete, isNull);
    expect(cancelled.completedAt, isNull);
    final reopened = change(sparse, CalendarTaskProgressAction.reopen);
    expect(reopened.status, CalendarTaskStatus.needsAction);
    expect(reopened.percentComplete, 0);
    expect(reopened.completedAt, isNull);
    final percentage = change(
      CalendarTaskProgress(completedAt: DateTime.utc(2020)),
      CalendarTaskProgressAction.setPercentage,
      percent: 25,
    );
    expect(percentage.status, CalendarTaskStatus.inProcess);
    expect(percentage.percentComplete, 25);
    expect(percentage.completedAt, isNull);
  });
  test('opaque assignments canonicalize exactly after charging raw limits', () {
    final a = CalendarTaskAssignee(
          namespace: 'host',
          kind: 'user',
          externalId: 'A',
        ),
        b = CalendarTaskAssignee(
          namespace: 'host',
          kind: 'user',
          externalId: 'a',
        );
    final values = validateTaskAssignees([b, a, a]);
    expect(values.map((v) => v.externalId), ['A', 'a']);
    expect(() => values.clear(), throwsUnsupportedError);
    expect(
      () => validateTaskAssignees(List.filled(129, a)),
      throwsA(isA<RecurrenceLimitException>()),
    );
    expect(
      () => validateTaskAssignees([a.copyWith(namespace: 'invalid space')]),
      throwsArgumentError,
    );
    expect(
      () => validateTaskAssignees([a.copyWith(externalId: '')]),
      throwsArgumentError,
    );
  });
  test(
    'native protocol version times never regress and sequence cannot overflow',
    () {
      final v = CalendarTaskProtocolVersion(
        sequence: 8,
        stamp: DateTime.utc(2040),
        created: DateTime.utc(2026),
        lastModified: DateTime.utc(2041),
      );
      final next = advanceTaskVersion(v, DateTime.utc(2026));
      expect(next.sequence, 9);
      expect(next.stamp, DateTime.utc(2041));
      expect(next.created, v.created);
      expect(
        () => advanceTaskVersion(
          v.copyWith(sequence: 2147483647),
          DateTime.utc(2026),
        ),
        throwsA(isA<RecurrenceLimitException>()),
      );
    },
  );
}

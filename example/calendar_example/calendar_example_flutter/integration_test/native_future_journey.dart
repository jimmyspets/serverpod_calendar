import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/event_occurrence_screen.dart';
import 'package:calendar_example_flutter/task_occurrence_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

Future<void> runNativeFutureJourney(WidgetTester tester, Client client) async {
  final api = client.modules.serverpod_calendar;
  final calendar = (await api.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Native cutoff journey',
      availabilityZoneId: 'UTC',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!.calendarId;
  cal.CalendarEventTiming anchor(int day) => cal.CalendarEventTiming(
    kind: cal.CalendarEventTimeKind.utc,
    start: cal.CalendarEventCivil(year: 2026, month: 1, day: day, hour: 9),
  );
  final event = (await api.calendarEvent.create(
    cal.CalendarEventCreateRequest(
      calendarId: calendar,
      content: cal.CalendarEventContent(
        summary: 'Native cutoff journey',
        timing: anchor(1)
            .copyWith(duration: cal.CalendarEventDuration(hours: 1)),
        recurrence: cal.CalendarEventRecurrence(
          rule: cal.CalendarEventRule(
            frequency: cal.CalendarEventFrequency.daily,
            count: 5,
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
  ))!;
  await api.calendarEvent.changeOccurrence(
    cal.CalendarEventOccurrenceChange(
      eventId: event.eventId,
      expectedRevision: 1,
      originalStart: anchor(4),
      action: cal.CalendarEventOccurrenceAction.cancelSingle,
    ),
  );
  final view = await api.calendarEvent.getEvent(
    event.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
  Future<void> loaded() async {
    for (var i = 0; i < 150; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byType(LinearProgressIndicator).evaluate().isEmpty) break;
    }
    expect(find.byType(LinearProgressIndicator), findsNothing);
  }

  Future<void> tap(String key) async {
    final target = find.byKey(Key(key));
    if (target.evaluate().isEmpty) {
      await tester.scrollUntilVisible(
        target,
        300,
        scrollable: find.byType(Scrollable).first,
        maxScrolls: 30,
      );
    } else {
      await tester.ensureVisible(target);
    }
    await tester.tap(target);
    await tester.pump();
    await loaded();
  }

  try {
    navigator.push(
      MaterialPageRoute<void>(
        builder: (_) => EventOccurrenceScreen(client: client, event: view),
      ),
    );
    await tester.pumpAndSettle();
    await tap('preview-load');
    await tap('occurrence-cancel-future-2026-01-02T09:00:00');
    expect(find.byKey(const Key('occurrence-restore-future')), findsOneWidget);
    var current = await api.calendarEvent.getEvent(event.eventId, [
      cal.CalendarEventFieldGroup.timing,
    ]);
    expect(current.timingOverrides!.cancelledFrom!.start.day, 2);
    expect(current.timingOverrides!.singles.single.cancelled, isTrue);
    await tap('occurrence-restore-future');
    expect(find.byKey(const Key('occurrence-restore-future')), findsNothing);
    current = await api.calendarEvent.getEvent(event.eventId, [
      cal.CalendarEventFieldGroup.timing,
    ]);
    expect(current.timingOverrides!.cancelledFrom, isNull);
    expect(current.timingOverrides!.singles.single.cancelled, isTrue);
    expect(current.revision, 4);
    await tap('event-future-content-2026-01-02T09:00:00');
    expect(find.textContaining('From original 2026-01-02'), findsOneWidget);
    await tester.tap(find.byKey(const Key('event-content-action-summary')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Set own value').last);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('event-content-value-summary')),
      'Future event title',
    );
    await tap('event-content-save');
    final preview = await api.calendarEvent.preview(
      cal.CalendarEventOccurrenceQuery(
        eventId: event.eventId,
        expectedRevision: 5,
        fromUtc: DateTime.utc(2026),
        untilUtc: DateTime.utc(2026, 1, 7),
        fieldGroups: [cal.CalendarEventFieldGroup.summary],
      ),
    );
    expect(preview.occurrences.first.content?.summary, 'Native cutoff journey');
    expect(preview.occurrences.last.content?.summary, 'Future event title');
    expect(
      preview.occurrences.last.futureContentAnchors?.single.originalStart,
      anchor(2),
    );
    navigator.pop();
    await tester.pumpAndSettle();
  } finally {
    final saved = await api.calendarEvent.getEvent(event.eventId, []);
    await api.calendarEvent.deleteEvent(event.eventId, saved.revision);
    await api.calendar.delete(calendar, 1);
  }
  await _runTaskFutureJourney(tester, client, navigator, tap);
}

Future<void> _runTaskFutureJourney(
  WidgetTester tester,
  Client client,
  NavigatorState navigator,
  Future<void> Function(String) tap,
) async {
  final api = client.modules.serverpod_calendar;
  final calendar = (await api.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Native task cutoff journey',
      availabilityZoneId: 'UTC',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!.calendarId;
  final task = (await api.calendarTask.create(
    cal.CalendarTaskCreateRequest(
      calendarId: calendar,
      assignees: [],
      content: cal.CalendarTaskContent(
        summary: 'Native task cutoff',
        timing: cal.CalendarTaskTiming(
          kind: cal.CalendarTaskTimeKind.date,
          start: cal.CalendarEventCivil(year: 2026, month: 2, day: 1),
          duration: cal.CalendarEventDuration(days: 1),
        ),
        recurrence: cal.CalendarEventRecurrence(
          rule: cal.CalendarEventRule(
            frequency: cal.CalendarEventFrequency.daily,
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
          inclusions: [],
          exclusions: [],
        ),
      ),
    ),
  ))!;
  final view = await api.calendarTask.getTask(
    task.taskId,
    cal.CalendarTaskFieldGroup.values,
  );
  try {
    navigator.push(
      MaterialPageRoute<void>(
        builder: (_) => TaskOccurrenceScreen(client: client, task: view),
      ),
    );
    await tester.pumpAndSettle();
    await tap('task-preview-load');
    await tap('task-occurrence-1-complete');
    await tap('task-occurrence-1-cancel-future');
    expect(find.byKey(const Key('task-restore-future')), findsOneWidget);
    await tap('task-preview-include-cancelled');
    expect(find.byKey(const Key('task-occurrence-cutoff-1')), findsOneWidget);
    await tap('task-restore-future');
    expect(find.byKey(const Key('task-restore-future')), findsNothing);
    await tap('task-occurrence-1-future-content');
    expect(find.textContaining('From original 2026-02-02'), findsOneWidget);
    await tester.tap(find.byKey(const Key('task-content-action-summary')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Set own value').last);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('task-content-value-summary')),
      'Reviewed future tasks',
    );
    await tap('task-content-save');
    expect(find.byKey(const Key('task-occurrence-error')), findsNothing);
    final preview = await api.calendarTask.previewOccurrences(
      cal.CalendarTaskOccurrenceQuery(
        taskId: task.taskId,
        expectedRevision: 5,
        fromDate: cal.CalendarEventCivil(year: 2026, month: 2, day: 1),
        untilDate: cal.CalendarEventCivil(year: 2026, month: 2, day: 5),
        fieldGroups: [cal.CalendarTaskFieldGroup.summary],
      ),
    );
    expect(preview.cancelledFrom, isNull);
    expect(preview.occurrences, hasLength(4));
    expect(preview.occurrences.map((o) => o.content?.summary), [
      'Native task cutoff',
      'Reviewed future tasks',
      'Reviewed future tasks',
      'Reviewed future tasks',
    ]);
    expect(
      preview.occurrences[3].futureContentAnchors!.single.originalStart,
      preview.occurrences[1].originalStart,
    );
    expect(
      preview.occurrences[1].progress.status,
      cal.CalendarTaskStatus.completed,
    );
    navigator.pop();
    await tester.pumpAndSettle();
  } finally {
    final saved = await api.calendarTask.getTask(task.taskId, []);
    await api.calendarTask.deleteTask(task.taskId, saved.revision);
    await api.calendar.delete(calendar, 1);
  }
}

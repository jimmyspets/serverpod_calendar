import 'dart:typed_data';

import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

Future<void> sourceAdoptionSmoke(List<Client> clients) async {
  final first = clients.first.modules.serverpod_calendar;
  final second = clients.last.modules.serverpod_calendar;
  final calendar = (await first.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Synthetic source adoption',
      availabilityZoneId: 'UTC',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!;
  cal.CalendarSourceAdoptionRequest command(
    cal.UuidValue id,
    int revision,
    ByteData bytes,
  ) => cal.CalendarSourceAdoptionRequest(
    calendarId: calendar.calendarId,
    expectedCalendarRevision: calendar.revision,
    itemId: id,
    expectedItemRevision: revision,
    bytes: bytes,
  );

  final task = (await first.calendarTask.create(
    cal.CalendarTaskCreateRequest(
      calendarId: calendar.calendarId,
      assignees: [],
      content: cal.CalendarTaskContent(
        summary: 'Synthetic adoption task',
        timing: cal.CalendarTaskTiming(kind: cal.CalendarTaskTimeKind.undated),
      ),
    ),
  ))!;
  final taskExport = await second.calendarTask.exportTasks(
    cal.CalendarTaskExportRequest(
      calendarId: calendar.calendarId,
      expectedRevision: calendar.revision,
      selection: [
        cal.CalendarTaskExportSelection(
          taskId: task.taskId,
          expectedRevision: task.revision,
        ),
      ],
    ),
  );
  final taskRequest = command(task.taskId, task.revision, taskExport);
  final adoptedTask = await _race(
    first.calendarTask.adoptSource(taskRequest),
    second.calendarTask.adoptSource(taskRequest),
  );
  final taskView = await second.calendarTask.getTask(
    task.taskId,
    cal.CalendarTaskFieldGroup.values,
  );
  if (taskView.revision != task.revision + 1 ||
      adoptedTask?.revision != taskView.revision ||
      taskView.summary != 'Synthetic adoption task') {
    throw StateError(
      'Remote task projection did not preserve the adopted task.',
    );
  }

  final rule = (await second.calendarAvailability.create(
    cal.CalendarAvailabilityCreateRequest(
      calendarId: calendar.calendarId,
      content: cal.CalendarAvailabilityContent(
        summary: 'Synthetic adoption hours',
        openings: [
          cal.CalendarAvailabilityOpening(
            timing: cal.CalendarEventTiming(
              kind: cal.CalendarEventTimeKind.utc,
              start: cal.CalendarEventCivil(
                year: 2026,
                month: 12,
                day: 2,
                hour: 9,
              ),
              duration: cal.CalendarEventDuration(hours: 1),
            ),
          ),
        ],
      ),
    ),
  ))!;
  final initial = await first.calendarAvailability.getRule(rule.availabilityId);
  final ruleExport = await first.calendarAvailability.exportCalendar(
    cal.CalendarAvailabilityExportRequest(
      calendarId: calendar.calendarId,
      expectedRevision: calendar.revision,
      selection: [
        cal.CalendarAvailabilityExportSelection(
          availabilityId: rule.availabilityId,
          expectedRevision: rule.revision,
        ),
      ],
    ),
  );
  final ruleRequest = command(rule.availabilityId, rule.revision, ruleExport);
  final adoptedAvailability = await _race(
    second.calendarAvailability.adoptSource(ruleRequest),
    first.calendarAvailability.adoptSource(ruleRequest),
  );
  final current = await first.calendarAvailability.getRule(rule.availabilityId);
  if (current.revision != rule.revision + 1 ||
      adoptedAvailability?.revision != current.revision ||
      current.protocolState != initial.protocolState ||
      current.content.openings.single.uid !=
          initial.content.openings.single.uid) {
    throw StateError(
      'Remote availability projection changed adopted source state.',
    );
  }
  print(
    'PASS: independent task and availability adoption races preserve exact native and protocol identities.',
  );
}

Future<T> _race<T>(Future<T> first, Future<T> second) async {
  Future<({T? value, bool stale})> result(Future<T> operation) async {
    try {
      return (value: await operation, stale: false);
    } on cal.CalendarException catch (error) {
      if (error.code != cal.CalendarFailureCode.staleRevision) rethrow;
      return (value: null, stale: true);
    }
  }

  final results = await Future.wait([result(first), result(second)]);
  if (results.where((result) => result.stale).length != 1) {
    throw StateError('Exactly one concurrent adoption must reject as stale.');
  }
  return results.singleWhere((result) => !result.stale).value as T;
}

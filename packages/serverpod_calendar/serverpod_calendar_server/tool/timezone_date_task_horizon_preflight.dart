part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveTaskHorizon(
  Map page,
  Object? decoded,
  List<String> paths,
) {
  final input = decoded is Map ? decoded : null;
  Map<String, Object>? report;
  if (input != null &&
      input['master'] is Map &&
      (input['master'] as Map)['kind'] != 'date') {
    report = _compareStoredTimedTaskHorizon(input, paths);
  } else {
    final date = input == null ? null : _decodeDateTaskHorizon(input);
    if (date != null) {
      report = compareDateTaskHorizonFiles(
        paths,
        master: date.master,
        recurrence: date.recurrence,
        retainedOriginals: date.retained,
        singles: date.singles,
        future: date.future,
      );
    }
  }
  if (report == null) {
    _requireRecurringArtifacts(page, compareTimezoneArtifactFiles(paths));
    return {
      'outcome': 'blocked',
      'reason': input?['overLimit'] == true
          ? 'recurringTaskInputLimit'
          : 'invalidRecurringTaskInput',
    };
  }
  _requireRecurringArtifacts(page, report);
  return {
    'outcome': report['outcome'],
    'horizon': {
      for (final key in [
        'current',
        'candidate',
        'addedOriginals',
        'removedOriginals',
        'changedMilestones',
      ])
        if (report.containsKey(key)) key: report[key],
    },
  };
}

typedef _DateTaskHorizonSeries = ({
  DateTaskTiming master,
  DateRecurrenceSet recurrence,
  List<CalendarDate> retained,
  Map<CalendarDate, DateTaskTiming> singles,
  Map<CalendarDate, DateTaskTiming> future,
});

_DateTaskHorizonSeries? _decodeDateTaskHorizon(Map input) {
  try {
    CalendarDate date(CalendarEventCivil value) {
      if (value.hour != 0 ||
          value.minute != 0 ||
          value.second != 0 ||
          value.microsecond != 0) {
        throw ArgumentError('DATE milestones have no clock values.');
      }
      return CalendarDate(year: value.year, month: value.month, day: value.day);
    }

    CalendarDate original(CalendarEventTiming timing) {
      if (timing.kind != CalendarEventTimeKind.date ||
          timing.zoneId != null ||
          timing.end != null ||
          timing.duration != null) {
        throw ArgumentError('An exact DATE original is required.');
      }
      return date(timing.start);
    }

    DateTaskTiming timing(Object? raw) {
      final stored = CalendarTaskTiming.fromJson(raw as Map<String, dynamic>);
      if (stored.kind != CalendarTaskTimeKind.date ||
          stored.zoneId != null ||
          stored.start == null) {
        throw ArgumentError(
          'Recurring DATE task timing requires a civil start.',
        );
      }
      final due = stored.due;
      final duration = stored.duration;
      return DateTaskTiming(
        start: date(stored.start!),
        due: due == null ? null : date(due),
        duration: duration == null
            ? null
            : CalendarDuration(
                weeks: duration.weeks,
                days: duration.days,
                hours: duration.hours,
                minutes: duration.minutes,
                seconds: duration.seconds,
                microsecond: duration.microsecond,
              ),
      );
    }

    final master = timing(input['masterTiming']);
    final masterOriginal = original(
      CalendarEventTiming.fromJson(input['master'] as Map<String, dynamic>),
    );
    if (masterOriginal != master.start) return null;
    final recurrence = CalendarEventRecurrence.fromJson(
      input['recurrence'] as Map<String, dynamic>,
    );
    final dependencies = input['dependencies'] as List;
    if (dependencies.length > 256 ||
        recurrence.inclusions.length + recurrence.exclusions.length > 256) {
      return null;
    }
    final retained = <CalendarDate>{};
    final singles = <CalendarDate, DateTaskTiming>{};
    final future = <CalendarDate, DateTaskTiming>{};
    for (final raw in dependencies) {
      final row = raw as Map;
      final anchor = original(_taskDependencyOriginal(row));
      retained.add(anchor);
      if (row['family'] != 'occurrence') {
        if (row['replacementTiming'] != null || row['futureTiming'] != null) {
          return null;
        }
        continue;
      }
      if (row['replacementTiming'] case final replacement?) {
        if (singles.containsKey(anchor)) return null;
        singles[anchor] = timing(replacement);
      }
      if (row['futureTiming'] case final replacement?) {
        if (future.containsKey(anchor)) return null;
        future[anchor] = timing(replacement);
      }
    }
    if (singles.length + future.length > 128 ||
        singles.keys.any(future.containsKey)) {
      return null;
    }
    return (
      master: master,
      recurrence: DateRecurrenceSet(
        start: master.start!,
        rule: eventDateRule(recurrence.rule),
        inclusions: recurrence.inclusions.map(original).toList(),
        exclusions: recurrence.exclusions.map(original).toList(),
        maxExplicitDates: 256,
      ),
      retained: retained.toList(),
      singles: singles,
      future: future,
    );
  } on ArgumentError {
    return null;
  } on FormatException {
    return null;
  } on TypeError {
    return null;
  }
}

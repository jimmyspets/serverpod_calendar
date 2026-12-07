part of 'timezone_event_geometry_preflight.dart';

Map<String, Object>? _compareStoredTimedTaskHorizon(
  Map input,
  List<String> paths,
) {
  final series = _decodeTimedTaskHorizon(input);
  if (series == null) return null;
  return compareTimedTaskHorizonFiles(
    paths,
    zoneId: series.zone,
    master: series.master,
    rule: series.rule,
    additions: series.additions,
    exclusions: series.exclusions,
    retainedOriginals: series.retained,
    singles: series.singles,
    future: series.future,
  );
}

typedef _TimedTaskHorizonSeries = ({
  String? zone,
  TimedTaskHorizonTiming master,
  TimedRecurrenceRule? rule,
  List<CivilDateTime> additions,
  List<CivilDateTime> exclusions,
  List<CivilDateTime> retained,
  Map<CivilDateTime, TimedTaskHorizonTiming> singles,
  Map<CivilDateTime, TimedTaskHorizonTiming> future,
});

_TimedTaskHorizonSeries? _decodeTimedTaskHorizon(Map input) {
  try {
    final original = CalendarEventTiming.fromJson(
      input['master'] as Map<String, dynamic>,
    );
    final zone = original.zoneId;
    if (zone != null &&
        (zone.length > 255 || _zoneKey.firstMatch(zone)?.end != zone.length)) {
      return null;
    }
    CivilDateTime identity(CalendarEventTiming value) =>
        _storedOriginal(value, zone);
    final start = identity(original);

    TimedTaskHorizonTiming timing(Object? raw) {
      final stored = CalendarTaskTiming.fromJson(raw as Map<String, dynamic>);
      final due = stored.due;
      final duration = stored.duration;
      final kind = zone == null
          ? CalendarTaskTimeKind.utc
          : CalendarTaskTimeKind.zoned;
      if (stored.kind != kind ||
          stored.zoneId != zone ||
          stored.start == null ||
          (due != null && duration != null)) {
        throw ArgumentError('Invalid recurring timed task milestone.');
      }
      CivilDateTime civil(CalendarEventCivil value) =>
          _zonedSpanEnd(value)..date.requireOrdinary();
      return (
        start: civil(stored.start!),
        due: due == null ? null : civil(due),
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
    if (master.start != start) return null;
    final recurrence = CalendarEventRecurrence.fromJson(
      input['recurrence'] as Map<String, dynamic>,
    );
    final dependencies = input['dependencies'] as List;
    if (dependencies.length > 256 ||
        recurrence.inclusions.length + recurrence.exclusions.length > 256) {
      return null;
    }
    final retained = <CivilDateTime>{};
    final singles = <CivilDateTime, TimedTaskHorizonTiming>{};
    final future = <CivilDateTime, TimedTaskHorizonTiming>{};
    for (final raw in dependencies) {
      final row = raw as Map;
      final anchor = identity(_taskDependencyOriginal(row));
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
      zone: zone,
      master: master,
      rule: eventTimedRule(recurrence.rule),
      additions: recurrence.inclusions.map(identity).toList(),
      exclusions: recurrence.exclusions.map(identity).toList(),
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

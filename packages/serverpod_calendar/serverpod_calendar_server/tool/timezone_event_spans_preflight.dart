part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveStoredEventSpans(
  Map page,
  Object? decoded,
  _EventOriginalSeries? series,
  String? inputBlocker,
  List<String> paths, {
  required bool horizon,
}) {
  Map<String, Object?> blocked(String reason) {
    _requireRecurringArtifacts(page, compareTimezoneArtifactFiles(paths));
    return {'outcome': 'blocked', 'reason': reason};
  }

  if (series == null) return blocked(inputBlocker!);
  final input = decoded as Map;
  final geometry = _storedEventGeometry(input, series);
  if (geometry == null) return blocked('invalidRecurringEventGeometry');

  if (horizon) {
    final result = compareRecurringEventHorizonFiles(
      paths,
      zoneId: series.zone,
      start: series.start,
      retainedOriginals: series.originals,
      rule: series.rule,
      additions: series.additions,
      exclusions: series.exclusions,
      masterGeometry: geometry.master,
      timingChanges: geometry.changes,
    );
    _requireRecurringArtifacts(page, result);
    return _storedHorizonSummary(result);
  }
  final result = compareZonedRecurrenceMembershipFiles(
    paths,
    zoneId: series.zone!,
    start: series.start,
    originals: series.originals,
    rule: series.rule,
    additions: series.additions,
    exclusions: series.exclusions,
    masterGeometry: geometry.master,
    timingChanges: geometry.changes,
  );
  _requireRecurringArtifacts(page, result);
  final spans = result['effectiveGeometry']! as Map;
  return {'outcome': spans['outcome'], 'effectiveGeometry': spans};
}

typedef _StoredEventGeometry = ({
  ZonedRecurringMasterGeometry master,
  ZonedRecurringTimingChanges changes,
});

_StoredEventGeometry? _storedEventGeometry(
  Map input,
  _EventOriginalSeries series,
) {
  try {
    CalendarEventTiming timing(Object? raw) =>
        CalendarEventTiming.fromJson(raw as Map<String, dynamic>);

    CivilDateTime identity(CalendarEventTiming value) =>
        _storedOriginal(value.copyWith(end: null, duration: null), series.zone);

    ZonedRecurringSpan span(CalendarEventTiming value) {
      final nativeEnd = value.end;
      final raw = value.duration;
      final end = nativeEnd == null ? null : _zonedSpanEnd(nativeEnd);
      final duration = raw == null
          ? null
          : CalendarDuration(
              weeks: raw.weeks,
              days: raw.days,
              hours: raw.hours,
              minutes: raw.minutes,
              seconds: raw.seconds,
              microsecond: raw.microsecond,
            );
      if (end != null && duration != null) {
        throw ArgumentError('End and duration are exclusive.');
      }
      return (start: identity(value), endExclusive: end, duration: duration);
    }

    Map<CivilDateTime, ZonedRecurringSpan> replacements(String key) {
      final replacements = <CivilDateTime, ZonedRecurringSpan>{};
      for (final raw in input[key] as List) {
        final row = raw as Map;
        final anchor = _storedOriginal(timing(row['original']), series.zone);
        if (!series.originals.contains(anchor) ||
            replacements.containsKey(anchor)) {
          throw ArgumentError('Invalid replacement anchor.');
        }
        replacements[anchor] = span(timing(row['timing']));
      }
      return replacements;
    }

    final master = span(timing(input['masterTiming']));
    if (master.start != series.start) return null;
    final singles = replacements('singleTimings');
    final future = replacements('futureTimings');
    if (singles.length + future.length > 128 ||
        singles.keys.any(future.containsKey)) {
      return null;
    }
    final periods = <CivilDateTime, ZonedRecurringSpan>{};
    for (final raw in input['periodTimings'] as List) {
      final period = span(timing(raw));
      if ((period.endExclusive == null && period.duration == null) ||
          periods.containsKey(period.start)) {
        return null;
      }
      periods[period.start] = period;
    }
    final starts = {
      for (final raw in input['periodStarts'] as List)
        _storedOriginal(timing(raw), series.zone),
    };
    if (starts.length != periods.length || !starts.every(periods.containsKey)) {
      return null;
    }
    return (
      master: (endExclusive: master.endExclusive, duration: master.duration),
      changes: (singles: singles, future: future, periods: periods),
    );
  } on ArgumentError {
    return null;
  } on FormatException {
    return null;
  } on TypeError {
    return null;
  }
}

CivilDateTime _zonedSpanEnd(CalendarEventCivil value) => CivilDateTime(
  date: value.year == 2100 && value.month == 1 && value.day == 1
      ? const CalendarDate.exclusiveEnd()
      : CalendarDate(year: value.year, month: value.month, day: value.day),
  hour: value.hour,
  minute: value.minute,
  second: value.second,
  microsecond: value.microsecond,
);

Map<String, Object?> _storedHorizonSummary(Map<String, Object> result) => {
  'outcome': result['outcome'],
  'horizon': {
    for (final key in [
      'current',
      'candidate',
      'addedOriginals',
      'removedOriginals',
      'changedSpans',
    ])
      if (result.containsKey(key)) key: result[key],
  },
};

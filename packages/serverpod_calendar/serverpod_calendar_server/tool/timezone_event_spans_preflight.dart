part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveStoredEventSpans(
  Map page,
  Object? decoded,
  _EventOriginalSeries? series,
  String? inputBlocker,
  List<String> paths,
) {
  Map<String, Object?> blocked(String reason) {
    _requireRecurringArtifacts(page, compareTimezoneArtifactFiles(paths));
    return {'outcome': 'blocked', 'reason': reason};
  }

  if (series == null) return blocked(inputBlocker!);
  final input = decoded as Map;
  final geometry = _storedEventGeometry(input, series);
  if (geometry == null) return blocked('invalidRecurringEventGeometry');

  final inherited = <CivilDateTime>[];
  final excluded = <Map<String, String>>[];
  for (final original in series.originals) {
    final reason = geometry.singles.contains(original)
        ? 'singleTiming'
        : geometry.future.any((anchor) => original.compareTo(anchor) >= 0)
        ? 'futureTiming'
        : geometry.periods.contains(original)
        ? 'periodTiming'
        : null;
    if (reason == null) {
      inherited.add(original);
    } else {
      excluded.add({'original': original.toString(), 'reason': reason});
    }
  }
  if (inherited.isEmpty) {
    return {...blocked('noInheritedOriginals'), 'otherTiming': excluded};
  }

  final result = compareZonedRecurrenceMembershipFiles(
    paths,
    zoneId: series.zone,
    start: series.start,
    originals: inherited,
    rule: series.rule,
    additions: series.additions,
    exclusions: series.exclusions,
    masterGeometry: geometry.master,
  );
  _requireRecurringArtifacts(page, result);
  final spans = result['masterGeometry']! as Map;
  return {
    'outcome': excluded.isEmpty ? spans['outcome'] : 'blocked',
    'inheritedGeometry': spans,
    'otherTiming': excluded,
  };
}

typedef _StoredEventGeometry = ({
  ZonedRecurringMasterGeometry master,
  Set<CivilDateTime> singles,
  Set<CivilDateTime> future,
  Set<CivilDateTime> periods,
});

_StoredEventGeometry? _storedEventGeometry(
  Map input,
  _EventOriginalSeries series,
) {
  try {
    CalendarEventTiming timing(Object? raw) =>
        CalendarEventTiming.fromJson(raw as Map<String, dynamic>);
    Set<CivilDateTime> originals(String key) => {
      for (final raw in input[key] as List)
        _storedOriginal(timing(raw), series.zone),
    };
    final master = timing(input['masterTiming']);
    final masterAnchor = master.copyWith(end: null, duration: null);
    if (_storedOriginal(masterAnchor, series.zone) != series.start) return null;
    final nativeEnd = master.end;
    final rawDuration = master.duration;
    final end = nativeEnd == null ? null : _zonedSpanEnd(nativeEnd);
    final duration = rawDuration == null
        ? null
        : CalendarDuration(
            weeks: rawDuration.weeks,
            days: rawDuration.days,
            hours: rawDuration.hours,
            minutes: rawDuration.minutes,
            seconds: rawDuration.seconds,
            microsecond: rawDuration.microsecond,
          );
    if (end != null && duration != null) return null;
    return (
      master: (endExclusive: end, duration: duration),
      singles: originals('singleTimingOriginals'),
      future: originals('futureTimingOriginals'),
      periods: originals('periodStarts'),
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

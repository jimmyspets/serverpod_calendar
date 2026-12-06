part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveDateEventHorizon(
  Map page,
  Map input,
  List<String> paths,
) {
  final series = _decodeDateHorizon(input);
  if (series == null) {
    _requireRecurringArtifacts(page, compareTimezoneArtifactFiles(paths));
    return {'outcome': 'blocked', 'reason': 'invalidRecurringEventGeometry'};
  }
  final result = compareDateRecurringHorizonFiles(
    paths,
    availabilityZone: series.zone,
    master: series.master,
    recurrence: series.recurrence,
    retainedOriginals: series.retained,
    singles: series.singles,
    future: series.future,
  );
  _requireRecurringArtifacts(page, result);
  return _storedHorizonSummary(result);
}

typedef _DateHorizonSeries = ({
  String zone,
  DateEventSpan master,
  DateRecurrenceSet recurrence,
  List<CalendarDate> retained,
  Map<CalendarDate, DateEventSpan> singles,
  List<DateEventRangeChange> future,
});

_DateHorizonSeries? _decodeDateHorizon(Map input) {
  try {
    final zone = input['availabilityZone'];
    if (zone is! String ||
        zone.length > 255 ||
        _zoneKey.firstMatch(zone)?.end != zone.length ||
        (input['periodStarts'] as List).isNotEmpty ||
        (input['periodTimings'] as List).isNotEmpty) {
      return null;
    }
    CalendarEventTiming timing(Object? raw) =>
        CalendarEventTiming.fromJson(raw as Map<String, dynamic>);
    DateEventSpan span(CalendarEventTiming value) {
      if (value.kind != CalendarEventTimeKind.date || value.zoneId != null) {
        throw ArgumentError('A DATE span is required.');
      }
      return validateEventTiming(value).$1!;
    }

    CalendarDate original(CalendarEventTiming value) {
      if (value.end != null || value.duration != null) {
        throw ArgumentError('A DATE original has no interval.');
      }
      return span(value).start;
    }

    final master = span(timing(input['masterTiming']));
    if (original(timing(input['master'])) != master.start) return null;
    final rawRule = input['recurrence'] as Map<String, dynamic>?;
    final recurrence = rawRule == null
        ? null
        : CalendarEventRecurrence.fromJson(rawRule);
    final inclusions = recurrence?.inclusions ?? const <CalendarEventTiming>[];
    final exclusions = recurrence?.exclusions ?? const <CalendarEventTiming>[];
    final rawRetained = input['originals'] as List;
    final retained = rawRetained.map(timing).map(original).toSet();
    Map<CalendarDate, DateEventSpan> replacements(String key) {
      final result = <CalendarDate, DateEventSpan>{};
      for (final raw in input[key] as List) {
        final row = raw as Map;
        final anchor = original(timing(row['original']));
        if (!retained.contains(anchor) || result.containsKey(anchor)) {
          throw ArgumentError('Invalid DATE replacement anchor.');
        }
        result[anchor] = span(timing(row['timing']));
      }
      return result;
    }

    final singles = replacements('singleTimings');
    final future = replacements('futureTimings');
    if (retained.length > 256 ||
        inclusions.length + exclusions.length > 256 ||
        singles.length + future.length > 128 ||
        singles.keys.any(future.containsKey)) {
      return null;
    }
    return (
      zone: zone,
      master: master,
      retained: retained.toList(),
      recurrence: DateRecurrenceSet(
        start: master.start,
        rule: eventDateRule(recurrence?.rule),
        inclusions: inclusions.map(original).toList(),
        exclusions: exclusions.map(original).toList(),
        maxExplicitDates: 256,
      ),
      singles: singles,
      future: [
        for (final entry in future.entries)
          DateEventRangeChange(
            originalStart: entry.key,
            replacement: entry.value,
          ),
      ],
    );
  } on ArgumentError {
    return null;
  } on FormatException {
    return null;
  } on TypeError {
    return null;
  }
}

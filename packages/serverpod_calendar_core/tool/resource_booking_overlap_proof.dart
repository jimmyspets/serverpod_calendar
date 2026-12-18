part of 'compare_timezone_artifacts.dart';

Map<String, Object> compareResourceBookingOverlapsFiles(
  List<String> paths, {
  required Map<String, Map<String, BookingHorizon>> calendars,
}) => _compareBookingFiles(
  paths,
  const {},
  ({
    required currentBytes,
    required currentToolchain,
    required candidateBytes,
    required candidateToolchain,
    required events,
  }) => compareResourceBookingOverlaps(
    currentBytes: currentBytes,
    currentToolchain: currentToolchain,
    candidateBytes: candidateBytes,
    candidateToolchain: candidateToolchain,
    calendars: calendars,
  ),
);

Map<String, Object> compareResourceBookingOverlaps({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required Map<String, Map<String, BookingHorizon>> calendars,
}) {
  final fields = <String, (String, String)>{
    for (final calendar in calendars.entries)
      for (final event in calendar.value.keys)
        jsonEncode([calendar.key, event]): (calendar.key, event),
  };
  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final identities = _calendarCoverageArtifactIdentity(current, candidate);
  final projected = _projectCalendarBookings(
    current,
    candidate,
    RecurrenceWorkBudget(maxWork: 200000),
    {
      for (final entry in fields.entries)
        entry.key: calendars[entry.value.$1]![entry.value.$2]!,
    },
  );
  if (projected.failure case final failure?) {
    return {...identities, 'outcome': 'blocked', 'reason': failure['reason']!};
  }
  final work = RecurrenceWorkBudget(maxWork: 50000);
  try {
    final before = _crossCalendarOverlaps(projected.before, fields, work);
    final after = _crossCalendarOverlaps(projected.after, fields, work);
    final changedCalendars = <String>{};
    for (final pair in {...before.keys, ...after.keys}) {
      final old = before[pair];
      final next = after[pair];
      if (old?.details != next?.details) {
        final changed = (old ?? next)!;
        changedCalendars.addAll([
          changed.firstCalendar,
          changed.secondCalendar,
        ]);
      }
    }
    return {
      ...identities,
      'outcome': changedCalendars.isEmpty ? 'unchanged' : 'changed',
      'currentSummary': _crossCalendarSummary(before),
      'candidateSummary': _crossCalendarSummary(after),
      'changedCalendars': changedCalendars.toList()..sort(),
    };
  } on RecurrenceLimitException {
    return {...identities, 'outcome': 'blocked', 'reason': 'overlapWorkLimit'};
  }
}

typedef _CrossCalendarOverlap = ({
  String firstCalendar,
  String secondCalendar,
  String details,
});

Map<String, _CrossCalendarOverlap> _crossCalendarOverlaps(
  List<_OccupiedBooking> bookings,
  Map<String, (String, String)> fields,
  RecurrenceWorkBudget work,
) {
  final ordered = [
    ...bookings,
  ]..sort((a, b) => a.interval.window.start.compareTo(b.interval.window.start));
  final active = <_OccupiedBooking>[];
  final result = <String, _CrossCalendarOverlap>{};
  for (final item in ordered) {
    final current = item.interval.window;
    final (calendar, event) = fields[item.event]!;
    var activeCount = 0;
    for (final previous in active) {
      work.charge();
      final other = previous.interval.window;
      if (!other.end.isAfter(current.start)) continue;
      active[activeCount++] = previous;
      final (previousCalendar, previousEvent) = fields[previous.event]!;
      if (previousCalendar == calendar) continue;
      final orderedPair = calendar.compareTo(previousCalendar) < 0;
      final left = orderedPair ? item : previous;
      final right = orderedPair ? previous : item;
      final leftCalendar = orderedPair ? calendar : previousCalendar;
      final rightCalendar = orderedPair ? previousCalendar : calendar;
      final intersection = other.intersection(current)!;
      final key = jsonEncode([
        [leftCalendar, orderedPair ? event : previousEvent, left.original],
        [rightCalendar, orderedPair ? previousEvent : event, right.original],
      ]);
      result[key] = (
        firstCalendar: leftCalendar,
        secondCalendar: rightCalendar,
        details: jsonEncode([
          intersection.start.toIso8601String(),
          intersection.end.toIso8601String(),
          left.interval.kind.name,
          right.interval.kind.name,
        ]),
      );
    }
    active.length = activeCount;
    active.add(item);
  }
  return result;
}

Map<String, Object> _crossCalendarSummary(
  Map<String, _CrossCalendarOverlap> overlaps,
) {
  final keys = overlaps.keys.toList()..sort();
  return {
    'pairs': keys.length,
    'digest': sha256
        .convert(
          utf8.encode(
            jsonEncode([
              for (final key in keys) [key, overlaps[key]!.details],
            ]),
          ),
        )
        .toString(),
  };
}

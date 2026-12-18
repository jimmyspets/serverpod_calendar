part of 'compare_timezone_artifacts.dart';

Map<String, Object> compareCalendarBookingOverlapsFiles(
  List<String> paths, {
  required Map<String, BookingHorizon> events,
}) => _compareBookingFiles(paths, events, compareCalendarBookingOverlaps);

/// Compare the union of occupied intersections for each pair of distinct
/// events on the calendar. Half-open windows that only touch do not overlap.
Map<String, Object> compareCalendarBookingOverlaps({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required Map<String, BookingHorizon> events,
}) {
  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final identities = _calendarCoverageArtifactIdentity(current, candidate);
  final projected = _projectCalendarBookings(
    current,
    candidate,
    RecurrenceWorkBudget(maxWork: 200000),
    events,
  );
  if (projected.failure case final failure?) return {...identities, ...failure};

  final overlapWork = RecurrenceWorkBudget(maxWork: 50000);
  final Map<(String, String), List<UtcWindow>> before;
  final Map<(String, String), List<UtcWindow>> after;
  try {
    before = _bookingOverlapWindows(projected.before, overlapWork);
    after = _bookingOverlapWindows(projected.after, overlapWork);
  } on RecurrenceLimitException {
    return {...identities, 'outcome': 'blocked', 'reason': 'overlapWorkLimit'};
  }
  final pairs = {...before.keys, ...after.keys}.toList()
    ..sort((a, b) {
      final first = a.$1.compareTo(b.$1);
      return first == 0 ? a.$2.compareTo(b.$2) : first;
    });

  final changes = <Map<String, Object>>[];
  for (final (first, second) in pairs) {
    final oldWindows = before[(first, second)];
    final newWindows = after[(first, second)];
    final oldSummary = oldWindows == null ? null : _overlapSummary(oldWindows);
    final newSummary = newWindows == null ? null : _overlapSummary(newWindows);
    if (oldSummary?['digest'] == newSummary?['digest']) continue;
    if (changes.length == 512) {
      return {
        ...identities,
        'outcome': 'blocked',
        'reason': 'overlapChangeLimit',
      };
    }
    changes.add({
      'events': [first, second],
      'outcome': oldSummary == null
          ? 'introduced'
          : newSummary == null
          ? 'removed'
          : 'changed',
      'current': ?oldSummary,
      'candidate': ?newSummary,
    });
  }

  return {
    ...identities,
    'outcome': changes.isEmpty ? 'unchanged' : 'changed',
    'currentPairs': before.length,
    'candidatePairs': after.length,
    'changedPairs': changes,
  };
}

Map<(String, String), List<UtcWindow>> _bookingOverlapWindows(
  List<_OccupiedBooking> bookings,
  RecurrenceWorkBudget work,
) {
  final ordered = [
    ...bookings,
  ]..sort((a, b) => a.interval.window.start.compareTo(b.interval.window.start));
  final active = <_OccupiedBooking>[];
  final overlaps = <(String, String), List<UtcWindow>>{};
  for (final item in ordered) {
    final interval = item.interval.window;
    var activeCount = 0;
    for (final previous in active) {
      work.charge();
      final other = previous.interval.window;
      if (!other.end.isAfter(interval.start)) continue;
      active[activeCount++] = previous;
      if (previous.event == item.event) continue;
      final pair = previous.event.compareTo(item.event) < 0
          ? (previous.event, item.event)
          : (item.event, previous.event);
      final shared = other.intersection(interval)!;
      final windows = overlaps.putIfAbsent(pair, () => []);
      // Intersections arrive in nondecreasing start order.
      if (windows.isNotEmpty && !shared.start.isAfter(windows.last.end)) {
        final last = windows.last;
        if (shared.end.isAfter(last.end)) {
          windows[windows.length - 1] = UtcWindow(
            start: last.start,
            end: shared.end,
          );
        }
      } else {
        windows.add(shared);
      }
    }
    active.length = activeCount;
    active.add(item);
  }
  return overlaps;
}

Map<String, Object> _overlapSummary(List<UtcWindow> windows) => {
  'intervals': windows.length,
  'digest': sha256
      .convert(
        utf8.encode(
          jsonEncode([
            for (final window in windows)
              [window.start.toIso8601String(), window.end.toIso8601String()],
          ]),
        ),
      )
      .toString(),
};

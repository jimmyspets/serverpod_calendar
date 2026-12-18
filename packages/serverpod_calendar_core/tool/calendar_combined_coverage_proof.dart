part of 'compare_timezone_artifacts.dart';

typedef CalendarFreeBusySnapshotGeometry = ({
  UtcWindow window,
  List<AvailabilityInterval> occupied,
});

Map<String, Object> compareCombinedCalendarCoverageFiles(
  List<String> paths, {
  required Map<String, BookingHorizon> events,
  required Map<String, AvailabilityRuleHorizon> rules,
  required bool fallbackUnavailable,
  CalendarFreeBusySnapshotGeometry? snapshot,
}) {
  if (paths.length != 4) {
    throw const FormatException(
      'Expected exactly two artifacts and manifests.',
    );
  }
  return compareCombinedCalendarCoverage(
    currentBytes: _read(paths[0], _maxArtifactBytes),
    currentToolchain: jsonDecode(
      utf8.decode(_read(paths[1], _maxManifestBytes)),
    ),
    candidateBytes: _read(paths[2], _maxArtifactBytes),
    candidateToolchain: jsonDecode(
      utf8.decode(_read(paths[3], _maxManifestBytes)),
    ),
    events: events,
    rules: rules,
    fallbackUnavailable: fallbackUnavailable,
    snapshot: snapshot,
  );
}

/// Compare one calendar's complete background and event booking coverage.
/// This maintenance proof shares one work budget across both source sets and
/// uses the same overlay order as the runtime calendar free/busy service.
Map<String, Object> compareCombinedCalendarCoverage({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required Map<String, BookingHorizon> events,
  required Map<String, AvailabilityRuleHorizon> rules,
  required bool fallbackUnavailable,
  CalendarFreeBusySnapshotGeometry? snapshot,
}) {
  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final identities = _calendarCoverageArtifactIdentity(current, candidate);
  final work = RecurrenceWorkBudget(maxWork: 200000);
  final bookings = _projectCalendarBookings(current, candidate, work, events);
  if (bookings.failure case final failure?) {
    return {...identities, ...failure, 'blockedFamily': 'bookings'};
  }
  final availability = _projectCalendarRules(current, candidate, work, rules);
  if (availability.failure case final failure?) {
    return {...identities, ...failure, 'blockedFamily': 'availability'};
  }

  List<AvailabilityInterval> compose(
    List<_OccupiedBooking> projectedBookings,
    List<AvailabilityDefinition> projectedRules,
  ) => _partitionCalendarCoverage([
    ...projectedBookings.map((row) => row.interval),
    ..._calendarAvailabilityPartition(
      projectedRules,
      fallbackUnavailable,
    ).where((interval) => interval.kind != AvailabilityKind.free),
  ]);

  final before = compose(bookings.before, availability.before);
  final after = compose(bookings.after, availability.after);
  if (snapshot != null) {
    return {
      ...identities,
      ..._compareFreeBusySnapshotGeometry(before, after, snapshot),
    };
  }
  return {
    ...identities,
    ..._compareCoveragePartitions(before, after),
    'changedBookingEvents': bookings.changed,
  };
}

Map<String, Object> _compareFreeBusySnapshotGeometry(
  List<AvailabilityInterval> before,
  List<AvailabilityInterval> after,
  CalendarFreeBusySnapshotGeometry snapshot,
) {
  final window = snapshot.window;
  final supported = _availabilityProofWindow();
  Map<String, Object> blocked(String reason) => {
    'outcome': 'blocked',
    'reason': reason,
  };
  if (window.start.isBefore(supported.start) ||
      window.end.isAfter(supported.end) ||
      window.duration > const Duration(days: 31) ||
      snapshot.occupied.length > 1000) {
    return blocked('snapshotBounds');
  }

  final retained = [...snapshot.occupied]
    ..sort((a, b) => a.window.start.compareTo(b.window.start));
  var previousEnd = window.start;
  for (final interval in retained) {
    if (interval.kind == AvailabilityKind.free ||
        interval.window.start.isBefore(previousEnd) ||
        interval.window.end.isAfter(window.end)) {
      return blocked('invalidStoredSnapshot');
    }
    previousEnd = interval.window.end;
  }

  List<AvailabilityInterval> clip(List<AvailabilityInterval> partition) => [
    for (final interval in partition)
      if (window.intersection(interval.window) case final clipped?)
        AvailabilityInterval(window: clipped, kind: interval.kind),
  ];
  final oldWindow = clip(before);
  final newWindow = clip(after);
  if (oldWindow.length > 1000 || newWindow.length > 1000) {
    return blocked('snapshotProjectionLimit');
  }
  bool isOccupied(AvailabilityInterval interval) =>
      interval.kind != AvailabilityKind.free;
  final oldOccupied = oldWindow.where(isOccupied).toList();
  final newOccupied = newWindow.where(isOccupied).toList();
  final currentSummary = _coveragePartitionSummary(oldOccupied);
  if (_coveragePartitionSummary(retained)['digest'] !=
      currentSummary['digest']) {
    return blocked('storedSnapshotMismatch');
  }
  return _compareCoveragePartitions(oldOccupied, newOccupied);
}

Map<String, Object> _calendarCoverageArtifactIdentity(
  _ReviewedArtifact current,
  _ReviewedArtifact candidate,
) => {
  'currentArtifact': {'iana': current.iana, 'sha256': current.digest},
  'candidateArtifact': {'iana': candidate.iana, 'sha256': candidate.digest},
  'profile': 2,
};

Map<String, Object> _compareCoveragePartitions(
  List<AvailabilityInterval> before,
  List<AvailabilityInterval> after,
) {
  final current = _coveragePartitionSummary(before);
  final candidate = _coveragePartitionSummary(after);
  return {
    'outcome': current['digest'] == candidate['digest']
        ? 'unchanged'
        : 'changed',
    'current': current,
    'candidate': candidate,
  };
}

List<AvailabilityInterval> _partitionCalendarCoverage(
  List<AvailabilityInterval> bookings,
) => partitionFreeBusy(
  window: _availabilityProofWindow(),
  bookings: bookings,
  fallbackUnavailable: false,
  // At most 5,000 bookings plus the background's bounded partition.
  maxInputIntervals: 15129,
  maxOutputIntervals: 30259,
);

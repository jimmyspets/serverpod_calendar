part of 'compare_timezone_artifacts.dart';

Map<String, Object> compareCombinedCalendarCoverageFiles(
  List<String> paths, {
  required Map<String, BookingHorizon> events,
  required Map<String, AvailabilityRuleHorizon> rules,
  required bool fallbackUnavailable,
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

  return {
    ...identities,
    ..._compareCoveragePartitions(
      compose(bookings.before, availability.before),
      compose(bookings.after, availability.after),
    ),
    'changedBookingEvents': bookings.changed,
  };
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

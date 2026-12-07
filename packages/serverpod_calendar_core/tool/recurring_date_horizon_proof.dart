part of 'compare_timezone_artifacts.dart';

Map<String, Object> compareDateRecurringHorizonFiles(
  List<String> paths, {
  required String availabilityZone,
  required DateEventSpan master,
  required DateRecurrenceSet recurrence,
  List<CalendarDate> retainedOriginals = const [],
  Map<CalendarDate, DateEventSpan> singles = const {},
  List<DateEventRangeChange> future = const [],
}) {
  if (paths.length != 4) {
    throw const FormatException(
      'Expected exactly two artifacts and manifests.',
    );
  }
  return compareDateRecurringHorizon(
    currentBytes: _read(paths[0], _maxArtifactBytes),
    currentToolchain: jsonDecode(
      utf8.decode(_read(paths[1], _maxManifestBytes)),
    ),
    candidateBytes: _read(paths[2], _maxArtifactBytes),
    candidateToolchain: jsonDecode(
      utf8.decode(_read(paths[3], _maxManifestBytes)),
    ),
    availabilityZone: availabilityZone,
    master: master,
    recurrence: recurrence,
    retainedOriginals: retainedOriginals,
    singles: singles,
    future: future,
  );
}

/// DATE recurrence uses civil identities throughout. The calendar's named
/// availability zone is used only to project each retained span's boundaries.
Map<String, Object> compareDateRecurringHorizon({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required String availabilityZone,
  required DateEventSpan master,
  required DateRecurrenceSet recurrence,
  List<CalendarDate> retainedOriginals = const [],
  Map<CalendarDate, DateEventSpan> singles = const {},
  List<DateEventRangeChange> future = const [],
}) {
  _availabilityZoneKeys([availabilityZone]);
  final futureKeys = future.map((change) => change.originalStart).toSet();
  if (master.start != recurrence.start ||
      retainedOriginals.length > 256 ||
      recurrence.inclusions.length + recurrence.exclusions.length > 256 ||
      singles.length + future.length > 128 ||
      futureKeys.length != future.length ||
      singles.keys.any(futureKeys.contains)) {
    throw const FormatException('Invalid recurring DATE horizon bounds.');
  }
  final retained = {...retainedOriginals, ...singles.keys, ...futureKeys};
  if (retained.length > 256) {
    throw const FormatException('Invalid retained original count.');
  }
  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final work = RecurrenceWorkBudget(maxWork: 200000);
  final (status, spans) = _retainedDateSpans(
    master,
    recurrence,
    retained,
    singles,
    future,
    work,
  );
  return _recurringHorizonReport(
    current: (iana: current.iana, sha256: current.digest),
    candidate: (iana: candidate.iana, sha256: candidate.digest),
    zoneId: availabilityZone,
    before: _projectRetainedDateSpans(
      status,
      spans,
      current.locations[availabilityZone],
      current.zones[availabilityZone],
      work,
    ),
    after: _projectRetainedDateSpans(
      status,
      spans,
      candidate.locations[availabilityZone],
      candidate.zones[availabilityZone],
      work,
    ),
  );
}

_RecurringSpanProjection _projectRetainedDateSpans(
  String status,
  Map<CalendarDate, DateEventSpan>? spans,
  tz.Location? zone,
  _ZoneProfile? profile,
  RecurrenceWorkBudget work,
) {
  if (spans == null) return (status: status, spans: null);
  if (zone == null || profile == null) {
    return (status: 'missing', spans: null);
  }
  if (profile.offsets.any((step) => step.value == null)) {
    return (status: 'unknown', spans: null);
  }
  try {
    final result = <String, _RecurringUtcSpan>{};
    for (final entry in spans.entries) {
      work.charge();
      final window = projectDateEventSpan(
        entry.value,
        (date) => resolveDateBoundaryForArtifact(date, zone),
      );
      result[entry.key.toString()] = (
        start: window?.start.toIso8601String(),
        endExclusive: window?.end.toIso8601String(),
      );
    }
    return (status: 'projected', spans: result);
  } on ZoneCoverageException {
    return (status: 'unknown', spans: null);
  } on RecurrenceLimitException {
    return (status: 'workLimit', spans: null);
  } on ArgumentError {
    return (status: 'invalidBounds', spans: null);
  }
}

(String, Map<CalendarDate, DateEventSpan>?) _retainedDateSpans(
  DateEventSpan master,
  DateRecurrenceSet recurrence,
  Set<CalendarDate> retained,
  Map<CalendarDate, DateEventSpan> singles,
  List<DateEventRangeChange> future,
  RecurrenceWorkBudget work,
) {
  try {
    final starts = recurrence.expand(
      from: CalendarDate(year: 1970, month: 1, day: 1),
      through: CalendarDate(year: 2099, month: 12, day: 31),
      maxCandidateDays: work.maxWork,
      maxRuleOccurrences: 10000,
      maxResults: 10000,
      sharedWorkBudget: work,
    );
    if (!starts.toSet().containsAll(retained)) return ('originalMissing', null);
    final ranges = [...future]
      ..sort((a, b) => a.originalStart.compareTo(b.originalStart));
    final result = <CalendarDate, DateEventSpan>{};
    var rangeIndex = 0;
    DateEventRangeChange? active;
    for (final original in starts) {
      work.charge();
      while (rangeIndex < ranges.length &&
          ranges[rangeIndex].originalStart.compareTo(original) <= 0) {
        active = ranges[rangeIndex++];
      }
      result[original] =
          singles[original] ??
          dateEventSpanAt(
            active?.replacement ?? master,
            original.addDays(active?.dayShift ?? 0),
          );
    }
    return ('projected', result);
  } on RecurrenceLimitException {
    return ('workLimit', null);
  } on ArgumentError {
    return ('invalidRecurrence', null);
  }
}

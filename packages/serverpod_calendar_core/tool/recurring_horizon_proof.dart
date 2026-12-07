part of 'compare_timezone_artifacts.dart';

/// Read two reviewed artifacts for a bounded recurring horizon comparison.
Map<String, Object> compareRecurringEventHorizonFiles(
  List<String> paths, {
  required String? zoneId,
  required CivilDateTime start,
  required ZonedRecurringMasterGeometry masterGeometry,
  TimedRecurrenceRule? rule,
  List<CivilDateTime> additions = const [],
  List<CivilDateTime> exclusions = const [],
  List<CivilDateTime> retainedOriginals = const [],
  ZonedRecurringTimingChanges? timingChanges,
}) {
  if (paths.length != 4) {
    throw const FormatException(
      'Expected exactly two artifacts and manifests.',
    );
  }
  return compareRecurringEventHorizon(
    currentBytes: _read(paths[0], _maxArtifactBytes),
    currentToolchain: jsonDecode(
      utf8.decode(_read(paths[1], _maxManifestBytes)),
    ),
    candidateBytes: _read(paths[2], _maxArtifactBytes),
    candidateToolchain: jsonDecode(
      utf8.decode(_read(paths[3], _maxManifestBytes)),
    ),
    zoneId: zoneId,
    start: start,
    masterGeometry: masterGeometry,
    rule: rule,
    additions: additions,
    exclusions: exclusions,
    retainedOriginals: retainedOriginals,
    timingChanges: timingChanges,
  );
}

/// Compare one UTC or zoned event over the entire supported civil recurrence
/// horizon. Geometry describes retained spans, including cancelled originals.
Map<String, Object> compareRecurringEventHorizon({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required String? zoneId,
  required CivilDateTime start,
  required ZonedRecurringMasterGeometry masterGeometry,
  TimedRecurrenceRule? rule,
  List<CivilDateTime> additions = const [],
  List<CivilDateTime> exclusions = const [],
  List<CivilDateTime> retainedOriginals = const [],
  ZonedRecurringTimingChanges? timingChanges,
}) {
  final retained = _validateRecurringHorizonInputs(
    zoneId,
    start,
    additions,
    exclusions,
    retainedOriginals,
    timingChanges,
  );
  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final work = RecurrenceWorkBudget(maxWork: 200000);
  _RecurringSpanProjection project(
    tz.Location? location,
    _ZoneProfile? profile,
  ) => _projectRecurringHorizon(
    location,
    profile,
    start,
    rule,
    additions,
    exclusions,
    retained,
    masterGeometry,
    timingChanges,
    work,
  );
  final before = zoneId == null
      ? _projectRecurringHorizon(
          null,
          null,
          start,
          rule,
          additions,
          exclusions,
          retained,
          masterGeometry,
          timingChanges,
          work,
          utc: true,
        )
      : project(current.locations[zoneId], current.zones[zoneId]);
  final after = zoneId == null
      ? before
      : project(candidate.locations[zoneId], candidate.zones[zoneId]);
  return _recurringHorizonReport(
    current: (iana: current.iana, sha256: current.digest),
    candidate: (iana: candidate.iana, sha256: candidate.digest),
    zoneId: zoneId,
    before: before,
    after: after,
  );
}

Set<CivilDateTime> _validateRecurringHorizonInputs(
  String? zoneId,
  CivilDateTime start,
  List<CivilDateTime> additions,
  List<CivilDateTime> exclusions,
  List<CivilDateTime> retainedOriginals,
  ZonedRecurringTimingChanges? timingChanges,
) {
  if (zoneId != null) _availabilityZoneKeys([zoneId]);
  if (additions.length + exclusions.length > 256 ||
      retainedOriginals.length > 256 ||
      (timingChanges != null &&
          (timingChanges.singles.length + timingChanges.future.length > 128 ||
              timingChanges.periods.length > 256 ||
              timingChanges.singles.keys.any(
                timingChanges.future.containsKey,
              ) ||
              timingChanges.periods.entries.any(
                (item) =>
                    item.key != item.value.start ||
                    !additions.contains(item.key) ||
                    (item.value.endExclusive == null &&
                        item.value.duration == null),
              )))) {
    throw const FormatException('Invalid recurring horizon proof bounds.');
  }

  final retained = {
    ...retainedOriginals,
    ...?timingChanges?.singles.keys,
    ...?timingChanges?.future.keys,
  };
  if (retained.length > 256) {
    throw const FormatException('Invalid retained original count.');
  }
  for (final value in [start, ...retained, ...additions, ...exclusions]) {
    value.date.requireOrdinary();
  }
  return retained;
}

Map<String, Object> _recurringHorizonReport({
  required ({String iana, String sha256}) current,
  required ({String iana, String sha256}) candidate,
  required String? zoneId,
  required _RecurringSpanProjection before,
  required _RecurringSpanProjection after,
}) {
  final oldSpans = before.spans;
  final newSpans = after.spans;
  final blocked = oldSpans == null || newSpans == null;
  final removed = blocked
      ? 0
      : oldSpans.keys.where((key) => !newSpans.containsKey(key)).length;
  final added = blocked
      ? 0
      : newSpans.keys.where((key) => !oldSpans.containsKey(key)).length;
  final changed = blocked
      ? 0
      : oldSpans.entries.where((entry) {
          final replacement = newSpans[entry.key];
          return replacement != null && replacement != entry.value;
        }).length;
  return {
    'currentArtifact': {'iana': current.iana, 'sha256': current.sha256},
    'candidateArtifact': {'iana': candidate.iana, 'sha256': candidate.sha256},
    'profile': 2,
    'zone': ?zoneId,
    'current': _horizonSummary(before),
    'candidate': _horizonSummary(after),
    'outcome': blocked
        ? 'blocked'
        : removed + added + changed == 0
        ? 'unchanged'
        : 'changed',
    if (!blocked) ...{
      'removedOriginals': removed,
      'addedOriginals': added,
      'changedSpans': changed,
    },
  };
}

_RecurringSpanProjection _projectRecurringHorizon(
  tz.Location? zone,
  _ZoneProfile? profile,
  CivilDateTime start,
  TimedRecurrenceRule? rule,
  List<CivilDateTime> additions,
  List<CivilDateTime> exclusions,
  Set<CivilDateTime> retained,
  ZonedRecurringMasterGeometry master,
  ZonedRecurringTimingChanges? changes,
  RecurrenceWorkBudget work, {
  bool utc = false,
}) {
  if (!utc && (zone == null || profile == null)) {
    return (status: 'missing', spans: null);
  }
  if (profile?.offsets.any((step) => step.value == null) ?? false) {
    return (status: 'unknown', spans: null);
  }
  final resolver = zone == null ? null : resolverForArtifactLocation(zone);
  TimedValue resolve(CivilDateTime value) {
    work.charge();
    return resolver == null
        ? TimedValue.utc(civilEncoding(value))
        : timedValueForZoneResolution(
            resolver.resolve(value, zoneId: zone!.name),
          );
  }

  try {
    final base = _expandTimedMembers(
      resolve(start),
      rule,
      additions.map(resolve).toList(),
      exclusions.map(resolve).toSet(),
      UtcWindow(
        start: DateTime.fromMillisecondsSinceEpoch(_startMs, isUtc: true),
        end: DateTime.fromMillisecondsSinceEpoch(_endMs, isUtc: true),
      ),
      resolver,
      work,
    );
    if (base.length > 10000) return (status: 'workLimit', spans: null);
    final originals = base.map((value) => value.civil).toList()..sort();
    if (!originals.toSet().containsAll(retained)) {
      return (status: 'originalMissing', spans: null);
    }
    for (final _ in originals) {
      work.charge();
    }
    return _projectRecurringSpans(master, changes, start, originals, zone);
  } on ZoneCoverageException {
    return (status: 'unknown', spans: null);
  } on RecurrenceLimitException {
    return (status: 'workLimit', spans: null);
  } on ArgumentError {
    return (status: 'invalidRecurrence', spans: null);
  }
}

Map<String, Object> _horizonSummary(_RecurringSpanProjection projection) {
  final spans = projection.spans;
  return {
    'status': projection.status,
    if (spans != null) ...{
      'occurrences': spans.length,
      'spanDigest': sha256
          .convert(
            utf8.encode(
              jsonEncode([
                for (final entry in spans.entries)
                  [entry.key, entry.value.start, entry.value.endExclusive],
              ]),
            ),
          )
          .toString(),
    },
  };
}

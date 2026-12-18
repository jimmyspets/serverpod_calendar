part of 'compare_timezone_artifacts.dart';

typedef TimedTaskHorizonTiming = ({
  CivilDateTime start,
  CivilDateTime? due,
  CalendarDuration? duration,
});

Map<String, Object> compareTimedTaskHorizonFiles(
  List<String> paths, {
  required String? zoneId,
  required TimedTaskHorizonTiming master,
  required TimedRecurrenceRule? rule,
  List<CivilDateTime> additions = const [],
  List<CivilDateTime> exclusions = const [],
  List<CivilDateTime> retainedOriginals = const [],
  Map<CivilDateTime, TimedTaskHorizonTiming> singles = const {},
  Map<CivilDateTime, TimedTaskHorizonTiming> future = const {},
}) {
  if (paths.length != 4) {
    throw const FormatException(
      'Expected exactly two artifacts and manifests.',
    );
  }
  return compareTimedTaskHorizon(
    currentBytes: _read(paths[0], _maxArtifactBytes),
    currentToolchain: jsonDecode(
      utf8.decode(_read(paths[1], _maxManifestBytes)),
    ),
    candidateBytes: _read(paths[2], _maxArtifactBytes),
    candidateToolchain: jsonDecode(
      utf8.decode(_read(paths[3], _maxManifestBytes)),
    ),
    zoneId: zoneId,
    master: master,
    rule: rule,
    additions: additions,
    exclusions: exclusions,
    retainedOriginals: retainedOriginals,
    singles: singles,
    future: future,
  );
}

/// Compare timed recurring milestones across the full supported horizon.
/// A null zone denotes UTC. Retained identities must belong to both sets.
Map<String, Object> compareTimedTaskHorizon({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required String? zoneId,
  required TimedTaskHorizonTiming master,
  required TimedRecurrenceRule? rule,
  List<CivilDateTime> additions = const [],
  List<CivilDateTime> exclusions = const [],
  List<CivilDateTime> retainedOriginals = const [],
  Map<CivilDateTime, TimedTaskHorizonTiming> singles = const {},
  Map<CivilDateTime, TimedTaskHorizonTiming> future = const {},
}) {
  if (zoneId != null) _availabilityZoneKeys([zoneId]);
  if (retainedOriginals.length > 256 ||
      additions.length + exclusions.length > 256 ||
      singles.length + future.length > 128 ||
      singles.keys.any(future.containsKey)) {
    throw const FormatException('Invalid recurring timed task horizon bounds.');
  }
  final retained = {...retainedOriginals, ...singles.keys, ...future.keys};
  if (retained.length > 256) {
    throw const FormatException('Invalid retained task original count.');
  }
  for (final value in [
    master.start,
    ...retained,
    ...additions,
    ...exclusions,
  ]) {
    value.date.requireOrdinary();
  }

  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final work = RecurrenceWorkBudget(maxWork: 200000);
  _TimedTaskHorizonProjection project(
    tz.Location? location,
    _ZoneProfile? profile,
  ) {
    if (zoneId != null && (location == null || profile == null)) {
      return (status: 'missing', milestones: null);
    }
    if (profile?.offsets.any((step) => step.value == null) ?? false) {
      return (status: 'unknown', milestones: null);
    }
    return _projectTimedTaskHorizon(
      location,
      master,
      rule,
      additions,
      exclusions,
      retained,
      singles,
      future,
      work,
    );
  }

  final before = project(current.locations[zoneId], current.zones[zoneId]);
  final after = zoneId == null
      ? before
      : project(candidate.locations[zoneId], candidate.zones[zoneId]);
  final old = before.milestones;
  final next = after.milestones;
  final blocked = old == null || next == null;
  final added = blocked
      ? 0
      : next.keys.where((key) => !old.containsKey(key)).length;
  final removed = blocked
      ? 0
      : old.keys.where((key) => !next.containsKey(key)).length;
  final changed = blocked
      ? 0
      : old.entries.where((entry) {
          final updated = next[entry.key];
          return updated != null && updated != entry.value;
        }).length;

  return {
    'currentArtifact': {'iana': current.iana, 'sha256': current.digest},
    'candidateArtifact': {'iana': candidate.iana, 'sha256': candidate.digest},
    'profile': 2,
    'current': _timedTaskHorizonSummary(before),
    'candidate': _timedTaskHorizonSummary(after),
    'outcome': blocked
        ? 'blocked'
        : added + removed + changed == 0
        ? 'unchanged'
        : 'changed',
    if (!blocked) ...{
      'addedOriginals': added,
      'removedOriginals': removed,
      'changedMilestones': changed,
    },
  };
}

typedef _TimedTaskHorizonProjection = ({
  String status,
  Map<String, ({DateTime start, DateTime? due})>? milestones,
});

_TimedTaskHorizonProjection _projectTimedTaskHorizon(
  tz.Location? zone,
  TimedTaskHorizonTiming masterTiming,
  TimedRecurrenceRule? rule,
  List<CivilDateTime> additions,
  List<CivilDateTime> exclusions,
  Set<CivilDateTime> retained,
  Map<CivilDateTime, TimedTaskHorizonTiming> singleTiming,
  Map<CivilDateTime, TimedTaskHorizonTiming> futureTiming,
  RecurrenceWorkBudget work,
) {
  final resolver = zone == null ? null : resolverForArtifactLocation(zone);
  ZoneResolution zoned(CivilDateTime value) =>
      resolver!.resolve(value, zoneId: zone!.name);
  TimedValue resolve(CivilDateTime value) {
    work.charge();
    return resolver == null
        ? TimedValue.utc(civilEncoding(value))
        : timedValueForZoneResolution(zoned(value));
  }

  TimedTaskTiming timing(TimedTaskHorizonTiming value) {
    work.charge();
    final due = value.due;
    return resolver == null
        ? TimedTaskTiming(
            start: TimedValue.utc(civilEncoding(value.start)),
            due: due == null ? null : TimedValue.utc(civilEncoding(due)),
            duration: value.duration,
          )
        : timedTaskTimingForArtifact(
            start: zoned(value.start),
            due: due == null ? null : zoned(due),
            duration: value.duration,
            resolver: resolver,
          );
  }

  try {
    final master = timing(masterTiming);
    final originals = _expandTimedMembers(
      master.start!,
      rule,
      additions.map(resolve).toList(),
      exclusions.map(resolve).toSet(),
      UtcWindow(
        start: DateTime.fromMillisecondsSinceEpoch(_startMs, isUtc: true),
        end: DateTime.fromMillisecondsSinceEpoch(_endMs, isUtc: true),
      ),
      resolver,
      work,
    ).toList()..sort();
    if (originals.length > 10000) {
      return (status: 'workLimit', milestones: null);
    }
    if (!originals.map((value) => value.civil).toSet().containsAll(retained)) {
      return (status: 'originalMissing', milestones: null);
    }
    final singles = singleTiming.map((key, raw) => MapEntry(key, timing(raw)));
    final future = futureTiming.map((key, raw) => MapEntry(key, timing(raw)));
    final anchors = future.keys.toList()..sort();
    var nextAnchor = 0;
    var active = master;
    var shift = BigInt.zero;
    final milestones = <String, ({DateTime start, DateTime? due})>{};
    for (final original in originals) {
      work.charge();
      while (nextAnchor < anchors.length &&
          anchors[nextAnchor].compareTo(original.civil) <= 0) {
        final anchor = anchors[nextAnchor++];
        active = future[anchor]!;
        shift =
            utcMicroseconds(civilEncoding(active.start!.civil)) -
            utcMicroseconds(civilEncoding(anchor));
      }
      final single = singles[original.civil];
      final projected = single == null
          ? active.at(
              shift == BigInt.zero
                  ? original
                  : resolve(shiftTimedEventCivil(original.civil, shift)),
            )
          : TimedTaskProjection(single.start!, single.effectiveDue);
      milestones[original.civil.toString()] = (
        start: projected.start.instant,
        due: projected.dueInstant,
      );
    }
    return (status: 'projected', milestones: milestones);
  } on RecurrenceLimitException {
    return (status: 'workLimit', milestones: null);
  } on ZoneCoverageException {
    return (status: 'unknown', milestones: null);
  } on ArgumentError {
    return (status: 'invalidRecurrence', milestones: null);
  }
}

Map<String, Object> _timedTaskHorizonSummary(
  _TimedTaskHorizonProjection projection,
) {
  final values = projection.milestones;
  return {
    'status': projection.status,
    if (values != null) ...{
      'occurrences': values.length,
      'milestoneDigest': sha256
          .convert(
            utf8.encode(
              jsonEncode([
                for (final entry in values.entries)
                  [
                    entry.key,
                    entry.value.start.toIso8601String(),
                    entry.value.due?.toIso8601String(),
                  ],
              ]),
            ),
          )
          .toString(),
    },
  };
}

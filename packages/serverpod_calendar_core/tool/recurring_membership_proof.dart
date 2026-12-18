part of 'compare_timezone_artifacts.dart';

/// Read the artifact pair with the same byte limits as the other proof tools.
Map<String, Object> compareZonedRecurrenceMembershipFiles(
  List<String> paths, {
  required String zoneId,
  required CivilDateTime start,
  required List<CivilDateTime> originals,
  TimedRecurrenceRule? rule,
  List<CivilDateTime> additions = const [],
  List<CivilDateTime> exclusions = const [],
  ZonedRecurringMasterGeometry? masterGeometry,
  ZonedRecurringTimingChanges? timingChanges,
}) {
  if (paths.length != 4) {
    throw const FormatException(
      'Expected exactly two artifacts and manifests.',
    );
  }
  return compareZonedRecurrenceMembership(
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
    originals: originals,
    rule: rule,
    additions: additions,
    exclusions: exclusions,
    masterGeometry: masterGeometry,
    timingChanges: timingChanges,
  );
}

/// Compare known original wall identities for one zoned series. The rule uses
/// the runtime profile. Additions include RDATE and PERIOD start identities.
Map<String, Object> compareZonedRecurrenceMembership({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required String zoneId,
  required CivilDateTime start,
  required List<CivilDateTime> originals,
  TimedRecurrenceRule? rule,
  List<CivilDateTime> additions = const [],
  List<CivilDateTime> exclusions = const [],
  ZonedRecurringMasterGeometry? masterGeometry,
  ZonedRecurringTimingChanges? timingChanges,
}) {
  _availabilityZoneKeys([zoneId]);
  if (timingChanges != null &&
      (masterGeometry == null ||
          timingChanges.singles.length + timingChanges.future.length > 128 ||
          timingChanges.periods.length > 256 ||
          !timingChanges.singles.keys.every(originals.contains) ||
          !timingChanges.future.keys.every(originals.contains) ||
          timingChanges.singles.keys.any(timingChanges.future.containsKey) ||
          timingChanges.periods.entries.any(
            (item) =>
                item.key != item.value.start ||
                !additions.contains(item.key) ||
                (item.value.endExclusive == null &&
                    item.value.duration == null),
          ))) {
    throw const FormatException('Invalid recurring timing change bounds.');
  }
  if (originals.isEmpty ||
      originals.length > 128 ||
      originals.toSet().length != originals.length ||
      additions.length + exclusions.length > 256) {
    throw const FormatException('Invalid recurring membership proof bounds.');
  }
  for (final local in [start, ...originals, ...additions, ...exclusions]) {
    local.date.requireOrdinary();
  }

  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final work = RecurrenceWorkBudget(maxWork: 200000);
  final before = _recurringMembership(
    current.locations[zoneId],
    start,
    rule,
    additions,
    exclusions,
    originals,
    work,
  );
  final after = _recurringMembership(
    candidate.locations[zoneId],
    start,
    rule,
    additions,
    exclusions,
    originals,
    work,
  );
  final beforeInstants = before.instants;
  final afterInstants = after.instants;
  final blocked =
      beforeInstants == null ||
      afterInstants == null ||
      beforeInstants.contains(null) ||
      afterInstants.contains(null);
  return {
    if (masterGeometry != null)
      (timingChanges == null
          ? 'masterGeometry'
          : 'effectiveGeometry'): _recurringGeometryProof(
        masterGeometry,
        timingChanges,
        start,
        originals,
        before,
        after,
        current.locations[zoneId],
        candidate.locations[zoneId],
      ),
    'currentArtifact': {'iana': current.iana, 'sha256': current.digest},
    'candidateArtifact': {'iana': candidate.iana, 'sha256': candidate.digest},
    'profile': 2,
    'zone': zoneId,
    'current': _membershipJson(before, originals),
    'candidate': _membershipJson(after, originals),
    'outcome': blocked
        ? 'blocked'
        : originals.indexed.every(
            (entry) => beforeInstants[entry.$1] == afterInstants[entry.$1],
          )
        ? 'unchanged'
        : 'changed',
  };
}

typedef _MembershipProof = ({String status, List<DateTime?>? instants});

_MembershipProof _recurringMembership(
  tz.Location? zone,
  CivilDateTime start,
  TimedRecurrenceRule? rule,
  List<CivilDateTime> additions,
  List<CivilDateTime> exclusions,
  List<CivilDateTime> originals,
  RecurrenceWorkBudget work,
) {
  if (zone == null) return (status: 'missing', instants: null);
  final resolver = resolverForArtifactLocation(zone);
  TimedValue resolve(CivilDateTime local) {
    work.charge();
    return timedValueForZoneResolution(
      resolver.resolve(local, zoneId: zone.name),
    );
  }

  try {
    final master = resolve(start);
    final targets = originals.map(resolve).toList();
    final explicit = additions.map(resolve).toList();
    final removed = exclusions.map(resolve).toSet();
    final sortedInstants = targets.map((value) => value.instant).toList()
      ..sort();
    final window = UtcWindow(
      start: sortedInstants.first,
      end: sortedInstants.last.add(const Duration(seconds: 1)),
    );
    final members = _expandTimedMembers(
      master,
      rule,
      explicit,
      removed,
      window,
      resolver,
      work,
    );
    return (
      status: 'projected',
      instants: [
        for (final target in targets)
          members.contains(target) ? target.instant : null,
      ],
    );
  } on ZoneCoverageException {
    return (status: 'unknown', instants: null);
  } on RecurrenceLimitException {
    return (status: 'workLimit', instants: null);
  } on ArgumentError {
    return (status: 'invalidRecurrence', instants: null);
  }
}

Set<TimedValue> _expandTimedMembers(
  TimedValue master,
  TimedRecurrenceRule? rule,
  List<TimedValue> additions,
  Set<TimedValue> exclusions,
  UtcWindow window,
  NamedZoneResolver? resolver,
  RecurrenceWorkBudget work,
) {
  final generated = rule == null
      ? [master]
      : resolver == null
      ? TimedRecurrenceGenerator().expand(
          start: master,
          rule: rule,
          window: window,
          maxCandidateWork: work.maxWork,
          maxResults: 10000,
          sharedWorkBudget: work,
        )
      : expandTimedRecurrenceForArtifact(
          start: master,
          rule: rule,
          window: window,
          resolver: resolver,
          maxCandidateWork: work.maxWork,
          maxResults: 10000,
          sharedWorkBudget: work,
        );
  return {...generated, ...additions}..removeAll(exclusions);
}

Map<String, Object> _membershipJson(
  _MembershipProof proof,
  List<CivilDateTime> originals,
) => {
  'status': proof.status,
  if (proof.instants case final instants?)
    'originals': [
      for (final (index, original) in originals.indexed)
        {
          'original': original.toString(),
          'member': instants[index] != null,
          if (instants[index] case final instant?)
            'instant': instant.toIso8601String(),
        },
    ],
};

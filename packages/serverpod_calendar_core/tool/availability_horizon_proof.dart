part of 'compare_timezone_artifacts.dart';

/// Retained timing for one opening, before clipping against the rule envelope.
final class AvailabilityOpeningHorizon {
  const AvailabilityOpeningHorizon({
    required this.start,
    required this.geometry,
    this.zoneId,
    this.rule,
    this.additions = const [],
    this.exclusions = const [],
    this.periods = const {},
    this.singles = const {},
    this.future = const {},
    this.cancelledOriginals = const {},
  });

  final CivilDateTime start;
  final ZonedRecurringMasterGeometry geometry;
  final String? zoneId;
  final TimedRecurrenceRule? rule;
  final List<CivilDateTime> additions;
  final List<CivilDateTime> exclusions;
  final Map<CivilDateTime, ZonedRecurringSpan> periods;
  final Map<CivilDateTime, ZonedRecurringSpan> singles;
  final Map<CivilDateTime, ZonedRecurringSpan> future;

  /// Cancelled originals still need a valid member and retained span.
  final Set<CivilDateTime> cancelledOriginals;
}

/// Read reviewed artifacts for a bounded comparison of one availability rule.
Map<String, Object> compareAvailabilityHorizonFiles(
  List<String> paths, {
  required Map<String, AvailabilityOpeningHorizon> openings,
  Map<String, Object?> envelopeBounds = const {},
}) {
  if (paths.length != 4) {
    throw const FormatException(
      'Expected exactly two artifacts and manifests.',
    );
  }
  return compareAvailabilityHorizon(
    currentBytes: _read(paths[0], _maxArtifactBytes),
    currentToolchain: jsonDecode(
      utf8.decode(_read(paths[1], _maxManifestBytes)),
    ),
    candidateBytes: _read(paths[2], _maxArtifactBytes),
    candidateToolchain: jsonDecode(
      utf8.decode(_read(paths[3], _maxManifestBytes)),
    ),
    openings: openings,
    envelopeBounds: envelopeBounds,
  );
}

/// Compare all openings of one rule using one bounded work budget. The
/// envelope, raw spans and effective opening coverage are separate evidence.
/// Coverage applies cancellations and envelope clipping within one rule.
Map<String, Object> compareAvailabilityHorizon({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required Map<String, AvailabilityOpeningHorizon> openings,
  Map<String, Object?> envelopeBounds = const {},
}) {
  return _projectAvailabilityHorizon(
    _artifact(currentBytes, currentToolchain, 'Current'),
    _artifact(candidateBytes, candidateToolchain, 'Candidate'),
    RecurrenceWorkBudget(maxWork: 200000),
    openings,
    envelopeBounds,
  ).report;
}

typedef _AvailabilityHorizonProjection = ({
  Map<String, Object> report,
  AvailabilityDefinition? current,
  AvailabilityDefinition? candidate,
});

_AvailabilityHorizonProjection _projectAvailabilityHorizon(
  _ReviewedArtifact current,
  _ReviewedArtifact candidate,
  RecurrenceWorkBudget work,
  Map<String, AvailabilityOpeningHorizon> openings,
  Map<String, Object?> envelopeBounds, {
  int priority = 0,
  AvailabilityKind closedKind = AvailabilityKind.unavailable,
}) {
  if (openings.length > 128 ||
      openings.keys.any((id) => id.isEmpty || id.length > 128)) {
    throw const FormatException('Invalid availability opening identities.');
  }

  var editCount = 0;
  for (final opening in openings.values) {
    editCount +=
        {...opening.singles.keys, ...opening.cancelledOriginals}.length +
        opening.future.length;
    if (editCount > 128) {
      throw const FormatException(
        'Too many retained availability opening edits.',
      );
    }
  }

  final envelope = _availabilityGeometryProof(
    {...envelopeBounds, 'kind': 'envelope'},
    current.locations,
    candidate.locations,
  );
  final currentSpans = <String, _RecurringUtcSpan>{};
  final candidateSpans = <String, _RecurringUtcSpan>{};
  final currentOpenings = <UtcWindow>[];
  final candidateOpenings = <UtcWindow>[];

  Map<String, Object> report(
    _RecurringSpanProjection before,
    _RecurringSpanProjection after, {
    String? blockedOpening,
  }) {
    final result = _recurringHorizonReport(
      current: (iana: current.iana, sha256: current.digest),
      candidate: (iana: candidate.iana, sha256: candidate.digest),
      zoneId: null,
      before: before,
      after: after,
    );
    final spanOutcome = result['outcome'];
    final envelopeOutcome = envelope['outcome'];
    return {
      ...result,
      'envelope': envelope,
      'outcome': spanOutcome == 'blocked' || envelopeOutcome == 'blocked'
          ? 'blocked'
          : spanOutcome == 'changed' || envelopeOutcome == 'changed'
          ? 'changed'
          : 'unchanged',
      'blockedOpening': ?blockedOpening,
    };
  }

  for (final id in openings.keys.toList()..sort()) {
    final opening = openings[id]!;
    final zoneId = opening.zoneId;
    final timingChanges = (
      singles: opening.singles,
      future: opening.future,
      periods: opening.periods,
    );
    final retained = _validateRecurringHorizonInputs(
      zoneId,
      opening.start,
      opening.additions,
      opening.exclusions,
      opening.cancelledOriginals.toList(),
      timingChanges,
    );
    if (opening.geometry.duration == null &&
        opening.geometry.endExclusive == null) {
      throw const FormatException('An opening requires an end or duration.');
    }
    _RecurringSpanProjection project(
      tz.Location? location,
      _ZoneProfile? profile,
    ) {
      final result = _projectRecurringHorizon(
        location,
        profile,
        opening.start,
        opening.rule,
        opening.additions,
        opening.exclusions,
        retained,
        opening.geometry,
        timingChanges,
        work,
        utc: zoneId == null,
      );
      final spans = result.spans;
      if (spans == null) return result;
      if (spans.values.any((span) => span.endExclusive == null)) {
        return (status: 'invalidBounds', spans: null);
      }
      return result;
    }

    final currentOpening = project(
      current.locations[zoneId],
      current.zones[zoneId],
    );
    final candidateOpening = zoneId == null
        ? currentOpening
        : project(candidate.locations[zoneId], candidate.zones[zoneId]);
    final before = _limitOpeningSpans(currentOpening, currentSpans.length);
    final after = _limitOpeningSpans(candidateOpening, candidateSpans.length);
    if (before.spans == null || after.spans == null) {
      return (
        report: report(
          (
            status: before.spans == null ? before.status : 'incomplete',
            spans: null,
          ),
          (
            status: after.spans == null ? after.status : 'incomplete',
            spans: null,
          ),
          blockedOpening: id,
        ),
        current: null,
        candidate: null,
      );
    }
    final cancelled = opening.cancelledOriginals
        .map((value) => value.toString())
        .toSet();
    void accumulate(
      Map<String, _RecurringUtcSpan> target,
      List<UtcWindow> effective,
      Map<String, _RecurringUtcSpan> spans,
    ) {
      for (final entry in spans.entries) {
        target[jsonEncode([id, entry.key])] = entry.value;
        if (!cancelled.contains(entry.key)) {
          effective.add(
            UtcWindow(
              start: DateTime.parse(entry.value.start!),
              end: DateTime.parse(entry.value.endExclusive!),
            ),
          );
        }
      }
    }

    accumulate(currentSpans, currentOpenings, before.spans!);
    accumulate(candidateSpans, candidateOpenings, after.spans!);
  }

  if (envelope['outcome'] == 'blocked') {
    return (
      report: report(
        (status: 'envelopeBlocked', spans: null),
        (status: 'envelopeBlocked', spans: null),
      ),
      current: null,
      candidate: null,
    );
  }
  AvailabilityDefinition definition(String side, List<UtcWindow> openings) {
    final projection = envelope[side] as Map<String, Object>;
    DateTime? bound(String key) {
      final value = projection[key];
      return value == null ? null : DateTime.parse(value as String);
    }

    return AvailabilityDefinition(
      start: bound('start'),
      end: bound('endExclusive'),
      priority: priority,
      closedKind: closedKind,
      openings: openings,
    );
  }

  final before = definition('current', currentOpenings);
  final after = definition('candidate', candidateOpenings);
  final currentCoverage = _effectiveOpeningCoverage(before);
  final candidateCoverage = _effectiveOpeningCoverage(after);
  return (
    report: {
      ...report(
        (status: 'projected', spans: currentSpans),
        (status: 'projected', spans: candidateSpans),
      ),
      'openingCoverage': {
        'current': currentCoverage,
        'candidate': candidateCoverage,
        'outcome': currentCoverage['digest'] == candidateCoverage['digest']
            ? 'unchanged'
            : 'changed',
      },
    },
    current: before,
    candidate: after,
  );
}

UtcWindow _availabilityProofWindow() => UtcWindow(
  start: DateTime.fromMillisecondsSinceEpoch(_startMs, isUtc: true),
  end: DateTime.fromMillisecondsSinceEpoch(_endMs, isUtc: true),
);

Map<String, Object> _effectiveOpeningCoverage(
  AvailabilityDefinition definition,
) {
  final intervals = composeAvailability(
    window: _availabilityProofWindow(),
    definitions: [definition],
    fallbackUnavailable: true,
    maxDefinitions: 1,
    maxOpenings: 10000,
    maxOutputIntervals: 20001,
  );
  final open = [
    for (final interval in intervals)
      if (interval.kind == AvailabilityKind.free)
        [
          interval.window.start.toIso8601String(),
          interval.window.end.toIso8601String(),
        ],
  ];
  return {
    'intervals': open.length,
    'digest': sha256.convert(utf8.encode(jsonEncode(open))).toString(),
  };
}

_RecurringSpanProjection _limitOpeningSpans(
  _RecurringSpanProjection projection,
  int existingCount,
) {
  final spans = projection.spans;
  return spans != null && existingCount + spans.length > 10000
      ? (status: 'workLimit', spans: null)
      : projection;
}

part of 'compare_timezone_artifacts.dart';

/// Geometry for occurrences that inherit the master's ordinary timing.
/// A pair of null values describes a point event.
typedef ZonedRecurringMasterGeometry = ({
  CivilDateTime? endExclusive,
  CalendarDuration? duration,
});

typedef ZonedRecurringSpan = ({
  CivilDateTime start,
  CivilDateTime? endExclusive,
  CalendarDuration? duration,
});

/// Explicit timing for selected originals. The geometry is retained even
/// where a cancellation suppresses publication or busy-time contribution.
typedef ZonedRecurringTimingChanges = ({
  Map<CivilDateTime, ZonedRecurringSpan> singles,
  Map<CivilDateTime, ZonedRecurringSpan> future,
  Map<CivilDateTime, ZonedRecurringSpan> periods,
});

Map<String, Object> _recurringGeometryProof(
  ZonedRecurringMasterGeometry template,
  ZonedRecurringTimingChanges? timingChanges,
  CivilDateTime start,
  List<CivilDateTime> originals,
  _MembershipProof before,
  _MembershipProof after,
  tz.Location? current,
  tz.Location? candidate,
) {
  final oldGeometry = _projectRecurringSpans(
    template,
    timingChanges,
    start,
    originals,
    before,
    current,
  );
  final newGeometry = _projectRecurringSpans(
    template,
    timingChanges,
    start,
    originals,
    after,
    candidate,
  );
  return {
    'current': oldGeometry,
    'candidate': newGeometry,
    'outcome':
        oldGeometry['status'] != 'projected' ||
            newGeometry['status'] != 'projected'
        ? 'blocked'
        : jsonEncode(oldGeometry) == jsonEncode(newGeometry)
        ? 'unchanged'
        : 'changed',
  };
}

Map<String, Object> _projectRecurringSpans(
  ZonedRecurringMasterGeometry template,
  ZonedRecurringTimingChanges? timingChanges,
  CivilDateTime start,
  List<CivilDateTime> originals,
  _MembershipProof membership,
  tz.Location? zone,
) {
  final instants = membership.instants;
  if (instants == null) return {'status': membership.status};
  if (instants.contains(null)) return {'status': 'originalMissing'};

  final resolver = resolverForArtifactLocation(zone!);
  ZoneResolution resolve(CivilDateTime value) =>
      resolver.resolve(value, zoneId: zone.name);
  try {
    TimedEventSpan span(ZonedRecurringSpan raw) {
      final end = raw.endExclusive;
      return timedEventSpanForArtifact(
        start: resolve(raw.start),
        end: end == null ? null : resolve(end),
        duration: raw.duration,
        resolver: resolver,
      );
    }

    TimedValue timed(CivilDateTime value) =>
        timedValueForZoneResolution(resolve(value));
    final master = span((
      start: start,
      endExclusive: template.endExclusive,
      duration: template.duration,
    ));
    final singles = timingChanges?.singles.map(
      (key, raw) => MapEntry(key, span(raw)),
    );
    final periods = timingChanges?.periods.map(
      (key, raw) => MapEntry(key, span(raw)),
    );
    final future = [
      for (final entry
          in timingChanges?.future.entries ??
              const <MapEntry<CivilDateTime, ZonedRecurringSpan>>[])
        TimedEventRangeChange(
          originalStart: timed(entry.key),
          replacement: span(entry.value),
        ),
    ]..sort((a, b) => a.originalStart.compareTo(b.originalStart));

    UtcEventSpan effective(CivilDateTime original) {
      final single = singles?[original];
      if (single != null) return single.resolved;
      TimedEventRangeChange? active;
      for (final range in future) {
        if (range.originalStart.civil.compareTo(original) > 0) break;
        active = range;
      }
      if (active == null) {
        return (periods?[original] ?? master).projectAt(timed(original));
      }
      final actual = timed(shiftTimedEventCivil(original, active.civilShift));
      return active.replacement.projectAt(actual);
    }

    return {
      'status': 'projected',
      'originals': [
        for (final original in originals)
          _recurringOriginalSpan(original, effective(original)),
      ],
    };
  } on ZoneCoverageException {
    return {'status': 'unknown'};
  } on ArgumentError {
    return {'status': 'invalidBounds'};
  }
}

Map<String, Object> _recurringOriginalSpan(
  CivilDateTime original,
  UtcEventSpan span,
) => {
  'original': original.toString(),
  'start': span.start.toIso8601String(),
  if (!span.isPoint) 'endExclusive': span.endExclusive.toIso8601String(),
};

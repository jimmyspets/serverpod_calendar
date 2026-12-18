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
  Map<String, Object> project(_MembershipProof membership, tz.Location? zone) {
    final instants = membership.instants;
    if (instants == null) return {'status': membership.status};
    if (instants.contains(null)) return {'status': 'originalMissing'};
    final result = _projectRecurringSpans(
      template,
      timingChanges,
      start,
      originals,
      zone!,
    );
    return {
      'status': result.status,
      if (result.spans case final spans?)
        'originals': [
          for (final entry in spans.entries)
            {
              'original': entry.key,
              'start': entry.value.start!,
              'endExclusive': ?entry.value.endExclusive,
            },
        ],
    };
  }

  final oldGeometry = project(before, current);
  final newGeometry = project(after, candidate);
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

typedef _RecurringUtcSpan = ({String? start, String? endExclusive});
typedef _RecurringSpanProjection = ({
  String status,
  Map<String, _RecurringUtcSpan>? spans,
});

_RecurringSpanProjection _projectRecurringSpans(
  ZonedRecurringMasterGeometry template,
  ZonedRecurringTimingChanges? timingChanges,
  CivilDateTime start,
  List<CivilDateTime> originals,
  tz.Location? zone,
) {
  final resolver = zone == null ? null : resolverForArtifactLocation(zone);
  ZoneResolution resolve(CivilDateTime value) =>
      resolver!.resolve(value, zoneId: zone!.name);
  try {
    TimedEventSpan span(ZonedRecurringSpan raw) {
      final end = raw.endExclusive;
      if (resolver == null) {
        return TimedEventSpan(
          start: TimedValue.utc(civilEncoding(raw.start)),
          end: end == null ? null : TimedValue.utcEnd(civilEncoding(end)),
          duration: raw.duration,
        );
      }
      return timedEventSpanForArtifact(
        start: resolve(raw.start),
        end: end == null ? null : resolve(end),
        duration: raw.duration,
        resolver: resolver,
      );
    }

    TimedValue timed(CivilDateTime value) => resolver == null
        ? TimedValue.utc(civilEncoding(value))
        : timedValueForZoneResolution(resolve(value));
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

    final spans = <String, _RecurringUtcSpan>{};
    for (final original in originals) {
      final result = effective(original);
      spans[original.toString()] = (
        start: result.start.toIso8601String(),
        endExclusive: result.isPoint
            ? null
            : result.endExclusive.toIso8601String(),
      );
    }
    return (status: 'projected', spans: spans);
  } on ZoneCoverageException {
    return (status: 'unknown', spans: null);
  } on ArgumentError {
    return (status: 'invalidBounds', spans: null);
  }
}

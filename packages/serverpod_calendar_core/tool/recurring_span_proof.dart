part of 'compare_timezone_artifacts.dart';

/// Geometry for occurrences that inherit the master's ordinary timing.
/// A pair of null values describes a point event.
typedef ZonedRecurringMasterGeometry = ({
  CivilDateTime? endExclusive,
  CalendarDuration? duration,
});

Map<String, Object> _recurringMasterGeometryProof(
  ZonedRecurringMasterGeometry template,
  CivilDateTime start,
  List<CivilDateTime> originals,
  _MembershipProof before,
  _MembershipProof after,
  tz.Location? current,
  tz.Location? candidate,
) {
  final oldGeometry = _projectRecurringMaster(
    template,
    start,
    originals,
    before,
    current,
  );
  final newGeometry = _projectRecurringMaster(
    template,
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

Map<String, Object> _projectRecurringMaster(
  ZonedRecurringMasterGeometry template,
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
    final end = template.endExclusive;
    final span = timedEventSpanForArtifact(
      start: resolve(start),
      end: end == null ? null : resolve(end),
      duration: template.duration,
      resolver: resolver,
    );
    return {
      'status': 'projected',
      'originals': [
        for (final original in originals)
          _recurringOriginalSpan(
            original,
            span.projectAt(timedValueForZoneResolution(resolve(original))),
          ),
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

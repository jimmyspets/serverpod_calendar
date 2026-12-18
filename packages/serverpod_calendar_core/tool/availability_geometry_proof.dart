part of 'compare_timezone_artifacts.dart';

List<Object?> _availabilityGeometryInputs(Object? input) {
  if (input is! List || input.length > 64) {
    throw const FormatException('Invalid availability geometry proof list.');
  }
  return input;
}

typedef _AvailabilityBound = ({CivilDateTime local, String? zone});

_AvailabilityBound _geometryBound(Object? input, {required bool exclusiveEnd}) {
  if (input is! Map ||
      input.keys.any((key) => key != 'local' && key != 'zone')) {
    throw const FormatException('Invalid availability geometry bound.');
  }
  return (
    local: _zonedProofLocal(input['local'], exclusiveEnd: exclusiveEnd),
    zone: input.containsKey('zone')
        ? _availabilityZoneKeys([input['zone']]).single
        : null,
  );
}

Map<String, Object> _availabilityGeometryProof(
  Object? input,
  Map<String, tz.Location> current,
  Map<String, tz.Location> candidate,
) {
  if (input is! Map ||
      input.keys.any(
        (key) => !{'kind', 'start', 'endExclusive', 'duration'}.contains(key),
      ) ||
      (input['kind'] != 'envelope' && input['kind'] != 'opening') ||
      (input.containsKey('duration') &&
          (!input.containsKey('start') || input.containsKey('endExclusive')))) {
    throw const FormatException('Invalid availability geometry fields.');
  }
  final start = input.containsKey('start')
      ? _geometryBound(input['start'], exclusiveEnd: false)
      : null;
  final end = input.containsKey('endExclusive')
      ? _geometryBound(input['endExclusive'], exclusiveEnd: true)
      : null;
  final duration = input.containsKey('duration')
      ? _zonedProofDuration(input['duration'])
      : null;
  if (input['kind'] == 'opening' &&
      (start == null ||
          (end == null && duration == null) ||
          (end != null && end.zone != start.zone))) {
    throw const FormatException('Invalid non-recurring opening geometry.');
  }
  final before = _projectAvailability(start, end, duration, current);
  final after = _projectAvailability(start, end, duration, candidate);
  return {
    'current': _zonedProjectionJson(before),
    'candidate': _zonedProjectionJson(after),
    'outcome': before.status != 'projected' || after.status != 'projected'
        ? 'blocked'
        : before == after
        ? 'unchanged'
        : 'changed',
  };
}

_ZonedProjection _projectAvailability(
  _AvailabilityBound? start,
  _AvailabilityBound? end,
  CalendarDuration? duration,
  Map<String, tz.Location> locations,
) {
  for (final key in [start?.zone, end?.zone]) {
    if (key != null && !locations.containsKey(key)) {
      return (status: 'missing', start: null, end: null);
    }
  }
  DateTime resolve(_AvailabilityBound value) {
    final local = value.local;
    final zone = value.zone;
    return zone == null
        ? DateTime.utc(
            local.date.year,
            local.date.month,
            local.date.day,
            local.hour,
            local.minute,
            local.second,
          )
        : resolverForArtifactLocation(locations[zone]!)
              .resolve(local, zoneId: zone)
              .instant;
  }

  try {
    final from = start == null ? null : resolve(start);
    var to = end == null ? null : resolve(end);
    if (duration != null) {
      final zone = start!.zone;
      to = zone == null
          ? TimedValue.utcEnd(duration.addToUtc(from!)).instant
          : duration.addToZoned(
              start.local,
              zoneId: zone,
              resolver: resolverForArtifactLocation(locations[zone]!),
            );
    }
    if (from != null && to != null && !to.isAfter(from)) {
      return (status: 'invalidBounds', start: null, end: null);
    }
    return (status: 'projected', start: from, end: to);
  } on ZoneCoverageException {
    return (status: 'unknown', start: null, end: null);
  } on ArgumentError {
    return (status: 'invalidBounds', start: null, end: null);
  }
}

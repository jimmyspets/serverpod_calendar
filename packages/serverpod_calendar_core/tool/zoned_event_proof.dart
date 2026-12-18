part of 'compare_timezone_artifacts.dart';

List<Object?> _zonedEventInputs(Object? input) {
  if (input is! List || input.length > 64) {
    throw const FormatException('Invalid zoned event proof list.');
  }
  return input;
}

CivilDateTime _zonedProofLocal(Object? input, {required bool exclusiveEnd}) {
  if (input is! String ||
      input.length != 15 ||
      !RegExp(r'^[0-9]{8}T[0-9]{6}$').hasMatch(input)) {
    throw const FormatException('Invalid zoned event wall time.');
  }
  try {
    return CivilDateTime(
      date: _bookingDate(input.substring(0, 8), exclusiveEnd: exclusiveEnd),
      hour: int.parse(input.substring(9, 11)),
      minute: int.parse(input.substring(11, 13)),
      second: int.parse(input.substring(13, 15)),
    );
  } on ArgumentError {
    throw const FormatException('Invalid zoned event wall time.');
  }
}

CalendarDuration _zonedProofDuration(Object? input) {
  const units = {'weeks', 'days', 'hours', 'minutes', 'seconds'};
  if (input is! Map ||
      input.length > units.length ||
      input.entries.any((e) => !units.contains(e.key) || e.value is! int)) {
    throw const FormatException('Invalid zoned event duration.');
  }
  try {
    int amount(String unit) => input[unit] as int? ?? 0;
    final duration = CalendarDuration(
      weeks: amount('weeks'),
      days: amount('days'),
      hours: amount('hours'),
      minutes: amount('minutes'),
      seconds: amount('seconds'),
    );
    if (duration.isZero) {
      throw const FormatException('Invalid zoned event duration.');
    }
    return duration;
  } on ArgumentError {
    throw const FormatException('Invalid zoned event duration.');
  }
}

Map<String, Object> _zonedEventProof(
  Object? input,
  Map<String, tz.Location> current,
  Map<String, tz.Location> candidate,
) {
  if (input is! Map ||
      input.keys.any(
        (key) => !{'zone', 'start', 'endExclusive', 'duration'}.contains(key),
      ) ||
      (input.containsKey('endExclusive') && input.containsKey('duration'))) {
    throw const FormatException('Invalid zoned event proof fields.');
  }
  final key = _availabilityZoneKeys([input['zone']]).single;
  final start = _zonedProofLocal(input['start'], exclusiveEnd: false);
  final end = input.containsKey('endExclusive')
      ? _zonedProofLocal(input['endExclusive'], exclusiveEnd: true)
      : null;
  final duration = input.containsKey('duration')
      ? _zonedProofDuration(input['duration'])
      : null;
  final previous = _projectZonedEvent(start, end, duration, current[key]);
  final next = _projectZonedEvent(start, end, duration, candidate[key]);
  return {
    'current': _zonedProjectionJson(previous),
    'candidate': _zonedProjectionJson(next),
    'outcome': previous.start == null || next.start == null
        ? 'blocked'
        : previous == next
        ? 'unchanged'
        : 'changed',
  };
}

typedef _ZonedProjection = ({String status, DateTime? start, DateTime? end});

_ZonedProjection _projectZonedEvent(
  CivilDateTime start,
  CivilDateTime? end,
  CalendarDuration? duration,
  tz.Location? zone,
) {
  if (zone == null) return (status: 'missing', start: null, end: null);
  final resolver = resolverForArtifactLocation(zone);
  try {
    final from = resolver.resolve(start, zoneId: zone.name).instant;
    final to = end != null
        ? resolver.resolve(end, zoneId: zone.name).instant
        : duration?.addToZoned(start, zoneId: zone.name, resolver: resolver);
    if (to == null) return (status: 'point', start: from, end: null);
    if (!to.isAfter(from)) {
      return (status: 'invalidBounds', start: null, end: null);
    }
    return (status: 'projected', start: from, end: to);
  } on ZoneCoverageException {
    return (status: 'unknown', start: null, end: null);
  } on ArgumentError {
    return (status: 'invalidBounds', start: null, end: null);
  }
}

Map<String, Object> _zonedProjectionJson(_ZonedProjection projection) => {
  'status': projection.status,
  if (projection.start case final start?) 'start': start.toIso8601String(),
  if (projection.end case final end?) 'endExclusive': end.toIso8601String(),
};

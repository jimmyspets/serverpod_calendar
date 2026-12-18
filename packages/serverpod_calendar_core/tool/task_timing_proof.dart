part of 'compare_timezone_artifacts.dart';

List<Object?> _taskTimingInputs(Object? input) {
  if (input is! List || input.length > 64) {
    throw const FormatException('Invalid task timing proof list.');
  }
  return input;
}

Map<String, Object> _taskTimingProof(
  Object? input,
  Map<String, tz.Location> current,
  Map<String, tz.Location> candidate,
) {
  if (input is! Map ||
      input.keys.any(
        (key) => !{'zone', 'start', 'due', 'duration'}.contains(key),
      ) ||
      (input.containsKey('due') && input.containsKey('duration')) ||
      (input.containsKey('duration') && !input.containsKey('start')) ||
      (!input.containsKey('start') && !input.containsKey('due'))) {
    throw const FormatException('Invalid task timing proof fields.');
  }
  final duration = input.containsKey('duration')
      ? _zonedProofDuration(input['duration'])
      : null;
  if (!input.containsKey('zone')) {
    try {
      final timing = DateTaskTiming(
        start: input.containsKey('start')
            ? _bookingDate(input['start'], exclusiveEnd: false)
            : null,
        due: input.containsKey('due')
            ? _bookingDate(input['due'], exclusiveEnd: false)
            : null,
        duration: duration,
      );
      final projection = {
        'status': 'civil',
        if (timing.start case final start?) 'start': start.toString(),
        if (timing.effectiveDue case final due?) 'due': due.toString(),
      };
      return {
        'current': projection,
        'candidate': projection,
        'outcome': 'unchanged',
      };
    } on ArgumentError {
      throw const FormatException('Invalid DATE task timing.');
    }
  }

  final zone = _availabilityZoneKeys([input['zone']]).single;
  final start = input.containsKey('start')
      ? _zonedProofLocal(input['start'], exclusiveEnd: false)
      : null;
  final due = input.containsKey('due')
      ? _zonedProofLocal(input['due'], exclusiveEnd: false)
      : null;
  final before = _projectZonedTask(start, due, duration, current[zone]);
  final after = _projectZonedTask(start, due, duration, candidate[zone]);
  return {
    'current': _taskProjectionJson(before),
    'candidate': _taskProjectionJson(after),
    'outcome': before.status != 'projected' || after.status != 'projected'
        ? 'blocked'
        : before == after
        ? 'unchanged'
        : 'changed',
  };
}

typedef _TaskProjection = ({String status, DateTime? start, DateTime? due});

_TaskProjection _projectZonedTask(
  CivilDateTime? start,
  CivilDateTime? due,
  CalendarDuration? duration,
  tz.Location? zone,
) {
  if (zone == null) return (status: 'missing', start: null, due: null);
  final resolver = resolverForArtifactLocation(zone);
  try {
    final from = start == null
        ? null
        : resolver.resolve(start, zoneId: zone.name).instant;
    final to = due == null
        ? duration?.addToZoned(start!, zoneId: zone.name, resolver: resolver)
        : resolver.resolve(due, zoneId: zone.name).instant;
    if (to != null) {
      resolver.localAt(to, zoneId: zone.name).date.requireOrdinary('due');
      if (from != null && !to.isAfter(from)) {
        return (status: 'invalidBounds', start: null, due: null);
      }
    }
    return (status: 'projected', start: from, due: to);
  } on ZoneCoverageException {
    return (status: 'unknown', start: null, due: null);
  } on ArgumentError {
    return (status: 'invalidBounds', start: null, due: null);
  }
}

Map<String, Object> _taskProjectionJson(_TaskProjection projection) => {
  'status': projection.status,
  if (projection.start case final start?) 'start': start.toIso8601String(),
  if (projection.due case final due?) 'due': due.toIso8601String(),
};

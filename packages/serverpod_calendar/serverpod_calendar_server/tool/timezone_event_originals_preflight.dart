part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveOriginalsPage(
  Object? page,
  List<String> paths, {
  required bool tasks,
  required bool spans,
  required bool horizon,
}) {
  final idKey = tasks ? 'taskId' : 'eventId';
  final revisionKey = tasks ? 'taskRevision' : 'eventRevision';
  final cursorKey = tasks ? 'afterTask' : 'afterEvent';
  const counters = [
    'generation',
    'scopeId',
    'scopeRevision',
    'preparationRevision',
  ];
  if (page is! Map ||
      !_isUuid(page['upgradeId']) ||
      page['proofKind'] !=
          (horizon
              ? (tasks ? 'recurringDateTaskHorizon' : 'recurringEventHorizon')
              : spans
              ? 'effectiveEventSpans'
              : null) ||
      (page[cursorKey] != null && !_isUuid(page[cursorKey])) ||
      !counters.every((key) => _validCounter(page[key]))) {
    throw const FormatException(
      'Invalid recurring membership proof page identity.',
    );
  }
  final items = page['items'];
  if (items is! List || items.length > 1) {
    throw const FormatException(
      'Invalid recurring membership proof page size.',
    );
  }
  final entries = <Map<String, Object?>>[];
  if (items.isEmpty) {
    if (page['nextAfter'] != null) {
      throw const FormatException(
        'Invalid recurring membership proof continuation.',
      );
    }
    _requireRecurringArtifacts(page, compareTimezoneArtifactFiles(paths));
  } else {
    final item = items.single;
    if (item is! Map ||
        !_isUuid(item[idKey]) ||
        !_validCounter(item[revisionKey]) ||
        !_isDigest(item['inputDigest'])) {
      throw const FormatException(
        'Invalid recurring membership proof reference.',
      );
    }
    final id = item[idKey] as String;
    final after = page[cursorKey] as String?;
    if ((after != null && id.compareTo(after) <= 0) ||
        (page['nextAfter'] != null && page['nextAfter'] != id)) {
      throw const FormatException(
        'Invalid recurring membership proof continuation.',
      );
    }
    final encoded = item['recurrenceJson'];
    if (encoded is! String || encoded.length > 98304) {
      throw const FormatException('Invalid recurring membership proof input.');
    }
    final bytes = utf8.encode(encoded);
    if (bytes.length > 98304 ||
        sha256.convert(bytes).toString() != item['inputDigest']) {
      throw const FormatException(
        'Recurring membership input digest does not match.',
      );
    }

    final decoded = jsonDecode(encoded);
    final dateHorizon =
        horizon &&
        decoded is Map &&
        decoded['master'] is Map &&
        (decoded['master'] as Map)['kind'] == 'date';
    final taskHorizon = tasks && horizon;
    final (series, blocker) = taskHorizon || dateHorizon
        ? (null, null)
        : tasks
        ? _decodeTaskOriginals(decoded)
        : _decodeEventOriginals(decoded, fullHorizon: horizon);
    if (spans) {
      entries.add({
        idKey: id,
        revisionKey: item[revisionKey],
        'inputDigest': item['inputDigest'],
        ...(taskHorizon
            ? _proveDateTaskHorizon(page, decoded, paths)
            : dateHorizon
            ? _proveDateEventHorizon(page, decoded, paths)
            : _proveStoredEventSpans(
                page,
                decoded,
                series,
                blocker,
                paths,
                horizon: horizon,
              )),
      });
    } else {
      final result = series == null
          ? compareTimezoneArtifactFiles(paths)
          : compareZonedRecurrenceMembershipFiles(
              paths,
              zoneId: series.zone!,
              start: series.start,
              originals: series.originals,
              rule: series.rule,
              additions: series.additions,
              exclusions: series.exclusions,
            );
      _requireRecurringArtifacts(page, result);
      entries.add({
        idKey: id,
        revisionKey: item[revisionKey],
        'inputDigest': item['inputDigest'],
        'outcome': series == null ? 'blocked' : result['outcome'],
        if (series == null)
          'reason': blocker
        else
          'membership': {
            'zone': result['zone'],
            'current': result['current'],
            'candidate': result['candidate'],
          },
      });
    }
  }
  return {
    for (final key in [
      'upgradeId',
      ...counters,
      'current',
      'candidate',
      'profile',
      cursorKey,
      'nextAfter',
    ])
      key: page[key],
    if (spans) 'proofKind': page['proofKind'],
    'entries': entries,
  };
}

void _requireRecurringArtifacts(Map page, Map<String, Object> report) {
  if (!_sameArtifact(
        page['current'],
        report['currentArtifact'] ?? report['current'],
      ) ||
      !_sameArtifact(
        page['candidate'],
        report['candidateArtifact'] ?? report['candidate'],
      ) ||
      page['profile'] != report['profile']) {
    throw const FormatException(
      'Recurring membership proof artifacts do not match the page.',
    );
  }
}

typedef _EventOriginalSeries = ({
  String? zone,
  CivilDateTime start,
  TimedRecurrenceRule? rule,
  List<CivilDateTime> originals,
  List<CivilDateTime> additions,
  List<CivilDateTime> exclusions,
});

(_EventOriginalSeries?, String?) _decodeEventOriginals(
  Object? decoded, {
  bool fullHorizon = false,
}) {
  const invalid = (null, 'invalidRecurringEventInput');
  if (decoded is! Map ||
      decoded['originals'] is! List ||
      decoded['periodStarts'] is! List) {
    return invalid;
  }
  try {
    final master = CalendarEventTiming.fromJson(
      decoded['master'] as Map<String, dynamic>,
    );
    final zone = master.zoneId;
    if (zone == null
        ? !fullHorizon || master.kind != CalendarEventTimeKind.utc
        : master.kind != CalendarEventTimeKind.zoned ||
              zone.length > 255 ||
              _zoneKey.firstMatch(zone)?.end != zone.length) {
      return invalid;
    }
    CivilDateTime original(CalendarEventTiming timing) =>
        _storedOriginal(timing, zone);

    CalendarEventTiming readTiming(Object? value) =>
        CalendarEventTiming.fromJson(value as Map<String, dynamic>);

    final recurrenceJson = decoded['recurrence'] as Map<String, dynamic>?;
    final recurrence = recurrenceJson == null
        ? null
        : CalendarEventRecurrence.fromJson(recurrenceJson);
    final inclusions = recurrence?.inclusions ?? const [];
    final exclusions = recurrence?.exclusions ?? const [];
    final periods = decoded['periodStarts'] as List;
    final anchors = decoded['originals'] as List;
    if (anchors.length > 256 ||
        inclusions.length + exclusions.length + periods.length > 256) {
      return (null, 'recurringEventInputLimit');
    }
    final originals = anchors.map(readTiming).map(original).toSet().toList();
    if (originals.isEmpty && !fullHorizon) return (null, 'noRetainedOriginals');
    if (originals.length > (fullHorizon ? 256 : 128)) {
      return (null, 'recurringEventInputLimit');
    }
    return (
      (
        zone: zone,
        start: original(master),
        rule: eventTimedRule(recurrence?.rule),
        originals: originals,
        additions: [
          ...inclusions.map(original),
          ...periods.map(readTiming).map(original),
        ],
        exclusions: exclusions.map(original).toList(),
      ),
      null,
    );
  } on ArgumentError {
    return invalid;
  } on FormatException {
    return invalid;
  } on TypeError {
    return invalid;
  }
}

(_EventOriginalSeries?, String?) _decodeTaskOriginals(Object? decoded) {
  const invalid = (null, 'invalidRecurringTaskInput');
  if (decoded is! Map) return invalid;
  if (decoded['overLimit'] == true) return (null, 'recurringTaskInputLimit');
  final dependencies = decoded['dependencies'];
  if (dependencies is! List || dependencies.length > 256) return invalid;
  if (decoded['recurrence'] == null) return invalid;
  final originals = <Object?>[];
  try {
    for (final dependency in dependencies) {
      if (dependency is! Map) return invalid;
      final raw = dependency['original'];
      _taskDependencyOriginal(dependency);
      originals.add(raw);
    }
    final (series, reason) = _decodeEventOriginals({
      ...decoded,
      'originals': originals,
    });
    return (
      series,
      switch (reason) {
        'invalidRecurringEventInput' => 'invalidRecurringTaskInput',
        'recurringEventInputLimit' => 'recurringTaskInputLimit',
        _ => reason,
      },
    );
  } on ArgumentError {
    return invalid;
  } on FormatException {
    return invalid;
  } on TypeError {
    return invalid;
  }
}

CivilDateTime _storedOriginal(CalendarEventTiming timing, String? zone) {
  final kind = zone == null
      ? CalendarEventTimeKind.utc
      : CalendarEventTimeKind.zoned;
  if (timing.kind != kind ||
      timing.zoneId != zone ||
      timing.end != null ||
      timing.duration != null) {
    throw ArgumentError(
      'Original identity requires the exact master profile.',
    );
  }
  final value = timing.start;
  return CivilDateTime(
    date: CalendarDate(
      year: value.year,
      month: value.month,
      day: value.day,
    ),
    hour: value.hour,
    minute: value.minute,
    second: value.second,
    microsecond: value.microsecond,
  );
}

CalendarEventTiming _taskDependencyOriginal(Map dependency) {
  final raw = dependency['original'];
  final original = CalendarEventTiming.fromJson(
    raw as Map<String, dynamic>,
  );
  switch (dependency['family']) {
    case 'occurrence':
    case 'history':
      if (!_validCounter(dependency['reference']) ||
          dependency['key'] != encodeTaskOriginalKey(original)) {
        throw ArgumentError('Invalid retained task original.');
      }
    case 'cutoff':
      if (dependency['reference'] != 0 || dependency['key'] != null) {
        throw ArgumentError('Invalid retained task original.');
      }
    default:
      throw ArgumentError('Invalid retained task original.');
  }
  return original;
}

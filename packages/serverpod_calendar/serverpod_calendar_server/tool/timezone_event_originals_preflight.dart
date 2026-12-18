part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveEventOriginalsPage(
  Object? page,
  List<String> paths,
) {
  const counters = [
    'generation',
    'scopeId',
    'scopeRevision',
    'preparationRevision',
  ];
  if (page is! Map ||
      !_isUuid(page['upgradeId']) ||
      (page['afterEvent'] != null && !_isUuid(page['afterEvent'])) ||
      !counters.every((key) => _validCounter(page[key]))) {
    throw const FormatException('Invalid recurring event proof page identity.');
  }
  final items = page['items'];
  if (items is! List || items.length > 1) {
    throw const FormatException('Invalid recurring event proof page size.');
  }
  final entries = <Map<String, Object?>>[];
  if (items.isEmpty) {
    if (page['nextAfter'] != null) {
      throw const FormatException(
        'Invalid recurring event proof continuation.',
      );
    }
    _requireRecurringArtifacts(page, compareTimezoneArtifactFiles(paths));
  } else {
    final item = items.single;
    if (item is! Map ||
        !_isUuid(item['eventId']) ||
        !_validCounter(item['eventRevision']) ||
        !_isDigest(item['inputDigest'])) {
      throw const FormatException('Invalid recurring event proof reference.');
    }
    final id = item['eventId'] as String;
    final after = page['afterEvent'] as String?;
    if ((after != null && id.compareTo(after) <= 0) ||
        (page['nextAfter'] != null && page['nextAfter'] != id)) {
      throw const FormatException(
        'Invalid recurring event proof continuation.',
      );
    }
    final encoded = item['recurrenceJson'];
    if (encoded is! String || encoded.length > 98304) {
      throw const FormatException('Invalid recurring event proof input.');
    }
    final bytes = utf8.encode(encoded);
    if (bytes.length > 98304 ||
        sha256.convert(bytes).toString() != item['inputDigest']) {
      throw const FormatException(
        'Recurring event input digest does not match.',
      );
    }

    final (series, blocker) = _decodeEventOriginals(jsonDecode(encoded));
    final result = series == null
        ? compareTimezoneArtifactFiles(paths)
        : compareZonedRecurrenceMembershipFiles(
            paths,
            zoneId: series.zone,
            start: series.start,
            originals: series.originals,
            rule: series.rule,
            additions: series.additions,
            exclusions: series.exclusions,
          );
    _requireRecurringArtifacts(page, result);
    entries.add({
      'eventId': id,
      'eventRevision': item['eventRevision'],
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
  return {
    for (final key in [
      'upgradeId',
      ...counters,
      'current',
      'candidate',
      'profile',
      'afterEvent',
      'nextAfter',
    ])
      key: page[key],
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
      'Recurring event proof artifacts do not match the page.',
    );
  }
}

typedef _EventOriginalSeries = ({
  String zone,
  CivilDateTime start,
  TimedRecurrenceRule? rule,
  List<CivilDateTime> originals,
  List<CivilDateTime> additions,
  List<CivilDateTime> exclusions,
});

(_EventOriginalSeries?, String?) _decodeEventOriginals(Object? decoded) {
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
    if (zone == null ||
        zone.length > 255 ||
        _zoneKey.firstMatch(zone)?.end != zone.length) {
      return invalid;
    }
    CivilDateTime original(CalendarEventTiming timing) {
      if (timing.kind != CalendarEventTimeKind.zoned ||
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
    if (originals.isEmpty) return (null, 'noRetainedOriginals');
    if (originals.length > 128) return (null, 'recurringEventInputLimit');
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

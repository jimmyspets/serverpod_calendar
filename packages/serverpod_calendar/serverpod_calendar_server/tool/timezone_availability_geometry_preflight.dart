part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveAvailabilityPage(
  Object? page,
  Map<String, Object> Function(List<Object?>) compare, {
  List<String>? horizonPaths,
}) {
  const identity = [
    'upgradeId',
    'generation',
    'scopeId',
    'scopeRevision',
    'preparationRevision',
    'profile',
    'current',
    'candidate',
    'afterRule',
    'nextAfter',
  ];
  if (page is! Map ||
      !_isUuid(page['upgradeId']) ||
      (page['afterRule'] != null && !_isUuid(page['afterRule'])) ||
      !identity.sublist(1, 5).every((key) => _validCounter(page[key]))) {
    throw const FormatException('Invalid availability proof page identity.');
  }
  final items = page['items'];
  if (items is! List || items.length > 1) {
    throw const FormatException('Invalid availability proof page size.');
  }
  final rule = items.firstOrNull;
  final inputs = <Map<String, Object>>[];
  final keys = <String>[];
  String? blocker;
  Object? decoded;
  if (items.isNotEmpty) {
    if (rule is! Map ||
        !_isUuid(rule['ruleId']) ||
        !_validCounter(rule['ruleRevision']) ||
        !_isDigest(rule['inputDigest'])) {
      throw const FormatException('Invalid availability proof reference.');
    }
    final id = rule['ruleId'] as String;
    final after = page['afterRule'] as String?;
    if (after != null && id.compareTo(after) <= 0 ||
        page['nextAfter'] != null && page['nextAfter'] != id) {
      throw const FormatException('Invalid availability proof continuation.');
    }
    final encoded = rule['geometryJson'];
    if (encoded is! String || encoded.length > 65536) {
      throw const FormatException('Invalid availability geometry input.');
    }
    final bytes = utf8.encode(encoded);
    if (bytes.length > 65536 ||
        sha256.convert(bytes).toString() != rule['inputDigest']) {
      throw const FormatException(
        'Availability geometry input digest does not match.',
      );
    }
    decoded = jsonDecode(encoded);
    if (horizonPaths == null) {
      blocker = _availabilityInputs(decoded, inputs, keys);
    }
  } else if (page['nextAfter'] != null) {
    throw const FormatException('Invalid availability proof continuation.');
  }
  if (horizonPaths != null) {
    final result = _proveAvailabilityHorizon(
      page,
      decoded,
      horizonPaths,
      hasRule: rule != null,
    );
    return {
      for (final key in identity) key: page[key],
      'entries': [
        if (rule is Map)
          {
            'ruleId': rule['ruleId'],
            'ruleRevision': rule['ruleRevision'],
            'inputDigest': rule['inputDigest'],
            ...result,
          },
      ],
    };
  }
  final projections = <Map>[];
  // A stored definition can contain 128 openings plus its validity envelope.
  // Keep the artifact comparator's shared 64-input bound on each call.
  for (var offset = 0; offset == 0 || offset < inputs.length; offset += 64) {
    final batch = blocker == null
        ? inputs.skip(offset).take(64).toList()
        : <Object?>[];
    final report = compare(batch);
    if (!_sameArtifact(page['current'], report['current']) ||
        !_sameArtifact(page['candidate'], report['candidate']) ||
        page['profile'] != report['profile']) {
      throw const FormatException(
        'Availability proof artifacts do not match the page.',
      );
    }
    final projected = report['availabilityGeometryProjections'];
    if (projected is! List ||
        projected.length != batch.length ||
        projected.any((value) => value is! Map)) {
      throw const FormatException('Incomplete availability projection report.');
    }
    projections.addAll(projected.cast<Map>());
    if (blocker != null) break;
  }
  return {
    for (final key in identity) key: page[key],
    'entries': [
      if (rule is Map)
        {
          'ruleId': rule['ruleId'],
          'ruleRevision': rule['ruleRevision'],
          'inputDigest': rule['inputDigest'],
          'outcome':
              blocker != null ||
                  projections.any((item) => item['outcome'] == 'blocked')
              ? 'blocked'
              : projections.any((item) => item['outcome'] == 'changed')
              ? 'changed'
              : 'unchanged',
          'reason': ?blocker,
          if (blocker == null) ...{
            'envelope': projections.first,
            'openings': [
              for (final (index, key) in keys.indexed)
                {'uid': key, 'geometry': projections[index + 1]},
            ],
          },
        },
    ],
  };
}

String? _availabilityInputs(
  Object? decoded,
  List<Map<String, Object>> inputs,
  List<String> keys,
) {
  if (decoded is! Map ||
      decoded.containsKey('proofKind') ||
      decoded['hasOverrides'] is! bool ||
      decoded['openings'] is! List ||
      (decoded['openings'] as List).length > 128) {
    return 'invalidAvailabilityGeometry';
  }
  final openings = decoded['openings'] as List;
  if (decoded['hasOverrides'] == true) return 'openingOverrides';
  if (openings.any((item) => item is Map && item['hasRecurrence'] == true)) {
    return 'openingRecurrence';
  }
  try {
    inputs.add({'kind': 'envelope', ..._availabilityEnvelope(decoded)});
    final seen = <String>{};
    for (final opening in openings) {
      if (opening is! Map ||
          !_isUuid(opening['uid']) ||
          !seen.add(opening['uid'] as String) ||
          opening['hasRecurrence'] != false) {
        return 'invalidAvailabilityGeometry';
      }
      final timing = CalendarEventTiming.fromJson(
        opening['timing'] as Map<String, dynamic>,
      );
      final end = timing.end;
      inputs.add(
        _availabilitySpan(
          'opening',
          _availabilityBound(timing, timing.start),
          end == null ? null : _availabilityBound(timing, end, exclusive: true),
          timing.duration,
        ),
      );
      keys.add(opening['uid'] as String);
    }
    return null;
  } on ArgumentError {
    return 'invalidAvailabilityGeometry';
  } on FormatException {
    return 'invalidAvailabilityGeometry';
  } on TypeError {
    return 'invalidAvailabilityGeometry';
  }
}

Map<String, Object> _availabilityEnvelope(Map decoded) {
  Map<String, Object>? bound(Object? raw, {bool exclusive = false}) {
    if (raw == null) return null;
    final timing = CalendarEventTiming.fromJson(raw as Map<String, dynamic>);
    if (timing.end != null || timing.duration != null) {
      throw ArgumentError(
        'Availability envelope requires an individual bound.',
      );
    }
    return _availabilityBound(timing, timing.start, exclusive: exclusive);
  }

  final from = bound(decoded['validFrom']);
  final until = bound(decoded['validUntil'], exclusive: true);
  final rawDuration = decoded['validDuration'] as Map<String, dynamic>?;
  final duration = rawDuration == null
      ? null
      : CalendarEventDuration.fromJson(rawDuration);
  return _availabilitySpan('envelope', from, until, duration)..remove('kind');
}

Map<String, Object> _availabilitySpan(
  String kind,
  Map<String, Object>? start,
  Map<String, Object>? end,
  CalendarEventDuration? rawDuration,
) {
  final duration = rawDuration == null
      ? null
      : CalendarDuration(
          weeks: rawDuration.weeks,
          days: rawDuration.days,
          hours: rawDuration.hours,
          minutes: rawDuration.minutes,
          seconds: rawDuration.seconds,
          microsecond: rawDuration.microsecond,
        );
  if (duration != null && (duration.isZero || start == null || end != null) ||
      kind == 'opening' && end == null && duration == null) {
    throw ArgumentError('Invalid availability span.');
  }
  return {
    'kind': kind,
    'start': ?start,
    'endExclusive': ?end,
    if (duration != null)
      'duration': {
        'weeks': duration.weeks,
        'days': duration.days,
        'hours': duration.hours,
        'minutes': duration.minutes,
        'seconds': duration.seconds,
      },
  };
}

Map<String, Object> _availabilityBound(
  CalendarEventTiming timing,
  CalendarEventCivil value, {
  bool exclusive = false,
}) {
  final zone = timing.zoneId;
  if (timing.kind == CalendarEventTimeKind.date ||
      timing.kind == CalendarEventTimeKind.utc && zone != null ||
      timing.kind == CalendarEventTimeKind.zoned &&
          (zone == null ||
              zone.length > 255 ||
              _zoneKey.firstMatch(zone)?.end != zone.length)) {
    throw ArgumentError('Invalid availability time profile.');
  }
  return {'local': _wall(value, exclusive: exclusive), 'zone': ?zone};
}

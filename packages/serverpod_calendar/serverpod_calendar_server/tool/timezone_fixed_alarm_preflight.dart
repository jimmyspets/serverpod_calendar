part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveFixedAlarm(Object? page, List<String> paths) {
  if (page is! Map ||
      page['fixedAlarmInputJson'] is! String ||
      !_isDigest(page['fixedAlarmInputDigest'])) {
    throw const FormatException('Invalid fixed alarm proof page.');
  }
  final encoded = page['fixedAlarmInputJson'] as String;
  if (encoded.length > 32768) {
    throw const FormatException('Fixed alarm proof input exceeds its limit.');
  }
  final bytes = utf8.encode(encoded);
  if (bytes.length > 32768 ||
      sha256.convert(bytes).toString() != page['fixedAlarmInputDigest']) {
    throw const FormatException('Fixed alarm proof input digest mismatch.');
  }
  final input = jsonDecode(encoded);
  if (input is! Map || input['firingEvidence'] is! Map) {
    throw const FormatException('Invalid fixed alarm firing identity.');
  }
  final firing = input['firingEvidence'] as Map;
  const counters = [
    'generation',
    'scopeId',
    'scopeRevision',
    'preparationRevision',
  ];
  const digests = [
    'deliveryInputDigest',
    'alarmInputDigest',
    'planInputDigest',
    'firingInputDigest',
  ];
  if (!_isUuid(firing['upgradeId']) ||
      !_isUuid(firing['deliveryId']) ||
      !_isUuid(firing['alarmId']) ||
      firing['family'] != 'alarmFiring' ||
      !counters.every((key) => _validCounter(firing[key])) ||
      !digests.every((key) => _isDigest(firing[key]))) {
    throw const FormatException('Invalid fixed alarm evidence identity.');
  }

  final artifacts = RetainedSourceZoneProof.files(paths);
  requireCompiledCurrentArtifact(artifacts);
  final expected = artifacts.artifactIdentity;
  if (!_sameArtifact(firing['currentArtifact'], expected['currentArtifact']) ||
      !_sameArtifact(
        firing['candidateArtifact'],
        expected['candidateArtifact'],
      ) ||
      firing['profile'] != expected['profile']) {
    throw const FormatException('Fixed alarm proof artifacts do not match.');
  }
  final identity = {
    ...expected,
    for (final key in [
      'upgradeId',
      'deliveryId',
      'alarmId',
      ...counters,
      ...digests,
    ])
      key: firing[key],
    'fixedAlarmInputDigest': page['fixedAlarmInputDigest'],
  };
  Map<String, Object?> blocked(String reason) => {
    ...identity,
    'outcome': 'blocked',
    'reason': reason,
  };

  try {
    final due = _alarmProofInstant(input['dueAt']);
    final expires = _alarmProofInstant(input['expiresAt']);
    if (!expires.isAfter(due)) return blocked('invalidFiringWindow');
    final ordinal = input['repeatOrdinal'];
    final revision = input['snoozeRevision'];
    if (ordinal is! int || ordinal < 0 || revision is! int || revision < 0) {
      return blocked('invalidFiringIdentity');
    }
    switch (firing['timingRequirement']) {
      case 'absoluteTriggerProofRequired':
        if (input['kind'] != 'automatic' ||
            input['originalKey'] != 'item' ||
            revision != 0) {
          return blocked('invalidFiringIdentity');
        }
        final definition = CalendarAlarmDefinition.fromJson(
          input['definition'] as Map<String, dynamic>,
        );
        final timing = alarmTiming(definition);
        final projected = timing.resolveUndatedTask();
        if (ordinal >= projected.length || projected[ordinal] != due) {
          return blocked('absoluteTriggerMismatch');
        }
      case 'fixedSnoozeProofRequired':
        if (input['kind'] != 'snooze' ||
            ordinal != 0 ||
            revision < 1 ||
            !_isDigest(firing['actionInputDigest']) ||
            input['actionSnoozeRevision'] != revision ||
            _alarmProofInstant(input['actionSnoozeAt']) != due) {
          return blocked('snoozeActionMismatch');
        }
      default:
        return blocked('unsupportedFixedAlarm');
    }
    return {...identity, 'outcome': 'fixedTimingMatches'};
  } on ArgumentError {
    return blocked('invalidFixedAlarm');
  } on FormatException {
    return blocked('invalidFixedAlarm');
  } on TypeError {
    return blocked('invalidFixedAlarm');
  }
}

DateTime _alarmProofInstant(Object? value) {
  if (value is! String) {
    throw const FormatException('Invalid fixed alarm instant.');
  }
  final instant = DateTime.parse(value);
  TimedValue.utc(instant);
  return instant;
}

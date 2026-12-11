part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveRelativeAlarm(
  Object? page,
  List<String> paths, {
  required bool candidate,
}) {
  if (page is! Map ||
      page['relativeAlarmInputJson'] is! String ||
      !_isDigest(page['relativeAlarmInputDigest'])) {
    throw const FormatException('Invalid relative alarm proof page.');
  }
  final encoded = page['relativeAlarmInputJson'] as String;
  if (encoded.length > 1048576) {
    throw const FormatException(
      'Relative alarm proof input exceeds its limit.',
    );
  }
  final bytes = utf8.encode(encoded);
  if (bytes.length > 1048576 ||
      sha256.convert(bytes).toString() != page['relativeAlarmInputDigest']) {
    throw const FormatException('Relative alarm proof input digest mismatch.');
  }
  final input = jsonDecode(encoded);
  if (input is! Map || input['firingEvidence'] is! Map) {
    throw const FormatException('Invalid relative alarm firing identity.');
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
      firing['timingRequirement'] != 'relativeTriggerProofRequired' ||
      !counters.every((key) => _validCounter(firing[key])) ||
      !digests.every((key) => _isDigest(firing[key]))) {
    throw const FormatException('Invalid relative alarm evidence identity.');
  }

  final artifacts = RetainedSourceZoneProof.files(paths);
  if (candidate) {
    requireCompiledCandidateArtifact(artifacts);
  } else {
    requireCompiledCurrentArtifact(artifacts);
  }
  final expected = artifacts.artifactIdentity;
  if (!_sameArtifact(firing['currentArtifact'], expected['currentArtifact']) ||
      !_sameArtifact(
        firing['candidateArtifact'],
        expected['candidateArtifact'],
      ) ||
      firing['profile'] != expected['profile']) {
    throw const FormatException('Relative alarm proof artifacts do not match.');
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
    'validatedArtifact': candidate ? 'candidate' : 'current',
    'relativeAlarmInputDigest': page['relativeAlarmInputDigest'],
  };
  Map<String, Object?> blocked(String reason) => {
    ...identity,
    'outcome': 'blocked',
    'reason': reason,
  };

  final parent = input['parent'];
  if (parent is! Map || !_validCounter(parent['revision'])) {
    return blocked('parentUnavailable');
  }
  final ordinal = input['repeatOrdinal'];
  if (ordinal is! int ||
      ordinal < 0 ||
      ordinal > 100 ||
      input['snoozeRevision'] != 0) {
    return blocked('invalidFiringIdentity');
  }
  try {
    final due = _alarmProofInstant(input['dueAt']);
    final definition = CalendarAlarmDefinition.fromJson(
      input['definition'] as Map<String, dynamic>,
    );
    final timing = alarmTiming(definition);
    if (timing.offset == null) return blocked('invalidRelativeAlarm');
    final String originalKey;
    final String digest;
    final List<DateTime> projected;
    if (input['parentKind'] == 'event') {
      final content = validateEventContent(
        CalendarEventContent.fromJson(
          parent['content'] as Map<String, dynamic>,
        ),
      );
      final overrides = validateEventOverrides(
        content,
        parent['overrides'] == null
            ? null
            : CalendarEventTimingOverrides.fromJson(
                parent['overrides'] as Map<String, dynamic>,
              ),
      );
      if (content.recurrence != null ||
          (content.periods?.isNotEmpty ?? false) ||
          overrides != null) {
        return blocked('unsupportedRelativeParent');
      }
      if (content.status == CalendarEventStatus.cancelled) {
        return blocked('parentInactive');
      }
      digest = eventAlarmTimingDigest(definition, content, overrides);
      originalKey = encodeTaskOriginalKey(content.timing);
      final (date, timed) = validateEventTiming(content.timing);
      projected = date == null
          ? timing.resolveTimedEvent(timed!)
          : timing.resolveDateEvent(date);
    } else if (input['parentKind'] == 'task') {
      final content = validateTaskContent(
        CalendarTaskContent.fromJson(parent['content'] as Map<String, dynamic>),
      );
      if (content.recurrence != null ||
          parent['hasOccurrences'] != false ||
          parent['cancelledFrom'] != null ||
          content.timing.kind == CalendarTaskTimeKind.undated ||
          (content.timing.kind != CalendarTaskTimeKind.date &&
              content.timing.start == null)) {
        return blocked('unsupportedRelativeParent');
      }
      final progress = validateTaskProgress(
        CalendarTaskProgress.fromJson(
          parent['progress'] as Map<String, dynamic>,
        ),
      );
      if (progress.status == CalendarTaskStatus.completed ||
          progress.status == CalendarTaskStatus.cancelled ||
          progress.percentComplete == 100 ||
          progress.completedAt != null) {
        return blocked('parentInactive');
      }
      digest = taskAlarmTimingDigest(
        definition,
        content,
        progress,
        null,
        const [],
      );
      originalKey = 'item';
      // The non-recurring branch resolves its one anchor without scanning this window.
      projected = taskAlarmCandidates(
        content,
        const [],
        timing,
        UtcWindow(start: DateTime.utc(1970), end: DateTime.utc(2100)),
      ).map((value) => value.dueAt).toList();
    } else {
      return blocked('unsupportedRelativeParent');
    }
    if (digest != input['planTimingDigest']) {
      return blocked('planTimingChanged');
    }
    if (input['originalKey'] != originalKey || ordinal >= projected.length) {
      return blocked('invalidFiringIdentity');
    }
    final matches = projected[ordinal] == due;
    if (!matches && !candidate) return blocked('retainedDueMismatch');
    return {
      ...identity,
      'outcome': matches ? 'timingMatches' : 'timingChanged',
    };
  } on ArgumentError {
    return blocked('invalidRelativeAlarm');
  } on FormatException {
    return blocked('invalidRelativeAlarm');
  } on TypeError {
    return blocked('invalidRelativeAlarm');
  } on ZoneCoverageException {
    return blocked('invalidRelativeAlarm');
  } on RecurrenceLimitException {
    return blocked('relativeWorkLimit');
  }
}

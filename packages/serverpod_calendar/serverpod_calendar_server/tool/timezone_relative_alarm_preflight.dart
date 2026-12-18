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
    final DateTime? projectedDue;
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
      if (content.status == CalendarEventStatus.cancelled) {
        return blocked('parentInactive');
      }
      final digest = eventAlarmTimingDigest(definition, content, overrides);
      if (digest != input['planTimingDigest']) {
        return blocked('planTimingChanged');
      }
      projectedDue = _relativeEventDue(
        content,
        overrides,
        timing,
        due,
        input['originalKey'],
        ordinal,
      );
    } else if (input['parentKind'] == 'task') {
      final content = validateTaskContent(
        CalendarTaskContent.fromJson(parent['content'] as Map<String, dynamic>),
      );
      final recurring = content.recurrence != null;
      if (parent['hasOccurrences'] != false ||
          (!recurring && parent['cancelledFrom'] != null) ||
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
      final cutoff = parent['cancelledFrom'] == null
          ? null
          : CalendarEventTiming.fromJson(
              parent['cancelledFrom'] as Map<String, dynamic>,
            );
      final digest = taskAlarmTimingDigest(
        definition,
        content,
        progress,
        cutoff,
        const [],
      );
      if (digest != input['planTimingDigest']) {
        return blocked('planTimingChanged');
      }
      final candidates = taskAlarmCandidates(
        content,
        const [],
        timing,
        _relativeAlarmAnchors(
          timing,
          due,
          lookback: recurring && timing.anchor == AlarmAnchor.end
              ? taskAlarmEndLookback(content, const [])
              : Duration.zero,
        ),
        cancelledFrom: cutoff,
      );
      projectedDue = _matchingRelativeDue(
        candidates,
        input['originalKey'],
        ordinal,
      );
    } else {
      return blocked('unsupportedRelativeParent');
    }
    if (projectedDue == null) return blocked('retainedFiringNotProjected');
    final matches = projectedDue == due;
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

DateTime? _relativeEventDue(
  CalendarEventContent content,
  CalendarEventTimingOverrides? overrides,
  AlarmTiming timing,
  DateTime retainedDue,
  Object? originalKey,
  int ordinal,
) {
  if (content.recurrence == null &&
      (content.periods?.isEmpty ?? true) &&
      overrides == null) {
    if (originalKey != encodeTaskOriginalKey(content.timing)) return null;
    final (date, timed) = validateEventTiming(content.timing);
    final projected = date == null
        ? timing.resolveTimedEvent(timed!)
        : timing.resolveDateEvent(date);
    return ordinal < projected.length ? projected[ordinal] : null;
  }

  return _matchingRelativeDue(
    eventAlarmCandidates(
      content,
      overrides,
      timing,
      _relativeAlarmAnchors(timing, retainedDue),
    ),
    originalKey,
    ordinal,
  );
}

UtcWindow _relativeAlarmAnchors(
  AlarmTiming timing,
  DateTime retainedDue, {
  Duration lookback = Duration.zero,
}) {
  // A bounded window around the saved due instant allows offset changes.
  // Exhausting this window without the exact identity cannot prove equivalence.
  final first = DateTime.utc(1970);
  final last = DateTime.utc(2100);
  final lower = retainedDue.subtract(const Duration(days: 2));
  final upper = retainedDue.add(const Duration(days: 2, seconds: 1));
  return alarmAnchorWindow(
    timing,
    UtcWindow(
      start: lower.isBefore(first) ? first : lower,
      end: upper.isAfter(last) ? last : upper,
    ),
    endLookback: lookback,
  );
}

DateTime? _matchingRelativeDue(
  Iterable<AlarmFiringCandidate> candidates,
  Object? originalKey,
  int ordinal,
) {
  DateTime? projected;
  for (final firing in candidates) {
    if (firing.originalKey == originalKey && firing.repeatOrdinal == ordinal) {
      if (projected != null) return null;
      projected = firing.dueAt;
    }
  }
  return projected;
}

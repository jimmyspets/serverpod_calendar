part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveAlarmPlan(
  Object? page,
  List<String> paths, {
  required bool candidate,
}) {
  if (page is! Map ||
      page['alarmPlanInputJson'] is! String ||
      !_isDigest(page['alarmPlanInputDigest'])) {
    throw const FormatException('Invalid alarm plan proof page.');
  }
  final encoded = page['alarmPlanInputJson'] as String;
  if (encoded.length > 1048576) {
    throw const FormatException('Alarm plan proof input exceeds its limit.');
  }
  final bytes = utf8.encode(encoded);
  if (bytes.length > 1048576 ||
      sha256.convert(bytes).toString() != page['alarmPlanInputDigest']) {
    throw const FormatException('Alarm plan proof input digest mismatch.');
  }
  final input = jsonDecode(encoded);
  if (input is! Map || input['planEvidence'] is! Map) {
    throw const FormatException('Invalid alarm plan proof identity.');
  }
  final plan = input['planEvidence'] as Map;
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
    'pendingFiringDigest',
  ];
  if (!_isUuid(plan['upgradeId']) ||
      !_isUuid(plan['deliveryId']) ||
      !_isUuid(plan['alarmId']) ||
      plan['family'] != 'alarmPlan' ||
      plan['rebuildRequirement'] != 'candidatePlanProofRequired' ||
      !counters.every((key) => _validCounter(plan[key])) ||
      !digests.every((key) => _isDigest(plan[key]))) {
    throw const FormatException('Invalid alarm plan evidence identity.');
  }

  final artifacts = RetainedSourceZoneProof.files(paths);
  if (candidate) {
    requireCompiledCandidateArtifact(artifacts);
  } else {
    requireCompiledCurrentArtifact(artifacts);
  }
  final expected = artifacts.artifactIdentity;
  if (!_sameArtifact(plan['currentArtifact'], expected['currentArtifact']) ||
      !_sameArtifact(
        plan['candidateArtifact'],
        expected['candidateArtifact'],
      ) ||
      plan['profile'] != expected['profile']) {
    throw const FormatException('Alarm plan proof artifacts do not match.');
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
      key: plan[key],
    'validatedArtifact': candidate ? 'candidate' : 'current',
    'alarmPlanInputDigest': page['alarmPlanInputDigest'],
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
  try {
    final windowStart = _alarmProofInstant(input['windowStart']);
    final windowEnd = DateTime.parse(input['windowEnd'] as String);
    TimedValue.utcEnd(windowEnd);
    if (!windowEnd.isAfter(windowStart) ||
        windowEnd.difference(windowStart) > const Duration(days: 31)) {
      return blocked('planWindowLimit');
    }
    final window = UtcWindow(start: windowStart, end: windowEnd);
    final definition = CalendarAlarmDefinition.fromJson(
      input['definition'] as Map<String, dynamic>,
    );
    final timing = alarmTiming(definition);
    final Iterable<AlarmFiringCandidate> candidates;
    if (input['parentKind'] == 'event') {
      final (content, overrides) = _alarmEventSource(parent);
      if (!alarmEventAnchorCompatible(definition, content.timing)) {
        return blocked('incompatiblePlanAnchor');
      }
      if (eventAlarmTimingDigest(definition, content, overrides) !=
          input['planTimingDigest']) {
        return blocked('planTimingChanged');
      }
      candidates = eventAlarmCandidates(
        content,
        overrides,
        timing,
        alarmAnchorWindow(timing, window),
      );
    } else if (input['parentKind'] == 'task') {
      final (content, progress, cutoff, records) = _alarmTaskSource(
        parent,
        input['parentId'],
      );
      if (!alarmTaskAnchorCompatible(definition, content.timing)) {
        return blocked('incompatiblePlanAnchor');
      }
      if (taskAlarmTimingDigest(
            definition,
            content,
            progress,
            cutoff,
            records,
          ) !=
          input['planTimingDigest']) {
        return blocked('planTimingChanged');
      }
      final lookback =
          timing.anchor == AlarmAnchor.end && content.recurrence != null
          ? taskAlarmEndLookback(content, records)
          : Duration.zero;
      candidates = taskAlarmCandidates(
        content,
        records,
        timing,
        alarmAnchorWindow(timing, window, endLookback: lookback),
        cancelledFrom: cutoff,
      );
    } else {
      return blocked('parentUnavailable');
    }

    var scanned = 0;
    final retained = <AlarmFiringCandidate>[];
    final seen = <(String, int)>{};
    for (final value in candidates) {
      if (++scanned > 100000) return blocked('planWorkLimit');
      if (!window.contains(value.dueAt)) {
        continue;
      }
      if (retained.length >= 10000) return blocked('planWorkLimit');
      if (!seen.add((value.originalKey, value.repeatOrdinal))) {
        return blocked('duplicateFiringIdentity');
      }
      retained.add(value);
    }
    retained.sort((a, b) {
      final byKey = a.originalKey.compareTo(b.originalKey);
      return byKey == 0 ? a.repeatOrdinal.compareTo(b.repeatOrdinal) : byKey;
    });
    final digest = sha256
        .convert(
          utf8.encode(
            jsonEncode([
              for (final value in retained)
                [
                  value.originalKey,
                  value.repeatOrdinal,
                  value.dueAt.toIso8601String(),
                ],
            ]),
          ),
        )
        .toString();
    return {
      ...identity,
      'outcome': 'projected',
      'projectedCount': retained.length,
      'projectionDigest': digest,
    };
  } on _AlarmPlanProofBlocker catch (error) {
    return blocked(error.reason);
  } on CalendarException catch (error) {
    return blocked(
      error.code == CalendarFailureCode.limitExceeded
          ? 'planWorkLimit'
          : 'invalidAlarmPlan',
    );
  } on ArgumentError {
    return blocked('invalidAlarmPlan');
  } on FormatException {
    return blocked('invalidAlarmPlan');
  } on TypeError {
    return blocked('invalidAlarmPlan');
  } on ZoneCoverageException {
    return blocked('invalidAlarmPlan');
  } on RecurrenceLimitException {
    return blocked('planWorkLimit');
  }
}

part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveAvailabilityHorizon(
  Map page,
  Object? decoded,
  List<String> paths, {
  required bool hasRule,
}) {
  Map<String, Object?> blocked(String reason) {
    _requireRecurringArtifacts(page, compareTimezoneArtifactFiles(paths));
    return {'outcome': 'blocked', 'reason': reason};
  }

  final AvailabilityRuleHorizon input;
  try {
    input = hasRule
        ? _decodeAvailabilityRule(decoded)
        : const AvailabilityRuleHorizon(openings: {});
  } on ArgumentError {
    return blocked(_availabilityRuleFailure(decoded));
  } on FormatException {
    return blocked(_availabilityRuleFailure(decoded));
  } on TypeError {
    return blocked(_availabilityRuleFailure(decoded));
  }

  final result = compareAvailabilityHorizonFiles(
    paths,
    openings: input.openings,
    envelopeBounds: input.envelopeBounds,
  );
  _requireRecurringArtifacts(page, result);
  return {
    ..._storedHorizonSummary(result),
    'envelope': result['envelope'],
    if (result.containsKey('openingCoverage'))
      'openingCoverage': result['openingCoverage'],
    if (result.containsKey('blockedOpening'))
      'blockedOpening': result['blockedOpening'],
  };
}

String _availabilityRuleFailure(Object? decoded) =>
    decoded is Map &&
        decoded['proofKind'] == 'availabilityHorizonCoverage' &&
        decoded['hasOverrides'] == true
    ? 'invalidOpeningOverrides'
    : 'invalidAvailabilityHorizon';

AvailabilityRuleHorizon _decodeAvailabilityRule(
  Object? decoded, {
  int priority = 0,
  AvailabilityKind closedKind = AvailabilityKind.unavailable,
}) {
  final openings = <String, AvailabilityOpeningHorizon>{};
  if (decoded is! Map ||
      decoded['proofKind'] != 'availabilityHorizonCoverage' ||
      decoded['hasOverrides'] is! bool ||
      decoded['openings'] is! List ||
      (decoded['openings'] as List).length > 128) {
    throw const FormatException('Invalid availability horizon inputs.');
  }
  final hasEdits = decoded['hasOverrides'] == true;
  final envelope = _availabilityEnvelope(decoded);
  final edits = <String, Map>{};
  if (hasEdits) {
    final rows = decoded['openingEdits'] as List;
    if (rows.isEmpty || rows.length > 128) {
      throw const FormatException(
        'Invalid availability horizon openings or edits.',
      );
    }
    for (final raw in rows) {
      final row = raw as Map;
      final uid = row['openingUid'];
      if (!_isUuid(uid) || edits.containsKey(uid)) {
        throw const FormatException(
          'Invalid availability horizon openings or edits.',
        );
      }
      edits[uid as String] = row;
    }
  }
  var editCount = 0;
  for (final row in decoded['openings'] as List) {
    final opening = row as Map;
    final uid = opening['uid'];
    if (!_isUuid(uid) || openings.containsKey(uid)) {
      throw const FormatException(
        'Invalid availability horizon openings or edits.',
      );
    }
    final id = uid as String;
    final result = _storedAvailabilityOpening(opening, edits.remove(id));
    editCount +=
        {...result.singles.keys, ...result.cancelledOriginals}.length +
        result.future.length;
    if (editCount > 128) {
      throw const FormatException(
        'Invalid availability horizon openings or edits.',
      );
    }
    openings[id] = result;
  }
  if (edits.isNotEmpty) {
    throw const FormatException(
      'Invalid availability horizon openings or edits.',
    );
  }
  return AvailabilityRuleHorizon(
    openings: openings,
    envelopeBounds: envelope,
    priority: priority,
    closedKind: closedKind,
  );
}

AvailabilityOpeningHorizon _storedAvailabilityOpening(Map opening, Map? edits) {
  CalendarEventTiming timing(Object? input) =>
      CalendarEventTiming.fromJson(input as Map<String, dynamic>);

  final masterTiming = timing(opening['timing']);
  final zone = masterTiming.zoneId;
  final master = _storedTimedSpan(masterTiming, zone);
  final rawRecurrence = opening['recurrence'] as Map<String, dynamic>?;
  final recurrence = rawRecurrence == null
      ? null
      : CalendarEventRecurrence.fromJson(rawRecurrence);
  final rawPeriods = opening['periods'] as List? ?? const [];
  final inclusions = recurrence?.inclusions ?? const [];
  final exclusions = recurrence?.exclusions ?? const [];
  if (inclusions.length + exclusions.length + rawPeriods.length > 256 ||
      (master.endExclusive == null && master.duration == null) ||
      master.duration?.isZero == true ||
      (opening['hasRecurrence'] !=
          (recurrence != null || rawPeriods.isNotEmpty))) {
    throw const FormatException('Invalid availability opening inputs.');
  }
  final periods = <CivilDateTime, ZonedRecurringSpan>{};
  for (final raw in rawPeriods) {
    final period = _storedTimedSpan(timing(raw), zone);
    if (periods.containsKey(period.start) ||
        (period.endExclusive == null && period.duration == null) ||
        period.duration?.isZero == true) {
      throw const FormatException('Invalid availability opening period.');
    }
    periods[period.start] = period;
  }

  final singles = <CivilDateTime, ZonedRecurringSpan>{};
  final future = <CivilDateTime, ZonedRecurringSpan>{};
  final cancelled = <CivilDateTime>{};
  if (edits != null) {
    final rawSingles = edits['singles'] as List? ?? const [];
    final rawFuture = edits['future'] as List? ?? const [];
    if (edits['hasInvalidShape'] != false ||
        edits['hasCutoff'] != false ||
        rawSingles.length + rawFuture.length == 0 ||
        rawSingles.length + rawFuture.length > 128) {
      throw const FormatException('Invalid availability opening edits.');
    }
    final anchors = <CivilDateTime>{};
    CivilDateTime anchor(Map row) {
      final original = _storedOriginal(timing(row['originalStart']), zone);
      if (row['hasDependentContent'] != false || !anchors.add(original)) {
        throw const FormatException(
          'Invalid availability opening edit anchor.',
        );
      }
      return original;
    }

    ZonedRecurringSpan replacement(Object? raw) {
      final span = _storedTimedSpan(timing(raw), zone);
      if ((span.endExclusive == null && span.duration == null) ||
          span.duration?.isZero == true) {
        throw const FormatException(
          'Invalid availability opening replacement.',
        );
      }
      return span;
    }

    for (final raw in rawSingles) {
      final row = raw as Map;
      final original = anchor(row);
      final isCancelled = row['cancelled'];
      final rawReplacement = row['replacement'];
      if (isCancelled is! bool || (!isCancelled && rawReplacement == null)) {
        throw const FormatException(
          'Invalid single availability opening edit.',
        );
      }
      if (isCancelled) cancelled.add(original);
      if (rawReplacement != null) {
        singles[original] = replacement(rawReplacement);
      }
    }
    for (final raw in rawFuture) {
      final row = raw as Map;
      future[anchor(row)] = replacement(row['replacement']);
    }
  }

  return AvailabilityOpeningHorizon(
    start: master.start,
    geometry: (endExclusive: master.endExclusive, duration: master.duration),
    zoneId: zone,
    rule: eventTimedRule(recurrence?.rule),
    additions: [
      for (final value in inclusions) _storedOriginal(value, zone),
      ...periods.keys,
    ],
    exclusions: [for (final value in exclusions) _storedOriginal(value, zone)],
    periods: periods,
    singles: singles,
    future: future,
    cancelledOriginals: cancelled,
  );
}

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

  final openings = <String, AvailabilityOpeningHorizon>{};
  var envelope = <String, Object>{};
  if (hasRule) {
    if (decoded is! Map ||
        decoded['proofKind'] != 'availabilityHorizon' ||
        decoded['hasOverrides'] is! bool ||
        decoded['openings'] is! List ||
        (decoded['openings'] as List).length > 128) {
      return blocked('invalidAvailabilityHorizon');
    }
    if (decoded['hasOverrides'] == true) return blocked('openingOverrides');
    try {
      envelope = _availabilityEnvelope(decoded);
      for (final row in decoded['openings'] as List) {
        final opening = row as Map;
        final uid = opening['uid'];
        if (!_isUuid(uid) || openings.containsKey(uid)) {
          return blocked('invalidAvailabilityHorizon');
        }
        openings[uid as String] = _storedAvailabilityOpening(opening);
      }
    } on ArgumentError {
      return blocked('invalidAvailabilityHorizon');
    } on FormatException {
      return blocked('invalidAvailabilityHorizon');
    } on TypeError {
      return blocked('invalidAvailabilityHorizon');
    }
  }

  final result = compareAvailabilityHorizonFiles(
    paths,
    openings: openings,
    envelopeBounds: envelope,
  );
  _requireRecurringArtifacts(page, result);
  return {
    ..._storedHorizonSummary(result),
    'envelope': result['envelope'],
    if (result.containsKey('blockedOpening'))
      'blockedOpening': result['blockedOpening'],
  };
}

AvailabilityOpeningHorizon _storedAvailabilityOpening(Map opening) {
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
  );
}

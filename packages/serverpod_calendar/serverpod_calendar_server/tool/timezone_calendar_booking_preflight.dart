part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveCalendarBooking(
  Object? page,
  List<String> paths, {
  required bool overlaps,
}) {
  final (request, input, report) = _decodeCalendarProofPage(page);

  final (events, failure) = _decodeCalendarBookingInputs(input);
  if (failure != null) {
    _requireRecurringArtifacts(request, compareTimezoneArtifactFiles(paths));
    return {...report, ...failure};
  }

  final compared = overlaps
      ? compareCalendarBookingOverlapsFiles(paths, events: events)
      : compareCalendarBookingCoverageFiles(paths, events: events);
  _requireRecurringArtifacts(request, compared);
  return {
    ...report,
    for (final key in [
      'outcome',
      'reason',
      'blockedEvent',
      'changedBookingEvents',
      'currentPairs',
      'candidatePairs',
      'changedPairs',
    ])
      if (compared.containsKey(key)) key: compared[key],
    if (!overlaps && compared['outcome'] != 'blocked')
      'partition': {
        'current': compared['current'],
        'candidate': compared['candidate'],
      },
  };
}

(Map<String, BookingHorizon>, Map<String, Object>?)
_decodeCalendarBookingInputs(Map input) {
  (Map<String, BookingHorizon>, Map<String, Object>) blocked(
    String reason, {
    String? event,
  }) => (
    {},
    {
      'outcome': 'blocked',
      'reason': reason,
      'blockedEvent': ?event,
    },
  );

  final zone = input['availabilityZone'];
  final rawEvents = input['events'];
  if (rawEvents is! List ||
      rawEvents.length > 256 ||
      zone is! String ||
      zone.length > 255 ||
      _zoneKey.firstMatch(zone)?.end != zone.length) {
    throw const FormatException('Invalid calendar booking input.');
  }
  if (input['inputBlocker'] case final String reason
      when {
            'sourceLimit',
            'unavailableEvent',
            'invalidEventInputs',
            'inputLimit',
          }.contains(reason) &&
          rawEvents.isEmpty) {
    return blocked(reason);
  }
  if (input['inputBlocker'] != null) {
    throw const FormatException('Invalid calendar booking input blocker.');
  }
  final events = <String, BookingHorizon>{};
  final ids = <String>{};
  for (final raw in rawEvents) {
    if (raw is! Map ||
        !_isUuid(raw['eventId']) ||
        !_validCounter(raw['eventRevision']) ||
        !ids.add(raw['eventId'] as String)) {
      throw const FormatException('Invalid calendar booking event identity.');
    }
    final id = raw['eventId'] as String;
    try {
      final status = BookingHorizonStatus.values.byName(
        raw['status'] as String,
      );
      if (!{'opaque', 'transparent'}.contains(raw['transparency'])) {
        return blocked('invalidEventInputs', event: id);
      }
      if (status == BookingHorizonStatus.cancelled ||
          raw['transparency'] == 'transparent') {
        continue;
      }
      events[id] = _decodeBooking(raw, zone, status);
    } on ArgumentError {
      return blocked('invalidEventInputs', event: id);
    } on FormatException {
      return blocked('invalidEventInputs', event: id);
    } on TypeError {
      return blocked('invalidEventInputs', event: id);
    }
  }

  return (events, null);
}

BookingHorizon _decodeBooking(
  Map raw,
  String zone,
  BookingHorizonStatus status,
) {
  CalendarEventTiming timing(Object? input) =>
      CalendarEventTiming.fromJson(input as Map<String, dynamic>);

  final master = raw['timing'] as Map<String, dynamic>;
  final periods = raw['periods'] as List? ?? const [];
  final singles = raw['singles'] as List;
  final future = raw['future'] as List;
  final cutoff = raw['cancelledFrom'];
  if (periods.length > 256 ||
      singles.length + future.length + (cutoff == null ? 0 : 1) > 128) {
    throw const FormatException(
      'Calendar booking recurrence inputs exceed their bound.',
    );
  }
  final anchors = <CalendarEventTiming>{};
  final cancelled = <CalendarEventTiming>[];
  for (final source in singles) {
    final row = source as Map;
    if (row['cancelled'] is! bool) {
      throw const FormatException('Invalid calendar booking cancellation.');
    }
    final original = timing(row['original']);
    if (!anchors.add(original)) {
      throw const FormatException('Duplicate calendar booking original.');
    }
    if (row['cancelled'] == true) cancelled.add(original);
  }
  for (final source in future) {
    final row = source as Map;
    if (!anchors.add(timing(row['original'])) || row['timing'] == null) {
      throw const FormatException('Invalid calendar booking future edit.');
    }
  }

  final profile = master['kind'];
  final proof = {
    'master': {...master}
      ..remove('end')
      ..remove('duration'),
    'masterTiming': master,
    'recurrence': raw['recurrence'],
    'periodStarts': [
      for (final period in periods)
        {...period as Map<String, dynamic>}
          ..remove('end')
          ..remove('duration'),
    ],
    'periodTimings': periods,
    'originals': [
      for (final value in anchors) value.toJson(),
      ?cutoff,
    ],
    'singleTimings': [
      for (final item in singles.cast<Map>())
        if (item['timing'] != null) item,
    ],
    'futureTimings': future,
    'availabilityZone': zone,
  };
  if (profile == 'date') {
    final series = _decodeDateHorizon(proof);
    if (series == null) {
      throw const FormatException('Invalid calendar DATE booking.');
    }
    CalendarDate original(CalendarEventTiming value) =>
        validateEventTiming(value).$1!.start;
    return DateBookingHorizon(
      availabilityZone: zone,
      master: series.master,
      recurrence: series.recurrence,
      singles: series.singles,
      future: series.future,
      status: status,
      cancelledOriginals: cancelled.map(original).toSet(),
      cancelledFrom: cutoff == null ? null : original(timing(cutoff)),
    );
  }
  final (series, _) = _decodeEventOriginals(proof, fullHorizon: true);
  final geometry = series == null ? null : _storedEventGeometry(proof, series);
  if (series == null || geometry == null) {
    throw const FormatException('Invalid calendar timed booking.');
  }
  CivilDateTime original(CalendarEventTiming value) =>
      _storedOriginal(value, series.zone);
  return TimedBookingHorizon(
    start: series.start,
    geometry: geometry.master,
    zoneId: series.zone,
    rule: series.rule,
    additions: series.additions,
    exclusions: series.exclusions,
    timingChanges: geometry.changes,
    status: status,
    cancelledOriginals: cancelled.map(original).toSet(),
    cancelledFrom: cutoff == null ? null : original(timing(cutoff)),
  );
}

part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveCombinedCalendarCoverage(
  Object? page,
  List<String> paths, {
  CalendarFreeBusySnapshotGeometry? snapshot,
}) {
  return _compareCapturedCalendarCoverage(
    _decodeCombinedCalendarCoverage(page),
    paths,
    snapshot: snapshot,
  );
}

typedef _CapturedCalendarCoverage = ({
  Map request,
  Map bookingInput,
  Map availabilityInput,
  Map<String, Object?> facts,
});

_CapturedCalendarCoverage _decodeCombinedCalendarCoverage(Object? page) {
  if (page is! Map ||
      page.length != 2 ||
      page['bookings'] is! Map ||
      page['availability'] is! Map) {
    throw const FormatException('Invalid combined calendar coverage page.');
  }

  final (request, bookingInput, bookingFacts) = _decodeCalendarProofPage(
    page['bookings'],
  );
  final (_, availabilityInput, availabilityFacts) = _decodeCalendarProofPage(
    page['availability'],
  );
  final bookingDigest = bookingFacts.remove('inputDigest');
  final availabilityDigest = availabilityFacts.remove('inputDigest');
  bool sameFact(String key) {
    final actual = bookingFacts[key];
    final expected = availabilityFacts[key];
    return key == 'current' || key == 'candidate'
        ? _sameArtifact(actual, expected)
        : actual == expected;
  }

  if (!bookingFacts.keys.every(sameFact)) {
    throw const FormatException(
      'Combined calendar coverage inputs do not share one captured identity.',
    );
  }

  final facts = {
    ...bookingFacts,
    'bookingInputDigest': bookingDigest,
    'availabilityInputDigest': availabilityDigest,
  };
  return (
    request: request,
    bookingInput: bookingInput,
    availabilityInput: availabilityInput,
    facts: facts,
  );
}

Map<String, Object?> _compareCapturedCalendarCoverage(
  _CapturedCalendarCoverage captured,
  List<String> paths, {
  CalendarFreeBusySnapshotGeometry? snapshot,
}) {
  final (:request, :bookingInput, :availabilityInput, :facts) = captured;
  final (events, bookingFailure) = _decodeCalendarBookingInputs(bookingInput);
  final (rules, availabilityFailure) = _decodeCalendarAvailabilityInputs(
    availabilityInput,
  );
  final inputFailure = bookingFailure ?? availabilityFailure;
  if (inputFailure != null) {
    _requireRecurringArtifacts(request, compareTimezoneArtifactFiles(paths));
    return {
      ...facts,
      ...inputFailure,
      'blockedFamily': bookingFailure == null ? 'availability' : 'bookings',
    };
  }
  final report = compareCombinedCalendarCoverageFiles(
    paths,
    events: events,
    rules: rules,
    fallbackUnavailable: availabilityInput['fallback'] == 'unavailable',
    snapshot: snapshot,
  );
  _requireRecurringArtifacts(request, report);
  return {
    ...facts,
    for (final key in [
      'outcome',
      'reason',
      'blockedFamily',
      'blockedRule',
      'blockedEvent',
      'changedBookingEvents',
    ])
      if (report.containsKey(key)) key: report[key],
    if (report['outcome'] != 'blocked')
      'partition': {
        'current': report['current'],
        'candidate': report['candidate'],
      },
  };
}

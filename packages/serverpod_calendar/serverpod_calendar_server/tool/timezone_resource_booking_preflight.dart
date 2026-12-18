part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveResourceBookingGroup(
  Object? page,
  List<String> paths,
) {
  if (page is! Map ||
      page['groupInputJson'] is! String ||
      !_isDigest(page['groupInputDigest'])) {
    throw const FormatException('Invalid booking group proof page.');
  }
  final encoded = page['groupInputJson'] as String;
  if (sha256.convert(utf8.encode(encoded)).toString() !=
      page['groupInputDigest']) {
    throw const FormatException('Invalid booking group input digest.');
  }
  final input = jsonDecode(encoded);
  if (input is! Map || input['members'] is! List) {
    throw const FormatException('Invalid booking group input.');
  }
  final members = input['members'] as List;
  if (members.length < 2 || members.length > 256) {
    throw const FormatException('Invalid booking group membership size.');
  }
  final report = {'groupInputDigest': page['groupInputDigest']};
  final calendars = <String, Map<String, BookingHorizon>>{};
  for (final member in members) {
    if (member is! Map || !_isUuid(member['calendarId'])) {
      throw const FormatException('Invalid booking group member.');
    }
    final id = member['calendarId'] as String;
    final (request, source, _) = _decodeCalendarProofPage(member['booking']);
    if (source['calendarId'] != id ||
        calendars.containsKey(id) ||
        !_sameArtifact(request['current'], input['current']) ||
        !_sameArtifact(request['candidate'], input['candidate']) ||
        request['profile'] != input['profile']) {
      throw const FormatException('Inconsistent booking group member binding.');
    }
    final (events, failure) = _decodeCalendarBookingInputs(source);
    if (failure != null) {
      _requireRecurringArtifacts(input, compareTimezoneArtifactFiles(paths));
      return {...report, 'outcome': 'blocked', 'reason': failure['reason']};
    }
    calendars[id] = events;
  }

  final result = compareResourceBookingOverlapsFiles(
    paths,
    calendars: calendars,
  );
  _requireRecurringArtifacts(input, result);
  return {
    ...report,
    for (final field in [
      'outcome',
      'reason',
      'currentSummary',
      'candidateSummary',
      'changedCalendars',
    ])
      if (result.containsKey(field)) field: result[field],
  };
}

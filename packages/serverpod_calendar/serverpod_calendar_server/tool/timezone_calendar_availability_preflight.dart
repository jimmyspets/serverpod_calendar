part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveCalendarAvailability(
  Object? page,
  List<String> paths,
) {
  final (request, input, report) = _decodeCalendarProofPage(page);
  final (decoded, failure) = _decodeCalendarAvailabilityInputs(input);
  if (failure != null) {
    _requireRecurringArtifacts(request, compareTimezoneArtifactFiles(paths));
    return {...report, ...failure};
  }

  final result = compareCalendarAvailabilityCoverageFiles(
    paths,
    rules: decoded,
    fallbackUnavailable: input['fallback'] == 'unavailable',
  );
  _requireRecurringArtifacts(request, result);
  return {
    ...report,
    for (final key in ['outcome', 'reason', 'blockedRule'])
      if (result.containsKey(key)) key: result[key],
    if (result['outcome'] != 'blocked')
      'partition': {
        'current': result['current'],
        'candidate': result['candidate'],
      },
  };
}

(Map<String, AvailabilityRuleHorizon>, Map<String, Object>?)
_decodeCalendarAvailabilityInputs(Map input) {
  (Map<String, AvailabilityRuleHorizon>, Map<String, Object>) blocked(
    String reason, {
    String? rule,
  }) => (
    {},
    {
      'outcome': 'blocked',
      'reason': reason,
      'blockedRule': ?rule,
    },
  );

  if (!{'free', 'unavailable'}.contains(input['fallback']) ||
      input['rules'] is! List) {
    throw const FormatException('Invalid calendar availability input.');
  }

  final rules = input['rules'] as List;
  if (input['inputBlocker'] case final String reason
      when {'sourceLimit', 'unavailableRule', 'inputLimit'}.contains(reason) &&
          rules.isEmpty) {
    return blocked(reason);
  }
  if (input['inputBlocker'] != null || rules.length > 64) {
    throw const FormatException(
      'Invalid calendar availability inputs or blocker.',
    );
  }

  final decoded = <String, AvailabilityRuleHorizon>{};
  for (final raw in rules) {
    if (raw is! Map ||
        !_isUuid(raw['ruleId']) ||
        !_validCounter(raw['ruleRevision']) ||
        decoded.containsKey(raw['ruleId'])) {
      throw const FormatException(
        'Invalid calendar availability rule identity.',
      );
    }
    final id = raw['ruleId'] as String;
    try {
      decoded[id] = _decodeAvailabilityRule(
        raw['geometry'],
        priority: raw['priority'] as int,
        closedKind: AvailabilityKind.values.byName(raw['closedKind'] as String),
      );
    } on ArgumentError {
      return blocked('invalidRuleInputs', rule: id);
    } on FormatException {
      return blocked('invalidRuleInputs', rule: id);
    } on TypeError {
      return blocked('invalidRuleInputs', rule: id);
    }
  }

  return (decoded, null);
}

(Map, Map, Map<String, Object?>) _decodeCalendarProofPage(Object? page) {
  const identity = [
    'upgradeId',
    'generation',
    'scopeId',
    'scopeRevision',
    'preparationRevision',
    'profile',
    'current',
    'candidate',
  ];
  if (page is! Map ||
      !_isUuid(page['upgradeId']) ||
      !identity.sublist(1, 5).every((key) => _validCounter(page[key])) ||
      !_isDigest(page['inputDigest'])) {
    throw const FormatException(
      'Invalid calendar proof identity.',
    );
  }
  final encoded = page['calendarInputJson'];
  if (encoded is! String || encoded.length > 66560) {
    throw const FormatException('Invalid calendar proof input.');
  }
  final bytes = utf8.encode(encoded);
  if (bytes.length > 66560 ||
      sha256.convert(bytes).toString() != page['inputDigest']) {
    throw const FormatException(
      'Calendar proof input digest does not match.',
    );
  }
  final input = jsonDecode(encoded);
  if (input is! Map ||
      !_isUuid(input['calendarId']) ||
      !_validCounter(input['calendarRevision'])) {
    throw const FormatException('Invalid calendar proof input.');
  }

  final report = {
    for (final key in identity) key: page[key],
    'calendarId': input['calendarId'],
    'calendarRevision': input['calendarRevision'],
    'inputDigest': page['inputDigest'],
  };
  return (page, input, report);
}

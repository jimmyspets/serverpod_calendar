part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveFreeBusySourceRefs(
  Object? page,
  List<String> paths,
) {
  if (page is! Map ||
      page['sourceInputJson'] is! String ||
      !_isDigest(page['sourceInputDigest'])) {
    throw const FormatException('Invalid free/busy source reference page.');
  }
  final encoded = page['sourceInputJson'] as String;
  if (encoded.length > 2101248) {
    throw const FormatException(
      'Free/busy source reference input exceeds its byte limit.',
    );
  }
  final bytes = utf8.encode(encoded);
  if (bytes.length > 2101248 ||
      sha256.convert(bytes).toString() != page['sourceInputDigest']) {
    throw const FormatException(
      'Free/busy source reference input digest does not match.',
    );
  }
  final input = jsonDecode(encoded);
  if (input is! Map ||
      input['deliveryEvidence'] is! Map ||
      input['sources'] is! List ||
      !_isUuid(input['calendarId']) ||
      !_validCounter(input['calendarRevision']) ||
      ![
        'payloadDigest',
        'bookingInputDigest',
        'availabilityInputDigest',
      ].every((key) => _isDigest(input[key]))) {
    throw const FormatException('Invalid free/busy source reference identity.');
  }
  final delivery = input['deliveryEvidence'] as Map;
  const counters = [
    'generation',
    'scopeId',
    'scopeRevision',
    'preparationRevision',
  ];
  if (!_isUuid(delivery['upgradeId']) ||
      !_isUuid(delivery['deliveryId']) ||
      !counters.every((key) => _validCounter(delivery[key])) ||
      delivery['sourceRequirement'] != 'snapshotProofRequired' ||
      !_isDigest(delivery['deliveryInputDigest']) ||
      !_isDigest(delivery['commandInputDigest'])) {
    throw const FormatException('Invalid captured delivery identity.');
  }

  final artifacts = RetainedSourceZoneProof.files(paths);
  requireCompiledCurrentArtifact(artifacts);
  final expected = artifacts.artifactIdentity;
  if (!_sameArtifact(
        delivery['currentArtifact'],
        expected['currentArtifact'],
      ) ||
      !_sameArtifact(
        delivery['candidateArtifact'],
        expected['candidateArtifact'],
      ) ||
      delivery['profile'] != expected['profile']) {
    throw const FormatException(
      'Captured source reference artifacts do not match.',
    );
  }
  final identity = {
    ...expected,
    for (final key in [
      'upgradeId',
      'deliveryId',
      ...counters,
      'deliveryInputDigest',
      'commandInputDigest',
    ])
      key: delivery[key],
    for (final key in [
      'calendarId',
      'calendarRevision',
      'payloadDigest',
      'bookingInputDigest',
      'availabilityInputDigest',
    ])
      key: input[key],
    'sourceInputDigest': page['sourceInputDigest'],
  };

  Map<String, Object?> blocked(String reason, {String? family, String? id}) => {
    ...identity,
    'outcome': 'blocked',
    'reason': reason,
    'blockedFamily': ?family,
    'blockedSource': ?id,
  };

  final sources = input['sources'] as List;
  if (input['inputBlocker'] case final String reason
      when sources.isEmpty &&
          {
            'calendarInputsBlocked',
            'sourceSetChanged',
            'referenceLimit',
            'invalidSourceReference',
            'referenceInputLimit',
          }.contains(reason)) {
    return blocked(reason);
  }
  if (input['inputBlocker'] != null || sources.length > 320) {
    throw const FormatException('Invalid free/busy source reference set.');
  }

  final identities = <(String, String)>{};
  final work = RecurrenceWorkBudget(maxWork: 200000);
  for (final row in sources) {
    if (row is! Map ||
        !_isUuid(row['id']) ||
        !{'event', 'availability'}.contains(row['family']) ||
        !_validCounter(row['revision']) ||
        !_isDigest(row['contentDigest']) ||
        !identities.add((row['family'] as String, row['id'] as String))) {
      throw const FormatException(
        'Invalid or repeated free/busy source reference.',
      );
    }
    final family = row['family'] as String;
    final id = row['id'] as String;
    final String fingerprint;
    try {
      final content = row['content'] as Map<String, dynamic>;
      final timing = row['timingOverrides'];
      if (family == 'event') {
        final event = validateEventContent(
          CalendarEventContent.fromJson(content),
          sharedWorkBudget: work,
        );
        final overrides = validateEventOverrides(
          event,
          timing == null
              ? null
              : CalendarEventTimingOverrides.fromJson(
                  timing as Map<String, dynamic>,
                ),
          sharedWorkBudget: work,
        );
        fingerprint = freeBusyEventSourceDigest(event, overrides);
      } else {
        final rule = validateAvailabilityContent(
          CalendarAvailabilityContent.fromJson(content),
        );
        final overrides = validateAvailabilityEdits(
          rule,
          (timing as List?)
              ?.map(
                (edit) => CalendarAvailabilityOpeningEdits.fromJson(
                  edit as Map<String, dynamic>,
                ),
              )
              .toList(),
        );
        fingerprint = freeBusyAvailabilitySourceDigest(rule, overrides);
      }
    } on RecurrenceLimitException {
      return blocked('sourceWorkLimit', family: family, id: id);
    } on AvailabilityLimitException {
      return blocked('sourceWorkLimit', family: family, id: id);
    } on ZoneCoverageException {
      return blocked('invalidCurrentSource', family: family, id: id);
    } on ArgumentError {
      return blocked('invalidCurrentSource', family: family, id: id);
    } on TypeError {
      return blocked('invalidCurrentSource', family: family, id: id);
    } on FormatException {
      return blocked('invalidCurrentSource', family: family, id: id);
    }
    if (fingerprint != row['contentDigest']) {
      return blocked('sourceContentChanged', family: family, id: id);
    }
  }

  return {...identity, 'outcome': 'matched', 'verifiedSources': sources.length};
}

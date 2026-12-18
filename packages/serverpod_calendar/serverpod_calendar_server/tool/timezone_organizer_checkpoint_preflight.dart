part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveOrganizerCheckpoint(
  Object? page,
  List<String> paths, {
  required bool candidate,
  bool historical = false,
}) {
  if (page is! Map ||
      page['checkpointInputJson'] is! String ||
      !_isDigest(page['checkpointInputDigest'])) {
    throw const FormatException('Invalid organizer checkpoint proof page.');
  }
  final encoded = page['checkpointInputJson'] as String;
  if (encoded.length > 3145728) {
    throw const FormatException(
      'Organizer checkpoint input exceeds its limit.',
    );
  }
  final bytes = utf8.encode(encoded);
  if (bytes.length > 3145728 ||
      sha256.convert(bytes).toString() != page['checkpointInputDigest']) {
    throw const FormatException('Organizer checkpoint input digest mismatch.');
  }
  final input = jsonDecode(encoded);
  if (input is! Map ||
      input['deliveryEvidence'] is! Map ||
      input['publication'] is! Map<String, dynamic> ||
      !_isUuid(input['calendarId']) ||
      !_isUuid(input['eventId']) ||
      input['organizerAddress'] is! String) {
    throw const FormatException('Invalid organizer checkpoint identity.');
  }
  final publication = input['publication'] as Map<String, dynamic>;
  final delivery = input['deliveryEvidence'] as Map;
  const counters = [
    'generation',
    'scopeId',
    'scopeRevision',
    'preparationRevision',
  ];
  if (!_isUuid(publication['id']) ||
      !_isDigest(publication['payloadDigest']) ||
      !_isUuid(delivery['upgradeId']) ||
      !_isUuid(delivery['deliveryId']) ||
      !counters.every((key) => _validCounter(delivery[key])) ||
      delivery['family'] != 'organizerScheduling' ||
      delivery['sourceRequirement'] != 'publicationProjectionRequired' ||
      !_isDigest(delivery['deliveryInputDigest']) ||
      !_isDigest(delivery['commandInputDigest'])) {
    throw const FormatException(
      'Invalid organizer checkpoint delivery identity.',
    );
  }

  final artifacts = RetainedSourceZoneProof.files(paths);
  if (candidate) {
    requireCompiledCandidateArtifact(artifacts);
  } else {
    requireCompiledCurrentArtifact(artifacts);
  }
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
    throw const FormatException('Organizer checkpoint artifacts do not match.');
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
    'validatedArtifact': candidate ? 'candidate' : 'current',
    'publicationId': publication['id'],
    'payloadDigest': publication['payloadDigest'],
    'checkpointInputDigest': page['checkpointInputDigest'],
  };
  final CalendarSchedulingPublicationKind kind;
  try {
    if (historical) {
      if (candidate || input['purpose'] != 'invitation') {
        throw const FormatException(
          'Historical proof requires the original invitation artifact.',
        );
      }
      final proof = verifyHistoricalOrganizerCheckpoint(
        CalendarSchedulingPublicationRecord.fromJson(publication),
        calendarId: UuidValue.fromString(input['calendarId'] as String),
        eventId: UuidValue.fromString(input['eventId'] as String),
        organizerAddress: input['organizerAddress'] as String,
      );
      return {
        ...identity,
        'outcome': 'historicalCheckpointValid',
        'historical': proof,
      };
    }

    kind = verifyRetainedOrganizerCheckpoint(
      CalendarSchedulingPublicationRecord.fromJson(publication),
      purpose: CalendarSchedulingBindingPurpose.fromJson(
        input['purpose'] as String,
      ),
      calendarId: UuidValue.fromString(input['calendarId'] as String),
      eventId: UuidValue.fromString(input['eventId'] as String),
      organizerAddress: input['organizerAddress'] as String,
    );
  } on CalendarException {
    return {
      ...identity,
      'outcome': 'blocked',
      'reason': 'invalidRetainedCheckpoint',
    };
  } on ArgumentError {
    return {
      ...identity,
      'outcome': 'blocked',
      'reason': 'invalidRetainedCheckpoint',
    };
  } on TypeError {
    return {
      ...identity,
      'outcome': 'blocked',
      'reason': 'invalidRetainedCheckpoint',
    };
  } on FormatException {
    return {
      ...identity,
      'outcome': 'blocked',
      'reason': 'invalidRetainedCheckpoint',
    };
  }
  return {
    ...identity,
    'outcome': 'checkpointValid',
    'publicationKind': kind.name,
  };
}

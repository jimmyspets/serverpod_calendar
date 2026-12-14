part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveOrganizerWire(Object? page, List<String> paths) {
  if (page is! Map ||
      page['wireInputJson'] is! String ||
      !_isDigest(page['wireInputDigest'])) {
    throw const FormatException('Invalid organizer wire proof page.');
  }
  final encoded = page['wireInputJson'] as String;
  if (encoded.length > 1052672) {
    throw const FormatException(
      'Organizer wire proof input exceeds its limit.',
    );
  }
  final pageBytes = utf8.encode(encoded);
  if (pageBytes.length > 1052672 ||
      sha256.convert(pageBytes).toString() != page['wireInputDigest']) {
    throw const FormatException('Organizer wire proof input digest mismatch.');
  }
  final input = jsonDecode(encoded);
  if (input is! Map ||
      input['deliveryEvidence'] is! Map ||
      !_isUuid(input['publicationId']) ||
      !{'REQUEST', 'CANCEL', 'PUBLISH'}.contains(input['method']) ||
      input['uid'] is! String ||
      input['payload'] is! String ||
      !_isDigest(input['payloadDigest'])) {
    throw const FormatException('Invalid organizer wire proof identity.');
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
      delivery['family'] != 'organizerScheduling' ||
      delivery['sourceRequirement'] != 'publicationProjectionRequired' ||
      !_isDigest(delivery['deliveryInputDigest']) ||
      !_isDigest(delivery['commandInputDigest'])) {
    throw const FormatException('Invalid organizer delivery proof identity.');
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
    throw const FormatException('Organizer wire proof artifacts do not match.');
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
    'publicationId': input['publicationId'],
    'payloadDigest': input['payloadDigest'],
    'wireInputDigest': page['wireInputDigest'],
  };
  return {
    ...identity,
    ..._organizerWireResult(
      payload: input['payload'] as String,
      payloadDigest: input['payloadDigest'] as String,
      method: input['method'] as String,
      uidDigest: sha256.convert(utf8.encode(input['uid'] as String)).toString(),
      artifacts: artifacts,
    ),
  };
}

Map<String, Object?> _proveOrganizerRefreshWire(
  Object? page,
  List<String> paths,
) {
  if (page is! Map ||
      page['factsJson'] is! String ||
      page['payload'] is! String ||
      !_isDigest(page['inputDigest'])) {
    throw const FormatException('Invalid organizer REFRESH wire proof page.');
  }
  final encoded = page['factsJson'] as String;
  if (encoded.length > 8192 ||
      sha256.convert(utf8.encode(encoded)).toString() != page['inputDigest']) {
    throw const FormatException(
      'Organizer REFRESH wire proof input digest mismatch.',
    );
  }
  final facts = jsonDecode(encoded);
  if (facts is! Map ||
      !_isUuid(facts['upgradeId']) ||
      !_isUuid(facts['deliveryId']) ||
      !_isUuid(facts['publicationId']) ||
      facts['family'] != 'organizerRefresh' ||
      !_isDigest(facts['wireDigest']) ||
      !_isDigest(facts['uidDigest'])) {
    throw const FormatException(
      'Invalid organizer REFRESH wire proof identity.',
    );
  }
  final artifacts = RetainedSourceZoneProof.files(paths);
  requireCompiledCurrentArtifact(artifacts);
  final expected = artifacts.artifactIdentity;
  if (!_sameArtifact(facts['currentArtifact'], expected['currentArtifact']) ||
      !_sameArtifact(
        facts['candidateArtifact'],
        expected['candidateArtifact'],
      ) ||
      facts['profile'] != expected['profile']) {
    throw const FormatException(
      'Organizer REFRESH wire proof artifacts do not match.',
    );
  }
  return {
    'inputDigest': page['inputDigest'],
    'wireDigest': facts['wireDigest'],
    ..._organizerWireResult(
      payload: page['payload'] as String,
      payloadDigest: facts['wireDigest'] as String,
      method: 'REQUEST',
      uidDigest: facts['uidDigest'] as String,
      artifacts: artifacts,
    ),
  };
}

Map<String, Object?> _organizerWireResult({
  required String payload,
  required String payloadDigest,
  required String method,
  required String uidDigest,
  required RetainedSourceZoneProof artifacts,
}) {
  Map<String, Object?> blocked(String reason) => {
    'outcome': 'blocked',
    'reason': reason,
  };

  if (payload.length > 524288) return blocked('payloadLimit');
  final bytes = utf8.encode(payload);
  if (bytes.length > 524288) return blocked('payloadLimit');
  if (sha256.convert(bytes).toString() != payloadDigest) {
    return blocked('payloadDigestMismatch');
  }

  try {
    final message = parseIcalendarSchedulingMessage(
      bytes,
      syntaxLimits: const IcalendarSyntaxLimits(maxBytes: 524288),
      sharedWorkBudget: RecurrenceWorkBudget(maxWork: 200000),
    );
    if (message.method.name.toUpperCase() != method ||
        sha256.convert(utf8.encode(message.uid)).toString() != uidDigest) {
      return blocked('publicationIdentityMismatch');
    }
    final keys = message.timeZones.keys.toSet();
    void collectZones(IcalendarSyntaxComponent component) {
      for (final entry in component.entries) {
        switch (entry) {
          case IcalendarSyntaxComponent():
            collectZones(entry);
          case IcalendarSyntaxProperty():
            for (final parameter in entry.parameters) {
              if (parameter.canonicalName == 'TZID') {
                keys.addAll(parameter.values);
              }
            }
        }
      }
    }

    message.source.components.forEach(collectZones);
    if (keys.length > 64) return blocked('wireZoneLimit');
    final failure = artifacts.blocker(keys.toList()..sort());
    if (failure == 'sourceZoneChanged') {
      return {'outcome': 'wireChanged', 'zoneCount': keys.length};
    }
    if (failure != null) return blocked(failure);
    return {'outcome': 'wireEquivalent', 'zoneCount': keys.length};
  } on RecurrenceLimitException {
    return blocked('wireWorkLimit');
  } on IcalendarSyntaxException {
    return blocked('invalidPublicationWire');
  } on IcalendarComponentException {
    return blocked('invalidPublicationWire');
  } on ZoneCoverageException {
    return blocked('sourceZoneUnknown');
  } on FormatException {
    return blocked('invalidPublicationWire');
  }
}

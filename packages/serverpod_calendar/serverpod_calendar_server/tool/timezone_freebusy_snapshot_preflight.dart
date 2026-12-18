part of 'timezone_event_geometry_preflight.dart';

Map<String, Object?> _proveFreeBusySnapshot(Object? page, List<String> paths) {
  if (page is! Map ||
      page['deliveryEvidence'] is! Map ||
      page['coverage'] is! Map ||
      !_isUuid(page['calendarId']) ||
      !_isDigest(page['payloadDigest']) ||
      page['payload'] is! String) {
    throw const FormatException('Invalid free/busy snapshot proof input.');
  }
  final delivery = page['deliveryEvidence'] as Map;
  final coverage = _decodeCombinedCalendarCoverage(page['coverage']);
  final request = coverage.request;
  final facts = coverage.facts;
  const sharedKeys = [
    'upgradeId',
    'generation',
    'scopeId',
    'scopeRevision',
    'preparationRevision',
    'profile',
  ];
  if (!_isUuid(delivery['deliveryId']) ||
      !_isDigest(delivery['deliveryInputDigest']) ||
      !_isDigest(delivery['commandInputDigest']) ||
      !_isDigest(delivery['attemptDigest']) &&
          delivery['transportRequirement'] != 'attemptLimit' ||
      delivery['sourceRequirement'] != 'snapshotProofRequired' ||
      !sharedKeys.every((key) => facts[key] == delivery[key]) ||
      !_sameArtifact(facts['current'], delivery['currentArtifact']) ||
      !_sameArtifact(facts['candidate'], delivery['candidateArtifact']) ||
      facts['calendarId'] != page['calendarId']) {
    throw const FormatException(
      'Free/busy snapshot inputs do not share one captured identity.',
    );
  }
  final payload = page['payload'] as String;
  if (payload.length > 262144) {
    throw const FormatException('Free/busy payload exceeds the proof limit.');
  }
  final bytes = utf8.encode(payload);
  if (bytes.length > 262144 ||
      sha256.convert(bytes).toString() != page['payloadDigest']) {
    throw const FormatException('Free/busy payload digest does not match.');
  }

  final identity = {
    for (final key in [
      ...sharedKeys,
      'currentArtifact',
      'candidateArtifact',
      'deliveryId',
      'deliveryInputDigest',
      'commandInputDigest',
      'attemptDigest',
      'transportRequirement',
    ])
      key: delivery[key],
    'calendarId': page['calendarId'],
    'payloadDigest': page['payloadDigest'],
    for (final key in [
      'calendarRevision',
      'bookingInputDigest',
      'availabilityInputDigest',
    ])
      key: facts[key],
  };

  Map<String, Object?> invalidSnapshot() {
    _requireRecurringArtifacts(request, compareTimezoneArtifactFiles(paths));
    return {
      ...identity,
      'outcome': 'blocked',
      'reason': 'invalidStoredSnapshot',
    };
  }

  final CalendarFreeBusySnapshotGeometry geometry;
  try {
    geometry = _decodeFreeBusySnapshot(bytes, page['method'], page['action']);
  } on IcalendarComponentException {
    return invalidSnapshot();
  } on IcalendarSyntaxException {
    return invalidSnapshot();
  } on FormatException {
    return invalidSnapshot();
  }

  final result = _compareCapturedCalendarCoverage(
    coverage,
    paths,
    snapshot: geometry,
  );
  return {
    ...identity,
    for (final key in [
      'outcome',
      'reason',
      'blockedFamily',
      'blockedRule',
      'blockedEvent',
      'partition',
    ])
      if (result.containsKey(key)) key: result[key],
  };
}

CalendarFreeBusySnapshotGeometry _decodeFreeBusySnapshot(
  List<int> bytes,
  Object? method,
  Object? action,
) {
  final message = parseIcalendarFreeBusyMessage(
    bytes,
    syntaxLimits: const IcalendarSyntaxLimits(maxBytes: 262144),
    maxComponents: 1,
  );
  final validAction =
      (action == 'publish' &&
          message.method == IcalendarFreeBusyMethod.publish) ||
      (action == 'share' && message.method == IcalendarFreeBusyMethod.reply);
  if (!validAction ||
      message.method.name != method ||
      message.components.length != 1 ||
      message.components.single.requestStatuses.isNotEmpty) {
    throw const FormatException('Invalid stored free/busy snapshot profile.');
  }
  final component = message.components.single;
  return (
    window: component.window,
    occupied: [
      for (final group in component.groups)
        for (final period in group.periods)
          AvailabilityInterval(
            window:
                period.resolved.occupiedWindow ??
                (throw const FormatException(
                  'Invalid stored free/busy period.',
                )),
            kind: switch (group.type) {
              'BUSY' => AvailabilityKind.busy,
              'BUSY-TENTATIVE' => AvailabilityKind.tentative,
              'BUSY-UNAVAILABLE' => AvailabilityKind.unavailable,
              _ => throw const FormatException(
                'Invalid stored free/busy type.',
              ),
            },
          ),
    ],
  );
}

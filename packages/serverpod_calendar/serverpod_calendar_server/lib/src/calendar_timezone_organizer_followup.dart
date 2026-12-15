part of 'calendar_module.dart';

extension _TimezoneOrganizerFollowup on CalendarService {
  Future<void> _timezoneOrganizerFollowup(
    Transaction tx, {
    required UuidValue upgradeId,
    required int admittedGeneration,
    required int scopeId,
    required UuidValue deliveryId,
    required bool organizerAdd,
    required bool candidate,
    required String reviewedDigest,
    required String hostAuthorityDigest,
  }) async {
    final gate = _runtime.timezoneActivation;
    CalendarAuthorizationGuarantee guarantee() =>
        organizerAdd ? _scheduling.host.guarantee : _counters.host.guarantee;
    if (gate == null ||
        gate.generation != admittedGeneration + (candidate ? 1 : 0) ||
        guarantee() != CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    await _session.db.unsafeQuery(
      'SELECT id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE',
      transaction: tx,
    );
    const keys =
        'CAST(@upgrade AS uuid), @generation, @scope, @family, CAST(@delivery AS uuid)';
    final parameters = {
      'upgrade': upgradeId.toString(),
      'generation': admittedGeneration,
      'scope': scopeId,
      'family': organizerAdd ? 'organizerAdd' : 'organizerCounterDecline',
      'delivery': deliveryId.toString(),
    };
    final result = await _session.db.unsafeQuery(
      'SELECT public.serverpod_calendar_read_timezone_organizer_followup($keys)::text',
      parameters: QueryParameters.named(parameters),
      transaction: tx,
    );
    final captured = jsonDecode(result.single.single as String) as Map;
    final facts = captured['facts'] as Map;
    final side = candidate ? 'candidate' : 'current';
    final artifact = facts['${side}Artifact'] as Map;
    if (captured['inputDigest'] != reviewedDigest ||
        artifact['iana'] != gate.identity.iana ||
        artifact['sha256'] != gate.identity.digest ||
        facts['profile'] != gate.identity.profile) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    final CalendarSchedulingSubmission submission;
    if (organizerAdd) {
      final worker = _OrganizerAddWorker(this);
      final row = await worker._load(deliveryId, tx);
      if (row == null) throw _failure(CalendarFailureCode.unavailable);
      submission = await worker._authorizedSubmission(
        row,
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
    } else {
      final worker = _CounterWorker(this);
      final row = await worker._load(deliveryId, tx);
      if (row == null) throw _failure(CalendarFailureCode.unavailable);
      final (proposal, meeting) = await worker._source(row, tx);
      if (meeting.generation != row.generation ||
          meeting.latestPublicationId != row.publicationId) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      submission = await worker._authorizedSubmission(
        row,
        proposal,
        meeting,
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
    }
    if (submission.deliveryKey != deliveryId ||
        submission.publicationId.toString() != facts['submissionId'] ||
        submission.payload != captured['payload'] ||
        _schedulingDigest(submission.payload) != facts['wireDigest'] ||
        guarantee() != CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    final projection = _schedulingValue(
      () => _organizerFollowupProjection(
        submission,
        (facts['zones'] as List).cast<String>(),
        (captured['wires'] as List).cast<String>(),
      ),
    );
    await _session.db.unsafeQuery(
      'SELECT public.serverpod_calendar_record_timezone_organizer_followup('
      '$keys, @side, @reviewed, @projection, @authority)',
      parameters: QueryParameters.named({
        ...parameters,
        'side': side,
        'reviewed': reviewedDigest,
        'projection': projection,
        'authority': hostAuthorityDigest,
      }),
      transaction: tx,
    );
  }
}

String _organizerFollowupProjection(
  CalendarSchedulingSubmission submission,
  List<String> nativeZones,
  List<String> wires,
) {
  final zoneIds = nativeZones.toSet();
  void collect(IcalendarSyntaxComponent component) {
    for (final entry in component.entries) {
      if (entry is IcalendarSyntaxComponent) {
        collect(entry);
      } else if (entry is IcalendarSyntaxProperty) {
        if (component.canonicalName == 'VTIMEZONE' &&
            entry.canonicalName == 'TZID') {
          zoneIds.add(entry.value);
        }
        for (final parameter in entry.parameters) {
          if (parameter.canonicalName == 'TZID') {
            zoneIds.addAll(parameter.values);
          }
        }
      }
    }
  }

  for (final wire in wires) {
    final parsed = parseIcalendarSyntax(
      utf8.encode(wire),
      limits: const IcalendarSyntaxLimits(maxBytes: 524288),
    );
    parsed.components.forEach(collect);
  }
  if (zoneIds.length > 64) throw const RecurrenceLimitException('zones');

  final resolver = NamedZoneResolver();
  final budget = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
  final profile = <Object>[];
  for (final zone in zoneIds.toList()..sort()) {
    final observances = resolver.calendarProfileObservances(
      zoneId: zone,
      maxObservances: 4096,
    );
    final segments = <Object>[];
    (int, bool)? prior;
    for (final row in observances) {
      budget.charge();
      final value = (row.offsetTo.inSeconds, row.isDaylight);
      if (value != prior) {
        segments.add([row.instant.millisecondsSinceEpoch, value.$1, value.$2]);
        prior = value;
      }
    }
    profile.add([zone, segments]);
  }
  return _schedulingDigest(
    jsonEncode([
      submission.publicationId.toString(),
      submission.deliveryKey.toString(),
      submission.scopeKey,
      submission.organizerAddress,
      submission.recipient.address,
      submission.recipient.routeRef,
      _schedulingDigest(submission.payload),
      profile,
    ]),
  );
}

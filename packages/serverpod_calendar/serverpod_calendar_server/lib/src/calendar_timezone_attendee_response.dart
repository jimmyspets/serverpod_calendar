part of 'calendar_module.dart';

extension _TimezoneAttendeeResponse on CalendarService {
  Future<void> _timezoneAttendeeProof(
    Transaction tx, {
    required UuidValue upgradeId,
    required int admittedGeneration,
    required int scopeId,
    required UuidValue deliveryId,
    required bool candidate,
    required String family,
    required String reviewedDigest,
    required String hostAuthorityDigest,
    required String? withdrawalAuditDigest,
  }) async {
    final gate = _runtime.timezoneActivation;
    final followup = family == 'attendeeRefresh' || family == 'attendeeCounter';
    bool coordinated() =>
        _invitations.host.guarantee ==
            CalendarAuthorizationGuarantee.coordinated &&
        switch (family) {
          'attendeeRefresh' =>
            _arRuntime.host.guarantee ==
                CalendarAuthorizationGuarantee.coordinated,
          'attendeeCounter' =>
            _acRuntime.host.guarantee ==
                CalendarAuthorizationGuarantee.coordinated,
          _ =>
            _irRuntime.host.guarantee ==
                CalendarAuthorizationGuarantee.coordinated,
        };
    if ((candidate && withdrawalAuditDigest != null) ||
        gate == null ||
        gate.generation != admittedGeneration + (candidate ? 1 : 0) ||
        !coordinated()) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    await _session.db.unsafeQuery(
      'SELECT id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE',
      transaction: tx,
    );
    const keys =
        'CAST(@upgrade AS uuid), @generation, @scope, CAST(@delivery AS uuid)';
    final parameters = {
      'upgrade': upgradeId.toString(),
      'generation': admittedGeneration,
      'scope': scopeId,
      'delivery': deliveryId.toString(),
      if (followup)
        'family': family
      else
        'finiteSuffix': family == 'attendeeSuffixResponse',
    };
    final result = await _session.db.unsafeQuery(
      followup
          ? 'SELECT public.serverpod_calendar_read_timezone_attendee_followup($keys, @family)::text'
          : 'SELECT public.serverpod_calendar_read_timezone_attendee_response($keys, @finiteSuffix)::text',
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

    final identity = await _timezoneAuthorizeAttendeeFollowup(
      tx,
      deliveryId,
      family,
      facts,
      captured['payload'] as String,
    );
    if (!coordinated()) throw _failure(CalendarFailureCode.unavailable);
    final projection = _schedulingValue(
      () => _timezoneDeliveryProjection(
        identity,
        (facts['zones'] as List).cast<String>(),
        (captured['wires'] as List).cast<String>(),
      ),
    );
    await _session.db.unsafeQuery(
      'SELECT public.serverpod_calendar_record_timezone_followup_proof('
      'CAST(@upgrade AS uuid), @generation, @scope, @family, '
      'CAST(@delivery AS uuid), @side, @reviewed, @projection, @authority)',
      parameters: QueryParameters.named({
        'upgrade': parameters['upgrade'],
        'generation': admittedGeneration,
        'scope': scopeId,
        'delivery': parameters['delivery'],
        'family': family,
        'side': side,
        'reviewed': reviewedDigest,
        'projection': projection,
        'authority': hostAuthorityDigest,
      }),
      transaction: tx,
    );
    if (withdrawalAuditDigest != null) {
      await _timezoneBindFollowupWithdrawal(
        tx,
        upgradeId: upgradeId,
        admittedGeneration: admittedGeneration,
        scopeId: scopeId,
        deliveryId: deliveryId,
        family: family,
        reviewedDigest: reviewedDigest,
        auditDigest: withdrawalAuditDigest,
        capture: captured,
      );
    }
  }

  Future<List<String>> _timezoneAuthorizeAttendeeFollowup(
    Transaction tx,
    UuidValue deliveryId,
    String family,
    Map facts,
    String payload,
  ) async {
    final followup = family == 'attendeeRefresh' || family == 'attendeeCounter';
    if (followup) {
      return _timezoneAttendeeFollowupIdentity(
        tx,
        deliveryId,
        family,
        facts,
        payload,
      );
    } else if (family == 'attendeeSuffixResponse') {
      final response = await CalendarInvitationSuffixResponseRecord.db.findById(
        _session,
        deliveryId,
        transaction: tx,
      );
      if (response == null ||
          response.entryId.toString() != facts['entryId'] ||
          response.sourceId.toString() != facts['sourceId'] ||
          response.payload != payload ||
          response.payloadDigest != facts['wireDigest']) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      await _InvitationSuffixWorker(this)._authorizeExact(
        response,
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
      return [
        deliveryId.toString(),
        response.scopeKey,
        response.recipientKey,
        response.recipientAddress,
        response.organizerAddress,
        response.routeRef,
        response.payloadDigest,
      ];
    } else {
      final response = await CalendarInvitationResponseRecord.db.findById(
        _session,
        deliveryId,
        transaction: tx,
      );
      if (response == null ||
          response.entryId.toString() != facts['entryId'] ||
          response.sourceId.toString() != facts['sourceId'] ||
          response.payload != payload ||
          response.payloadDigest != facts['wireDigest']) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      final withdrawal = await _InvitationResponseWorker(this)._authorizeExact(
        response,
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
      if (withdrawal != null) throw _failure(CalendarFailureCode.unavailable);
      return [
        deliveryId.toString(),
        response.scopeKey,
        response.recipientKey,
        response.recipientAddress,
        response.organizerAddress,
        response.routeRef,
        response.targetKey,
        response.payloadDigest,
      ];
    }
  }

  Future<List<String>> _timezoneAttendeeFollowupIdentity(
    Transaction tx,
    UuidValue deliveryId,
    String family,
    Map facts,
    String payload,
  ) async {
    const phase = CalendarAuthorizationPhase.finalWrite;
    bool matches(
      UuidValue entryId,
      UuidValue sourceId,
      String saved,
      String digest,
    ) =>
        entryId.toString() == facts['entryId'] &&
        sourceId.toString() == facts['sourceId'] &&
        saved == payload &&
        digest == facts['wireDigest'];
    final CalendarInvitationResponseSubmission? submission;
    if (family == 'attendeeRefresh') {
      final worker = _AttendeeRefreshWorker(this);
      final row = await worker._load(deliveryId, tx);
      if (row == null ||
          !matches(row.entryId, row.sourceId, row.payload, row.payloadDigest)) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      submission = await worker._authorizeExact(
        row,
        tx,
        phase,
        verifyPrivateSource: true,
      );
    } else {
      final worker = _AttendeeCounterWorker(this);
      final row = await worker._load(deliveryId, tx);
      if (row == null ||
          !matches(row.entryId, row.sourceId, row.payload, row.payloadDigest)) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      submission = await worker._authorizeExact(
        row,
        tx,
        phase,
        verifyPrivateSource: true,
      );
    }
    if (submission == null || submission.payload != payload) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return [
      family,
      deliveryId.toString(),
      submission.scopeKey,
      submission.attendeeAddress,
      submission.organizer.address,
      submission.organizer.routeRef,
      facts['sourceDigest'] as String,
    ];
  }
}

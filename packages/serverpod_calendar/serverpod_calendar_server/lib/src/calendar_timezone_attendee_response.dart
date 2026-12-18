part of 'calendar_module.dart';

extension _TimezoneAttendeeResponse on CalendarService {
  Future<void> _timezoneAttendeeResponse(
    Transaction tx, {
    required UuidValue upgradeId,
    required int admittedGeneration,
    required int scopeId,
    required UuidValue deliveryId,
    required bool candidate,
    required String reviewedDigest,
    required String hostAuthorityDigest,
  }) async {
    final gate = _runtime.timezoneActivation;
    bool coordinated() =>
        _invitations.host.guarantee ==
            CalendarAuthorizationGuarantee.coordinated &&
        _irRuntime.host.guarantee == CalendarAuthorizationGuarantee.coordinated;
    if (gate == null ||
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
    };
    final result = await _session.db.unsafeQuery(
      'SELECT public.serverpod_calendar_read_timezone_attendee_response($keys)::text',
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

    final response = await CalendarInvitationResponseRecord.db.findById(
      _session,
      deliveryId,
      transaction: tx,
    );
    if (response == null ||
        response.entryId.toString() != facts['entryId'] ||
        response.sourceId.toString() != facts['sourceId'] ||
        response.payload != captured['payload'] ||
        response.payloadDigest != facts['wireDigest']) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final withdrawal = await _InvitationResponseWorker(this)._authorizeExact(
      response,
      tx,
      CalendarAuthorizationPhase.finalWrite,
    );
    if (withdrawal != null || !coordinated()) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final projection = _schedulingValue(
      () => _timezoneDeliveryProjection(
        [
          deliveryId.toString(),
          response.scopeKey,
          response.recipientKey,
          response.recipientAddress,
          response.organizerAddress,
          response.routeRef,
          response.targetKey,
          response.payloadDigest,
        ],
        (facts['zones'] as List).cast<String>(),
        (captured['wires'] as List).cast<String>(),
      ),
    );
    await _session.db.unsafeQuery(
      'SELECT public.serverpod_calendar_record_timezone_followup_proof('
      'CAST(@upgrade AS uuid), @generation, @scope, \'attendeeResponse\', '
      'CAST(@delivery AS uuid), @side, @reviewed, @projection, @authority)',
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

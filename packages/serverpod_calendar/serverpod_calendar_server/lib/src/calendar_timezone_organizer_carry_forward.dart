part of 'calendar_module.dart';

extension _TimezoneOrganizerCarryForward on CalendarService {
  Future<void> _timezoneOrganizerCarryForward(
    Transaction tx, {
    required UuidValue upgradeId,
    required int scopeId,
    required UuidValue deliveryId,
    required String hostAuthorityDigest,
    String? reviewedDigest,
    String? retryAuditDigest,
  }) async {
    final gate = _runtime.timezoneActivation;
    if (gate == null ||
        _scheduling.host.guarantee !=
            CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    // Match the preparation lock order and keep the authorization and the
    // disposition check in the same host-coordinated transaction.
    await _session.db.unsafeQuery(
      'SELECT id FROM public.serverpod_calendar_timezone_activation '
      'WHERE id = 1 FOR UPDATE',
      transaction: tx,
    );
    final retryArguments = retryAuditDigest == null
        ? ''
        : ', @retryLimit, @audit';
    final parameters = {
      'upgrade': upgradeId.toString(),
      'generation': gate.generation,
      'scope': scopeId,
      'delivery': deliveryId.toString(),
      if (retryAuditDigest != null)
        'retryLimit': _scheduling.options.maxAttempts,
      'audit': ?retryAuditDigest,
    };
    final rows = await _session.db.unsafeQuery(
      'SELECT public.serverpod_calendar_read_timezone_organizer_carry_forward('
      'CAST(@upgrade AS uuid), @generation, @scope, CAST(@delivery AS uuid)$retryArguments)::text',
      parameters: QueryParameters.named(parameters),
      transaction: tx,
    );
    final captured =
        jsonDecode(rows.single.single as String) as Map<String, dynamic>;
    final active = captured['currentArtifact'] as Map<String, dynamic>;
    if (active['iana'] != gate.identity.iana ||
        active['sha256'] != gate.identity.digest ||
        captured['profile'] != gate.identity.profile ||
        reviewedDigest != null &&
            captured['carryForwardDigest'] != reviewedDigest) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final worker = _SchedulingWorker(this);
    final delivery = await worker._delivery(deliveryId, tx);
    final publication = await CalendarSchedulingPublicationRecord.db.findById(
      _session,
      UuidValue.fromString(captured['publicationId'] as String),
      transaction: tx,
    );
    final meeting = await CalendarSchedulingMeetingRecord.db.findById(
      _session,
      UuidValue.fromString(captured['meetingId'] as String),
      transaction: tx,
    );
    if (delivery == null || publication == null || meeting == null) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    // Reuse the worker's method-specific context and policy without invoking
    // its authorizer's delivery-state transitions or its transport.
    final context = await worker._context(delivery, publication, meeting, tx);
    await _schedulingHostCheck(
      context,
      tx,
      CalendarAuthorizationPhase.finalWrite,
    );
    if (_scheduling.host.guarantee !=
        CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    const binding =
        'CAST(@upgrade AS uuid), @generation, @scope, CAST(@delivery AS uuid)';
    await _session.db.unsafeQuery(
      reviewedDigest == null
          ? 'SELECT public.serverpod_calendar_check_timezone_organizer_carry_forward('
                '$binding, @authority$retryArguments)'
          : 'SELECT public.serverpod_calendar_stage_timezone_organizer_carry_forward('
                '$binding, @reviewed, @authority$retryArguments)',
      parameters: QueryParameters.named({
        ...parameters,
        'authority': hostAuthorityDigest,
        'reviewed': ?reviewedDigest,
      }),
      transaction: tx,
    );
  }
}

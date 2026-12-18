part of 'calendar_module.dart';

extension _TimezoneOrganizerRefresh on CalendarService {
  Future<void> _timezoneOrganizerRefreshSource(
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
    if (gate == null ||
        gate.generation != admittedGeneration + (candidate ? 1 : 0) ||
        _refresh.guarantee != CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    await _session.db.unsafeQuery(
      'SELECT id FROM public.serverpod_calendar_timezone_activation '
      'WHERE id = 1 FOR UPDATE',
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
      'SELECT public.serverpod_calendar_read_timezone_organizer_refresh($keys)::text',
      parameters: QueryParameters.named(parameters),
      transaction: tx,
    );
    final captured = jsonDecode(result.single.single as String) as Map;
    final facts = jsonDecode(captured['factsJson'] as String) as Map;
    final side = candidate ? 'candidate' : 'current';
    final artifact = facts['${side}Artifact'] as Map;
    if (captured['inputDigest'] != reviewedDigest ||
        artifact['iana'] != gate.identity.iana ||
        artifact['sha256'] != gate.identity.digest ||
        facts['profile'] != gate.identity.profile) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    final worker = _RefreshWorker(this);
    final row = await worker._load(deliveryId, tx);
    if (row == null) throw _failure(CalendarFailureCode.unavailable);
    final meeting = await worker._meeting(row, tx);
    final submission = await worker._authorizedSubmission(
      row,
      meeting,
      tx,
      CalendarAuthorizationPhase.finalWrite,
    );
    if (submission.deliveryKey != deliveryId ||
        submission.payload != captured['payload'] ||
        _schedulingDigest(submission.payload) != facts['wireDigest'] ||
        _refresh.guarantee != CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    await _session.db.unsafeQuery(
      'SELECT public.serverpod_calendar_record_timezone_organizer_refresh_source('
      '$keys, @side, @reviewed, @authority)',
      parameters: QueryParameters.named({
        ...parameters,
        'side': side,
        'reviewed': reviewedDigest,
        'authority': hostAuthorityDigest,
      }),
      transaction: tx,
    );
  }
}

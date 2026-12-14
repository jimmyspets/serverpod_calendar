part of 'calendar_module.dart';

extension _TimezoneAlarmCarryForward on CalendarService {
  Future<Map<String, Object?>> _reviewTimezoneAlarmCarryForward(
    Transaction tx, {
    required UuidValue upgradeId,
    required int scopeId,
    required UuidValue planId,
    required Map<UuidValue, String> handoffAuditDigests,
    required String hostAuthorityDigest,
    required String? rebuildApprovalDigest,
  }) async {
    final gate = _runtime.timezoneActivation;
    final alarms = _runtime.alarms;
    if (gate == null ||
        alarms == null ||
        alarms.policy.guarantee != CalendarAuthorizationGuarantee.coordinated ||
        handoffAuditDigests.length > 10000 ||
        !RegExp(r'^[0-9a-f]{64}$').hasMatch(hostAuthorityDigest)) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    final audits = {
      for (final entry in handoffAuditDigests.entries)
        entry.key.toString(): entry.value,
    };
    await _session.db.unsafeQuery(
      'SELECT id FROM public.serverpod_calendar_timezone_activation '
      'WHERE id = 1 FOR UPDATE',
      transaction: tx,
    );
    final rows = await _session.db.unsafeQuery(
      'SELECT public.serverpod_calendar_read_timezone_alarm_carry_forward('
      'CAST(@upgrade AS uuid), @generation, @scope, CAST(@plan AS uuid), '
      'CAST(@audits AS jsonb), CAST(@approval AS text))::text',
      transaction: tx,
      parameters: QueryParameters.named({
        'upgrade': upgradeId.toString(),
        'generation': gate.generation,
        'scope': scopeId,
        'plan': planId.toString(),
        'audits': jsonEncode(audits),
        'approval': rebuildApprovalDigest,
      }),
    );
    final checked =
        jsonDecode(rows.single.single as String) as Map<String, Object?>;
    final current = checked['currentArtifact'] as Map<String, Object?>;
    if (current['iana'] != gate.identity.iana ||
        current['sha256'] != gate.identity.digest ||
        checked['profile'] != gate.identity.profile) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    final worker = _AlarmWorker(this);
    final alarmId = UuidValue.fromString(checked['alarmId'] as String);
    final snapshot = await worker._snapshot(alarmId, tx);
    final plan = await CalendarAlarmPlanRecord.db.findById(
      _session,
      planId,
      transaction: tx,
    );
    if (snapshot == null ||
        plan?.alarmId != alarmId ||
        plan?.timingDigest != snapshot.digest ||
        !await worker._authorized(
          snapshot,
          tx,
          CalendarAuthorizationPhase.finalWrite,
        )) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    final firingProofs = checked['firings'] as List<Object?>;
    for (final entry in firingProofs) {
      final fact = entry as Map<String, Object?>;
      final firing = await CalendarAlarmFiringRecord.db.findById(
        _session,
        UuidValue.fromString(fact['firingId'] as String),
        transaction: tx,
      );
      if (firing == null ||
          await worker._checkDelivery(
                worker._intent(firing, snapshot.row),
                tx,
                CalendarAlarmBackgroundOperation.dispatch,
                allowFutureDue: true,
              ) !=
              CalendarAlarmDeliveryCheck.eligible) {
        throw _failure(CalendarFailureCode.unavailable);
      }
    }

    return {
      'carryForwardDigest': checked['carryForwardDigest'],
      'hostAuthorityDigest': hostAuthorityDigest,
      'handoffAudits': audits,
      'rebuildApprovalDigest': ?rebuildApprovalDigest,
    };
  }
}

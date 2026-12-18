part of 'calendar_module.dart';

extension _TimezoneFreeBusyCarryForward on CalendarService {
  Future<void> _authorizeTimezoneFreeBusyCarryForward(
    Transaction tx, {
    required UuidValue upgradeId,
    required int scopeId,
    required UuidValue deliveryId,
    required String reviewedDigest,
  }) async {
    final gate = _runtime.timezoneActivation;
    if (gate == null ||
        _fbRuntime.host.guarantee !=
            CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    await _session.db.unsafeQuery(
      'SELECT id FROM public.serverpod_calendar_timezone_activation '
      'WHERE id = 1 FOR UPDATE',
      transaction: tx,
    );
    final rows = await _session.db.unsafeQuery(
      'SELECT public.serverpod_calendar_read_timezone_freebusy_carry_forward('
      'CAST(@upgrade AS uuid), @generation, @scope, CAST(@delivery AS uuid))::text',
      transaction: tx,
      parameters: QueryParameters.named({
        'upgrade': upgradeId.toString(),
        'generation': gate.generation,
        'scope': scopeId,
        'delivery': deliveryId.toString(),
      }),
    );
    final captured =
        jsonDecode(rows.single.single as String) as Map<String, dynamic>;
    final active = captured['currentArtifact'] as Map<String, dynamic>;
    if (active['iana'] != gate.identity.iana ||
        active['sha256'] != gate.identity.digest ||
        captured['profile'] != gate.identity.profile ||
        captured['savedTimezoneIdentity'] != _occurrenceTimezoneIdentity ||
        captured['carryForwardDigest'] != reviewedDigest) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final delivery = await CalendarFreeBusyDeliveryRecord.db.findById(
      _session,
      deliveryId,
      transaction: tx,
    );
    final command = await CalendarFreeBusyCommandRecord.db.findById(
      _session,
      UuidValue.fromString(captured['commandId'] as String),
      transaction: tx,
    );
    if (delivery == null ||
        command == null ||
        delivery.commandId != command.id) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    try {
      await _fbDispatchCheck(
        command,
        delivery,
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
    } on _FreeBusyBasisChanged {
      throw _failure(CalendarFailureCode.unavailable);
    }
    if (_fbRuntime.host.guarantee !=
        CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }
  }
}

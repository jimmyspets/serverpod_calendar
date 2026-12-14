part of 'calendar_module.dart';

extension _TimezoneFreeBusyCarryForward on CalendarService {
  Future<void> _authorizeTimezoneFreeBusyCarryForward(
    Transaction tx, {
    required UuidValue upgradeId,
    required int scopeId,
    required UuidValue deliveryId,
    required String reviewedDigest,
    String? retryAuditDigest,
    String? withdrawalAuditDigest,
  }) async {
    await _reviewTimezoneFreeBusyCarryForward(
      tx,
      upgradeId: upgradeId,
      scopeId: scopeId,
      deliveryId: deliveryId,
      reviewedDigest: reviewedDigest,
      retryAuditDigest: retryAuditDigest,
      withdrawalAuditDigest: withdrawalAuditDigest,
    );
  }

  Future<Map<String, Object?>> _reviewTimezoneFreeBusyCarryForward(
    Transaction tx, {
    required UuidValue upgradeId,
    required int scopeId,
    required UuidValue deliveryId,
    required String reviewedDigest,
    String? dataFreeArtifact,
    String? retryAuditDigest,
    String? withdrawalAuditDigest,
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
    final reader = dataFreeArtifact == null
        ? 'serverpod_calendar_read_timezone_freebusy_carry_forward'
        : 'serverpod_calendar_read_timezone_freebusy_data_free';
    final optionalArguments = withdrawalAuditDigest != null
        ? ', NULL, NULL, CAST(@withdrawalAudit AS text)'
        : retryAuditDigest != null
        ? ', @retryLimit, @retryAudit'
        : '';
    final rows = await _session.db.unsafeQuery(
      'SELECT public.$reader('
      'CAST(@upgrade AS uuid), @generation, @scope, CAST(@delivery AS uuid)$optionalArguments)::text',
      transaction: tx,
      parameters: QueryParameters.named({
        'upgrade': upgradeId.toString(),
        'generation': gate.generation,
        'scope': scopeId,
        'delivery': deliveryId.toString(),
        if (retryAuditDigest != null)
          'retryLimit': _fbRuntime.options.maxAttempts,
        'retryAudit': ?retryAuditDigest,
        'withdrawalAudit': ?withdrawalAuditDigest,
      }),
    );
    final captured =
        jsonDecode(rows.single.single as String) as Map<String, dynamic>;
    final active =
        captured[dataFreeArtifact ?? 'currentArtifact'] as Map<String, dynamic>;
    final digest =
        captured[dataFreeArtifact == null
            ? 'carryForwardDigest'
            : 'inputDigest'];
    if (active['iana'] != gate.identity.iana ||
        active['sha256'] != gate.identity.digest ||
        captured['profile'] != gate.identity.profile ||
        (dataFreeArtifact == null &&
            captured['savedTimezoneIdentity'] != _occurrenceTimezoneIdentity) ||
        digest != reviewedDigest) {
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
    if (dataFreeArtifact != null && command.action == 'request') {
      final components = _fbParse(command.payload!).components;
      if (components.length != 1 ||
          components.single.groups.isNotEmpty ||
          components.single.requestStatuses.isNotEmpty) {
        throw _failure(CalendarFailureCode.unavailable);
      }
    }
    if (withdrawalAuditDigest != null) {
      final parent = await _activeInScope(
        command.scopeKey,
        command.calendarId!,
        tx,
      );
      final source = command.sourceId == null
          ? null
          : await CalendarFreeBusySourceRecord.db.findById(
              _session,
              command.sourceId!,
              transaction: tx,
            );
      await _fbAuthorize(
        CalendarFreeBusyExchangePolicyContext(
          operation: CalendarFreeBusyExchangeOperation.withdraw,
          scopeKey: command.scopeKey,
          ownerKey: command.ownerKey,
          mailbox: _fbCommandMailbox(command),
          calendar: parent.snapshot,
          sourceMessage: source == null ? null : _fbStoredSource(source),
          originRef: source?.originRef,
          commandId: command.id,
          sourceId: command.sourceId,
          payloadDigest: command.payloadDigest,
          message: _fbParse(command.payload!),
          deliveryKey: deliveryId.toString(),
          route: CalendarSchedulingRoute(
            delivery.recipientAddress!,
            delivery.routeRef!,
          ),
        ),
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
    } else {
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
    }
    if (_fbRuntime.host.guarantee !=
        CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return {
      'artifact': active,
      'profile': gate.identity.profile,
      'inputDigest': digest,
    };
  }
}

part of 'calendar_module.dart';

extension _TimezoneFreeBusyCommandBinding on CalendarService {
  Future<Map<String, Object?>> _timezoneFreeBusyCommandBinding(
    Transaction tx, {
    required UuidValue upgradeId,
    required int scopeId,
    required UuidValue commandId,
    required Map<String, Object> candidateBuild,
    required Map<
      UuidValue,
      ({String carryForwardDigest, String hostAuthorityDigest})
    >
    authorizedDeliveries,
    required bool stage,
    required Map<UuidValue, String> retryAuditDigests,
    required Map<UuidValue, String> acceptanceAuditDigests,
    required Map<UuidValue, String> withdrawalAuditDigests,
  }) async {
    final gate = _runtime.timezoneActivation;
    if (gate == null ||
        authorizedDeliveries.isEmpty ||
        authorizedDeliveries.length + acceptanceAuditDigests.length > 64 ||
        acceptanceAuditDigests.keys.any(authorizedDeliveries.containsKey) ||
        !retryAuditDigests.keys.every(authorizedDeliveries.containsKey) ||
        (withdrawalAuditDigests.isNotEmpty &&
            (retryAuditDigests.isNotEmpty ||
                withdrawalAuditDigests.length != authorizedDeliveries.length ||
                !withdrawalAuditDigests.keys.every(
                  authorizedDeliveries.containsKey,
                )))) {
      throw _failure(CalendarFailureCode.unavailable);
    }

    final reviewedCandidate = Map<String, Object>.unmodifiable(candidateBuild);
    final reviewedDeliveries = Map.unmodifiable(authorizedDeliveries);
    final reviewedAudits = Map.unmodifiable(retryAuditDigests);
    final reviewedWithdrawals = Map.unmodifiable(withdrawalAuditDigests);
    final authorization = <String, Object>{
      for (final entry in acceptanceAuditDigests.entries)
        entry.key.toString(): {'acceptanceAuditDigest': entry.value},
    };
    final deliveryIds = reviewedDeliveries.keys.toList()
      ..sort((left, right) => left.toString().compareTo(right.toString()));
    for (final deliveryId in deliveryIds) {
      final fact = reviewedDeliveries[deliveryId]!;
      final audit = reviewedAudits[deliveryId];
      final withdrawalAudit = reviewedWithdrawals[deliveryId];
      await _authorizeTimezoneFreeBusyCarryForward(
        tx,
        upgradeId: upgradeId,
        scopeId: scopeId,
        deliveryId: deliveryId,
        reviewedDigest: fact.carryForwardDigest,
        retryAuditDigest: audit,
        withdrawalAuditDigest: withdrawalAudit,
      );
      authorization[deliveryId.toString()] = {
        'carryForwardDigest': fact.carryForwardDigest,
        'hostAuthorityDigest': fact.hostAuthorityDigest,
        if (audit != null) 'retryLimit': _fbRuntime.options.maxAttempts,
        'retryAuditDigest': ?audit,
        'withdrawalAuditDigest': ?withdrawalAudit,
      };
    }

    final function = stage
        ? 'serverpod_calendar_stage_timezone_freebusy_command_binding'
        : 'serverpod_calendar_check_timezone_freebusy_command_binding';
    final rows = await _session.db.unsafeQuery(
      'SELECT public.$function(CAST(@upgrade AS uuid), @generation, @scope, '
      'CAST(@command AS uuid), CAST(@old AS jsonb), CAST(@candidate AS jsonb), '
      'CAST(@authorization AS jsonb))::text',
      transaction: tx,
      parameters: QueryParameters.named({
        'upgrade': upgradeId.toString(),
        'generation': gate.generation,
        'scope': scopeId,
        'command': commandId.toString(),
        'old': jsonEncode(CalendarModule.compiledTimezoneMaintenanceIdentity()),
        'candidate': jsonEncode(reviewedCandidate),
        'authorization': jsonEncode(authorization),
      }),
    );
    return jsonDecode(rows.single.single as String) as Map<String, Object?>;
  }
}

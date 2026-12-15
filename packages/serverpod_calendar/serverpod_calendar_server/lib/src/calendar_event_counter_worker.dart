part of 'calendar_module.dart';

final class _CounterWorker {
  _CounterWorker(this.service);
  final CalendarService service;
  Session get session => service._session;
  CalendarSchedulingOptions get options => service._scheduling.options;

  Future<void> run() async {
    final due = await session.db.unsafeQuery(
      'SELECT id, "scopeKey" FROM serverpod_calendar_counter_decline '
      'WHERE "terminalAt" IS NULL AND "nextAttemptAt" <= clock_timestamp() '
      'AND ("leaseUntil" IS NULL OR "leaseUntil" <= clock_timestamp()) '
      'ORDER BY "nextAttemptAt", id LIMIT @limit',
      parameters: QueryParameters.named({'limit': options.batchSize}),
    );
    for (final entry in due) {
      try {
        final id = UuidValue.fromString(entry[0].toString());
        final scope = entry[1].toString();
        final claim = await service._scopeTransaction(scope, (tx, _) async {
          final row = await _load(id, tx);
          final now = await service._revisionTime(tx);
          if (row == null ||
              row.scopeKey != scope ||
              row.terminalAt != null ||
              row.nextAttemptAt.isAfter(now) ||
              row.leaseUntil?.isAfter(now) == true) {
            return null;
          }
          await _closeAttempt(row, now, tx, 'uncertain');
          if (!row.expiresAt.isAfter(now) || row.attemptCount >= 8) {
            await _save(
              row,
              now,
              tx,
              terminal: row.expiresAt.isAfter(now)
                  ? CalendarSchedulingDeliveryState.failed
                  : CalendarSchedulingDeliveryState.expired,
              result: 'attemptOrExpiryLimit',
            );
            return null;
          }
          if (await _eligible(
                row,
                now,
                tx,
                CalendarAuthorizationPhase.preliminaryWrite,
              ) ==
              null) {
            return null;
          }
          final claimedAt = await service._revisionTime(tx);
          if (!row.expiresAt.isAfter(claimedAt)) {
            await _save(
              row,
              claimedAt,
              tx,
              terminal: CalendarSchedulingDeliveryState.expired,
              result: 'expired',
            );
            return null;
          }
          row.attemptCount++;
          row.leaseToken = const Uuid().v4obj();
          row.leaseUntil = claimedAt.add(const Duration(seconds: 120));
          row.state = CalendarSchedulingDeliveryState.claimed;
          await CalendarCounterDeclineRecord.db.updateRow(
            session,
            row,
            transaction: tx,
          );
          await CalendarCounterAttemptRecord.db.insertRow(
            session,
            CalendarCounterAttemptRecord(
              declineId: row.id!,
              attemptNumber: row.attemptCount,
              leaseToken: row.leaseToken!,
              startedAt: claimedAt,
              outcome: 'claimed',
            ),
            transaction: tx,
          );
          return row;
        });
        if (claim == null) continue;
        final ready = await service._scopeTransaction(scope, (tx, _) async {
          final current = await _load(id, tx);
          final now = await service._revisionTime(tx);
          if (!_owns(current, claim, now)) return null;
          final submission = await _eligible(
            current!,
            now,
            tx,
            CalendarAuthorizationPhase.finalWrite,
          );
          if (submission == null) return null;
          final checkedAt = await service._revisionTime(tx);
          if (!_owns(current, claim, checkedAt)) return null;
          if (!current.expiresAt.isAfter(checkedAt)) {
            await _closeAttempt(current, checkedAt, tx, 'expired');
            await _save(
              current,
              checkedAt,
              tx,
              terminal: CalendarSchedulingDeliveryState.expired,
              result: 'expired',
            );
            return null;
          }
          return submission;
        });
        if (ready == null) continue;
        var outcome = CalendarSchedulingTransportOutcome.uncertain;
        try {
          outcome =
              (await service._counters.transport
                      .submit(session, ready)
                      .timeout(const Duration(seconds: 30)))
                  .outcome;
        } catch (_) {
          // Reuse the same delivery key if submission may already have succeeded.
        }
        await service._scopeTransaction(scope, (tx, _) async {
          final current = await _load(id, tx);
          final now = await service._revisionTime(tx);
          if (!_owns(current, claim, now)) return;
          await _closeAttempt(current!, now, tx, outcome.name);
          final terminal = switch (outcome) {
            CalendarSchedulingTransportOutcome.accepted =>
              CalendarSchedulingDeliveryState.accepted,
            CalendarSchedulingTransportOutcome.permanentFailure =>
              CalendarSchedulingDeliveryState.failed,
            _ when current.attemptCount >= 8 =>
              CalendarSchedulingDeliveryState.failed,
            _ => null,
          };
          await _save(
            current,
            now,
            tx,
            terminal: terminal,
            result: outcome.name,
          );
        });
      } on CalendarException catch (error) {
        if (error.code != CalendarFailureCode.unavailable) rethrow;
      }
    }
    await _cleanup();
  }

  Future<CalendarCounterDeclineRecord?> _load(UuidValue id, Transaction tx) =>
      CalendarCounterDeclineRecord.db.findById(session, id, transaction: tx);

  bool _owns(
    CalendarCounterDeclineRecord? row,
    CalendarCounterDeclineRecord claim,
    DateTime now,
  ) =>
      row != null &&
      row.scopeKey == claim.scopeKey &&
      row.terminalAt == null &&
      row.state == CalendarSchedulingDeliveryState.claimed &&
      row.attemptCount == claim.attemptCount &&
      row.leaseToken == claim.leaseToken &&
      row.leaseUntil?.isAfter(now) == true;

  Future<CalendarSchedulingSubmission?> _eligible(
    CalendarCounterDeclineRecord row,
    DateTime now,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (!row.expiresAt.isAfter(now)) {
      await _closeAttempt(row, now, tx, 'expired');
      await _save(
        row,
        now,
        tx,
        terminal: CalendarSchedulingDeliveryState.expired,
        result: 'expired',
      );
      return null;
    }
    try {
      final (proposal, meeting) = await _source(row, tx);
      if (meeting.generation != row.generation ||
          meeting.latestPublicationId != row.publicationId) {
        await _closeAttempt(row, now, tx, 'superseded');
        await _save(
          row,
          now,
          tx,
          terminal: CalendarSchedulingDeliveryState.superseded,
          result: 'superseded',
        );
        return null;
      }
      return await _authorizedSubmission(row, proposal, meeting, tx, phase);
    } on CalendarException catch (error) {
      final retryable = error.code == CalendarFailureCode.unavailable;
      await _closeAttempt(row, now, tx, retryable ? 'unavailable' : 'blocked');
      await _save(
        row,
        now,
        tx,
        terminal: retryable ? null : CalendarSchedulingDeliveryState.blocked,
        result: retryable ? 'unavailable' : 'blocked',
      );
      return null;
    }
  }

  Future<(CalendarCounterProposalRecord, CalendarSchedulingMeetingRecord)>
  _source(
    CalendarCounterDeclineRecord row,
    Transaction tx,
  ) async {
    final proposal = await CalendarCounterProposalRecord.db.findById(
      session,
      row.proposalId,
      transaction: tx,
    );
    if (proposal == null ||
        proposal.scopeKey != row.scopeKey ||
        proposal.disposition != CalendarEventCounterDisposition.declined ||
        proposal.declineId != row.id ||
        proposal.publicationId != row.publicationId) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final meeting = await CalendarSchedulingMeetingRecord.db.findById(
      session,
      proposal.meetingId,
      transaction: tx,
    );
    if (meeting == null ||
        meeting.scopeKey != row.scopeKey ||
        meeting.purpose != CalendarSchedulingBindingPurpose.invitation) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    return (proposal, meeting);
  }

  Future<CalendarSchedulingSubmission> _authorizedSubmission(
    CalendarCounterDeclineRecord row,
    CalendarCounterProposalRecord proposal,
    CalendarSchedulingMeetingRecord meeting,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    final basis = await service._counterBasis(
      row.scopeKey,
      meeting.eventId,
      row.attendeeAddress,
      tx,
      publicationId: row.publicationId,
      original: proposal.originalStart,
    );
    if (!await service._counterEligible(basis, tx)) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    final source = service._counterStored(proposal, basis);
    final authority = service._counterStoredRoute(row, basis, proposal);
    await service._counterAuthorize(
      service._counterContext(
        CalendarEventCounterOperation.dispatchDecline,
        basis,
        proposal.attendeeAddress,
        proposal.originReference,
        source,
        proposal.sourceDigest,
        proposalId: proposal.id,
        authority: authority,
        outgoing: _counterParse(
          utf8.encode(row.payload),
          IcalendarSchedulingMethod.declineCounter,
          allowInstance: basis.original != null,
        ),
        outgoingDigest: row.payloadDigest,
      ),
      tx,
      phase,
    );
    return CalendarSchedulingSubmission(
      deliveryKey: row.id!,
      publicationId: row.publicationId,
      scopeKey: row.scopeKey,
      organizerAddress: row.organizerAddress,
      recipient: authority.routes.single,
      payload: row.payload,
    );
  }

  Future<void> _closeAttempt(
    CalendarCounterDeclineRecord row,
    DateTime now,
    Transaction tx,
    String outcome,
  ) async {
    if (row.leaseToken == null) return;
    final attempt = await CalendarCounterAttemptRecord.db.findFirstRow(
      session,
      where: (entry) =>
          entry.declineId.equals(row.id!) &
          entry.attemptNumber.equals(row.attemptCount),
      transaction: tx,
    );
    if (attempt == null || attempt.leaseToken != row.leaseToken) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    if (attempt.finishedAt == null) {
      attempt.finishedAt = now;
      attempt.outcome = outcome;
      await CalendarCounterAttemptRecord.db.updateRow(
        session,
        attempt,
        transaction: tx,
      );
    }
  }

  Future<void> _save(
    CalendarCounterDeclineRecord row,
    DateTime now,
    Transaction tx, {
    required CalendarSchedulingDeliveryState? terminal,
    required String result,
  }) async {
    row.state = terminal ?? CalendarSchedulingDeliveryState.pending;
    row.resultCode = result;
    row.leaseToken = null;
    row.leaseUntil = null;
    if (terminal == null) {
      row.nextAttemptAt = now.add(
        Duration(seconds: min(3600, 30 << min(row.attemptCount, 7))),
      );
    } else {
      row.terminalAt = now;
    }
    await CalendarCounterDeclineRecord.db.updateRow(
      session,
      row,
      transaction: tx,
    );
  }

  Future<void> _cleanup() async {
    final changes = await session.db.unsafeQuery(
      'SELECT p.id, p."scopeKey" FROM serverpod_calendar_counter_proposal p '
      'WHERE (p."resolvedAt" IS NULL AND p."expiresAt" <= clock_timestamp()) OR '
      '(p."resolvedAt" < clock_timestamp() - interval \'30 days\' AND NOT EXISTS '
      '(SELECT 1 FROM serverpod_calendar_counter_decline d WHERE d."proposalId" = p.id '
      'AND (d."terminalAt" IS NULL OR d."terminalAt" >= clock_timestamp() - interval \'30 days\')) '
      'AND NOT EXISTS (SELECT 1 FROM serverpod_calendar_scheduling_delivery d '
      'WHERE d."publicationId" = p."resultPublicationId" AND d."terminalAt" IS NULL)) '
      'ORDER BY COALESCE(p."resolvedAt", p."expiresAt"), p.id LIMIT @limit',
      parameters: QueryParameters.named({'limit': options.batchSize}),
    );
    for (final entry in changes) {
      final scope = entry[1].toString();
      await service._scopeTransaction(scope, (tx, _) async {
        final row = await CalendarCounterProposalRecord.db.findById(
          session,
          UuidValue.fromString(entry[0].toString()),
          transaction: tx,
        );
        if (row == null || row.scopeKey != scope) return;
        final now = await service._revisionTime(tx);
        if (row.resolvedAt == null) {
          if (row.disposition == CalendarEventCounterDisposition.pending &&
              !row.expiresAt.isAfter(now)) {
            row.disposition = CalendarEventCounterDisposition.expired;
            row.resolvedAt = row.expiresAt;
            await CalendarCounterProposalRecord.db.updateRow(
              session,
              row,
              transaction: tx,
            );
          }
          return;
        }
        final cutoff = now.subtract(_counterRetention);
        if (!row.resolvedAt!.isBefore(cutoff)) return;
        if (row.resultPublicationId case final id?) {
          if (await CalendarSchedulingDeliveryRecord.db.count(
                session,
                where: (entry) =>
                    entry.publicationId.equals(id) &
                    entry.terminalAt.equals(null),
                limit: 1,
                transaction: tx,
              ) !=
              0) {
            return;
          }
        }
        final decline = await CalendarCounterDeclineRecord.db.findFirstRow(
          session,
          where: (entry) => entry.proposalId.equals(row.id!),
          transaction: tx,
        );
        if (decline != null) {
          if (decline.scopeKey != scope ||
              decline.id != row.declineId ||
              decline.terminalAt?.isBefore(cutoff) != true) {
            return;
          }
          await CalendarCounterAttemptRecord.db.deleteWhere(
            session,
            where: (attempt) => attempt.declineId.equals(decline.id!),
            transaction: tx,
          );
          await CalendarCounterDeclineRecord.db.deleteRow(
            session,
            decline,
            transaction: tx,
          );
        }
        await CalendarCounterIngressRecord.db.deleteWhere(
          session,
          where: (entry) => entry.proposalId.equals(row.id!),
          transaction: tx,
        );
        await CalendarCounterProposalRecord.db.deleteRow(
          session,
          row,
          transaction: tx,
        );
      });
    }
  }
}

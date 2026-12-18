part of 'calendar_module.dart';

final class _OrganizerAddWorker {
  _OrganizerAddWorker(this.service);
  final CalendarService service;
  Session get session => service._session;
  CalendarSchedulingOptions get options => service._scheduling.options;

  Future<void> run() async {
    final due = await session.db.unsafeQuery(
      'SELECT id, "scopeKey" FROM serverpod_calendar_organizer_add_delivery '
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
          await CalendarOrganizerAddDeliveryRecord.db.updateRow(
            session,
            row,
            transaction: tx,
          );
          await CalendarOrganizerAddAttemptRecord.db.insertRow(
            session,
            CalendarOrganizerAddAttemptRecord(
              deliveryId: row.id!,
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
              (await service._scheduling.addTransport!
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

  Future<CalendarOrganizerAddDeliveryRecord?> _load(
    UuidValue id,
    Transaction tx,
  ) => CalendarOrganizerAddDeliveryRecord.db.findById(
    session,
    id,
    transaction: tx,
  );

  bool _owns(
    CalendarOrganizerAddDeliveryRecord? row,
    CalendarOrganizerAddDeliveryRecord claim,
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
    CalendarOrganizerAddDeliveryRecord row,
    DateTime now,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    try {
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
      return await _authorizedSubmission(row, tx, phase);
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

  Future<CalendarSchedulingSubmission> _authorizedSubmission(
    CalendarOrganizerAddDeliveryRecord row,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    final addition = await CalendarOrganizerAddRecord.db.findById(
      session,
      row.additionId,
      transaction: tx,
    );
    if (addition == null ||
        addition.scopeKey != row.scopeKey ||
        addition.expiresAt != row.expiresAt) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final meeting = await CalendarSchedulingMeetingRecord.db.findById(
      session,
      addition.meetingId,
      transaction: tx,
    );
    if (meeting == null || meeting.scopeKey != row.scopeKey) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    if ((await service._activeOrganizerAdd(meeting, tx))?.id != addition.id) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    final publication = (await service._latest(meeting, tx))!;
    final event = await service._eventInScope(
      row.scopeKey,
      meeting.eventId,
      tx,
    );
    final basis = service._organizerAddBasis(event, meeting, publication);
    final authority = await service._organizerAddRoutes(
      meeting,
      publication,
      tx,
    );
    final rows = await service._organizerAddDeliveries(
      addition,
      publication.recipients,
      tx,
    );
    final route = authority.routes
        .where((r) => r.address == row.recipientAddress)
        .singleOrNull;
    if (route == null ||
        route.routeRef != row.routeRef ||
        rows.any(
          (delivery) => !authority.routes.any(
            (r) =>
                r.address == delivery.recipientAddress &&
                r.routeRef == delivery.routeRef,
          ),
        )) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
    final message = service._organizerAddStored(
      addition,
      publication,
      basis,
      authority,
      work,
    );
    final content = service._organizerAddContent(
      basis,
      addition.original,
      work,
    );
    final proposed = service._organizerAddSnapshot(
      basis,
      content,
      addition.eventRevision,
      addition.eventUpdatedAt,
    );
    await service._schedulingHostCheck(
      service._organizerAddContext(
        event: event,
        basis: basis,
        authority: authority,
        proposed: proposed,
        addition: addition,
        message: message,
        recipient: route,
      ),
      tx,
      phase,
    );
    return CalendarSchedulingSubmission(
      deliveryKey: row.id!,
      publicationId: addition.id!,
      scopeKey: row.scopeKey,
      organizerAddress: authority.organizerAddress,
      recipient: route,
      payload: addition.payload,
    );
  }

  Future<void> _cleanup() async {
    final expired = await session.db.unsafeQuery(
      'SELECT id, "scopeKey" FROM serverpod_calendar_organizer_add '
      'WHERE "absorbedAt" < clock_timestamp() - interval \'30 days\' '
      'ORDER BY "absorbedAt", id LIMIT @limit',
      parameters: QueryParameters.named({'limit': options.batchSize}),
    );
    for (final entry in expired) {
      final scope = entry[1].toString();
      await service._scopeTransaction(scope, (tx, _) async {
        final addition = await CalendarOrganizerAddRecord.db.findById(
          session,
          UuidValue.fromString(entry[0].toString()),
          transaction: tx,
        );
        final now = await service._revisionTime(tx);
        if (addition == null ||
            addition.scopeKey != scope ||
            addition.absorbedId == null ||
            addition.absorbedAt?.isBefore(
                  now.subtract(_organizerAddRetention),
                ) !=
                true) {
          return;
        }
        final rows = await CalendarOrganizerAddDeliveryRecord.db.find(
          session,
          where: (row) => row.additionId.equals(addition.id!),
          limit: 65,
          transaction: tx,
        );
        if (rows.length > 64 ||
            rows.any(
              (row) => row.terminalAt == null || row.scopeKey != scope,
            )) {
          return;
        }
        for (final row in rows) {
          await CalendarOrganizerAddAttemptRecord.db.deleteWhere(
            session,
            where: (attempt) => attempt.deliveryId.equals(row.id!),
            transaction: tx,
          );
        }
        await CalendarOrganizerAddDeliveryRecord.db.delete(
          session,
          rows,
          transaction: tx,
        );
        await CalendarOrganizerAddRecord.db.deleteRow(
          session,
          addition,
          transaction: tx,
        );
      });
    }
  }

  Future<void> _closeAttempt(
    CalendarOrganizerAddDeliveryRecord row,
    DateTime now,
    Transaction tx,
    String outcome,
  ) async {
    if (row.leaseToken == null) return;
    final attempt = await CalendarOrganizerAddAttemptRecord.db.findFirstRow(
      session,
      where: (entry) =>
          entry.deliveryId.equals(row.id!) &
          entry.attemptNumber.equals(row.attemptCount),
      transaction: tx,
    );
    if (attempt == null || attempt.leaseToken != row.leaseToken) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    if (attempt.finishedAt == null) {
      attempt.finishedAt = now;
      attempt.outcome = outcome;
      await CalendarOrganizerAddAttemptRecord.db.updateRow(
        session,
        attempt,
        transaction: tx,
      );
    }
  }

  Future<void> _save(
    CalendarOrganizerAddDeliveryRecord row,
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
    await CalendarOrganizerAddDeliveryRecord.db.updateRow(
      session,
      row,
      transaction: tx,
    );
  }
}

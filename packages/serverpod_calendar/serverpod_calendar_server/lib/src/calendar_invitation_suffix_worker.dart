part of 'calendar_module.dart';

final class _InvitationSuffixWorker {
  _InvitationSuffixWorker(this.s);
  final CalendarService s;
  CalendarInvitationResponseOptions get options => s._irOptions;
  final UuidValue owner = const Uuid().v4obj();

  Future<void> run() async {
    final session = s._session;
    final due = await session.db.unsafeQuery(
      'SELECT id FROM calendar_inv_suffix_response WHERE "terminalAt" IS NULL '
      'AND "nextAttemptAt"<=clock_timestamp() AND ("leaseUntil" IS NULL OR "leaseUntil"<=clock_timestamp()) '
      'ORDER BY "nextAttemptAt",id LIMIT @limit',
      parameters: QueryParameters.named({'limit': options.batchSize}),
    );
    for (final tuple in due) {
      final id = UuidValue.fromString(tuple.single.toString());
      final candidate = await CalendarInvitationSuffixResponseRecord.db
          .findById(session, id);
      if (candidate == null) continue;
      try {
        final claim = await _claim(candidate);
        if (claim == null || !await _ready(claim)) continue;
        CalendarSchedulingTransportResult result;
        try {
          result = await s._irRuntime.transport
              .submit(
                session,
                CalendarInvitationResponseSubmission(
                  deliveryKey: id,
                  scopeKey: claim.scopeKey,
                  attendeeAddress: claim.recipientAddress,
                  organizer: CalendarSchedulingRoute(
                    claim.organizerAddress,
                    claim.routeRef,
                  ),
                  payload: claim.payload,
                  isOccurrenceSuffix: true,
                ),
              )
              .timeout(options.transportTimeout);
        } catch (_) {
          result = const CalendarSchedulingTransportResult(
            CalendarSchedulingTransportOutcome.uncertain,
          );
        }
        await _finish(claim, result);
      } on CalendarException catch (e) {
        if (e.code != CalendarFailureCode.unavailable) rethrow;
      }
    }
    final expired = await session.db.unsafeQuery(
      'SELECT DISTINCT "scopeKey","recipientKey" FROM calendar_inv_suffix_response '
      'WHERE "terminalAt"<=clock_timestamp()-make_interval(secs=>@seconds) '
      'ORDER BY "scopeKey","recipientKey" LIMIT @limit',
      parameters: QueryParameters.named({
        'seconds': options.retention.inSeconds,
        'limit': options.batchSize,
      }),
    );
    for (final tuple in expired) {
      await s._scopeTransaction(tuple[0].toString(), (tx, _) async {
        final now = await s._revisionTime(tx);
        final recipient = CalendarInvitationRecipient(
          scopeKey: tuple[0].toString(),
          key: tuple[1].toString(),
          calendarAddress: '',
        );
        await s._suffixCleanup(recipient.scopeKey, recipient.key, tx, now);
        await s._invCleanup(recipient, tx, now);
      });
    }
  }

  Future<CalendarInvitationSuffixResponseRecord?> _row(
    CalendarInvitationSuffixResponseRecord claim,
    Transaction tx,
  ) async {
    final row = await CalendarInvitationSuffixResponseRecord.db.findById(
      s._session,
      claim.id!,
      transaction: tx,
    );
    if (row != null && row.scopeKey != claim.scopeKey) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return row;
  }

  bool _owns(
    CalendarInvitationSuffixResponseRecord row,
    CalendarInvitationSuffixResponseRecord claim,
    DateTime now,
  ) =>
      row.terminalAt == null &&
      row.state == CalendarInvitationResponseDeliveryState.claimed &&
      row.leaseOwner == owner &&
      row.leaseToken == claim.leaseToken &&
      row.leaseFence == claim.leaseFence &&
      row.leaseUntil != null &&
      row.leaseUntil!.isAfter(now);

  Future<bool> _authorize(
    CalendarInvitationSuffixResponseRecord row,
    Transaction tx,
    DateTime now,
    CalendarAuthorizationPhase phase,
  ) async {
    if (!now.isBefore(row.expiresAt)) {
      await s._suffixStop(
        row,
        tx,
        now,
        CalendarInvitationResponseDeliveryState.expired,
        'expired',
      );
      return false;
    }
    try {
      await _authorizeExact(row, tx, phase);
      return true;
    } on CalendarException catch (e) {
      if (e.code == CalendarFailureCode.unavailable ||
          e.code == CalendarFailureCode.limitExceeded) {
        await _retry(row, tx, now, 'policyUnavailable');
      } else {
        await s._suffixStop(
          row,
          tx,
          now,
          CalendarInvitationResponseDeliveryState.withdrawn,
          'sourceOrAuthorityChanged',
        );
      }
      return false;
    }
  }

  /// Validate the complete saved suffix without claiming it or changing any
  /// member's response state.
  Future<void> _authorizeExact(
    CalendarInvitationSuffixResponseRecord row,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    final recipient = CalendarInvitationRecipient(
      scopeKey: row.scopeKey,
      key: row.recipientKey,
      calendarAddress: row.recipientAddress,
    );
    final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
    final entry = await s._invEntry(row.entryId, recipient, tx);
    await s._invAddGuard(entry, recipient, tx);
    final basis = await s._suffixSource(recipient, entry, tx, work);
    if (basis.source.id != row.sourceId ||
        basis.selection?.row.id != row.evidenceId) {
      throw _failure(CalendarFailureCode.staleRevision);
    }
    final request = row.request;
    final packet = s._suffixPacket(
      basis,
      recipient,
      request.firstOriginal,
      request.lastOriginal,
      request.choice,
      row.receipt.stamp,
      work,
      retained: true,
    );
    final preview = await s._suffixPreview(basis, recipient, packet, tx);
    s._suffixRetained(row, basis, preview, packet);
    for (var i = 0; i < preview.targets.length; i++) {
      final current = preview.targets[i].current,
          saved = row.receipt.targets[i];
      if (current.revision != saved.revision ||
          current.responseId != row.id ||
          !current.appliesToCurrentSource ||
          current.stamp != saved.stamp ||
          current.choice != saved.choice ||
          current.deliveryState != row.state) {
        throw _failure(CalendarFailureCode.staleRevision);
      }
    }
    final authority = s._suffixAuthority(row, recipient, basis);
    final invitation = await s._invView(entry, tx, sharedWorkBudget: work);
    await s._suffixAuthorize(
      (op, target) => s._suffixContext(
        op,
        recipient,
        invitation,
        basis,
        preview,
        target: target,
        request: request,
        receipt: row.receipt,
        packet: packet,
        authority: authority,
      ),
      CalendarInvitationResponseOperation.dispatchOccurrenceSuffix,
      preview,
      tx,
      phase,
      ordinary: basis.selection != null,
    );
  }

  Future<CalendarInvitationSuffixResponseRecord?> _claim(
    CalendarInvitationSuffixResponseRecord candidate,
  ) => s._scopeTransaction(candidate.scopeKey, (tx, _) async {
    final row = await _row(candidate, tx), now = await s._revisionTime(tx);
    if (row == null ||
        row.terminalAt != null ||
        row.nextAttemptAt.isAfter(now) ||
        (row.leaseUntil?.isAfter(now) ?? false)) {
      return null;
    }
    await s._suffixCloseAttempts(row.id!, tx, now, 'leaseLost');
    if (row.attemptCount >= options.maxAttempts ||
        row.leaseFence >= CalendarService._maxRevision) {
      await s._suffixStop(
        row,
        tx,
        now,
        CalendarInvitationResponseDeliveryState.failed,
        'attemptLimit',
      );
      return null;
    }
    if (!await _authorize(
      row,
      tx,
      now,
      CalendarAuthorizationPhase.preliminaryWrite,
    )) {
      return null;
    }
    final fresh = await s._revisionTime(tx);
    if (!fresh.isBefore(row.expiresAt)) {
      await s._suffixStop(
        row,
        tx,
        fresh,
        CalendarInvitationResponseDeliveryState.expired,
        'expired',
      );
      return null;
    }
    row.state = CalendarInvitationResponseDeliveryState.claimed;
    row.attemptCount++;
    row.leaseFence++;
    row.leaseOwner = owner;
    row.leaseToken = const Uuid().v4obj();
    row.leaseUntil = fresh.add(options.lease);
    row.resultCode = null;
    await s._suffixOutcome(row, tx, fresh);
    await CalendarInvitationSuffixAttemptRecord.db.insertRow(
      s._session,
      CalendarInvitationSuffixAttemptRecord(
        responseId: row.id!,
        attemptNumber: row.attemptCount,
        leaseToken: row.leaseToken!,
        leaseFence: row.leaseFence,
        startedAt: fresh,
        outcome: 'claimed',
      ),
      transaction: tx,
    );
    return row;
  });

  Future<bool> _ready(CalendarInvitationSuffixResponseRecord claim) =>
      s._scopeTransaction(claim.scopeKey, (tx, _) async {
        final row = await _row(claim, tx), now = await s._revisionTime(tx);
        if (row == null || !_owns(row, claim, now)) return false;
        if (!await _authorize(
          row,
          tx,
          now,
          CalendarAuthorizationPhase.finalWrite,
        )) {
          return false;
        }
        final fresh = await s._revisionTime(tx);
        if (!_owns(row, claim, fresh)) return false;
        if (!fresh.isBefore(row.expiresAt)) {
          await s._suffixStop(
            row,
            tx,
            fresh,
            CalendarInvitationResponseDeliveryState.expired,
            'expired',
          );
          return false;
        }
        return true;
      });

  Future<void> _retry(
    CalendarInvitationSuffixResponseRecord row,
    Transaction tx,
    DateTime now,
    String code,
  ) async {
    if (!now.isBefore(row.expiresAt)) {
      await s._suffixStop(
        row,
        tx,
        now,
        CalendarInvitationResponseDeliveryState.expired,
        'expired',
      );
    } else if (row.attemptCount >= options.maxAttempts) {
      await s._suffixStop(
        row,
        tx,
        now,
        CalendarInvitationResponseDeliveryState.failed,
        'attemptLimit',
      );
    } else {
      await s._suffixCloseAttempts(row.id!, tx, now, code);
      row.state = CalendarInvitationResponseDeliveryState.retrying;
      row.resultCode = code;
      row.nextAttemptAt = now.add(
        Duration(
          seconds: min(
            3600,
            options.retryBase.inSeconds *
                pow(2, max(0, row.attemptCount - 1)).toInt(),
          ),
        ),
      );
      row.leaseOwner = null;
      row.leaseToken = null;
      row.leaseUntil = null;
      await s._suffixOutcome(row, tx, now);
    }
  }

  Future<void> _finish(
    CalendarInvitationSuffixResponseRecord claim,
    CalendarSchedulingTransportResult result,
  ) => s._scopeTransaction(claim.scopeKey, (tx, _) async {
    final row = await _row(claim, tx), now = await s._revisionTime(tx);
    if (row == null || !_owns(row, claim, now)) return;
    final attempt = await CalendarInvitationSuffixAttemptRecord.db.findFirstRow(
      s._session,
      where: (t) =>
          t.responseId.equals(row.id!) &
          t.attemptNumber.equals(row.attemptCount),
      transaction: tx,
    );
    if (attempt == null ||
        attempt.finishedAt != null ||
        attempt.leaseToken != row.leaseToken ||
        attempt.leaseFence != row.leaseFence) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    attempt.finishedAt = now;
    attempt.outcome = result.outcome.name;
    final adapterReceipt = result.receipt;
    if (adapterReceipt != null) {
      try {
        validateCalendarOpaqueText(adapterReceipt, maxUtf8Bytes: 512);
        attempt.adapterReceipt = adapterReceipt;
      } on ArgumentError {
        // Keep only bounded adapter receipts.
      }
    }
    await CalendarInvitationSuffixAttemptRecord.db.updateRow(
      s._session,
      attempt,
      transaction: tx,
    );
    switch (result.outcome) {
      case CalendarSchedulingTransportOutcome.accepted:
        await s._suffixStop(
          row,
          tx,
          now,
          CalendarInvitationResponseDeliveryState.accepted,
          'accepted',
        );
      case CalendarSchedulingTransportOutcome.permanentFailure:
        await s._suffixStop(
          row,
          tx,
          now,
          CalendarInvitationResponseDeliveryState.failed,
          'transportFailure',
        );
      case CalendarSchedulingTransportOutcome.transientFailure:
      case CalendarSchedulingTransportOutcome.uncertain:
        await _retry(row, tx, now, result.outcome.name);
    }
  });
}

part of 'calendar_module.dart';

extension _AttendeeCounterDecline on CalendarService {
  IcalendarSchedulingMessage _acParseDecline(
    String payload,
    CalendarAttendeeCounterRecord row,
    String uid,
    CalendarEventTiming? original,
  ) {
    final message = _counterParse(
      utf8.encode(payload),
      IcalendarSchedulingMethod.declineCounter,
      allowInstance: original != null,
    );
    final event = message.events.single;
    if (message.uid != uid ||
        !_replySamePoint(_replyOriginal(event), original) ||
        original != null &&
            message.timeZones.keys.any((zone) => zone != original.zoneId) ||
        event.sequence != (row.sourceSequence ?? 0) ||
        event.participants.organizer?.address != row.organizerAddress ||
        event.participants.attendees.singleOrNull?.address !=
            row.attendeeAddress ||
        event.source.entries.length != (original == null ? 5 : 6) ||
        event.source.entries.any(
          (entry) =>
              entry is! IcalendarSyntaxProperty ||
              (entry.canonicalName == 'RECURRENCE-ID'
                  ? original == null ||
                        entry.parameters.any(
                          (p) => !{'VALUE', 'TZID'}.contains(p.canonicalName),
                        )
                  : entry.parameters.isNotEmpty ||
                        !const {
                          'UID',
                          'ORGANIZER',
                          'ATTENDEE',
                          'DTSTAMP',
                          'SEQUENCE',
                        }.contains(entry.canonicalName)),
        )) {
      throw _failure(CalendarFailureCode.validation);
    }
    return message;
  }

  Future<CalendarAttendeeCounterDeclineRecord?> _acStoredDecline(
    CalendarAttendeeCounterRecord proposal,
    Transaction tx,
  ) async {
    final row = await CalendarAttendeeCounterDeclineRecord.db.findFirstRow(
      _session,
      where: (row) => row.proposalId.equals(proposal.id!),
      transaction: tx,
    );
    if (row?.receivedAt != proposal.declinedAt ||
        row != null &&
            (row.scopeKey != proposal.scopeKey ||
                row.recipientKey != proposal.recipientKey ||
                _schedulingDigest(row.payload) != row.payloadDigest)) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return row;
  }

  Future<UuidValue> _receiveAttendeeDecline(
    CalendarAttendeeDeclineDelivery delivery,
  ) async {
    bool validRef(String value) =>
        value.isNotEmpty &&
        value.length <= 256 &&
        !value.contains(RegExp(r'[\x00-\x1F\x7F]'));
    if (!validRef(delivery.ingressKey) || !validRef(delivery.originReference)) {
      throw _failure(CalendarFailureCode.validation);
    }
    final bytes = delivery.bytes;
    final message = _counterParse(
      bytes,
      IcalendarSchedulingMethod.declineCounter,
      allowInstance: true,
    );
    final payload = utf8.decode(bytes);
    final digest = _schedulingDigest(payload);
    Future<CalendarAttendeeDeclineProof> resolve() => _bounded(
      () => _acRuntime.host.correlateDecline(_session, delivery, message),
    );
    final proof = await resolve();
    final recipient = proof.recipient;
    Object proofKey(CalendarAttendeeDeclineProof value) => (
      value.recipient.scopeKey,
      value.recipient.key,
      value.recipient.calendarAddress,
      value.proposalId,
      value.organizerAddress,
      value.authorityRef,
      value.originRouteRef,
      value.correlationRef,
    );
    if (![
      proof.authorityRef,
      proof.originRouteRef,
      proof.correlationRef,
    ].every(validRef)) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    return _scopeTransaction(recipient.scopeKey, (tx, _) async {
      final prior = await CalendarAttendeeCounterDeclineRecord.db.findFirstRow(
        _session,
        where: (row) =>
            row.scopeKey.equals(recipient.scopeKey) &
            row.recipientKey.equals(recipient.key) &
            row.ingressKey.equals(delivery.ingressKey),
        transaction: tx,
      );
      if (prior != null &&
          (prior.proposalId != proof.proposalId ||
              prior.authorityRef != proof.authorityRef ||
              prior.originRouteRef != proof.originRouteRef ||
              prior.correlationRef != proof.correlationRef ||
              prior.payloadDigest != digest ||
              prior.payload != payload)) {
        throw _failure(CalendarFailureCode.validation);
      }
      final row = await CalendarAttendeeCounterRecord.db.findById(
        _session,
        proof.proposalId,
        transaction: tx,
      );
      if (row == null ||
          row.scopeKey != recipient.scopeKey ||
          row.recipientKey != recipient.key ||
          row.attendeeAddress != recipient.calendarAddress ||
          row.organizerAddress != proof.organizerAddress) {
        throw _failure(CalendarFailureCode.accessDenied);
      }
      final entry = await _invEntry(row.entryId, recipient, tx);
      _acProfile(entry);
      final source = await _irSource(row.sourceId, entry, tx);
      final outgoing = _acStoredOutgoing(row, source, entry, recipient);
      final decline = _acParseDecline(
        payload,
        row,
        outgoing.uid,
        entry.originalStart,
      );
      final retained = await _acStoredDecline(row, tx);
      final context = await _acContext(
        CalendarAttendeeCounterOperation.receiveDecline,
        entry,
        recipient,
        tx,
        source: source,
        revision: row.sourceRevision,
        outgoing: outgoing,
        payloadDigest: row.payloadDigest,
        authority: _acStoredAuthority(row),
        proposalId: row.id,
        decline: decline,
        declineProof: proof,
        retry: prior != null,
      );
      await _acAuthorize(
        context,
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      if (prior == null) {
        final now = await _revisionTime(tx);
        if (entry.originalStart != null &&
            (entry.kind != CalendarInvitationSourceKind.request ||
                entry.currentSourceId != row.sourceId ||
                !await _arCurrentEligible(entry, recipient, tx))) {
          throw _failure(CalendarFailureCode.dependencyConflict);
        }
        if (retained != null) {
          throw _failure(CalendarFailureCode.dependencyConflict);
        }
        if (!row.expiresAt.isAfter(now)) {
          throw _failure(CalendarFailureCode.unavailable);
        }
        final sent = await CalendarAttendeeCounterAttemptRecord.db.findFirstRow(
          _session,
          where: (attempt) =>
              attempt.deliveryId.equals(row.id!) &
              attempt.submissionEligibleAt.notEquals(null),
          transaction: tx,
        );
        if (sent == null) throw _failure(CalendarFailureCode.unavailable);
        await CalendarAttendeeCounterDeclineRecord.db.insertRow(
          _session,
          CalendarAttendeeCounterDeclineRecord(
            proposalId: row.id!,
            scopeKey: row.scopeKey,
            recipientKey: row.recipientKey,
            ingressKey: delivery.ingressKey,
            authorityRef: proof.authorityRef,
            originRouteRef: proof.originRouteRef,
            correlationRef: proof.correlationRef,
            payload: payload,
            payloadDigest: digest,
            stamp: decline.events.single.stamp,
            receivedAt: now,
          ),
          transaction: tx,
        );
        if (row.terminalAt == null) {
          await _AttendeeCounterWorker(this).stopForDecline(row, now, tx);
        }
        row.declinedAt = now;
        await CalendarAttendeeCounterRecord.db.updateRow(
          _session,
          row,
          transaction: tx,
        );
      } else if (retained?.id != prior.id ||
          retained?.stamp != decline.events.single.stamp) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      if (proofKey(await resolve()) != proofKey(proof)) {
        throw _failure(CalendarFailureCode.accessDenied);
      }
      await _acAuthorize(context, tx, CalendarAuthorizationPhase.finalWrite);
      return row.id!;
    });
  }
}

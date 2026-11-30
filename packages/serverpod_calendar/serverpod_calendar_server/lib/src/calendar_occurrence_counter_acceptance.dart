part of 'calendar_module.dart';

extension CalendarOccurrenceCounterAcceptance on CalendarService {
  bool _occurrenceCounterClean(_CounterBasis basis) {
    final canonical = basis.checkpoint.canonical;
    final current = basis.event.snapshot;
    final point = basis.original;
    return point != null &&
        _ordinaryOccurrenceTimingBasis(basis.checkpoint) &&
        jsonEncode(_schedulingSnapshotMap(current)) ==
            jsonEncode(_schedulingSnapshotMap(canonical)) &&
        current.timingOverrides?.cancelledFrom == null &&
        !(current.timingOverrides?.future.isNotEmpty ?? false) &&
        (current.timingOverrides?.singles.any(
              (entry) =>
                  _replySamePoint(entry.originalStart, point) &&
                  entry.replacement != null &&
                  !entry.cancelled,
            ) ??
            false);
  }

  Future<bool> _occurrenceCounterIdle(_CounterBasis basis, Transaction tx) =>
      _timingPublicationIdle(basis.meeting, tx);

  Future<bool> _timingPublicationIdle(
    CalendarSchedulingMeetingRecord meeting,
    Transaction tx,
  ) async {
    final publications = await CalendarSchedulingPublicationRecord.db.find(
      _session,
      where: (p) => p.meetingId.equals(meeting.id!),
      limit: _scheduling.options.maxRetainedPublications + 1,
      transaction: tx,
    );
    if (publications.length > _scheduling.options.maxRetainedPublications) {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
    final ids = publications.map((p) => p.id!).toSet();
    if (ids.isEmpty ||
        publications.any((p) => p.scopeKey != meeting.scopeKey)) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return await CalendarSchedulingDeliveryRecord.db.count(
              _session,
              where: (d) =>
                  d.publicationId.inSet(ids) & d.terminalAt.equals(null),
              limit: 1,
              transaction: tx,
            ) ==
            0 &&
        await CalendarRefreshResendRecord.db.count(
              _session,
              where: (d) =>
                  d.meetingId.equals(meeting.id!) & d.terminalAt.equals(null),
              limit: 1,
              transaction: tx,
            ) ==
            0 &&
        await CalendarCounterDeclineRecord.db.count(
              _session,
              where: (d) =>
                  d.publicationId.inSet(ids) & d.terminalAt.equals(null),
              limit: 1,
              transaction: tx,
            ) ==
            0;
  }

  Future<CalendarEventCounterReceipt> _acceptOccurrenceCounter(
    CalendarHostContext actor,
    Transaction tx,
    CalendarScopeRecord scope,
    _CounterBasis basis,
    CalendarCounterProposalRecord row,
    CalendarCounterProposalRecord? prior,
    CalendarEventCounterDecision command,
    IcalendarSchedulingMessage proposal,
    String criteria,
  ) async {
    final e = basis.event;
    final meeting = basis.meeting;
    final currentPublication = basis.publication;
    final point = basis.original!;
    final recipients = _schedulingAddresses(
      currentPublication.recipients,
      _scheduling.options.maxRecipients,
    );
    Future<CalendarSchedulingAuthority> resolve() async {
      final result = _schedulingAuthority(
        await _bounded(
          () => _scheduling.host.resolve(
            _session,
            actor,
            e.snapshot,
            recipients,
            tx,
          ),
        ),
        recipients,
      );
      if (result.organizerAddress != meeting.organizerAddress ||
          result.authorityRef != meeting.authorityRef) {
        throw _failure(CalendarFailureCode.accessDenied);
      }
      return result;
    }

    final now = await _revisionTime(tx);
    final CalendarSchedulingPublicationRecord publication;
    final CalendarEventPolicySnapshot proposed;
    final IcalendarSchedulingMessage outgoing;
    final CalendarEventOccurrenceChange change;
    if (prior == null) {
      if (command.publicationId != currentPublication.id ||
          command.generation != currentPublication.generation ||
          command.sourceDigest != row.sourceDigest ||
          command.expectedEventRevision != e.identity.revision ||
          !await _counterEligible(basis, tx)) {
        throw _failure(CalendarFailureCode.staleRevision);
      }
      if (row.disposition != CalendarEventCounterDisposition.pending ||
          !row.expiresAt.isAfter(now) ||
          !_occurrenceCounterClean(basis) ||
          !await _occurrenceCounterIdle(basis, tx)) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      if (await CalendarSchedulingPublicationRecord.db.count(
            _session,
            where: (p) =>
                p.scopeKey.equals(actor.scopeKey) &
                p.commandId.equals(command.commandId),
            limit: 1,
            transaction: tx,
          ) !=
          0) {
        throw _failure(CalendarFailureCode.validation);
      }
      if (e.identity.revision >= CalendarService._maxRevision ||
          meeting.revision >= CalendarService._maxRevision ||
          meeting.generation >= CalendarService._maxRevision ||
          await CalendarSchedulingPublicationRecord.db.count(
                _session,
                where: (p) => p.meetingId.equals(meeting.id!),
                transaction: tx,
              ) >=
              _scheduling.options.maxRetainedPublications) {
        throw _failure(CalendarFailureCode.limitExceeded);
      }
      await _organizerAddCapacity(actor.scopeKey, recipients.length, tx);
      final maxBytes = _scheduling.options.maxPayloadBytes;
      final value = _schedulingValue(
        () => _buildOccurrenceTiming(
          basis.checkpoint,
          point,
          row.timing,
          now,
          maxBytes,
        ),
      );
      proposed = value.native;
      outgoing = value.wire.detached;
      change = value.change;
      final selected = outgoing.events.single;
      final payload = _occurrenceTimingPayload(outgoing, maxBytes);
      publication = CalendarSchedulingPublicationRecord(
        id: const Uuid().v4obj(),
        scopeKey: actor.scopeKey,
        meetingId: meeting.id!,
        generation: meeting.generation + 1,
        method: 'REQUEST',
        protocolUid: e.data.protocolUid,
        sequence: selected.sequence!,
        stamp: selected.stamp,
        snapshot: _writeOccurrenceTimingCheckpoint(
          value,
          currentPublication,
          _occurrenceTimingPayload(value.wire.complete, maxBytes),
          row,
        ),
        projection: _schedulingV4Projection(
          _occurrenceTimingKind,
          point,
          _schedulingComponents(value.wire.complete),
          version: 10,
        ),
        payload: payload,
        payloadDigest: _schedulingDigest(payload),
        recipients: recipients,
        commandId: command.commandId,
        actorId: actor.principalId,
        requestDigest: criteria,
        expectedRevision: command.expectedEventRevision,
        eventRevision: proposed.revision,
        createdAt: now,
        expiresAt: now.add(_scheduling.options.expiry),
        outcome: 'pending',
      );
      _schedulingReadCheckpoint(publication);
    } else {
      if (prior.id != row.id ||
          prior.actorId != actor.principalId ||
          prior.commandDigest != criteria ||
          prior.resultPublicationId == null) {
        throw _failure(CalendarFailureCode.validation);
      }
      final saved = await CalendarSchedulingPublicationRecord.db.findById(
        _session,
        prior.resultPublicationId!,
        transaction: tx,
      );
      if (saved == null ||
          saved.scopeKey != actor.scopeKey ||
          saved.meetingId != meeting.id ||
          saved.commandId != command.commandId ||
          saved.actorId != actor.principalId ||
          saved.requestDigest != criteria ||
          saved.eventRevision != prior.resultEventRevision ||
          jsonEncode(saved.recipients) != jsonEncode(recipients)) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      publication = saved;
      final checkpoint = _schedulingReadCheckpoint(saved);
      if (checkpoint.kind != _occurrenceTimingKind ||
          checkpoint.counterProposalId != row.id ||
          checkpoint.counterProposalDigest != row.sourceDigest ||
          checkpoint.basisRecord?.id != currentPublication.id ||
          checkpoint.basisRecord?.payloadDigest !=
              currentPublication.payloadDigest ||
          !_replySamePoint(checkpoint.target, point)) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      proposed = checkpoint.canonical;
      outgoing = checkpoint.message;
      change = CalendarEventOccurrenceChange(
        eventId: e.identity.id!,
        expectedRevision: saved.expectedRevision,
        action: CalendarEventOccurrenceAction.replaceSingleTiming,
        originalStart: point,
        replacement: row.timing,
      );
    }
    final authority = await resolve();
    if (prior != null) {
      final retained = await CalendarSchedulingDeliveryRecord.db.find(
        _session,
        where: (d) => d.publicationId.equals(publication.id!),
        limit: recipients.length + 1,
        transaction: tx,
      );
      final frozen = _schedulingAuthority(
        CalendarSchedulingAuthority(
          organizerAddress: meeting.organizerAddress,
          authorityRef: meeting.authorityRef,
          routes: retained.map(
            (d) => CalendarSchedulingRoute(d.recipientAddress, d.routeRef),
          ),
        ),
        recipients,
      );
      if (retained.any((d) => d.scopeKey != actor.scopeKey) ||
          _schedulingAuthorityKey(authority) !=
              _schedulingAuthorityKey(frozen)) {
        throw _failure(CalendarFailureCode.accessDenied);
      }
    }
    final intent = CalendarSchedulingIntent(
      publicationKind: _occurrenceTimingKind,
      originalStart: point,
      organizerAddress: authority.organizerAddress,
      recipients: recipients,
      payload: publication.payload,
      publicationId: publication.id,
      generation: publication.generation,
    );
    final native = [
      ..._schedulingRequests(
        e,
        intent,
        write: true,
        proposed: proposed,
      ).where((request) => request.operation != CalendarPermission.updateEvent),
      _er(
        e.parent,
        CalendarPermission.updateEvent,
        event: e,
        change: change,
        proposed: proposed.content,
        proposedOverrides: proposed.timingOverrides,
        proposedState: proposed.protocolState,
      ),
    ];
    final host = CalendarSchedulingPolicyContext(
      scopeKey: actor.scopeKey,
      actor: actor,
      calendar: e.parent.snapshot,
      currentEvent: e.snapshot,
      proposedEvent: proposed,
      publicationEvent: proposed,
      publishedRequest: basis.checkpoint.outgoing,
      exactNativeMatch: true,
      outgoingMessage: outgoing,
      payloadDigest: publication.payloadDigest,
      authority: authority,
      intent: intent,
    );
    for (final phase in [
      CalendarAuthorizationPhase.preliminaryWrite,
      CalendarAuthorizationPhase.finalWrite,
    ]) {
      if (phase == CalendarAuthorizationPhase.finalWrite &&
          _schedulingAuthorityKey(await resolve()) !=
              _schedulingAuthorityKey(authority)) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      await _schedulingAuthorize(actor, native, tx, phase);
      await _counterAuthorize(
        _counterContext(
          CalendarEventCounterOperation.readSource,
          basis,
          row.attendeeAddress,
          row.originReference,
          proposal,
          row.sourceDigest,
          actor: actor,
          proposalId: row.id,
          retry: prior != null,
        ),
        tx,
        phase,
      );
      await _counterAuthorize(
        _counterContext(
          CalendarEventCounterOperation.accept,
          basis,
          row.attendeeAddress,
          row.originReference,
          proposal,
          row.sourceDigest,
          actor: actor,
          proposalId: row.id,
          proposed: proposed,
          outgoing: outgoing,
          outgoingDigest: publication.payloadDigest,
          authority: authority,
          retry: prior != null,
        ),
        tx,
        phase,
      );
      await _schedulingHostCheck(host, tx, phase);
    }
    if (prior != null) return _counterReceipt(prior, unchanged: true);
    if (!row.expiresAt.isAfter(await _revisionTime(tx))) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    await CalendarSchedulingPublicationRecord.db.insertRow(
      _session,
      publication,
      transaction: tx,
    );
    await CalendarSchedulingDeliveryRecord.db.insert(_session, [
      for (final route in authority.routes)
        CalendarSchedulingDeliveryRecord(
          scopeKey: actor.scopeKey,
          publicationId: publication.id!,
          recipientAddress: route.address,
          routeRef: route.routeRef,
          nextAttemptAt: now,
        ),
    ], transaction: tx);
    meeting.generation = publication.generation;
    meeting.revision++;
    meeting.latestPublicationId = publication.id;
    meeting.updatedAt = proposed.updatedAt;
    await _inactivateReplySources(meeting, publication, tx, now);
    await CalendarSchedulingMeetingRecord.db.updateRow(
      _session,
      meeting,
      transaction: tx,
    );
    e.data
      ..timingOverrides = proposed.timingOverrides
      ..protocolState = proposed.protocolState
      ..updatedAt = proposed.updatedAt;
    e.identity.revision = proposed.revision;
    await CalendarEventDataRecord.db.updateRow(
      _session,
      e.data,
      transaction: tx,
    );
    await CalendarEventRecord.db.updateRow(
      _session,
      e.identity,
      transaction: tx,
    );
    row
      ..disposition = CalendarEventCounterDisposition.accepted
      ..commandId = command.commandId
      ..actorId = actor.principalId
      ..commandDigest = criteria
      ..decisionId = const Uuid().v4obj()
      ..resultPublicationId = publication.id
      ..resultEventRevision = proposed.revision
      ..resolvedAt = now;
    await CalendarCounterProposalRecord.db.updateRow(
      _session,
      row,
      transaction: tx,
    );
    await _bump(scope, tx, publishedEventCalendar: e.identity.calendarId);
    return _counterReceipt(row, unchanged: false);
  }
}

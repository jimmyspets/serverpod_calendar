part of 'calendar_module.dart';

extension CalendarEventCounterOperations on CalendarService {
  CalendarEventCounterRuntime get _counters =>
      _scheduling.counters ?? (throw _failure(CalendarFailureCode.unavailable));

  Future<void> _counterAuthorize(
    CalendarEventCounterContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    final host = _counters.host;
    if (_options.requiredWriteGuarantee ==
            CalendarAuthorizationGuarantee.coordinated &&
        host.guarantee != CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final verdict = await _bounded(
      () => host.authorize(_session, context, tx, phase),
    );
    if (_options.requiredWriteGuarantee ==
            CalendarAuthorizationGuarantee.coordinated &&
        host.guarantee != CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    if (verdict != CalendarAuthorizationVerdict.allow) {
      throw _failure(
        verdict == CalendarAuthorizationVerdict.deny
            ? CalendarFailureCode.accessDenied
            : CalendarFailureCode.unavailable,
      );
    }
  }

  Future<_CounterBasis> _counterBasis(
    String scope,
    UuidValue eventId,
    String attendee,
    Transaction tx, {
    UuidValue? publicationId,
    _Event? current,
    CalendarEventTiming? original,
  }) async {
    final event = current ?? await _eventInScope(scope, eventId, tx);
    final meeting = await _refreshMeeting(
      event,
      scope,
      tx,
      allowRecurring: original != null,
    );
    final publication = publicationId == null
        ? await _latest(meeting, tx)
        : await CalendarSchedulingPublicationRecord.db.findById(
            _session,
            publicationId,
            transaction: tx,
          );
    if (publication == null) throw _failure(CalendarFailureCode.unavailable);
    final checkpoint = _refreshPublished(
      event,
      meeting,
      publication,
      attendee,
      original: original,
    );
    return (
      event: event,
      meeting: meeting,
      publication: publication,
      checkpoint: checkpoint,
      published: original == null
          ? checkpoint.message
          : _refreshCandidate(
              publication,
              checkpoint,
              original,
              attendee,
            ).message,
      original: original,
    );
  }

  CalendarEventCounterContext _counterContext(
    CalendarEventCounterOperation operation,
    _CounterBasis basis,
    String attendee,
    String origin,
    IcalendarSchedulingMessage proposal,
    String digest, {
    CalendarHostContext? actor,
    CalendarEventCounterDelivery? delivery,
    UuidValue? proposalId,
    CalendarEventPolicySnapshot? proposed,
    IcalendarSchedulingMessage? outgoing,
    String? outgoingDigest,
    CalendarSchedulingAuthority? authority,
    bool retry = false,
  }) => CalendarEventCounterContext(
    operation: operation,
    scopeKey: basis.meeting.scopeKey,
    current: basis.event.snapshot,
    published: basis.published,
    publicationId: basis.publication.id!,
    generation: basis.publication.generation,
    attendeeAddress: attendee,
    originReference: origin,
    proposal: proposal,
    sourceDigest: digest,
    actor: actor,
    delivery: delivery,
    proposalId: proposalId,
    proposed: proposed,
    outgoing: outgoing,
    outgoingDigest: outgoingDigest,
    authority: authority,
    retry: retry,
  );

  IcalendarSchedulingMessage _counterStored(
    CalendarCounterProposalRecord row,
    _CounterBasis basis,
  ) {
    if (row.scopeKey != basis.meeting.scopeKey ||
        row.meetingId != basis.meeting.id ||
        row.publicationId != basis.publication.id ||
        row.generation != basis.publication.generation ||
        row.source.length > _counterMaxBytes ||
        _schedulingDigest(row.source) != row.sourceDigest) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final parsed = _counterParse(
      utf8.encode(row.source),
      IcalendarSchedulingMethod.counter,
      allowInstance: row.originalStart != null,
    );
    final source = parsed.events.single;
    if (!_replySamePoint(row.originalStart, basis.original) ||
        !_replySamePoint(_replyOriginal(source), row.originalStart) ||
        source.stamp != row.sourceStamp ||
        source.sequence != row.sourceSequence ||
        jsonEncode(_counterTiming(source).toJson()) !=
            jsonEncode(row.timing.toJson())) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    _counterCheckSource(parsed, basis, row.attendeeAddress);
    return parsed;
  }

  bool _counterCurrent(_CounterBasis basis) =>
      basis.meeting.latestPublicationId == basis.publication.id &&
      basis.meeting.generation == basis.publication.generation &&
      basis.event.data.content.status != CalendarEventStatus.cancelled;

  Future<bool> _counterEligible(_CounterBasis basis, Transaction tx) async =>
      _counterCurrent(basis) &&
      (basis.original == null ||
          await _activeOrganizerAdd(basis.meeting, tx) == null);

  bool _counterClean(_CounterBasis basis) =>
      _schedulingCanonicalKey(basis.checkpoint.canonical) ==
      _schedulingCanonicalKey(basis.event.snapshot);

  Future<UuidValue> _receiveEventCounter(
    CalendarEventCounterDelivery delivery,
  ) async {
    for (final value in [
      delivery.scopeKey,
      delivery.namespace,
      delivery.deliveryKey,
      delivery.originReference,
    ]) {
      _schedulingValue(
        () => validateCalendarOpaqueText(value, maxUtf8Bytes: 512),
      );
    }
    final parsed = _counterParse(
      delivery.bytes,
      IcalendarSchedulingMethod.counter,
      allowInstance: true,
    );
    final normalized = utf8.decode(
      _schedulingValue(
        () => serializeIcalendarSchedulingMessage(
          parsed,
          syntaxLimits: const IcalendarSyntaxLimits(maxBytes: _counterMaxBytes),
        ),
      ),
    );
    final source = parsed.events.single;
    final original = _replyOriginal(source);
    final digest = _schedulingDigest(normalized);
    Future<String> resolve() => _bounded(
      () => _counters.host.resolveAttendee(_session, delivery, parsed),
    );
    final attendee = await resolve();
    final key = _schedulingDigest(
      jsonEncode([delivery.namespace, delivery.deliveryKey]),
    );
    final origin = _schedulingDigest(
      jsonEncode([delivery.originReference, attendee]),
    );
    return _scopeTransaction(delivery.scopeKey, (tx, _) async {
      final prior = await CalendarCounterIngressRecord.db.findFirstRow(
        _session,
        where: (row) =>
            row.scopeKey.equals(delivery.scopeKey) &
            row.deliveryDigest.equals(key),
        transaction: tx,
      );
      final retained = prior == null
          ? null
          : await CalendarCounterProposalRecord.db.findById(
              _session,
              prior.proposalId,
              transaction: tx,
            );
      if (prior != null &&
          (retained == null ||
              prior.originDigest != origin ||
              retained.sourceDigest != digest ||
              retained.attendeeAddress != attendee)) {
        throw _failure(CalendarFailureCode.validation);
      }
      final basis = await _counterBasis(
        delivery.scopeKey,
        delivery.eventId,
        attendee,
        tx,
        publicationId: retained?.publicationId,
        original: original,
      );
      _counterCheckSource(parsed, basis, attendee);
      if (retained != null) _counterStored(retained, basis);
      CalendarEventCounterContext context(UuidValue? id) => _counterContext(
        CalendarEventCounterOperation.receive,
        basis,
        attendee,
        delivery.originReference,
        parsed,
        digest,
        delivery: delivery,
        proposalId: id,
        retry: prior != null,
      );
      await _counterAuthorize(
        context(retained?.id),
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      if (await resolve() != attendee) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      if (prior != null) {
        await _counterAuthorize(
          context(retained!.id),
          tx,
          CalendarAuthorizationPhase.finalWrite,
        );
        return retained.id!;
      }
      if (!await _counterEligible(basis, tx)) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      final now = await _revisionTime(tx);
      final saved = await CalendarCounterProposalRecord.db.findFirstRow(
        _session,
        where: (row) =>
            row.meetingId.equals(basis.meeting.id!) &
            row.publicationId.equals(basis.publication.id!) &
            row.attendeeAddress.equals(attendee) &
            row.sourceDigest.equals(digest),
        transaction: tx,
      );
      if (saved != null) _counterStored(saved, basis);
      await _counterCapacity(
        basis,
        attendee,
        now,
        tx,
        newProposal: saved == null,
      );
      final proposal =
          saved ??
          await CalendarCounterProposalRecord.db.insertRow(
            _session,
            CalendarCounterProposalRecord(
              scopeKey: delivery.scopeKey,
              meetingId: basis.meeting.id!,
              publicationId: basis.publication.id!,
              generation: basis.publication.generation,
              attendeeAddress: attendee,
              originReference: delivery.originReference,
              source: normalized,
              sourceDigest: digest,
              sourceSequence: source.sequence,
              sourceStamp: source.stamp,
              originalStart: original,
              timing: _counterTiming(source),
              receivedAt: now,
              expiresAt: now.add(_counterExpiry),
            ),
            transaction: tx,
          );
      await CalendarCounterIngressRecord.db.insertRow(
        _session,
        CalendarCounterIngressRecord(
          scopeKey: delivery.scopeKey,
          proposalId: proposal.id!,
          deliveryDigest: key,
          originDigest: origin,
          receivedAt: now,
        ),
        transaction: tx,
      );
      await _counterAuthorize(
        context(proposal.id),
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
      return proposal.id!;
    });
  }

  Future<void> _counterCapacity(
    _CounterBasis basis,
    String attendee,
    DateTime now,
    Transaction tx, {
    required bool newProposal,
  }) async {
    final scope = basis.meeting.scopeKey;
    if (await CalendarCounterIngressRecord.db.count(
          _session,
          where: (row) => row.scopeKey.equals(scope),
          limit: 1024,
          transaction: tx,
        ) >=
        1024) {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
    if (!newProposal) return;
    final rows = await _counterRows(basis.meeting, tx);
    final open = rows.where(
      (row) =>
          row.disposition == CalendarEventCounterDisposition.pending &&
          row.expiresAt.isAfter(now),
    );
    if (rows.length >= 32 ||
        open.length >= 16 ||
        open.where((row) => row.attendeeAddress == attendee).length >= 4 ||
        await CalendarCounterProposalRecord.db.count(
              _session,
              where: (row) => row.scopeKey.equals(scope),
              limit: 512,
              transaction: tx,
            ) >=
            512) {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
  }

  Future<List<CalendarCounterProposalRecord>> _counterRows(
    CalendarSchedulingMeetingRecord meeting,
    Transaction tx,
  ) async {
    final rows = await CalendarCounterProposalRecord.db.find(
      _session,
      where: (row) => row.meetingId.equals(meeting.id!),
      limit: 33,
      transaction: tx,
    );
    if (rows.length > 32 ||
        rows.any((row) => row.scopeKey != meeting.scopeKey)) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return rows;
  }

  Future<CalendarCounterProposalRecord> _counterRow(
    CalendarSchedulingMeetingRecord meeting,
    UuidValue id,
    Transaction tx,
  ) async {
    final row = await CalendarCounterProposalRecord.db.findById(
      _session,
      id,
      transaction: tx,
    );
    if (row == null ||
        row.scopeKey != meeting.scopeKey ||
        row.meetingId != meeting.id) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    return row;
  }

  Future<void> _counterNative(
    CalendarHostContext actor,
    _Event event,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) => _schedulingAuthorize(
    actor,
    _schedulingRequests(event, null, write: false),
    tx,
    phase,
  );

  Future<List<CalendarEventCounterView>> listEventCounters(
    UuidValue eventId,
  ) async {
    final actor = await _context();
    return _transaction(actor, (tx, _) async {
      final event = await _event(actor, eventId, tx);
      await _counterNative(actor, event, tx, CalendarAuthorizationPhase.read);
      final meeting = await _refreshMeeting(
        event,
        actor.scopeKey,
        tx,
        allowRecurring: true,
      );
      final now = await _revisionTime(tx);
      final rows = await _counterRows(meeting, tx);
      final views = <CalendarEventCounterView>[];
      for (final row in rows) {
        final basis = await _counterBasis(
          actor.scopeKey,
          eventId,
          row.attendeeAddress,
          tx,
          publicationId: row.publicationId,
          current: event,
          original: row.originalStart,
        );
        final message = _counterStored(row, basis);
        try {
          await _counterAuthorize(
            _counterContext(
              CalendarEventCounterOperation.read,
              basis,
              row.attendeeAddress,
              row.originReference,
              message,
              row.sourceDigest,
              actor: actor,
              proposalId: row.id,
            ),
            tx,
            CalendarAuthorizationPhase.read,
          );
        } on CalendarException catch (error) {
          if (error.code == CalendarFailureCode.accessDenied) continue;
          rethrow;
        }
        final decline = row.declineId == null
            ? null
            : await CalendarCounterDeclineRecord.db.findById(
                _session,
                row.declineId!,
                transaction: tx,
              );
        if (row.declineId != null &&
            (decline == null ||
                decline.proposalId != row.id ||
                decline.scopeKey != actor.scopeKey)) {
          throw _failure(CalendarFailureCode.unavailable);
        }
        final disposition =
            row.disposition == CalendarEventCounterDisposition.pending &&
                !row.expiresAt.isAfter(now)
            ? CalendarEventCounterDisposition.expired
            : row.disposition;
        final eligible =
            disposition == CalendarEventCounterDisposition.pending &&
            await _counterEligible(basis, tx);
        views.add(
          CalendarEventCounterView(
            proposalId: row.id!,
            eventId: eventId,
            publicationId: row.publicationId,
            publicationGeneration: row.generation,
            eventRevision: event.identity.revision,
            publishedSequence: basis.published.events.single.sequence ?? 0,
            sourceSequence: row.sourceSequence,
            sourceStamp: row.sourceStamp,
            sourceDigest: row.sourceDigest,
            attendee: row.attendeeAddress,
            originalStart: row.originalStart,
            timing: row.timing,
            comments: message.events.single.source.entries
                .whereType<IcalendarSyntaxProperty>()
                .where((entry) => entry.canonicalName == 'COMMENT')
                .map((entry) => decodeIcalendarText(entry.value))
                .toList(),
            disposition: disposition,
            declineState: decline?.state,
            canAccept:
                eligible &&
                (basis.original == null
                    ? _counterClean(basis)
                    : (row.timing.end != null || row.timing.duration != null) &&
                          _occurrenceCounterClean(basis) &&
                          await _occurrenceCounterIdle(basis, tx)),
            canDecline: eligible,
            receivedAt: row.receivedAt,
          ),
        );
      }
      views.sort((a, b) => b.receivedAt.compareTo(a.receivedAt));
      return views;
    });
  }

  Future<void> dismissEventCounter(
    UuidValue eventId,
    UuidValue proposalId,
  ) async {
    final actor = await _context();
    await _transaction(actor, (tx, _) async {
      final event = await _event(actor, eventId, tx);
      final meeting = await _refreshMeeting(
        event,
        actor.scopeKey,
        tx,
        allowRecurring: true,
      );
      final row = await _counterRow(meeting, proposalId, tx);
      final basis = await _counterBasis(
        actor.scopeKey,
        eventId,
        row.attendeeAddress,
        tx,
        publicationId: row.publicationId,
        current: event,
        original: row.originalStart,
      );
      final message = _counterStored(row, basis);
      final context = _counterContext(
        CalendarEventCounterOperation.dismiss,
        basis,
        row.attendeeAddress,
        row.originReference,
        message,
        row.sourceDigest,
        actor: actor,
        proposalId: row.id,
        retry: row.disposition != CalendarEventCounterDisposition.pending,
      );
      for (final phase in [
        CalendarAuthorizationPhase.preliminaryWrite,
        CalendarAuthorizationPhase.finalWrite,
      ]) {
        await _counterNative(actor, event, tx, phase);
        await _counterAuthorize(context, tx, phase);
        if (phase == CalendarAuthorizationPhase.preliminaryWrite &&
            row.disposition == CalendarEventCounterDisposition.pending) {
          final now = await _revisionTime(tx);
          row.disposition = row.expiresAt.isAfter(now)
              ? CalendarEventCounterDisposition.dismissed
              : CalendarEventCounterDisposition.expired;
          row.resolvedAt = now;
          await CalendarCounterProposalRecord.db.updateRow(
            _session,
            row,
            transaction: tx,
          );
        }
      }
    });
  }

  Future<String> eventCounterSource(
    UuidValue eventId,
    UuidValue proposalId,
  ) async {
    final actor = await _context();
    return _transaction(actor, (tx, _) async {
      final event = await _event(actor, eventId, tx);
      await _counterNative(actor, event, tx, CalendarAuthorizationPhase.read);
      final meeting = await _refreshMeeting(
        event,
        actor.scopeKey,
        tx,
        allowRecurring: true,
      );
      final row = await _counterRow(meeting, proposalId, tx);
      final basis = await _counterBasis(
        actor.scopeKey,
        eventId,
        row.attendeeAddress,
        tx,
        publicationId: row.publicationId,
        current: event,
        original: row.originalStart,
      );
      final source = _counterStored(row, basis);
      await _counterAuthorize(
        _counterContext(
          CalendarEventCounterOperation.readSource,
          basis,
          row.attendeeAddress,
          row.originReference,
          source,
          row.sourceDigest,
          actor: actor,
          proposalId: row.id,
        ),
        tx,
        CalendarAuthorizationPhase.read,
      );
      return row.source;
    });
  }

  Future<CalendarSchedulingAuthority> _counterRoute(
    CalendarHostContext actor,
    _CounterBasis basis,
    String attendee,
    Transaction tx,
  ) async {
    final authority = _schedulingAuthority(
      await _bounded(
        () => _scheduling.host.resolve(
          _session,
          actor,
          basis.event.snapshot,
          [attendee],
          tx,
        ),
      ),
      [attendee],
    );
    if (authority.organizerAddress != basis.meeting.organizerAddress ||
        authority.authorityRef != basis.meeting.authorityRef) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    return authority;
  }

  CalendarSchedulingAuthority _counterStoredRoute(
    CalendarCounterDeclineRecord row,
    _CounterBasis basis,
    CalendarCounterProposalRecord proposal,
  ) {
    final authority = _schedulingAuthority(
      CalendarSchedulingAuthority(
        organizerAddress: row.organizerAddress,
        authorityRef: row.organizerAuthorityRef,
        routes: [CalendarSchedulingRoute(row.attendeeAddress, row.routeRef)],
      ),
      [proposal.attendeeAddress],
    );
    if (row.scopeKey != proposal.scopeKey ||
        row.proposalId != proposal.id ||
        row.publicationId != basis.publication.id ||
        row.generation != basis.publication.generation ||
        row.organizerAddress != basis.meeting.organizerAddress ||
        row.organizerAuthorityRef != basis.meeting.authorityRef ||
        row.attendeeAddress != proposal.attendeeAddress ||
        row.payload.length > _counterMaxBytes ||
        _schedulingDigest(row.payload) != row.payloadDigest ||
        !row.stamp.isUtc ||
        row.stamp != eventProtocolInstant(row.stamp) ||
        row.payload !=
            _counterDeclinePayload(
              basis,
              proposal.attendeeAddress,
              row.stamp,
            )) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return authority;
  }

  CalendarEventCounterReceipt _counterReceipt(
    CalendarCounterProposalRecord row, {
    required bool unchanged,
  }) {
    final accepted =
        row.disposition == CalendarEventCounterDisposition.accepted;
    if (!accepted &&
            row.disposition != CalendarEventCounterDisposition.declined ||
        row.decisionId == null ||
        row.resultEventRevision == null ||
        accepted != (row.resultPublicationId != null) ||
        accepted == (row.declineId != null)) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return CalendarEventCounterReceipt(
      id: row.decisionId!,
      proposalId: row.id!,
      decision: row.disposition,
      eventRevision: row.resultEventRevision!,
      publicationId: row.resultPublicationId,
      declineDeliveryId: row.declineId,
      unchanged: unchanged,
    );
  }

  Future<CalendarEventCounterReceipt> decideEventCounter(
    CalendarEventCounterDecision command,
  ) async {
    final actor = await _context();
    final criteria = _schedulingDigest(jsonEncode(command.toJson()));
    return _transaction(actor, (tx, scope) async {
      final event = await _event(actor, command.eventId, tx);
      final meeting = await _refreshMeeting(
        event,
        actor.scopeKey,
        tx,
        allowRecurring: true,
      );
      final row = await _counterRow(meeting, command.proposalId, tx);
      final basis = await _counterBasis(
        actor.scopeKey,
        command.eventId,
        row.attendeeAddress,
        tx,
        publicationId: row.publicationId,
        current: event,
        original: row.originalStart,
      );
      final source = _counterStored(row, basis);
      final operation = command.accept
          ? CalendarEventCounterOperation.accept
          : CalendarEventCounterOperation.decline;
      CalendarEventCounterContext context(
        CalendarEventCounterOperation operation, {
        CalendarEventPolicySnapshot? proposed,
        IcalendarSchedulingMessage? outgoing,
        String? outgoingDigest,
        CalendarSchedulingAuthority? authority,
        bool retry = false,
      }) => _counterContext(
        operation,
        basis,
        row.attendeeAddress,
        row.originReference,
        source,
        row.sourceDigest,
        actor: actor,
        proposalId: row.id,
        proposed: proposed,
        outgoing: outgoing,
        outgoingDigest: outgoingDigest,
        authority: authority,
        retry: retry,
      );
      await _counterNative(
        actor,
        event,
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      await _counterAuthorize(
        context(CalendarEventCounterOperation.read),
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      await _counterAuthorize(
        context(CalendarEventCounterOperation.readSource),
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      final prior = await CalendarCounterProposalRecord.db.findFirstRow(
        _session,
        where: (p) =>
            p.scopeKey.equals(actor.scopeKey) &
            p.commandId.equals(command.commandId),
        transaction: tx,
      );
      if (command.accept && basis.original != null) {
        return _acceptOccurrenceCounter(
          actor,
          tx,
          scope,
          basis,
          row,
          prior,
          command,
          source,
          criteria,
        );
      }
      if (prior != null) {
        if (prior.id != row.id ||
            prior.actorId != actor.principalId ||
            prior.commandDigest != criteria) {
          throw _failure(CalendarFailureCode.validation);
        }
        final receipt = _counterReceipt(prior, unchanged: true);
        final retry = await _counterRetryContext(
          basis,
          prior,
          actor,
          tx,
          source,
          operation,
        );
        for (final phase in [
          CalendarAuthorizationPhase.preliminaryWrite,
          CalendarAuthorizationPhase.finalWrite,
        ]) {
          await _counterNative(actor, event, tx, phase);
          if (command.accept) {
            await _schedulingAuthorize(
              actor,
              _schedulingRequests(
                event,
                null,
                write: true,
                proposed: retry.proposed,
              ),
              tx,
              phase,
            );
          } else if (phase == CalendarAuthorizationPhase.finalWrite) {
            final route = await _counterRoute(
              actor,
              basis,
              row.attendeeAddress,
              tx,
            );
            if (route.routes.single.routeRef !=
                retry.authority!.routes.single.routeRef) {
              throw _failure(CalendarFailureCode.accessDenied);
            }
          }
          await _counterAuthorize(
            context(CalendarEventCounterOperation.readSource, retry: true),
            tx,
            phase,
          );
          await _counterAuthorize(retry, tx, phase);
        }
        return receipt;
      }
      if (command.accept) _requireRepresentableEventDraft(event);
      if (command.publicationId != row.publicationId ||
          command.generation != row.generation ||
          command.sourceDigest != row.sourceDigest ||
          command.expectedEventRevision != event.identity.revision ||
          !await _counterEligible(basis, tx)) {
        throw _failure(CalendarFailureCode.staleRevision);
      }
      final now = await _revisionTime(tx);
      if (row.disposition != CalendarEventCounterDisposition.pending ||
          !row.expiresAt.isAfter(now)) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      final used = await CalendarSchedulingPublicationRecord.db.count(
        _session,
        where: (p) =>
            p.scopeKey.equals(actor.scopeKey) &
            p.commandId.equals(command.commandId),
        limit: 1,
        transaction: tx,
      );
      if (used != 0) throw _failure(CalendarFailureCode.validation);
      late CalendarEventCounterContext finalContext;
      if (command.accept) {
        if (!_counterClean(basis)) {
          throw _failure(CalendarFailureCode.dependencyConflict);
        }
        final content = event.data.content.copyWith(timing: row.timing);
        final proposed = CalendarEventPolicySnapshot(
          event.identity.id!,
          event.identity.calendarId,
          event.identity.revision + 1,
          content,
          event.data.protocolUid,
          now,
          origin: event.data.origin,
          protocolState: event.data.protocolState,
        );
        await _counterAuthorize(
          context(operation, proposed: proposed),
          tx,
          CalendarAuthorizationPhase.preliminaryWrite,
        );
        final result = await _publishScheduling(
          command.eventId,
          command.expectedEventRevision,
          command.commandId,
          input: CalendarSchedulingSaveRequest(
            eventId: command.eventId,
            expectedRevision: command.expectedEventRevision,
            commandId: command.commandId,
            content: content,
            recipients: basis.publication.recipients,
          ),
          locked: (actor: actor, tx: tx, scope: scope),
        );
        if (result.unchanged) throw _failure(CalendarFailureCode.unavailable);
        final publication = await CalendarSchedulingPublicationRecord.db
            .findById(
              _session,
              result.publicationId,
              transaction: tx,
            );
        if (publication == null ||
            publication.meetingId != meeting.id ||
            publication.generation <= basis.publication.generation) {
          throw _failure(CalendarFailureCode.unavailable);
        }
        final actual = _schedulingReadCheckpoint(publication);
        row.disposition = CalendarEventCounterDisposition.accepted;
        row.resultEventRevision = result.eventRevision;
        row.resultPublicationId = result.publicationId;
        finalContext = context(
          operation,
          proposed: actual.canonical,
          outgoing: actual.message,
          outgoingDigest: publication.payloadDigest,
        );
      } else {
        final authority = await _counterRoute(
          actor,
          basis,
          row.attendeeAddress,
          tx,
        );
        final stamp = eventProtocolInstant(now);
        final payload = _counterDeclinePayload(
          basis,
          row.attendeeAddress,
          stamp,
        );
        final payloadDigest = _schedulingDigest(payload);
        finalContext = context(
          operation,
          authority: authority,
          outgoing: _counterParse(
            utf8.encode(payload),
            IcalendarSchedulingMethod.declineCounter,
            allowInstance: basis.original != null,
          ),
          outgoingDigest: payloadDigest,
        );
        await _counterAuthorize(
          finalContext,
          tx,
          CalendarAuthorizationPhase.preliminaryWrite,
        );
        final decline = await CalendarCounterDeclineRecord.db.insertRow(
          _session,
          CalendarCounterDeclineRecord(
            scopeKey: actor.scopeKey,
            proposalId: row.id!,
            publicationId: row.publicationId,
            generation: row.generation,
            organizerAddress: authority.organizerAddress,
            organizerAuthorityRef: authority.authorityRef,
            attendeeAddress: row.attendeeAddress,
            routeRef: authority.routes.single.routeRef,
            payload: payload,
            payloadDigest: payloadDigest,
            stamp: stamp,
            createdAt: now,
            expiresAt: now.add(_counterExpiry),
            nextAttemptAt: now,
          ),
          transaction: tx,
        );
        final currentRoute = await _counterRoute(
          actor,
          basis,
          row.attendeeAddress,
          tx,
        );
        if (currentRoute.routes.single.routeRef != decline.routeRef) {
          throw _failure(CalendarFailureCode.unavailable);
        }
        row.disposition = CalendarEventCounterDisposition.declined;
        row.resultEventRevision = event.identity.revision;
        row.declineId = decline.id!;
      }
      row.commandId = command.commandId;
      row.actorId = actor.principalId;
      row.commandDigest = criteria;
      row.decisionId = const Uuid().v4obj();
      row.resolvedAt = now;
      await CalendarCounterProposalRecord.db.updateRow(
        _session,
        row,
        transaction: tx,
      );
      await _counterNative(
        actor,
        event,
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
      await _counterAuthorize(
        context(CalendarEventCounterOperation.readSource),
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
      await _counterAuthorize(
        finalContext,
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
      if (!row.expiresAt.isAfter(await _revisionTime(tx))) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      return _counterReceipt(row, unchanged: false);
    });
  }

  Future<CalendarEventCounterContext> _counterRetryContext(
    _CounterBasis basis,
    CalendarCounterProposalRecord row,
    CalendarHostContext actor,
    Transaction tx,
    IcalendarSchedulingMessage source,
    CalendarEventCounterOperation operation,
  ) async {
    if (operation == CalendarEventCounterOperation.accept) {
      final p = await CalendarSchedulingPublicationRecord.db.findById(
        _session,
        row.resultPublicationId!,
        transaction: tx,
      );
      if (p == null ||
          p.meetingId != basis.meeting.id ||
          p.scopeKey != row.scopeKey ||
          p.commandId != row.commandId ||
          p.actorId != row.actorId ||
          p.eventRevision != row.resultEventRevision ||
          p.generation <= row.generation) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      final saved = _schedulingReadCheckpoint(p);
      return _counterContext(
        operation,
        basis,
        row.attendeeAddress,
        row.originReference,
        source,
        row.sourceDigest,
        actor: actor,
        proposalId: row.id,
        proposed: saved.canonical,
        outgoing: saved.message,
        outgoingDigest: p.payloadDigest,
        retry: true,
      );
    }
    final decline = await CalendarCounterDeclineRecord.db.findById(
      _session,
      row.declineId!,
      transaction: tx,
    );
    if (decline == null) throw _failure(CalendarFailureCode.unavailable);
    final retained = _counterStoredRoute(decline, basis, row);
    final current = await _counterRoute(actor, basis, row.attendeeAddress, tx);
    if (current.routes.single.routeRef != retained.routes.single.routeRef) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    return _counterContext(
      operation,
      basis,
      row.attendeeAddress,
      row.originReference,
      source,
      row.sourceDigest,
      actor: actor,
      proposalId: row.id,
      authority: retained,
      outgoing: _counterParse(
        utf8.encode(decline.payload),
        IcalendarSchedulingMethod.declineCounter,
        allowInstance: basis.original != null,
      ),
      outgoingDigest: decline.payloadDigest,
      retry: true,
    );
  }
}

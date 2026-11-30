part of 'calendar_module.dart';

extension CalendarAttendeeCounterOperations on CalendarService {
  void _acProfile(CalendarInvitationRecord entry) => _arProfile(
    entry,
    allowRecurring: entry.originalStart != null,
    allowInstance: true,
  );

  IcalendarSchedulingMessage _acSource(
    CalendarInvitationSourceRecord source,
    CalendarInvitationRecord entry,
    CalendarInvitationRecipient recipient,
  ) => _arSource(
    source,
    entry,
    recipient,
    allowRecurring: entry.originalStart != null,
    allowInstance: true,
  );

  CalendarAttendeeCounterRuntime get _acRuntime =>
      _invitations.attendeeCounter ??
      (throw _failure(CalendarFailureCode.unavailable));

  Future<void> _acAuthorize(
    CalendarAttendeeCounterContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    _invGuarantee();
    if (_options.requiredWriteGuarantee ==
            CalendarAuthorizationGuarantee.coordinated &&
        _acRuntime.host.guarantee !=
            CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final verdict = await _bounded(
      () => _acRuntime.host.authorize(_session, context, tx, phase),
    );
    if (verdict != CalendarAuthorizationVerdict.allow) {
      throw _failure(
        verdict == CalendarAuthorizationVerdict.deny
            ? CalendarFailureCode.accessDenied
            : CalendarFailureCode.unavailable,
      );
    }
  }

  Future<CalendarAttendeeCounterContext> _acContext(
    CalendarAttendeeCounterOperation operation,
    CalendarInvitationRecord entry,
    CalendarInvitationRecipient recipient,
    Transaction tx, {
    CalendarHostContext? actor,
    CalendarInvitationSourceRecord? source,
    int? revision,
    IcalendarSchedulingMessage? outgoing,
    String? payloadDigest,
    CalendarInvitationResponseAuthority? authority,
    UuidValue? proposalId,
    IcalendarSchedulingMessage? decline,
    CalendarAttendeeDeclineProof? declineProof,
    bool retry = false,
  }) async => CalendarAttendeeCounterContext(
    operation: operation,
    recipient: recipient,
    invitation: await _invView(entry, tx),
    actor: actor,
    sourceId: source?.id,
    sourceRevision: revision,
    sourceDigest: source?.digest,
    sourceMessage: source == null ? null : _acSource(source, entry, recipient),
    outgoingMessage: outgoing,
    payloadDigest: payloadDigest,
    authority: authority,
    proposalId: proposalId,
    declineMessage: decline,
    declineProof: declineProof,
    isRetry: retry,
  );

  String _acPayload(
    IcalendarSchedulingMessage basis,
    CalendarInvitationResponseAuthority authority,
    DateTime stamp,
    CalendarEventTiming timing,
    String? comment,
  ) => _schedulingValue(() {
    final source = basis.events.single;
    final prior = _counterTiming(source);
    validateEventTiming(timing);
    if (timing.kind != prior.kind ||
        timing.zoneId != prior.zoneId ||
        jsonEncode(timing.start.toJson()) == jsonEncode(prior.start.toJson()) ||
        (timing.end == null && timing.duration == null) ||
        (comment != null && (comment.isEmpty || comment.runes.length > 1024))) {
      throw _failure(CalendarFailureCode.validation);
    }
    final summary = source.source.entries
        .whereType<IcalendarSyntaxProperty>()
        .where((property) => property.canonicalName == 'SUMMARY')
        .singleOrNull;
    if (summary == null) throw _failure(CalendarFailureCode.validation);
    final writer = EventComponentWriter();
    final span = writer.span(timing);
    final original = _counterOriginalProperty(source);
    final event = IcalendarSyntaxComponent('VEVENT', [
      writer.text('UID', basis.uid),
      writer.property('DTSTAMP', writer.utc(stamp)),
      writer.property('ORGANIZER', authority.organizer.address),
      writer.property('ATTENDEE', authority.attendeeAddress),
      if (source.sequence != null)
        writer.property('SEQUENCE', source.sequence.toString()),
      ?original,
      summary,
      ...span,
      if (comment != null) writer.text('COMMENT', comment),
    ]);
    final document = IcalendarSyntaxDocument([
      IcalendarSyntaxComponent('VCALENDAR', [
        writer.property('VERSION', '2.0'),
        writer.property(
          'PRODID',
          '-//Serverpod Calendar//Attendee Counter//EN',
        ),
        writer.property('METHOD', 'COUNTER'),
        if (original == null)
          for (final zone in writer.zones) createIcalendarTimeZone(zone)
        else
          ..._refreshZones(basis, event),
        event,
      ]),
    ]);
    final bytes = serializeIcalendarSyntax(
      document,
      limits: const IcalendarSyntaxLimits(maxBytes: _counterMaxBytes),
    );
    _counterParse(
      bytes,
      IcalendarSchedulingMethod.counter,
      allowInstance: original != null,
    );
    return utf8.decode(bytes);
  });

  CalendarInvitationResponseAuthority _acStoredAuthority(
    CalendarAttendeeCounterRecord row,
  ) => CalendarInvitationResponseAuthority(
    attendeeAddress: row.attendeeAddress,
    authorityRef: row.authorityRef,
    organizer: CalendarSchedulingRoute(row.organizerAddress, row.routeRef),
  );

  IcalendarSchedulingMessage _acStoredOutgoing(
    CalendarAttendeeCounterRecord row,
    CalendarInvitationSourceRecord source,
    CalendarInvitationRecord entry,
    CalendarInvitationRecipient recipient,
  ) {
    final basis = _acSource(source, entry, recipient);
    final authority = _irAuthority(_acStoredAuthority(row), recipient, basis);
    if (row.scopeKey != recipient.scopeKey ||
        row.recipientKey != recipient.key ||
        row.entryId != entry.id ||
        row.sourceId != source.id ||
        row.sourceDigest != source.digest ||
        row.sourceSequence != source.sequence ||
        row.sourceStamp != source.stamp ||
        row.sourceRevision < 1 ||
        row.sourceRevision > entry.revision ||
        row.payloadDigest != _schedulingDigest(row.payload) ||
        !row.stamp.isUtc ||
        row.stamp != eventProtocolInstant(row.stamp) ||
        row.payload !=
            _acPayload(basis, authority, row.stamp, row.timing, row.comment)) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return _counterParse(
      utf8.encode(row.payload),
      IcalendarSchedulingMethod.counter,
      allowInstance: entry.originalStart != null,
    );
  }

  CalendarAttendeeCounterView _acView(CalendarAttendeeCounterRecord row) =>
      CalendarAttendeeCounterView(
        proposalId: row.id!,
        timing: row.timing.copyWith(),
        sourceRevision: row.sourceRevision,
        sourceSequence: row.sourceSequence,
        createdAt: row.createdAt,
        expiresAt: row.expiresAt,
        state: row.state,
        declinedAt: row.declinedAt,
      );

  bool _acHolds(
    CalendarAttendeeCounterRecord row,
    CalendarInvitationRecord entry,
    DateTime now,
  ) =>
      row.declinedAt == null &&
      row.expiresAt.isAfter(now) &&
      (row.terminalAt == null ||
          row.state == CalendarInvitationResponseDeliveryState.accepted) &&
      row.sourceId == entry.currentSourceId &&
      entry.kind == CalendarInvitationSourceKind.request;

  Future<CalendarAttendeeCounterReview> attendeeCounters(UuidValue id) =>
      _invNative((actor, recipient, tx) async {
        final entry = await _invEntry(id, recipient, tx);
        _acProfile(entry);
        await _irSourceRead(actor, recipient, entry, null, tx);
        final currentId = entry.kind == CalendarInvitationSourceKind.request
            ? entry.currentSourceId
            : null;
        final current = currentId == null
            ? null
            : await _irSource(currentId, entry, tx);
        if (current != null) {
          await _irSourceRead(actor, recipient, entry, current, tx);
        }
        await _acAuthorize(
          await _acContext(
            CalendarAttendeeCounterOperation.read,
            entry,
            recipient,
            tx,
            actor: actor,
            source: current,
            revision: entry.revision,
          ),
          tx,
          CalendarAuthorizationPhase.read,
        );
        final rows = await CalendarAttendeeCounterRecord.db.find(
          _session,
          where: (row) =>
              row.scopeKey.equals(recipient.scopeKey) &
              row.recipientKey.equals(recipient.key) &
              row.entryId.equals(id),
          orderBy: (row) => row.createdAt.desc(),
          limit: 33,
          transaction: tx,
        );
        if (rows.length > 32) throw _failure(CalendarFailureCode.unavailable);
        final now = await _revisionTime(tx);
        final views = <CalendarAttendeeCounterView>[];
        for (final row in rows) {
          await _acReviewRow(
            entry,
            recipient,
            actor,
            row,
            tx,
            CalendarAttendeeCounterOperation.read,
          );
          views.add(_acView(row));
        }
        return CalendarAttendeeCounterReview(
          canPropose:
              current != null &&
              !rows.any((row) => _acHolds(row, entry, now)) &&
              await _arCurrentEligible(entry, recipient, tx),
          proposals: views,
        );
      });

  Future<CalendarAttendeeCounterSource> attendeeCounterSource(
    UuidValue id,
    UuidValue proposalId,
  ) => _invNative((actor, recipient, tx) async {
    final entry = await _invEntry(id, recipient, tx);
    _acProfile(entry);
    await _irSourceRead(actor, recipient, entry, null, tx);
    final row = await CalendarAttendeeCounterRecord.db.findById(
      _session,
      proposalId,
      transaction: tx,
    );
    if (row == null ||
        row.entryId != id ||
        row.scopeKey != recipient.scopeKey ||
        row.recipientKey != recipient.key) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    final decline = await _acReviewRow(
      entry,
      recipient,
      actor,
      row,
      tx,
      CalendarAttendeeCounterOperation.readSource,
    );
    return CalendarAttendeeCounterSource(
      proposal: row.payload,
      decline: decline?.payload,
    );
  });

  Future<CalendarAttendeeCounterDeclineRecord?> _acReviewRow(
    CalendarInvitationRecord entry,
    CalendarInvitationRecipient recipient,
    CalendarHostContext actor,
    CalendarAttendeeCounterRecord row,
    Transaction tx,
    CalendarAttendeeCounterOperation operation,
  ) async {
    final source = await _irSource(row.sourceId, entry, tx);
    await _irSourceRead(actor, recipient, entry, source, tx);
    final outgoing = _acStoredOutgoing(row, source, entry, recipient);
    final decline = await _acStoredDecline(row, tx);
    final declineMessage = decline == null
        ? null
        : _acParseDecline(
            decline.payload,
            row,
            outgoing.uid,
            entry.originalStart,
          );
    if (declineMessage?.events.single.stamp != decline?.stamp) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    await _acAuthorize(
      await _acContext(
        operation,
        entry,
        recipient,
        tx,
        actor: actor,
        source: source,
        revision: row.sourceRevision,
        outgoing: outgoing,
        payloadDigest: row.payloadDigest,
        authority: _acStoredAuthority(row),
        proposalId: row.id,
        decline: declineMessage,
      ),
      tx,
      CalendarAuthorizationPhase.read,
    );
    return decline;
  }

  Future<CalendarAttendeeCounterView> proposeAttendeeCounter(
    CalendarAttendeeCounterCommand input,
  ) {
    final command = input.copyWith(timing: input.timing.copyWith());
    return _invNative((actor, recipient, tx) async {
      final entry = await _invEntry(command.invitationId, recipient, tx);
      _acProfile(entry);
      await _irSourceRead(actor, recipient, entry, null, tx);
      await _acAuthorize(
        await _acContext(
          CalendarAttendeeCounterOperation.read,
          entry,
          recipient,
          tx,
          actor: actor,
        ),
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      final prior = await CalendarAttendeeCounterRecord.db.findFirstRow(
        _session,
        where: (row) =>
            row.scopeKey.equals(recipient.scopeKey) &
            row.recipientKey.equals(recipient.key) &
            row.commandId.equals(command.commandId),
        transaction: tx,
      );
      if (prior != null &&
          (prior.entryId != entry.id ||
              prior.actorId != actor.principalId ||
              prior.comment != command.comment ||
              jsonEncode(prior.timing.toJson()) !=
                  jsonEncode(command.timing.toJson()) ||
              prior.sourceRevision != command.expectedInvitationRevision)) {
        throw _failure(CalendarFailureCode.validation);
      }
      if (prior == null &&
          entry.revision != command.expectedInvitationRevision) {
        throw _failure(CalendarFailureCode.staleRevision);
      }
      final sourceId = prior?.sourceId ?? entry.currentSourceId;
      if (sourceId == null ||
          prior == null && entry.kind != CalendarInvitationSourceKind.request) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      final source = await _irSource(sourceId, entry, tx);
      await _irSourceRead(
        actor,
        recipient,
        entry,
        source,
        tx,
        retry: prior != null,
        phase: CalendarAuthorizationPhase.preliminaryWrite,
      );
      if (prior == null && !await _arCurrentEligible(entry, recipient, tx)) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      final basis = _acSource(source, entry, recipient);
      final initial = await _acContext(
        CalendarAttendeeCounterOperation.send,
        entry,
        recipient,
        tx,
        source: source,
        revision: command.expectedInvitationRevision,
        actor: actor,
        retry: prior != null,
      );
      Future<CalendarInvitationResponseAuthority> resolve() async =>
          _irAuthority(
            await _bounded(
              () => _acRuntime.host.resolve(_session, initial, tx),
            ),
            recipient,
            basis,
          );
      final authority = await resolve();
      Object key(CalendarInvitationResponseAuthority value) => jsonEncode([
        value.attendeeAddress,
        value.authorityRef,
        value.organizer.address,
        value.organizer.routeRef,
      ]);
      if (prior != null && key(_acStoredAuthority(prior)) != key(authority)) {
        throw _failure(CalendarFailureCode.accessDenied);
      }
      final now = await _revisionTime(tx);
      final stamp = prior?.stamp ?? eventProtocolInstant(now);
      final payload = _acPayload(
        basis,
        authority,
        stamp,
        command.timing,
        command.comment,
      );
      if (prior != null && prior.payload != payload) {
        throw _failure(CalendarFailureCode.validation);
      }
      final digest = _schedulingDigest(payload);
      final outgoing = prior == null
          ? parseIcalendarSchedulingMessage(
              utf8.encode(payload),
              syntaxLimits: const IcalendarSyntaxLimits(maxBytes: 32768),
            )
          : _acStoredOutgoing(prior, source, entry, recipient);
      final context = await _acContext(
        CalendarAttendeeCounterOperation.send,
        entry,
        recipient,
        tx,
        actor: actor,
        source: source,
        revision: command.expectedInvitationRevision,
        outgoing: outgoing,
        payloadDigest: digest,
        authority: authority,
        retry: prior != null,
      );
      await _acAuthorize(
        context,
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      var saved = prior;
      if (saved == null) {
        await _acCapacity(recipient, entry.id!, now, tx);
        saved = await CalendarAttendeeCounterRecord.db.insertRow(
          _session,
          CalendarAttendeeCounterRecord(
            scopeKey: recipient.scopeKey,
            recipientKey: recipient.key,
            entryId: entry.id!,
            commandId: command.commandId,
            actorId: actor.principalId,
            sourceId: source.id!,
            sourceRevision: entry.revision,
            sourceDigest: source.digest,
            sourceSequence: source.sequence,
            sourceStamp: source.stamp,
            attendeeAddress: authority.attendeeAddress,
            organizerAddress: authority.organizer.address,
            authorityRef: authority.authorityRef,
            routeRef: authority.organizer.routeRef,
            timing: command.timing,
            comment: command.comment,
            payload: payload,
            payloadDigest: digest,
            stamp: stamp,
            createdAt: now,
            expiresAt: now.add(_counterExpiry),
            nextAttemptAt: now,
          ),
          transaction: tx,
        );
      }
      if (key(await resolve()) != key(authority)) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      await _irSourceRead(
        actor,
        recipient,
        entry,
        source,
        tx,
        retry: prior != null,
        phase: CalendarAuthorizationPhase.finalWrite,
      );
      await _acAuthorize(context, tx, CalendarAuthorizationPhase.finalWrite);
      return _acView(saved);
    });
  }

  Future<void> _acCapacity(
    CalendarInvitationRecipient recipient,
    UuidValue entryId,
    DateTime now,
    Transaction tx,
  ) async {
    final records = await CalendarAttendeeCounterRecord.db.find(
      _session,
      where: (row) =>
          row.scopeKey.equals(recipient.scopeKey) &
          row.recipientKey.equals(recipient.key),
      limit: 512,
      transaction: tx,
    );
    final entries = {
      for (final entry in await _invEntries(recipient, tx)) entry.id: entry,
    };
    final holds = records.where((row) {
      final entry = entries[row.entryId];
      if (entry == null) throw _failure(CalendarFailureCode.unavailable);
      return _acHolds(row, entry, now);
    }).toList();
    if (holds.any((row) => row.entryId == entryId)) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    if (records.length >= 512 ||
        records.where((row) => row.entryId == entryId).length >= 32 ||
        holds.length >= 16 ||
        await CalendarAttendeeCounterRecord.db.count(
              _session,
              where: (row) => row.scopeKey.equals(recipient.scopeKey),
              limit: 4096,
              transaction: tx,
            ) >=
            4096) {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
  }
}

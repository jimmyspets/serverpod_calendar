part of 'calendar_module.dart';

typedef _SuffixSource = ({
  CalendarInvitationRecord entry,
  CalendarInvitationSourceRecord source,
  IcalendarSchedulingMessage message,
  _RecurringSelection? selection,
});

CalendarEventTiming _suffixPoint(Object original) => switch (original) {
  CalendarDate value => CalendarEventTiming(
    kind: CalendarEventTimeKind.date,
    start: eventDate(value),
  ),
  TimedValue value => CalendarEventTiming(
    kind: value.zoneId == null
        ? CalendarEventTimeKind.utc
        : CalendarEventTimeKind.zoned,
    start: eventCivil(value.civil),
    zoneId: value.zoneId,
  ),
  _ => throw _failure(CalendarFailureCode.validation),
};

Object _suffixOriginal(CalendarEventTiming point) {
  if (point.end != null || point.duration != null) {
    throw _failure(CalendarFailureCode.validation);
  }
  final (date, timed) = validateEventTiming(point);
  return date?.start ?? timed!.start;
}

String _suffixCriteria(CalendarInvitationSuffixResponseRequest request) =>
    _invitationHash([
      'finite-suffix-response-v1',
      jsonEncode(request.toJson()),
    ]);

extension CalendarInvitationSuffixOperations on CalendarService {
  String _suffixKey(_SuffixSource basis, CalendarEventTiming point) =>
      basis.selection == null ? _irTargetKey(point) : _rrKey(point);

  Future<_SuffixSource> _suffixSource(
    CalendarInvitationRecipient recipient,
    CalendarInvitationRecord entry,
    Transaction tx,
    RecurrenceWorkBudget work, {
    UuidValue? sourceId,
    UuidValue? evidenceId,
    bool historical = false,
  }) async {
    if (!entry.recurring ||
        entry.targetKey != 'master' ||
        entry.originalStart != null) {
      throw _failure(CalendarFailureCode.validation);
    }
    final head = await _rrHead(recipient, entry.correlationDigest, tx);
    final selectedId = historical ? evidenceId : head?.currentEvidenceId;
    final selection = selectedId == null
        ? null
        : await _rrLoad(recipient, selectedId, tx, work);
    if (selection != null && !historical && !_rrOptions.enabled) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    if (selection != null &&
        (head == null ||
            selection.head.id != head.id ||
            selection.master.id != entry.id ||
            selection.data['complete'] != true ||
            selection.data['wholeCancelled'] == true ||
            (selection.data['current'] as List).length != 1 ||
            recurringResponseCycles(selection.data)
                .any(recurringResponseActive) ||
            selection.data['root'] != selection.data['membership'] ||
            !historical &&
                (head.state != 'active' || !_rrVectorCurrent(selection)))) {
      throw _failure(CalendarFailureCode.validation);
    }
    final id = sourceId ?? selection?.membership.id ?? entry.currentSourceId;
    if (id == null || selection != null && id != selection.membership.id) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final source = await _irSource(id, entry, tx, work: work);
    final message =
        selection?.proof.packets[id.toString()] ??
        _invStored(source, entry, sharedWorkBudget: work);
    if (message.method != IcalendarSchedulingMethod.request ||
        _invHead(message).status == IcalendarEventStatus.cancelled ||
        (selection == null && (head != null || !_invBundle(message))) ||
        (!historical &&
            (source.id != entry.currentSourceId ||
                !_irRequestKind(entry.kind)))) {
      throw _failure(CalendarFailureCode.validation);
    }
    return (
      entry: entry,
      source: source,
      message: message,
      selection: selection,
    );
  }

  IcalendarOccurrenceReplyBatch _suffixPacket(
    _SuffixSource basis,
    CalendarInvitationRecipient recipient,
    CalendarEventTiming first,
    CalendarEventTiming last,
    CalendarInvitationResponseChoice choice,
    DateTime stamp,
    RecurrenceWorkBudget work, {
    bool retained = false,
  }) => _schedulingValue(
    () => projectIcalendarOccurrenceReplyBatch(
      request: basis.message,
      firstOriginal: _suffixOriginal(first),
      lastOriginal: _suffixOriginal(last),
      attendee: recipient.calendarAddress,
      choice: IcalendarOccurrenceReplyChoice.values.byName(choice.name),
      stamp: stamp,
      maxReplyBytes: retained ? 32768 : _irOptions.maxPayloadBytes,
      sharedWorkBudget: work,
    ),
  );

  Future<void> _suffixReadSource(
    CalendarHostContext actor,
    CalendarInvitationRecipient recipient,
    _SuffixSource basis,
    Transaction tx,
    RecurrenceWorkBudget work,
    CalendarAuthorizationPhase phase, {
    bool retry = false,
  }) async {
    if (basis.selection case final selection?) {
      await _rrSourcesRead(
        actor,
        recipient,
        selection,
        tx,
        work,
        phase: phase,
        retry: retry,
      );
    } else {
      await _irSourceRead(
        actor,
        recipient,
        basis.entry,
        basis.source,
        tx,
        work: work,
        phase: phase,
        retry: retry,
      );
    }
  }

  Future<CalendarInvitationSuffixResponsePreview> _suffixPreview(
    _SuffixSource basis,
    CalendarInvitationRecipient recipient,
    IcalendarOccurrenceReplyBatch packet,
    Transaction tx,
  ) async {
    final entry = basis.entry;
    final targets = <CalendarInvitationSuffixResponseTarget>[];
    for (final selected in packet.sources) {
      final original = _suffixPoint(selected.originalStart);
      final state = await _irState(
        recipient,
        entry.id!,
        tx,
        targetKey: _suffixKey(basis, original),
      );
      final digest = basis.selection?.row.digest ?? basis.source.digest;
      targets.add(
        CalendarInvitationSuffixResponseTarget(
          current: _irView(entry, state, responseOriginal: original).copyWith(
            canSend: true,
            appliesToCurrentSource:
                state != null && state.sourceDigest == digest,
          ),
          version: CalendarInvitationBundleComponentVersion(
            originalStart: selected.component.originalStart == null
                ? null
                : _suffixPoint(selected.component.originalStart!),
            isThisAndFuture: selected.component.isThisAndFuture,
            sequence: selected.component.sequence,
            stamp: selected.component.stamp,
          ),
        ),
      );
    }
    return CalendarInvitationSuffixResponsePreview(
      invitationId: entry.id!,
      invitationRevision: entry.revision,
      sourceId: basis.source.id!,
      evidenceId: basis.selection?.row.id,
      evidenceRevision: basis.selection?.row.revision,
      evidenceDigest: basis.selection?.row.digest ?? basis.source.digest,
      targets: targets,
    );
  }

  CalendarInvitationResponsePolicyContext _suffixContext(
    CalendarInvitationResponseOperation op,
    CalendarInvitationRecipient recipient,
    CalendarInvitationView invitation,
    _SuffixSource basis,
    CalendarInvitationSuffixResponsePreview preview, {
    CalendarHostContext? actor,
    CalendarInvitationSuffixResponseTarget? target,
    CalendarInvitationSuffixResponseRequest? request,
    CalendarInvitationSuffixResponseReceipt? receipt,
    IcalendarOccurrenceReplyBatch? packet,
    CalendarInvitationResponseAuthority? authority,
    bool retry = false,
  }) => CalendarInvitationResponsePolicyContext(
    operation: op,
    recipient: recipient,
    invitation: invitation.copyWith(),
    currentState: target?.current.copyWith() ?? _irView(basis.entry, null),
    proposedState: target == null || receipt == null
        ? null
        : receipt.targets
              .firstWhere(
                (v) =>
                    _irTargetKey(v.originalStart) ==
                    _irTargetKey(target.current.originalStart),
              )
              .copyWith(),
    actor: actor,
    sourceId: basis.source.id,
    sourceRevision: request?.expectedInvitationRevision ?? basis.entry.revision,
    sourceDigest: basis.source.digest,
    sourceMessage: basis.message,
    recurringSelection: basis.selection?.proof,
    recurringOpenedInvitation: invitation.copyWith(),
    responseOriginalStart: target?.current.originalStart,
    responseComponentVersion: target?.version.copyWith(),
    outgoingMessage: packet?.message,
    payloadDigest: packet == null
        ? null
        : sha256.convert(packet.bytes).toString(),
    authority: authority,
    isRetry: retry,
    suffixPreview: preview.copyWith(
      targets: [
        for (final v in preview.targets)
          v.copyWith(
            current: v.current.copyWith(),
            version: v.version.copyWith(),
          ),
      ],
    ),
    suffixRequest: request?.copyWith(
      expectedRevisions: List.of(request.expectedRevisions),
    ),
    suffixReceipt: receipt?.copyWith(
      targets: [
        for (final v in receipt.targets) v.copyWith(),
      ],
    ),
  );

  Future<void> _suffixAuthorize(
    CalendarInvitationResponsePolicyContext Function(
      CalendarInvitationResponseOperation,
      CalendarInvitationSuffixResponseTarget?,
    )
    context,
    CalendarInvitationResponseOperation group,
    CalendarInvitationSuffixResponsePreview preview,
    Transaction tx,
    CalendarAuthorizationPhase phase, {
    required bool ordinary,
  }) async {
    final base = switch (group) {
      CalendarInvitationResponseOperation.readOccurrenceSuffix =>
        CalendarInvitationResponseOperation.read,
      CalendarInvitationResponseOperation.sendOccurrenceSuffix =>
        CalendarInvitationResponseOperation.send,
      _ => CalendarInvitationResponseOperation.dispatch,
    };
    final targetOp = switch (base) {
      CalendarInvitationResponseOperation.read =>
        ordinary
            ? CalendarInvitationResponseOperation.readRecurringOccurrence
            : CalendarInvitationResponseOperation.readBundleOccurrence,
      CalendarInvitationResponseOperation.send =>
        ordinary
            ? CalendarInvitationResponseOperation.sendRecurringOccurrence
            : CalendarInvitationResponseOperation.sendBundleOccurrence,
      _ =>
        ordinary
            ? CalendarInvitationResponseOperation.dispatchRecurringOccurrence
            : CalendarInvitationResponseOperation.dispatchBundleOccurrence,
    };
    Future<void> check(
      CalendarInvitationResponseOperation op,
      CalendarInvitationSuffixResponseTarget? target,
    ) async {
      final request = context(op, target);
      _irGuarantee();
      final verdict = await _bounded(
        () => _irRuntime.host.authorize(_session, request, tx, phase),
      );
      _irGuarantee();
      if (verdict != CalendarAuthorizationVerdict.allow) {
        throw _failure(
          verdict == CalendarAuthorizationVerdict.deny
              ? CalendarFailureCode.accessDenied
              : CalendarFailureCode.unavailable,
        );
      }
    }

    await check(group, null);
    for (final target in preview.targets) {
      await check(base, target);
      await check(targetOp, target);
    }
  }

  Future<CalendarInvitationSuffixResponsePreview> occurrenceSuffixResponse(
    UuidValue id,
    CalendarEventTiming first,
    CalendarEventTiming last,
  ) {
    final start = first.copyWith(), end = last.copyWith();
    return _invNative((actor, recipient, tx) async {
      final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
      final entry = await _invEntry(id, recipient, tx);
      await _irSourceRead(actor, recipient, entry, null, tx, work: work);
      _irGuarantee();
      await _invAddGuard(entry, recipient, tx);
      final basis = await _suffixSource(recipient, entry, tx, work);
      await _suffixReadSource(
        actor,
        recipient,
        basis,
        tx,
        work,
        CalendarAuthorizationPhase.read,
      );
      final packet = _suffixPacket(
        basis,
        recipient,
        start,
        end,
        CalendarInvitationResponseChoice.tentative,
        eventProtocolInstant(await _revisionTime(tx)),
        work,
      );
      final preview = await _suffixPreview(basis, recipient, packet, tx);
      final invitation = await _invView(entry, tx, sharedWorkBudget: work);
      await _suffixAuthorize(
        (op, target) => _suffixContext(
          op,
          recipient,
          invitation,
          basis,
          preview,
          actor: actor,
          target: target,
        ),
        CalendarInvitationResponseOperation.readOccurrenceSuffix,
        preview,
        tx,
        CalendarAuthorizationPhase.read,
        ordinary: basis.selection != null,
      );
      return preview;
    });
  }

  CalendarInvitationResponseAuthority _suffixAuthority(
    CalendarInvitationSuffixResponseRecord row,
    CalendarInvitationRecipient recipient,
    _SuffixSource basis,
  ) => _irAuthority(
    CalendarInvitationResponseAuthority(
      attendeeAddress: row.recipientAddress,
      authorityRef: row.authorityRef,
      organizer: CalendarSchedulingRoute(row.organizerAddress, row.routeRef),
    ),
    recipient,
    basis.message,
  );

  void _suffixRetained(
    CalendarInvitationSuffixResponseRecord row,
    _SuffixSource basis,
    CalendarInvitationSuffixResponsePreview preview,
    IcalendarOccurrenceReplyBatch packet,
  ) {
    final request = row.request, receipt = row.receipt;
    if (row.id != receipt.id ||
        row.entryId != request.invitationId ||
        row.entryId != receipt.invitationId ||
        row.sourceId != request.sourceId ||
        row.sourceId != receipt.sourceId ||
        row.evidenceId != request.evidenceId ||
        row.commandId != request.commandId ||
        receipt.choice != request.choice ||
        request.evidenceRevision != preview.evidenceRevision ||
        request.evidenceDigest != preview.evidenceDigest ||
        row.criteriaDigest != _suffixCriteria(request) ||
        utf8.decode(packet.bytes) != row.payload ||
        sha256.convert(packet.bytes).toString() != row.payloadDigest ||
        row.byteCount != packet.bytes.length ||
        preview.targets.length != receipt.targets.length ||
        receipt.targets.length != request.expectedRevisions.length) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    for (var i = 0; i < receipt.targets.length; i++) {
      final actual = receipt.targets[i], proved = preview.targets[i];
      if (_suffixKey(basis, actual.originalStart!) !=
              _suffixKey(basis, proved.current.originalStart!) ||
          actual.revision != request.expectedRevisions[i] + 1 ||
          actual.invitationId != row.entryId ||
          actual.responseId != row.id ||
          actual.sourceId != row.sourceId ||
          actual.sourceRevision != request.expectedInvitationRevision ||
          actual.sourceStamp != proved.version.stamp ||
          actual.sourceSequence != proved.version.sequence ||
          actual.stamp != receipt.stamp ||
          actual.choice != receipt.choice) {
        throw _failure(CalendarFailureCode.unavailable);
      }
    }
  }

  Future<CalendarInvitationSuffixResponseReceipt> sendOccurrenceSuffixResponse(
    CalendarInvitationSuffixResponseRequest input,
  ) {
    final suppliedRevisions = input.expectedRevisions;
    if (input.expectedInvitationRevision < 1 ||
        input.expectedInvitationRevision > CalendarService._maxRevision ||
        suppliedRevisions.length < 2 ||
        suppliedRevisions.length > 64 ||
        suppliedRevisions.any(
          (v) => v < 0 || v >= CalendarService._maxRevision,
        )) {
      throw _failure(CalendarFailureCode.validation);
    }
    final revisions = List<int>.unmodifiable(suppliedRevisions);
    final request = input.copyWith(expectedRevisions: revisions);
    return _invNative((actor, recipient, tx) async {
      final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
      final entry = await _invEntry(request.invitationId, recipient, tx);
      await _irSourceRead(actor, recipient, entry, null, tx, work: work);
      _irGuarantee();
      final old = await CalendarInvitationSuffixResponseRecord.db.findFirstRow(
        _session,
        where: (t) =>
            t.scopeKey.equals(recipient.scopeKey) &
            t.recipientKey.equals(recipient.key) &
            t.commandId.equals(request.commandId),
        transaction: tx,
      );
      if (old != null && old.criteriaDigest != _suffixCriteria(request)) {
        throw _failure(CalendarFailureCode.validation);
      }
      final scalar = await CalendarInvitationResponseRecord.db.count(
        _session,
        where: (t) =>
            t.scopeKey.equals(recipient.scopeKey) &
            t.recipientKey.equals(recipient.key) &
            t.commandId.equals(request.commandId),
        transaction: tx,
      );
      if (scalar != 0) throw _failure(CalendarFailureCode.validation);
      if (old == null) await _invAddGuard(entry, recipient, tx);
      final basis = await _suffixSource(
        recipient,
        entry,
        tx,
        work,
        historical: old != null,
        sourceId: old?.sourceId,
        evidenceId: old?.evidenceId,
      );
      await _suffixReadSource(
        actor,
        recipient,
        basis,
        tx,
        work,
        CalendarAuthorizationPhase.preliminaryWrite,
        retry: old != null,
      );
      final now = await _revisionTime(tx);
      final stamp = old?.receipt.stamp ?? eventProtocolInstant(now);
      final packet = _suffixPacket(
        basis,
        recipient,
        request.firstOriginal,
        request.lastOriginal,
        request.choice,
        stamp,
        work,
        retained: old != null,
      );
      final preview = await _suffixPreview(basis, recipient, packet, tx);
      final invitation = await _invView(entry, tx, sharedWorkBudget: work);
      CalendarInvitationResponsePolicyContext context(
        CalendarInvitationResponseOperation op,
        CalendarInvitationSuffixResponseTarget? target, {
        CalendarInvitationSuffixResponseReceipt? receipt,
        CalendarInvitationResponseAuthority? authority,
      }) => _suffixContext(
        op,
        recipient,
        invitation,
        basis,
        preview,
        target: target,
        actor: actor,
        request: request,
        receipt: receipt,
        packet: packet,
        authority: authority,
        retry: old != null,
      );
      final ordinary = basis.selection != null;
      await _suffixAuthorize(
        context,
        CalendarInvitationResponseOperation.readOccurrenceSuffix,
        preview,
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
        ordinary: ordinary,
      );
      if (old != null) {
        _suffixRetained(old, basis, preview, packet);
        final authority = _suffixAuthority(old, recipient, basis);
        final receipt = old.receipt;
        for (final phase in [
          CalendarAuthorizationPhase.preliminaryWrite,
          CalendarAuthorizationPhase.finalWrite,
        ]) {
          if (phase == CalendarAuthorizationPhase.finalWrite) {
            await _suffixReadSource(
              actor,
              recipient,
              basis,
              tx,
              work,
              phase,
              retry: true,
            );
          }
          await _suffixAuthorize(
            (op, target) =>
                context(op, target, receipt: receipt, authority: authority),
            CalendarInvitationResponseOperation.sendOccurrenceSuffix,
            preview,
            tx,
            phase,
            ordinary: ordinary,
          );
        }
        return receipt;
      }
      if (preview.invitationRevision != request.expectedInvitationRevision ||
          preview.sourceId != request.sourceId ||
          preview.evidenceId != request.evidenceId ||
          preview.evidenceRevision != request.evidenceRevision ||
          preview.evidenceDigest != request.evidenceDigest ||
          preview.targets.length != revisions.length) {
        throw _failure(CalendarFailureCode.staleRevision);
      }
      for (var i = 0; i < revisions.length; i++) {
        final state = preview.targets[i].current;
        if (state.revision != revisions[i]) {
          throw _failure(CalendarFailureCode.staleRevision);
        }
        if (state.stamp != null && !stamp.isAfter(state.stamp!)) {
          throw _failure(CalendarFailureCode.unavailable);
        }
      }
      final authority = _irAuthority(
        await _bounded(
          () => _irRuntime.host.resolve(
            _session,
            context(
              CalendarInvitationResponseOperation.readOccurrenceSuffix,
              null,
            ),
            tx,
          ),
        ),
        recipient,
        basis.message,
      );
      final id = const Uuid().v4obj();
      final receipt = CalendarInvitationSuffixResponseReceipt(
        id: id,
        invitationId: entry.id!,
        sourceId: basis.source.id!,
        choice: request.choice,
        stamp: stamp,
        queuedAt: now,
        targets: [
          for (final target in preview.targets)
            CalendarInvitationResponseView(
              invitationId: entry.id!,
              originalStart: target.current.originalStart,
              canSend: true,
              revision: target.current.revision + 1,
              responseId: id,
              choice: request.choice,
              stamp: stamp,
              sourceId: basis.source.id,
              sourceRevision: entry.revision,
              sourceStamp: target.version.stamp,
              sourceSequence: target.version.sequence,
              appliesToCurrentSource: true,
              deliveryState: CalendarInvitationResponseDeliveryState.queued,
            ),
        ],
      );
      await _suffixAuthorize(
        (op, target) =>
            context(op, target, receipt: receipt, authority: authority),
        CalendarInvitationResponseOperation.sendOccurrenceSuffix,
        preview,
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
        ordinary: ordinary,
      );
      final keys = {
        for (final target in receipt.targets)
          _suffixKey(basis, target.originalStart!),
      };
      await _irCleanup(recipient.scopeKey, tx, now);
      await _suffixCleanup(recipient.scopeKey, recipient.key, tx, now);
      await _suffixAdmit(
        recipient,
        entry.id!,
        keys,
        revisions.where((v) => v == 0).length,
        packet.bytes.length,
        tx,
        now,
      );
      for (final target in receipt.targets) {
        final key = _suffixKey(basis, target.originalStart!);
        final before = await _irState(recipient, entry.id!, tx, targetKey: key);
        final state = CalendarInvitationResponseStateRecord(
          id: before?.id,
          scopeKey: recipient.scopeKey,
          recipientKey: recipient.key,
          entryId: entry.id!,
          targetKey: key,
          responseOriginalStart: target.originalStart,
          recipientAddress: recipient.calendarAddress,
          revision: target.revision,
          latestResponseId: id,
          lastStamp: stamp,
          choice: request.choice,
          sourceId: basis.source.id!,
          sourceRevision: entry.revision,
          sourceDigest: preview.evidenceDigest,
          sourceSequence: target.sourceSequence,
          sourceStamp: target.sourceStamp!,
          outcome: CalendarInvitationResponseDeliveryState.queued,
          createdAt: before?.createdAt ?? now,
          updatedAt: before != null && before.updatedAt.isAfter(now)
              ? before.updatedAt
              : now,
        );
        if (before == null) {
          await CalendarInvitationResponseStateRecord.db.insertRow(
            _session,
            state,
            transaction: tx,
          );
        } else {
          await CalendarInvitationResponseStateRecord.db.updateRow(
            _session,
            state,
            transaction: tx,
          );
        }
      }
      final payload = utf8.decode(packet.bytes);
      await CalendarInvitationSuffixResponseRecord.db.insertRow(
        _session,
        CalendarInvitationSuffixResponseRecord(
          id: id,
          scopeKey: recipient.scopeKey,
          recipientKey: recipient.key,
          entryId: entry.id!,
          sourceId: basis.source.id!,
          evidenceId: basis.selection?.row.id,
          commandId: request.commandId,
          criteriaDigest: _suffixCriteria(request),
          request: request,
          receipt: receipt,
          recipientAddress: authority.attendeeAddress,
          organizerAddress: authority.organizer.address,
          authorityRef: authority.authorityRef,
          routeRef: authority.organizer.routeRef,
          payload: payload,
          payloadDigest: sha256.convert(packet.bytes).toString(),
          byteCount: packet.bytes.length,
          expiresAt: now.add(_irOptions.expiry),
          nextAttemptAt: now,
        ),
        transaction: tx,
      );
      await _suffixReadSource(
        actor,
        recipient,
        basis,
        tx,
        work,
        CalendarAuthorizationPhase.finalWrite,
      );
      await _suffixAuthorize(
        (op, target) =>
            context(op, target, receipt: receipt, authority: authority),
        CalendarInvitationResponseOperation.sendOccurrenceSuffix,
        preview,
        tx,
        CalendarAuthorizationPhase.finalWrite,
        ordinary: ordinary,
      );
      return receipt;
    });
  }
}

extension CalendarInvitationSuffixRetention on CalendarService {
  Future<List<CalendarInvitationResponseActivityView>> _suffixActivity(
    CalendarHostContext actor,
    CalendarInvitationRecipient recipient,
    CalendarInvitationRecord entry,
    CalendarEventTiming original,
    Transaction tx,
    RecurrenceWorkBudget work, {
    required bool ordinary,
  }) async {
    final rows = await _suffixRows(
      recipient.scopeKey,
      tx,
      recipientKey: recipient.key,
    );
    final result = <CalendarInvitationResponseActivityView>[];
    final key = ordinary ? _rrKey(original) : _irTargetKey(original);
    for (final row in rows.where(
      (r) => r.entryId == entry.id && (r.evidenceId != null) == ordinary,
    )) {
      final target = row.receipt.targets
          .where((v) => _suffixRowKey(row, v.originalStart!) == key)
          .singleOrNull;
      if (target == null) continue;
      final basis = await _suffixSource(
        recipient,
        entry,
        tx,
        work,
        sourceId: row.sourceId,
        evidenceId: row.evidenceId,
        historical: true,
      );
      await _suffixReadSource(
        actor,
        recipient,
        basis,
        tx,
        work,
        CalendarAuthorizationPhase.read,
        retry: true,
      );
      final request = row.request;
      final packet = _suffixPacket(
        basis,
        recipient,
        request.firstOriginal,
        request.lastOriginal,
        request.choice,
        row.receipt.stamp,
        work,
        retained: true,
      );
      final preview = await _suffixPreview(basis, recipient, packet, tx);
      _suffixRetained(row, basis, preview, packet);
      final invitation = await _invView(entry, tx, sharedWorkBudget: work);
      await _suffixAuthorize(
        (op, target) => _suffixContext(
          op,
          recipient,
          invitation,
          basis,
          preview,
          actor: actor,
          target: target,
          retry: true,
        ),
        CalendarInvitationResponseOperation.readOccurrenceSuffix,
        preview,
        tx,
        CalendarAuthorizationPhase.read,
        ordinary: ordinary,
      );
      final stamp = target.sourceStamp;
      if (stamp == null) throw _failure(CalendarFailureCode.unavailable);
      result.add(
        CalendarInvitationResponseActivityView(
          id: row.id!,
          stateRevision: target.revision,
          choice: row.receipt.choice,
          sourceId: row.sourceId,
          sourceRevision: row.request.expectedInvitationRevision,
          sourceSequence: target.sourceSequence,
          sourceStamp: stamp,
          stamp: row.receipt.stamp,
          deliveryState: row.state,
          attemptCount: row.attemptCount,
          queuedAt: row.receipt.queuedAt,
          expiresAt: row.expiresAt,
          terminalAt: row.terminalAt,
          resultCode: row.resultCode,
        ),
      );
    }
    return result;
  }

  String _suffixRowKey(
    CalendarInvitationSuffixResponseRecord row,
    CalendarEventTiming original,
  ) => row.evidenceId == null ? _irTargetKey(original) : _rrKey(original);

  Future<List<CalendarInvitationSuffixResponseRecord>> _suffixRows(
    String scope,
    Transaction tx, {
    String? recipientKey,
  }) async {
    final rows = await CalendarInvitationSuffixResponseRecord.db.find(
      _session,
      where: (t) =>
          t.scopeKey.equals(scope) &
          (recipientKey == null
              ? Constant.bool(true)
              : t.recipientKey.equals(recipientKey)),
      limit: 2049,
      transaction: tx,
    );
    if (rows.length > 2048 ||
        rows.any(
          (r) =>
              r.receipt.targets.length < 2 ||
              r.receipt.targets.length > 64 ||
              r.receipt.targets.length != r.request.expectedRevisions.length ||
              r.receipt.targets.any((target) => target.originalStart == null) ||
              r.byteCount < 1 ||
              r.byteCount > 32768 ||
              r.id == null ||
              r.attemptCount < 0 ||
              r.attemptCount > 32 ||
              r.leaseFence < 0 ||
              r.leaseFence > CalendarService._maxRevision,
        )) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return rows;
  }

  Future<void> _suffixCleanup(
    String scope,
    String recipientKey,
    Transaction tx,
    DateTime now,
  ) async {
    final cutoff = now.subtract(_irOptions.retention);
    final rows = await CalendarInvitationSuffixResponseRecord.db.find(
      _session,
      where: (t) =>
          t.scopeKey.equals(scope) &
          t.recipientKey.equals(recipientKey) &
          (t.terminalAt <= cutoff),
      orderBy: (t) => t.terminalAt,
      limit: _irOptions.batchSize,
      transaction: tx,
    );
    for (final row in rows) {
      if (row.leaseToken != null ||
          row.leaseOwner != null ||
          row.leaseUntil != null) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      await CalendarInvitationSuffixAttemptRecord.db.deleteWhere(
        _session,
        where: (t) => t.responseId.equals(row.id!),
        transaction: tx,
      );
      await CalendarInvitationSuffixResponseRecord.db.deleteRow(
        _session,
        row,
        transaction: tx,
      );
    }
  }

  Future<void> _suffixAdmit(
    CalendarInvitationRecipient recipient,
    UuidValue entryId,
    Set<String> keys,
    int newStates,
    int bytes,
    Transaction tx,
    DateTime now,
  ) async {
    final scalar = await _irRows(recipient.scopeKey, tx);
    final grouped = await _suffixRows(recipient.scopeKey, tx);
    final own = scalar.where((r) => r.recipientKey == recipient.key).toList();
    final ownGrouped = grouped
        .where((r) => r.recipientKey == recipient.key)
        .toList();
    final scalarOverlap = own
        .where(
          (r) =>
              r.terminalAt == null &&
              r.entryId == entryId &&
              keys.contains(r.targetKey),
        )
        .toList();
    final batchOverlap = ownGrouped
        .where(
          (r) =>
              r.terminalAt == null &&
              r.entryId == entryId &&
              r.receipt.targets.any(
                (target) =>
                    keys.contains(_suffixRowKey(r, target.originalStart!)),
              ),
        )
        .toList();
    final states = await CalendarInvitationResponseStateRecord.db.find(
      _session,
      where: (t) => t.scopeKey.equals(recipient.scopeKey),
      limit: 4097,
      transaction: tx,
    );
    final o = _irOptions;
    final retainedScope = grouped.fold<int>(
      scalar.length,
      (n, r) => n + r.receipt.targets.length,
    );
    final retainedRecipient = ownGrouped.fold<int>(
      own.length,
      (n, r) => n + r.receipt.targets.length,
    );
    final retainedEntry = ownGrouped
        .where((r) => r.entryId == entryId)
        .fold<int>(
          own.where((r) => r.entryId == entryId).length,
          (n, r) => n + r.receipt.targets.length,
        );
    if (states.length > 4096 ||
        states.where((s) => s.recipientKey == recipient.key).length > 128 ||
        retainedScope > 4096 ||
        retainedRecipient > 512 ||
        retainedEntry > 32) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    if ((newStates > 0 &&
            (states.length + newStates > o.maxStatesPerScope ||
                states.where((s) => s.recipientKey == recipient.key).length +
                        newStates >
                    o.maxStatesPerRecipient)) ||
        retainedScope + keys.length > o.maxResponsesPerScope ||
        retainedRecipient + keys.length > o.maxResponsesPerRecipient ||
        retainedEntry + keys.length > o.maxResponsesPerState ||
        own.where((r) => r.terminalAt == null).length +
                ownGrouped.where((r) => r.terminalAt == null).length -
                scalarOverlap.length -
                batchOverlap.length >=
            o.maxPendingPerRecipient ||
        bytes > o.maxPayloadBytes ||
        ownGrouped.fold<int>(
              own.fold<int>(bytes, (n, r) => n + r.byteCount),
              (n, r) => n + r.byteCount,
            ) >
            o.maxRecipientPayloadBytes ||
        grouped.fold<int>(
              scalar.fold<int>(bytes, (n, r) => n + r.byteCount),
              (n, r) => n + r.byteCount,
            ) >
            o.maxScopePayloadBytes) {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
    for (final row in scalarOverlap) {
      await _irStop(
        row,
        tx,
        now,
        CalendarInvitationResponseDeliveryState.withdrawn,
        'superseded',
      );
    }
    for (final row in batchOverlap) {
      await _suffixStop(
        row,
        tx,
        now,
        CalendarInvitationResponseDeliveryState.withdrawn,
        'superseded',
      );
    }
  }

  Future<void> _suffixOutcome(
    CalendarInvitationSuffixResponseRecord row,
    Transaction tx,
    DateTime now,
  ) async {
    await CalendarInvitationSuffixResponseRecord.db.updateRow(
      _session,
      row,
      transaction: tx,
    );
    final recipient = CalendarInvitationRecipient(
      scopeKey: row.scopeKey,
      key: row.recipientKey,
      calendarAddress: row.recipientAddress,
    );
    for (final target in row.receipt.targets) {
      final state = await _irState(
        recipient,
        row.entryId,
        tx,
        targetKey: _suffixRowKey(row, target.originalStart!),
      );
      if (state == null) throw _failure(CalendarFailureCode.unavailable);
      if (state.latestResponseId == row.id &&
          state.revision == target.revision) {
        state.outcome = row.state;
        state.updatedAt = now.isBefore(state.updatedAt) ? state.updatedAt : now;
        await CalendarInvitationResponseStateRecord.db.updateRow(
          _session,
          state,
          transaction: tx,
        );
      }
    }
  }

  Future<void> _suffixStop(
    CalendarInvitationSuffixResponseRecord row,
    Transaction tx,
    DateTime now,
    CalendarInvitationResponseDeliveryState outcome,
    String code,
  ) async {
    row.state = outcome;
    row.terminalAt = now;
    row.resultCode = code;
    row.leaseOwner = null;
    row.leaseToken = null;
    row.leaseUntil = null;
    await _suffixCloseAttempts(row.id!, tx, now, code);
    await _suffixOutcome(row, tx, now);
  }

  Future<void> _suffixCloseAttempts(
    UuidValue id,
    Transaction tx,
    DateTime now,
    String outcome,
  ) async {
    final attempts = await CalendarInvitationSuffixAttemptRecord.db.find(
      _session,
      where: (t) => t.responseId.equals(id) & t.finishedAt.equals(null),
      limit: 33,
      transaction: tx,
    );
    if (attempts.length > 32) throw _failure(CalendarFailureCode.unavailable);
    for (final attempt in attempts) {
      attempt.finishedAt = now;
      attempt.outcome = outcome;
      await CalendarInvitationSuffixAttemptRecord.db.updateRow(
        _session,
        attempt,
        transaction: tx,
      );
    }
  }

  Future<void> _suffixSourceChanged(
    CalendarInvitationRecipient recipient,
    CalendarInvitationRecord changed,
    Transaction tx,
  ) async {
    final head = await _rrHead(recipient, changed.correlationDigest, tx);
    final canonical = head?.masterEntryId ?? changed.id!;
    final rows = await CalendarInvitationSuffixResponseRecord.db.find(
      _session,
      where: (t) =>
          t.scopeKey.equals(recipient.scopeKey) &
          t.recipientKey.equals(recipient.key) &
          t.entryId.equals(canonical) &
          t.terminalAt.equals(null),
      limit: 17,
      transaction: tx,
    );
    if (rows.length > 16) throw _failure(CalendarFailureCode.unavailable);
    for (final row in rows) {
      if (row.evidenceId != null
          ? row.evidenceId != head?.currentEvidenceId
          : row.sourceId != changed.currentSourceId) {
        await _suffixStop(
          row,
          tx,
          await _revisionTime(tx),
          CalendarInvitationResponseDeliveryState.withdrawn,
          'sourceChanged',
        );
      }
    }
  }
}

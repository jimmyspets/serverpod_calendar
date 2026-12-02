part of 'calendar_module.dart';

extension CalendarInvitationAddOperations on CalendarService {
  CalendarInvitationAddHost get _invAddHost =>
      _invitations.addHost ?? (throw _failure(CalendarFailureCode.unavailable));

  void _invAddGuarantee() {
    _invGuarantee();
    if (_options.requiredWriteGuarantee ==
            CalendarAuthorizationGuarantee.coordinated &&
        _invAddHost.guarantee != CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }
  }

  Future<void> _invAddAuthorize(
    CalendarInvitationAddContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    _invAddGuarantee();
    final result = await _bounded(
      () => _invAddHost.authorize(_session, context, tx, phase),
    );
    if (result != CalendarAuthorizationVerdict.allow) {
      throw _failure(
        result == CalendarAuthorizationVerdict.deny
            ? CalendarFailureCode.accessDenied
            : CalendarFailureCode.unavailable,
      );
    }
  }

  Future<CalendarInvitationLinkRecord> _invAddLink(
    UuidValue id,
    CalendarInvitationRecipient recipient,
    Transaction tx,
  ) async {
    final candidate = await CalendarInvitationLinkRecord.db.findById(
      _session,
      id,
      transaction: tx,
    );
    if (candidate == null ||
        candidate.scopeKey != recipient.scopeKey ||
        candidate.recipientKey != recipient.key) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    final invitation = await _invEntry(candidate.invitationId, recipient, tx);
    final link = await _invFindLink(
      candidate.invitationId,
      invitation,
      recipient,
      tx,
    );
    if (link == null || link.id != id || !invitation.recurring) {
      throw _failure(CalendarFailureCode.validation);
    }
    return link;
  }

  Future<_InvitationAddBasis> _invAddBasis(
    CalendarInvitationLinkRecord link,
    CalendarInvitationRecipient recipient,
    Transaction tx,
    RecurrenceWorkBudget work, {
    CalendarInvitationAddRecord? historical,
  }) async {
    final invitation = await _invEntry(link.invitationId, recipient, tx);
    if (historical != null &&
        (historical.linkId != link.id ||
            historical.invitationId != invitation.id ||
            historical.scopeKey != recipient.scopeKey ||
            historical.recipientKey != recipient.key)) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final event = await _invLinkedEventScope(
      link,
      recipient.scopeKey,
      tx,
      sharedWorkBudget: work,
    );
    final checkpoint = await _invCheckpoint(
      link,
      event,
      tx,
      sharedWorkBudget: work,
    );
    final accepted = await _invApplicationState(link, event, checkpoint, tx);
    final sourceId = historical?.basisSourceId ?? accepted.sourceId;
    if (historical == null &&
        (invitation.kind != CalendarInvitationSourceKind.request ||
            accepted.kind != CalendarInvitationSourceKind.request ||
            invitation.currentSourceId != sourceId ||
            await _occRow(link.id!, tx) != null)) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    final source = await _irSource(sourceId, invitation, tx, work: work);
    final message = _invStored(source, invitation, sharedWorkBudget: work);
    if (message.method != IcalendarSchedulingMethod.request ||
        message.events.length != 1 ||
        message.events.single.recurrence == null ||
        message.events.single.participants.organizer?.address !=
            link.organizer ||
        (historical == null &&
            (source.digest != accepted.digest ||
                source.sequence != accepted.sequence ||
                source.stamp != accepted.stamp))) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return (
      invitation: invitation,
      link: link,
      event: event,
      accepted: accepted,
      source: source,
      message: message,
    );
  }

  CalendarInvitationAddContext _invAddContext(
    CalendarInvitationAddOperation operation,
    CalendarInvitationRecipient recipient,
    _InvitationAddBasis basis,
    IcalendarSchedulingMessage message,
    String digest,
    String origin, {
    CalendarHostContext? actor,
    UuidValue? noticeId,
    CalendarEventPolicySnapshot? proposed,
    CalendarEventPolicySnapshot? current,
    bool retry = false,
  }) => CalendarInvitationAddContext(
    operation: operation,
    recipient: recipient,
    linkId: basis.link.id!,
    link: _invLinkSource(basis.link),
    current: current ?? basis.event.snapshot,
    basisSourceId: basis.source.id!,
    basisMessage: basis.message,
    source: message,
    sourceDigest: digest,
    originReference: origin,
    actor: actor,
    noticeId: noticeId,
    proposed: proposed,
    retry: retry,
  );

  IcalendarSchedulingMessage _invAddStored(
    CalendarInvitationAddRecord notice,
    RecurrenceWorkBudget work,
  ) {
    if (notice.source.length > _invAddBytes ||
        _schedulingDigest(notice.source) != notice.digest) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final message = _invAddParse(utf8.encode(notice.source), work);
    final event = message.events.single;
    if (event.sequence != notice.sequence ||
        event.stamp != notice.stamp ||
        _invTargetKey(_invAddOriginal(event)) !=
            _invTargetKey(notice.original)) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return message;
  }

  Future<List<CalendarInvitationAddRecord>> _invAddRecords(
    UuidValue linkId,
    CalendarInvitationRecipient recipient,
    Transaction tx,
  ) async {
    final records = await CalendarInvitationAddRecord.db.find(
      _session,
      where: (row) => row.linkId.equals(linkId),
      limit: 17,
      transaction: tx,
    );
    if (records.length > 16 ||
        records.any(
          (row) =>
              row.scopeKey != recipient.scopeKey ||
              row.recipientKey != recipient.key,
        )) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return records;
  }

  Future<List<_InvitationAddLayer>> _invAddActive(
    UuidValue linkId,
    CalendarInvitationRecipient recipient,
    Transaction tx,
  ) async {
    final applied = await CalendarInvitationAddedOriginalRecord.db.find(
      _session,
      where: (row) => row.linkId.equals(linkId) & row.absorbedAt.equals(null),
      limit: 17,
      transaction: tx,
    );
    if (applied.isEmpty) return [];
    final notices = {
      for (final notice in await _invAddRecords(linkId, recipient, tx))
        notice.id!: notice,
    };
    if (applied.length > 16 ||
        applied.any(
          (row) =>
              row.scopeKey != recipient.scopeKey ||
              row.recipientKey != recipient.key ||
              !notices.containsKey(row.noticeId),
        )) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final layers = [
      for (final row in applied) (notice: notices[row.noticeId]!, applied: row),
    ];
    layers.sort((a, b) => a.notice.sequence.compareTo(b.notice.sequence));
    return layers;
  }

  CalendarEventContent _invAddCompose(
    _InvitationAddBasis basis,
    List<_InvitationAddLayer> layers,
    CalendarInvitationRecipient recipient,
    RecurrenceWorkBudget work,
  ) {
    final root = _occAccepted(basis.event.data.importBaseline!);
    if (root.edits != null ||
        root.content.recurrence == null ||
        root.content.status == CalendarEventStatus.cancelled) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    var content = root.content;
    var floor = basis.accepted.sequence ?? 0;
    for (final layer in layers) {
      final notice = layer.notice;
      if (notice.basisSourceId != basis.source.id ||
          notice.basisApplicationRevision != basis.accepted.revision ||
          notice.invitationId != basis.invitation.id ||
          notice.sequence <= floor ||
          notice.resolvedAt != layer.applied.appliedAt ||
          layer.applied.eventRevision > basis.event.identity.revision) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      final message = _invAddStored(notice, work);
      _invAddVerifyProjection(basis.message, message, recipient);
      content = _invAddAppend(content, notice.original, work);
      if (_invAddDigest(basis.link.uid, content, root.protocol) !=
          layer.applied.effectiveDigest) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      floor = notice.sequence;
    }
    return content;
  }

  bool _invAddClean(
    _InvitationAddBasis basis,
    CalendarEventContent effective,
  ) =>
      basis.event.data.timingOverrides == null &&
      _invAddDigest(
            basis.link.uid,
            basis.event.data.content,
            basis.event.data.protocolState!,
          ) ==
          _invAddDigest(
            basis.link.uid,
            effective,
            _occAccepted(basis.event.data.importBaseline!).protocol,
          );

  CalendarInvitationAddIngressReceipt _invAddIngressReceipt(
    CalendarInvitationAddIngressRecord row,
  ) => CalendarInvitationAddIngressReceipt(
    id: row.id!,
    noticeId: row.noticeId,
    receivedAt: row.receivedAt,
  );

  Future<CalendarInvitationAddIngressReceipt> _receiveInvitationAdd(
    CalendarInvitationDelivery delivery,
  ) async {
    _invAddGuarantee();
    _opaque(delivery.namespace);
    _opaque(delivery.deliveryKey);
    _opaque(delivery.originReference);
    final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
    final message = _invAddParse(delivery.bytes, work);
    final payload = utf8.decode(
      _schedulingValue(
        () => serializeIcalendarSchedulingMessage(
          message,
          syntaxLimits: const IcalendarSyntaxLimits(maxBytes: _invAddBytes),
        ),
      ),
    );
    final digest = _schedulingDigest(payload);
    final target = await _bounded(
      () => _invAddHost.resolveDelivery(_session, delivery, message),
    );
    final recipient = _invRecipient(target.recipient);
    final key = _invitationHash([delivery.namespace, delivery.deliveryKey]);
    final origin = _invitationHash([
      delivery.namespace,
      delivery.originReference,
      recipient.calendarAddress,
    ]);
    return _scopeTransaction(recipient.scopeKey, (tx, _) async {
      final link = await _invAddLink(target.linkId, recipient, tx);
      if (message.uid != link.uid ||
          message.events.single.participants.organizer?.address !=
              link.organizer) {
        throw _failure(CalendarFailureCode.accessDenied);
      }
      final existing = await CalendarInvitationAddIngressRecord.db.findFirstRow(
        _session,
        where: (row) =>
            row.scopeKey.equals(recipient.scopeKey) &
            row.recipientKey.equals(recipient.key) &
            row.keyDigest.equals(key),
        transaction: tx,
      );
      final notices = await _invAddRecords(link.id!, recipient, tx);
      final same = notices.where((row) => row.digest == digest).firstOrNull;
      if (existing != null &&
          (same == null ||
              existing.noticeId != same.id ||
              existing.linkId != link.id ||
              existing.originDigest != origin)) {
        throw _failure(CalendarFailureCode.validation);
      }
      final basis = await _invAddBasis(
        link,
        recipient,
        tx,
        work,
        historical: same,
      );
      if (same != null) _invAddStored(same, work);
      _invAddVerifyProjection(basis.message, message, recipient);
      final context = _invAddContext(
        CalendarInvitationAddOperation.receive,
        recipient,
        basis,
        message,
        digest,
        delivery.originReference,
        noticeId: same?.id,
        retry: existing != null,
      );
      await _invAddAuthorize(
        context,
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      if (existing != null) {
        await _invAddAuthorize(
          context,
          tx,
          CalendarAuthorizationPhase.finalWrite,
        );
        return _invAddIngressReceipt(existing);
      }
      final now = await _revisionTime(tx);
      if (same == null) await _invAddPrune(recipient, tx, now);
      await _invAddCapacity(link, recipient, tx, newNotice: same == null);
      final event = message.events.single;
      final original = _invAddOriginal(event);
      var saved = same;
      if (saved == null) {
        final current = await _invAddRecords(link.id!, recipient, tx);
        final layers = await _invAddActive(link.id!, recipient, tx);
        if (current.any(
              (row) => row.resolvedAt == null || row.sequence == event.sequence,
            ) ||
            event.sequence! <=
                (layers.lastOrNull?.notice.sequence ??
                    basis.accepted.sequence ??
                    0)) {
          throw _failure(CalendarFailureCode.dependencyConflict);
        }
        final effective = _invAddCompose(basis, layers, recipient, work);
        _invAddAppend(effective, original, work);
        saved = await CalendarInvitationAddRecord.db.insertRow(
          _session,
          CalendarInvitationAddRecord(
            scopeKey: recipient.scopeKey,
            recipientKey: recipient.key,
            linkId: link.id!,
            invitationId: basis.invitation.id!,
            basisSourceId: basis.source.id!,
            basisApplicationRevision: basis.accepted.revision,
            source: payload,
            digest: digest,
            originReference: delivery.originReference,
            original: original,
            sequence: event.sequence!,
            stamp: event.stamp,
            receivedAt: now,
          ),
          transaction: tx,
        );
      }
      final receipt = await CalendarInvitationAddIngressRecord.db.insertRow(
        _session,
        CalendarInvitationAddIngressRecord(
          scopeKey: recipient.scopeKey,
          recipientKey: recipient.key,
          keyDigest: key,
          originDigest: origin,
          noticeId: saved.id!,
          linkId: link.id!,
          receivedAt: now,
        ),
        transaction: tx,
      );
      await _invAddAuthorize(
        _invAddContext(
          CalendarInvitationAddOperation.receive,
          recipient,
          basis,
          message,
          digest,
          delivery.originReference,
          noticeId: saved.id,
        ),
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
      return _invAddIngressReceipt(receipt);
    });
  }

  Future<void> _invAddCapacity(
    CalendarInvitationLinkRecord link,
    CalendarInvitationRecipient recipient,
    Transaction tx, {
    required bool newNotice,
  }) async {
    final linkId = link.id!;
    if (await CalendarInvitationAddIngressRecord.db.count(
              _session,
              where: (row) => row.linkId.equals(linkId),
              limit: 32,
              transaction: tx,
            ) >=
            32 ||
        await CalendarInvitationAddIngressRecord.db.count(
              _session,
              where: (row) =>
                  row.scopeKey.equals(recipient.scopeKey) &
                  row.recipientKey.equals(recipient.key),
              limit: 512,
              transaction: tx,
            ) >=
            512 ||
        newNotice &&
            (await CalendarInvitationAddRecord.db.count(
                      _session,
                      where: (row) => row.linkId.equals(linkId),
                      limit: 16,
                      transaction: tx,
                    ) >=
                    16 ||
                await CalendarInvitationAddRecord.db.count(
                      _session,
                      where: (row) =>
                          row.scopeKey.equals(recipient.scopeKey) &
                          row.recipientKey.equals(recipient.key),
                      limit: 128,
                      transaction: tx,
                    ) >=
                    128 ||
                await CalendarInvitationAddRecord.db.count(
                      _session,
                      where: (row) => row.scopeKey.equals(recipient.scopeKey),
                      limit: 1024,
                      transaction: tx,
                    ) >=
                    1024)) {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
  }

  Future<Set<UuidValue>> _invAddPrune(
    CalendarInvitationRecipient recipient,
    Transaction tx,
    DateTime now,
  ) async {
    final notices = await CalendarInvitationAddRecord.db.find(
      _session,
      where: (row) =>
          row.scopeKey.equals(recipient.scopeKey) &
          row.recipientKey.equals(recipient.key),
      limit: 129,
      transaction: tx,
    );
    if (notices.length > 128) throw _failure(CalendarFailureCode.unavailable);
    final expired = notices.where(
      (row) => row.resolvedAt?.isAfter(now.subtract(_invAddRetention)) == false,
    );
    for (final notice in expired) {
      await CalendarInvitationAddIngressRecord.db.deleteWhere(
        _session,
        where: (row) => row.noticeId.equals(notice.id!),
        transaction: tx,
      );
      final applied = await _invAddApplied(notice, tx);
      if (applied != null) {
        if (applied.absorbedAt == null ||
            applied.absorbedAt!.isAfter(now.subtract(_invAddRetention))) {
          continue;
        }
        await CalendarInvitationAddedOriginalRecord.db.deleteRow(
          _session,
          applied,
          transaction: tx,
        );
      }
      await CalendarInvitationAddRecord.db.deleteRow(
        _session,
        notice,
        transaction: tx,
      );
    }
    return {
      for (final row in await CalendarInvitationAddRecord.db.find(
        _session,
        where: (row) =>
            row.scopeKey.equals(recipient.scopeKey) &
            row.recipientKey.equals(recipient.key),
        limit: 129,
        transaction: tx,
      ))
        row.basisSourceId,
    };
  }

  Future<CalendarInvitationAddedOriginalRecord?> _invAddApplied(
    CalendarInvitationAddRecord notice,
    Transaction tx,
  ) => CalendarInvitationAddedOriginalRecord.db.findFirstRow(
    _session,
    where: (row) => row.noticeId.equals(notice.id!),
    transaction: tx,
  );

  Future<CalendarInvitationAddRecord> _invAddNotice(
    UuidValue id,
    CalendarInvitationRecipient recipient,
    Transaction tx,
  ) async {
    final notice = await CalendarInvitationAddRecord.db.findById(
      _session,
      id,
      transaction: tx,
    );
    if (notice == null ||
        notice.scopeKey != recipient.scopeKey ||
        notice.recipientKey != recipient.key) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    return notice;
  }

  bool _invAddCurrent(
    _InvitationAddBasis basis,
    CalendarInvitationAddRecord notice,
  ) =>
      basis.invitation.kind == CalendarInvitationSourceKind.request &&
      basis.invitation.currentSourceId == notice.basisSourceId &&
      basis.accepted.kind == CalendarInvitationSourceKind.request &&
      basis.accepted.sourceId == notice.basisSourceId &&
      basis.accepted.revision == notice.basisApplicationRevision;

  CalendarInvitationAddView _invAddView(
    CalendarInvitationAddRecord notice,
    _InvitationAddBasis basis, {
    required bool applied,
    required bool canApply,
  }) => CalendarInvitationAddView(
    noticeId: notice.id!,
    invitationId: basis.invitation.id!,
    linkId: basis.link.id!,
    eventId: basis.link.eventId,
    summary: basis.message.events.single.summary?.value,
    organizer: basis.link.organizer,
    sourceDigest: notice.digest,
    original: notice.original,
    sequence: notice.sequence,
    stamp: notice.stamp,
    receivedAt: notice.receivedAt,
    resolvedAt: notice.resolvedAt,
    applied: applied,
    canApply: canApply,
    eventRevision: basis.event.identity.revision,
    calendarRevision: basis.event.parent.identity.revision,
    applicationRevision: basis.accepted.revision,
    invitationRevision: basis.invitation.revision,
  );

  Future<List<CalendarInvitationAddView>> invitationAdds(UuidValue? id) =>
      _invNative((actor, recipient, tx) async {
        _invAddGuarantee();
        final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
        late List<CalendarInvitationAddRecord> records;
        if (id == null) {
          records = await CalendarInvitationAddRecord.db.find(
            _session,
            where: (row) =>
                row.scopeKey.equals(recipient.scopeKey) &
                row.recipientKey.equals(recipient.key) &
                row.resolvedAt.equals(null),
            limit: 129,
            transaction: tx,
          );
          if (records.length > 128) {
            throw _failure(CalendarFailureCode.unavailable);
          }
        } else {
          final entry = await _invEntry(id, recipient, tx);
          final link = await _invFindLink(id, entry, recipient, tx);
          if (link == null || !entry.recurring) {
            throw _failure(CalendarFailureCode.validation);
          }
          records = await _invAddRecords(link.id!, recipient, tx);
        }
        final views = <CalendarInvitationAddView>[];
        for (final notice in records) {
          try {
            final link = await _invAddLink(notice.linkId, recipient, tx);
            final basis = await _invAddBasis(
              link,
              recipient,
              tx,
              work,
              historical: notice,
            );
            final message = _invAddStored(notice, work);
            await _irSourceRead(
              actor,
              recipient,
              basis.invitation,
              basis.source,
              tx,
              work: work,
            );
            await _invApplicationNative(
              actor,
              basis.event,
              tx,
              CalendarAuthorizationPhase.read,
            );
            await _invAddAuthorize(
              _invAddContext(
                CalendarInvitationAddOperation.read,
                recipient,
                basis,
                message,
                notice.digest,
                notice.originReference,
                actor: actor,
                noticeId: notice.id,
              ),
              tx,
              CalendarAuthorizationPhase.read,
            );
            final applied = await _invAddApplied(notice, tx);
            var canApply = false;
            if (notice.resolvedAt == null &&
                _invAddCurrent(basis, notice) &&
                await _occRow(link.id!, tx) == null) {
              final layers = await _invAddActive(link.id!, recipient, tx);
              canApply = _invAddClean(
                basis,
                _invAddCompose(basis, layers, recipient, work),
              );
            }
            views.add(
              _invAddView(
                notice,
                basis,
                applied: applied != null,
                canApply: canApply,
              ),
            );
          } on CalendarException catch (error) {
            if (id != null || error.code != CalendarFailureCode.accessDenied) {
              rethrow;
            }
          }
        }
        views.sort((a, b) => b.receivedAt.compareTo(a.receivedAt));
        return views;
      });

  Future<void> dismissInvitationAdd(UuidValue id) =>
      _invNative((actor, recipient, tx) async {
        final notice = await _invAddNotice(id, recipient, tx);
        final link = await _invAddLink(notice.linkId, recipient, tx);
        final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
        final basis = await _invAddBasis(
          link,
          recipient,
          tx,
          work,
          historical: notice,
        );
        final message = _invAddStored(notice, work);
        final context = _invAddContext(
          CalendarInvitationAddOperation.dismiss,
          recipient,
          basis,
          message,
          notice.digest,
          notice.originReference,
          actor: actor,
          noticeId: notice.id,
          retry: notice.resolvedAt != null,
        );
        for (final phase in [
          CalendarAuthorizationPhase.preliminaryWrite,
          CalendarAuthorizationPhase.finalWrite,
        ]) {
          await _irSourceRead(
            actor,
            recipient,
            basis.invitation,
            basis.source,
            tx,
            work: work,
            phase: phase,
          );
          await _invApplicationNative(actor, basis.event, tx, phase);
          await _invAddAuthorize(context, tx, phase);
          if (phase == CalendarAuthorizationPhase.preliminaryWrite &&
              notice.resolvedAt == null) {
            notice.resolvedAt = await _revisionTime(tx);
            await CalendarInvitationAddRecord.db.updateRow(
              _session,
              notice,
              transaction: tx,
            );
          }
        }
      });

  CalendarInvitationAddApplyReceipt _invAddApplyReceipt(
    CalendarInvitationAddedOriginalRecord row,
    CalendarInvitationLinkRecord link, {
    required bool unchanged,
  }) => CalendarInvitationAddApplyReceipt(
    id: row.id!,
    noticeId: row.noticeId,
    eventId: link.eventId,
    eventRevision: row.eventRevision,
    appliedAt: row.appliedAt,
    unchanged: unchanged,
  );

  Future<CalendarInvitationAddApplyReceipt> applyInvitationAdd(
    CalendarInvitationAddCommand input,
  ) => _invNativeScoped((actor, recipient, tx, scope) async {
    final notice = await _invAddNotice(input.noticeId, recipient, tx);
    final link = await _invAddLink(notice.linkId, recipient, tx);
    final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
    final basis = await _invAddBasis(
      link,
      recipient,
      tx,
      work,
      historical: notice,
    );
    final event = basis.event;
    final before = event.snapshot;
    final message = _invAddStored(notice, work);
    final digest = _invitationHash([
      'apply-add-v1',
      jsonEncode(input.toJson()),
    ]);
    await _irSourceRead(
      actor,
      recipient,
      basis.invitation,
      basis.source,
      tx,
      work: work,
    );
    await _invAddAuthorize(
      _invAddContext(
        CalendarInvitationAddOperation.read,
        recipient,
        basis,
        message,
        notice.digest,
        notice.originReference,
        actor: actor,
        noticeId: notice.id,
      ),
      tx,
      CalendarAuthorizationPhase.read,
    );
    final retained = await CalendarInvitationAddedOriginalRecord.db
        .findFirstRow(
          _session,
          where: (row) =>
              row.scopeKey.equals(recipient.scopeKey) &
              row.recipientKey.equals(recipient.key) &
              row.commandId.equals(input.commandId),
          transaction: tx,
        );
    final context = _invAddContext(
      CalendarInvitationAddOperation.apply,
      recipient,
      basis,
      message,
      notice.digest,
      notice.originReference,
      actor: actor,
      noticeId: notice.id,
      current: before,
      retry: retained != null,
    );
    if (retained != null) {
      if (retained.noticeId != notice.id ||
          retained.linkId != link.id ||
          retained.actorId != actor.principalId ||
          retained.criteriaDigest != digest) {
        throw _failure(CalendarFailureCode.validation);
      }
      for (final phase in [
        CalendarAuthorizationPhase.preliminaryWrite,
        CalendarAuthorizationPhase.finalWrite,
      ]) {
        await _irSourceRead(
          actor,
          recipient,
          basis.invitation,
          basis.source,
          tx,
          work: work,
          phase: phase,
          retry: true,
        );
        await _invApplicationNative(actor, event, tx, phase, writing: true);
        await _invAddAuthorize(context, tx, phase);
      }
      return _invAddApplyReceipt(retained, link, unchanged: true);
    }
    if (input.sourceDigest != notice.digest ||
        input.expectedEventRevision != event.identity.revision ||
        input.expectedCalendarRevision != event.parent.identity.revision ||
        input.expectedApplicationRevision != basis.accepted.revision ||
        input.expectedInvitationRevision != basis.invitation.revision ||
        !_invAddCurrent(basis, notice)) {
      throw _failure(CalendarFailureCode.staleRevision);
    }
    if (notice.resolvedAt != null || await _occRow(link.id!, tx) != null) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    final layers = await _invAddActive(link.id!, recipient, tx);
    final effective = _invAddCompose(basis, layers, recipient, work);
    if (!_invAddClean(basis, effective) ||
        notice.sequence <=
            (layers.lastOrNull?.notice.sequence ??
                basis.accepted.sequence ??
                0)) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    _invAddVerifyProjection(basis.message, message, recipient);
    final content = _invAddAppend(effective, notice.original, work);
    final protocol = _occAccepted(event.data.importBaseline!).protocol;
    if (event.identity.revision == CalendarService._maxRevision) {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
    final now = await _revisionTime(tx, previous: event.data.updatedAt);
    final nextRevision = event.identity.revision + 1;
    final proposed = CalendarEventPolicySnapshot(
      link.eventId,
      link.calendarId,
      nextRevision,
      content,
      link.uid,
      now,
      origin: CalendarEventOrigin.imported,
      protocolState: protocol,
    );
    final member = CalendarEventImportMember(
      eventId: link.eventId,
      protocolUid: link.uid,
      content: content,
      timingOverrides: null,
      protocolState: protocol,
    );
    final proposal = _invAddContext(
      CalendarInvitationAddOperation.apply,
      recipient,
      basis,
      message,
      notice.digest,
      notice.originReference,
      actor: actor,
      noticeId: notice.id,
      current: before,
      proposed: proposed,
    );
    await _irSourceRead(
      actor,
      recipient,
      basis.invitation,
      basis.source,
      tx,
      work: work,
      phase: CalendarAuthorizationPhase.preliminaryWrite,
    );
    await _invApplicationNative(
      actor,
      event,
      tx,
      CalendarAuthorizationPhase.preliminaryWrite,
      writing: true,
      member: member,
      before: before,
    );
    await _invAddAuthorize(
      proposal,
      tx,
      CalendarAuthorizationPhase.preliminaryWrite,
    );
    notice.resolvedAt = now;
    _requireRepresentableEventDraft(event);
    event.data.content = content;
    event.data.updatedAt = now;
    event.identity.revision = nextRevision;
    await CalendarInvitationAddRecord.db.updateRow(
      _session,
      notice,
      transaction: tx,
    );
    await CalendarEventDataRecord.db.updateRow(
      _session,
      event.data,
      transaction: tx,
    );
    await CalendarEventRecord.db.updateRow(
      _session,
      event.identity,
      transaction: tx,
    );
    final saved = await CalendarInvitationAddedOriginalRecord.db.insertRow(
      _session,
      CalendarInvitationAddedOriginalRecord(
        scopeKey: recipient.scopeKey,
        recipientKey: recipient.key,
        linkId: link.id!,
        noticeId: notice.id!,
        commandId: input.commandId,
        actorId: actor.principalId,
        criteriaDigest: digest,
        effectiveDigest: _invAddDigest(link.uid, content, protocol),
        eventRevision: nextRevision,
        appliedAt: now,
      ),
      transaction: tx,
    );
    await _bump(scope, tx, publishedEventCalendar: link.calendarId);
    await _irSourceRead(
      actor,
      recipient,
      basis.invitation,
      basis.source,
      tx,
      work: work,
      phase: CalendarAuthorizationPhase.finalWrite,
    );
    await _invApplicationNative(
      actor,
      event,
      tx,
      CalendarAuthorizationPhase.finalWrite,
      writing: true,
      member: member,
      before: before,
    );
    await _invAddAuthorize(proposal, tx, CalendarAuthorizationPhase.finalWrite);
    return _invAddApplyReceipt(saved, link, unchanged: false);
  });

  Future<_InvitationAddEffective?> _invAddEffective(
    CalendarInvitationLinkRecord link,
    CalendarInvitationRecipient recipient,
    Transaction tx,
    RecurrenceWorkBudget work,
  ) async {
    final layers = await _invAddActive(link.id!, recipient, tx);
    if (layers.isEmpty) return null;
    final basis = await _invAddBasis(
      link,
      recipient,
      tx,
      work,
      historical: layers.first.notice,
    );
    final content = _invAddCompose(basis, layers, recipient, work);
    return (basis: basis, content: content, layers: layers);
  }

  void _invAddCheckAbsorption(
    _InvitationAddEffective active,
    IcalendarSchedulingMessage? replacement,
    CalendarEventImportMember? member,
    CalendarInvitationRecipient recipient,
    RecurrenceWorkBudget work,
  ) {
    if (replacement == null ||
        replacement.method != IcalendarSchedulingMethod.request ||
        replacement.events.length != 1 ||
        member == null ||
        member.timingOverrides != null ||
        member.content.recurrence == null ||
        (replacement.events.single.sequence ?? 0) <=
            active.layers.last.notice.sequence ||
        _invAddInheritedProfile(replacement.events.single) !=
            _invAddInheritedProfile(active.basis.message.events.single)) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    for (final layer in active.layers) {
      final original = layer.notice.original;
      final key = _invTargetKey(original);
      _invAddVerifyProjection(
        replacement,
        _invAddStored(layer.notice, work),
        recipient,
      );
      final hasOwnPeriod = (member.content.periods ?? []).any(
        (period) =>
            _invTargetKey(period.copyWith(end: null, duration: null)) == key,
      );
      if (hasOwnPeriod ||
          !_eventReplacementValue(
            () => eventSchedulingMember(
              member.content,
              original,
              sharedWorkBudget: work,
            ),
          )) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
    }
  }

  Future<void> _invAddAuthorizeAbsorption(
    _InvitationAddEffective active,
    CalendarInvitationRecipient recipient,
    CalendarHostContext actor,
    Transaction tx,
    CalendarAuthorizationPhase phase,
    RecurrenceWorkBudget work, {
    CalendarEventPolicySnapshot? proposed,
  }) async {
    final basis = active.basis;
    await _irSourceRead(
      actor,
      recipient,
      basis.invitation,
      basis.source,
      tx,
      work: work,
      phase: phase,
    );
    for (final layer in active.layers) {
      final notice = layer.notice;
      await _invAddAuthorize(
        _invAddContext(
          proposed == null
              ? CalendarInvitationAddOperation.read
              : CalendarInvitationAddOperation.absorb,
          recipient,
          basis,
          _invAddStored(notice, work),
          notice.digest,
          notice.originReference,
          actor: actor,
          noticeId: notice.id,
          proposed: proposed,
        ),
        tx,
        phase,
      );
    }
  }

  Future<void> _invAddGuard(
    CalendarInvitationRecord entry,
    CalendarInvitationRecipient recipient,
    Transaction tx,
  ) async {
    final link = await CalendarInvitationLinkRecord.db.findFirstRow(
      _session,
      where: (row) =>
          row.scopeKey.equals(recipient.scopeKey) &
          row.recipientKey.equals(recipient.key) &
          row.correlationDigest.equals(entry.correlationDigest),
      transaction: tx,
    );
    if (link != null && await _invAddHasActive(link.id!, tx)) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
  }

  Future<bool> _invAddHasActive(UuidValue linkId, Transaction tx) async =>
      await CalendarInvitationAddedOriginalRecord.db.count(
        _session,
        where: (row) => row.linkId.equals(linkId) & row.absorbedAt.equals(null),
        limit: 1,
        transaction: tx,
      ) !=
      0;

  Future<void> _invAddEventDeleted(_Event event, Transaction tx) async {
    final link = await CalendarInvitationLinkRecord.db.findFirstRow(
      _session,
      where: (row) => row.eventId.equals(event.identity.id!),
      transaction: tx,
    );
    if (link == null) return;
    await CalendarInvitationAddIngressRecord.db.deleteWhere(
      _session,
      where: (row) => row.linkId.equals(link.id!),
      transaction: tx,
    );
    await CalendarInvitationAddedOriginalRecord.db.deleteWhere(
      _session,
      where: (row) => row.linkId.equals(link.id!),
      transaction: tx,
    );
    await CalendarInvitationAddRecord.db.deleteWhere(
      _session,
      where: (row) => row.linkId.equals(link.id!),
      transaction: tx,
    );
  }
}

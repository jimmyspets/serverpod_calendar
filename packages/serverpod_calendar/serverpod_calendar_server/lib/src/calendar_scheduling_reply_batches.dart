part of 'calendar_module.dart';

const _batchReplyMaxBytes = 32768;

final class _ReplyBatchInput {
  _ReplyBatchInput(List<int> bytes, int maxBytes, this.work) {
    if (bytes.length > maxBytes) {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
    for (var i = 0; i < bytes.length; i += 64) {
      work.charge();
    }
    final limits = IcalendarSyntaxLimits(maxBytes: maxBytes);
    message = parseIcalendarSchedulingMessage(
      bytes,
      syntaxLimits: limits,
      sharedWorkBudget: work,
    );
    if (message.method != IcalendarSchedulingMethod.reply ||
        message.events.length < 2 ||
        message.events.length > 64) {
      throw _failure(CalendarFailureCode.validation);
    }
    normalized = utf8.decode(
      serializeIcalendarSchedulingMessage(
        message,
        syntaxLimits: limits,
      ),
    );
    digest = _schedulingDigest(normalized);
    final first = message.events.first;
    attendee = first.participants.attendees.single.address;
    organizer = first.participants.organizer!.address;
    stamp = first.stamp;
    choice = switch (first.participants.attendees.single.participationStatus) {
      'ACCEPTED' => IcalendarOccurrenceReplyChoice.accepted,
      'TENTATIVE' => IcalendarOccurrenceReplyChoice.tentative,
      'DECLINED' => IcalendarOccurrenceReplyChoice.declined,
      _ => throw _failure(CalendarFailureCode.validation),
    };
    participation = CalendarSchedulingParticipation.values.byName(choice.name);
    final root = message.source.components.single;
    for (final event in message.events) {
      work.charge();
      final sender = event.participants.attendees.single;
      final addressedOrganizer = event.participants.organizer!;
      if (!event.isOverride ||
          event.isThisAndFuture ||
          event.stamp != stamp ||
          addressedOrganizer.address != organizer ||
          sender.address != attendee ||
          event.source.entries.any(
            (entry) =>
                entry is! IcalendarSyntaxProperty ||
                !const {
                  'DTSTAMP',
                  'UID',
                  'RECURRENCE-ID',
                  'SEQUENCE',
                  'ORGANIZER',
                  'ATTENDEE',
                }.contains(entry.canonicalName) ||
                entry.canonicalName == 'ORGANIZER' &&
                    entry.parameters.isNotEmpty ||
                entry.canonicalName == 'ATTENDEE' &&
                    (entry.parameters.length != 1 ||
                        entry.parameters.single.canonicalName != 'PARTSTAT'),
          ) ||
          sender.participationStatus != choice.name.toUpperCase()) {
        throw _failure(CalendarFailureCode.validation);
      }
      final child = serializeIcalendarSyntax(
        IcalendarSyntaxDocument([
          IcalendarSyntaxComponent(
            root.name,
            root.entries.where(
              (entry) =>
                  entry is! IcalendarSyntaxComponent ||
                  entry.canonicalName != 'VEVENT' ||
                  identical(entry, event.source),
            ),
          ),
        ]),
        limits: limits,
      );
      for (var i = 0; i < child.length; i += 64) {
        work.charge();
      }
      children.add(utf8.decode(child));
    }
  }

  final RecurrenceWorkBudget work;
  late final IcalendarSchedulingMessage message;
  late final String normalized, digest, attendee, organizer;
  late final DateTime stamp;
  late final IcalendarOccurrenceReplyChoice choice;
  late final CalendarSchedulingParticipation participation;
  final children = <String>[];

  List<_ReplyTarget> targets(_ReplyMaster publication) {
    final checkpoint = publication.checkpoint;
    if (checkpoint.kind != CalendarSchedulingPublicationKind.request ||
        checkpoint.target != null ||
        checkpoint.rangeControl != null ||
        checkpoint.basisRecord?.id != publication.id ||
        checkpoint.fullRequestPayload != null ||
        checkpoint.publicationExclusions?.isNotEmpty == true ||
        checkpoint.cancelled.isNotEmpty ||
        !checkpoint.instanceVersionProfile ||
        publication.protocolUid != message.uid ||
        publication.master.participants.organizer?.address != organizer ||
        !publication.recipients.contains(attendee)) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    final proved = projectIcalendarOccurrenceReplyBatch(
      request: publication.message,
      firstOriginal: message.events.first.originalStart!,
      lastOriginal: message.events.last.originalStart!,
      attendee: attendee,
      choice: choice,
      stamp: stamp,
      sharedWorkBudget: work,
    );
    if (proved.sources.length != message.events.length) {
      throw _failure(CalendarFailureCode.validation);
    }
    final results = <_ReplyTarget>[];
    for (var i = 0; i < message.events.length; i++) {
      final incoming = message.events[i], source = proved.sources[i];
      if (source.originalStart != incoming.originalStart ||
          source.component.sequence != incoming.sequence) {
        throw _failure(CalendarFailureCode.validation);
      }
      final target = _replyTarget(publication, _replyOriginal(incoming));
      final wireBasis = target.basis;
      if (target.cancelled != false ||
          wireBasis == null ||
          wireBasis.originalStart != source.component.originalStart ||
          wireBasis.isThisAndFuture != source.component.isThisAndFuture ||
          wireBasis.sequence != source.component.sequence ||
          wireBasis.stamp != source.component.stamp) {
        throw _failure(CalendarFailureCode.validation);
      }
      results.add(target);
    }
    return results;
  }
}

extension CalendarSchedulingReplyBatches on CalendarService {
  Future<void> _replyBatchAuthorize(
    CalendarSchedulingReplyBatchPolicyContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    final host = _replies.host;
    if (host is! CalendarSchedulingReplyBatchHost ||
        _options.requiredWriteGuarantee ==
                CalendarAuthorizationGuarantee.coordinated &&
            host.guarantee != CalendarAuthorizationGuarantee.coordinated) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final result = await _bounded(
      () => host.authorizeReplyBatch(_session, context, tx, phase),
    );
    if (result != CalendarAuthorizationVerdict.allow) {
      throw _failure(
        result == CalendarAuthorizationVerdict.deny
            ? CalendarFailureCode.accessDenied
            : CalendarFailureCode.unavailable,
      );
    }
  }

  Future<CalendarSchedulingReplyBatchReceipt> _receiveReplyBatch(
    CalendarSchedulingReplyDelivery delivery,
  ) async {
    for (final value in [
      delivery.scopeKey,
      delivery.namespace,
      delivery.deliveryKey,
      delivery.originReference,
    ]) {
      validateCalendarOpaqueText(value, maxUtf8Bytes: 512);
    }
    final options = _replies.options;
    final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
    final input = _schedulingValue(
      () => _ReplyBatchInput(
        delivery.bytes,
        min(_batchReplyMaxBytes, options.maxSourceBytes),
        work,
      ),
    );
    final wireDigest = sha256.convert(delivery.bytes).toString();
    final originDigest = _schedulingDigest(delivery.originReference);
    return _scopeTransaction(delivery.scopeKey, (tx, _) async {
      final event = await _eventInScope(
        delivery.scopeKey,
        delivery.eventId,
        tx,
      );
      final meeting = await _meeting(delivery.eventId, tx);
      if (meeting == null ||
          meeting.scopeKey != delivery.scopeKey ||
          meeting.calendarId != event.parent.identity.id ||
          meeting.purpose != CalendarSchedulingBindingPurpose.invitation ||
          event.data.origin != CalendarEventOrigin.native ||
          event.data.protocolUid != input.message.uid ||
          meeting.organizerAddress != input.organizer) {
        throw _failure(CalendarFailureCode.accessDenied);
      }
      CalendarSchedulingReplyBatchPolicyContext context(
        Iterable<CalendarSchedulingReplyBatchTarget> targets, {
        _ReplyMaster? publication,
        bool retry = false,
      }) => CalendarSchedulingReplyBatchPolicyContext(
        delivery: delivery,
        calendar: event.parent.snapshot,
        currentEvent: event.snapshot,
        organizerAddress: meeting.organizerAddress,
        attendeeAddress: input.attendee,
        message: input.message,
        sourceDigest: input.digest,
        targets: targets,
        publicationId: publication?.id,
        publishedMessage: publication?.message,
        isRetry: retry,
      );
      await _replyBatchAuthorize(
        context(
          input.message.events.map(
            (e) => CalendarSchedulingReplyBatchTarget(incoming: e),
          ),
        ),
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      final ingress = _replyIngressDigest(delivery, meeting);
      final retry = await CalendarSchedulingReplyBatchRecord.db.findFirstRow(
        _session,
        where: (r) =>
            r.scopeKey.equals(delivery.scopeKey) &
            r.meetingId.equals(meeting.id!) &
            r.ingressDigest.equals(ingress),
        transaction: tx,
      );
      if (retry != null &&
          (retry.sourceDigest != input.digest ||
              retry.normalizedSource != input.normalized ||
              retry.wireDigest != wireDigest ||
              retry.originDigest != originDigest ||
              retry.attendeeAddress != input.attendee)) {
        throw _failure(CalendarFailureCode.validation);
      }
      final record = retry == null
          ? await _latest(meeting, tx)
          : await CalendarSchedulingPublicationRecord.db.findById(
              _session,
              retry.publicationId,
              transaction: tx,
            );
      if (record == null ||
          record.scopeKey != delivery.scopeKey ||
          record.meetingId != meeting.id ||
          retry != null && record.payloadDigest != retry.publicationDigest) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      final publication = _ReplyMaster(record, sharedWork: work);
      if (publication.published.eventId != event.identity.id ||
          publication.published.calendarId != event.parent.identity.id) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      final targets = _schedulingValue(() => input.targets(publication));
      final proven = [
        for (var i = 0; i < targets.length; i++)
          CalendarSchedulingReplyBatchTarget(
            incoming: input.message.events[i],
            published: targets[i].basis,
          ),
      ];
      await _replyBatchAuthorize(
        context(proven, publication: publication, retry: retry != null),
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      if (retry != null) {
        final receipt = await _readReplyBatchReceipt(
          retry,
          input,
          meeting,
          publication,
          targets,
          tx,
        );
        final existing = <CalendarSchedulingReplyBatchTarget>[];
        for (var i = 0; i < targets.length; i++) {
          final target = targets[i];
          final (response, source) = await _replyCurrentState(
            meeting,
            publication,
            input.attendee,
            target,
            tx,
          );
          existing.add(
            CalendarSchedulingReplyBatchTarget(
              incoming: input.message.events[i],
              published: target.basis,
              currentResponse: _replyResponseView(
                input.attendee,
                response,
                source,
                publication,
              ),
            ),
          );
        }
        await _replyBatchAuthorize(
          context(existing, publication: publication, retry: true),
          tx,
          CalendarAuthorizationPhase.finalWrite,
        );
        return receipt;
      }
      await _guardOrganizerAdd(meeting, tx);
      if (await CalendarSchedulingReplyReceiptRecord.db.count(
            _session,
            where: (r) =>
                r.scopeKey.equals(delivery.scopeKey) &
                r.meetingId.equals(meeting.id!) &
                r.ingressDigest.equals(ingress),
            transaction: tx,
            limit: 1,
          ) !=
          0) {
        throw _failure(CalendarFailureCode.validation);
      }
      await _ensureReplyBatchCapacity(meeting, targets.length, tx);
      final id = const Uuid().v4obj();
      final now = await _revisionTime(tx);
      final updates =
          <
            (
              CalendarSchedulingReplySourceRecord,
              CalendarSchedulingReplySourceRecord?,
              CalendarSchedulingAttendeeResponseRecord,
              bool,
            )
          >[];
      final view = <CalendarSchedulingReplyBatchTarget>[];
      final decisions = <CalendarSchedulingReplyBatchTargetReceipt>[];
      for (var i = 0; i < targets.length; i++) {
        final target = targets[i], incoming = input.message.events[i];
        final (response, previous) = await _replyCurrentState(
          meeting,
          publication,
          input.attendee,
          target,
          tx,
        );
        final current = _replyResponseView(
          input.attendee,
          response,
          previous,
          publication,
        );
        final child = input.children[i], digest = _schedulingDigest(child);
        if (current.isCurrent && !input.stamp.isAfter(response!.stamp) ||
            await CalendarSchedulingReplySourceRecord.db.count(
                  _session,
                  where: (row) =>
                      row.meetingId.equals(meeting.id!) &
                      row.attendeeAddress.equals(input.attendee) &
                      row.digest.equals(digest),
                  transaction: tx,
                  limit: 1,
                ) !=
                0) {
          throw _failure(CalendarFailureCode.staleRevision);
        }
        final revision = (response?.revision ?? 0) + 1;
        if (revision > CalendarService._maxRevision) {
          throw _failure(CalendarFailureCode.limitExceeded);
        }
        final source = CalendarSchedulingReplySourceRecord(
          id: const Uuid().v4obj(),
          scopeKey: delivery.scopeKey,
          meetingId: meeting.id!,
          attendeeAddress: input.attendee,
          targetKey: target.key,
          originalStart: target.originalStart!,
          targetBasisKey: target.basisKey!,
          digest: digest,
          normalizedSource: child,
          sequence: incoming.sequence,
          stamp: input.stamp,
          sourceParticipation: input.participation,
          effectiveParticipation: input.participation,
          outcome: CalendarSchedulingReplyOutcome.applied,
          publishedSequence: target.sequence!,
          publishedCancelled: false,
          receivedAt: now,
          batchReceiptId: id,
        );
        final proposed = CalendarSchedulingAttendeeResponseRecord(
          id: response?.id ?? const Uuid().v4obj(),
          scopeKey: delivery.scopeKey,
          meetingId: meeting.id!,
          attendeeAddress: input.attendee,
          targetKey: target.key,
          revision: revision,
          sourceId: source.id!,
          sequence: incoming.sequence ?? 0,
          stamp: input.stamp,
          sourceParticipation: input.participation,
          effectiveParticipation: input.participation,
          receivedAt: now,
        );
        updates.add((source, previous, proposed, response == null));
        view.add(
          CalendarSchedulingReplyBatchTarget(
            incoming: incoming,
            published: target.basis,
            currentResponse: current,
            proposedResponse: _replyResponseView(
              input.attendee,
              proposed,
              source,
              publication,
            ),
          ),
        );
        decisions.add(
          CalendarSchedulingReplyBatchTargetReceipt(
            sourceId: source.id!,
            originalStart: source.originalStart!,
            sequence: source.sequence,
            revision: revision,
            outcome: source.outcome,
          ),
        );
      }
      final vector = _encodeReplyDecisions(decisions);
      await _replyBatchAuthorize(
        context(view, publication: publication),
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      await CalendarSchedulingReplyBatchRecord.db.insertRow(
        _session,
        CalendarSchedulingReplyBatchRecord(
          id: id,
          scopeKey: meeting.scopeKey,
          meetingId: meeting.id!,
          publicationId: record.id!,
          publicationDigest: record.payloadDigest,
          ingressDigest: ingress,
          wireDigest: wireDigest,
          originDigest: originDigest,
          sourceDigest: input.digest,
          normalizedSource: input.normalized,
          attendeeAddress: input.attendee,
          receivedAt: now,
          decisionVector: vector,
          decisionDigest: _schedulingDigest(vector),
        ),
        transaction: tx,
      );
      for (final (source, previous, response, insert) in updates) {
        await CalendarSchedulingReplySourceRecord.db.insertRow(
          _session,
          source,
          transaction: tx,
        );
        if (previous != null) {
          previous.inactiveAt = now.isAfter(previous.receivedAt)
              ? now
              : previous.receivedAt;
          await CalendarSchedulingReplySourceRecord.db.updateRow(
            _session,
            previous,
            transaction: tx,
          );
        }
        if (insert) {
          await CalendarSchedulingAttendeeResponseRecord.db.insertRow(
            _session,
            response,
            transaction: tx,
          );
        } else {
          await CalendarSchedulingAttendeeResponseRecord.db.updateRow(
            _session,
            response,
            transaction: tx,
          );
        }
      }
      await _replyBatchAuthorize(
        context(view, publication: publication),
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
      return CalendarSchedulingReplyBatchReceipt(
        receiptId: id,
        sourceStamp: input.stamp,
        unchanged: false,
        targets: decisions,
      );
    });
  }

  Future<void> _ensureReplyBatchCapacity(
    CalendarSchedulingMeetingRecord meeting,
    int children,
    Transaction tx,
  ) async {
    final limit = _replies.options;
    for (final perMeeting in [true, false]) {
      final batches = await _replyBatchCount(
        meeting,
        tx,
        perMeeting: perMeeting,
      );
      final sources = await CalendarSchedulingReplySourceRecord.db.count(
        _session,
        where: (r) => perMeeting
            ? r.meetingId.equals(meeting.id!)
            : r.scopeKey.equals(meeting.scopeKey),
        transaction: tx,
      );
      final receipts = await CalendarSchedulingReplyReceiptRecord.db.count(
        _session,
        where: (r) => perMeeting
            ? r.meetingId.equals(meeting.id!)
            : r.scopeKey.equals(meeting.scopeKey),
        transaction: tx,
      );
      if (sources + batches + children + 1 >
              (perMeeting
                  ? limit.maxSourcesPerBinding
                  : limit.maxSourcesPerScope) ||
          receipts + batches + 1 >
              (perMeeting
                  ? limit.maxReceiptsPerBinding
                  : limit.maxReceiptsPerScope)) {
        throw _failure(CalendarFailureCode.limitExceeded);
      }
    }
  }

  Future<int> _replyBatchCount(
    CalendarSchedulingMeetingRecord meeting,
    Transaction tx, {
    required bool perMeeting,
  }) => CalendarSchedulingReplyBatchRecord.db.count(
    _session,
    where: (r) => perMeeting
        ? r.meetingId.equals(meeting.id!)
        : r.scopeKey.equals(meeting.scopeKey),
    transaction: tx,
  );

  Future<CalendarSchedulingReplyBatchReceipt> _readReplyBatchReceipt(
    CalendarSchedulingReplyBatchRecord receipt,
    _ReplyBatchInput input,
    CalendarSchedulingMeetingRecord meeting,
    _ReplyMaster publication,
    List<_ReplyTarget> targets,
    Transaction tx,
  ) async {
    final decisions = _decodeReplyDecisions(receipt.decisionVector);
    if (_schedulingDigest(receipt.decisionVector) != receipt.decisionDigest) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final sources = await CalendarSchedulingReplySourceRecord.db.find(
      _session,
      where: (r) => r.batchReceiptId.equals(receipt.id!),
      transaction: tx,
      limit: 65,
    );
    if (sources.length != targets.length ||
        decisions.length != targets.length) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final byId = {for (final source in sources) source.id!: source};
    for (var i = 0; i < targets.length; i++) {
      final decision = decisions[i], source = byId.remove(decision.sourceId);
      final target = targets[i];
      if (source == null ||
          !_replySamePoint(decision.originalStart, target.originalStart) ||
          !_replySamePoint(source.originalStart, target.originalStart) ||
          source.attendeeAddress != receipt.attendeeAddress ||
          source.receivedAt != receipt.receivedAt ||
          source.sequence != decision.sequence ||
          source.publishedSequence != target.sequence ||
          source.targetBasisKey != target.basisKey ||
          source.normalizedSource != input.children[i] ||
          source.outcome != decision.outcome) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      _validateReplySource(source, meeting, publication);
    }
    return CalendarSchedulingReplyBatchReceipt(
      receiptId: receipt.id!,
      sourceStamp: input.stamp,
      unchanged: true,
      targets: decisions,
    );
  }

  Future<void> _cleanupReplyBatches() async {
    final options = _replies.options;
    final rows = await _session.db.unsafeQuery(
      'SELECT id, "scopeKey" FROM serverpod_calendar_scheduling_reply_batch '
      'WHERE "receivedAt" < clock_timestamp()-(@seconds * interval \'1 second\') '
      'ORDER BY "receivedAt", id LIMIT @limit',
      parameters: QueryParameters.named({
        'seconds': options.retention.inSeconds,
        'limit': options.cleanupBatch,
      }),
    );
    for (final row in rows) {
      final scope = row[1].toString();
      await _scopeTransaction(scope, (tx, _) async {
        final receipt = await CalendarSchedulingReplyBatchRecord.db.findById(
          _session,
          UuidValue.fromString(row[0].toString()),
          transaction: tx,
        );
        final now = await _revisionTime(tx);
        if (receipt == null ||
            receipt.scopeKey != scope ||
            !receipt.receivedAt.isBefore(now.subtract(options.retention))) {
          return;
        }
        final sources = await CalendarSchedulingReplySourceRecord.db.find(
          _session,
          where: (r) => r.batchReceiptId.equals(receipt.id!),
          transaction: tx,
          limit: 65,
        );
        if (sources.length > 64 ||
            sources.any(
              (r) => r.scopeKey != scope || r.meetingId != receipt.meetingId,
            )) {
          throw _failure(CalendarFailureCode.unavailable);
        }
        for (final source in sources) {
          source.batchReceiptId = null;
          await CalendarSchedulingReplySourceRecord.db.updateRow(
            _session,
            source,
            transaction: tx,
          );
        }
        await CalendarSchedulingReplyBatchRecord.db.deleteRow(
          _session,
          receipt,
          transaction: tx,
        );
      });
    }
  }
}

String _encodeReplyDecisions(
  List<CalendarSchedulingReplyBatchTargetReceipt> decisions,
) {
  final result = jsonEncode([
    for (final d in decisions)
      [
        d.sourceId.toString(),
        d.originalStart.toJson(),
        d.sequence,
        d.revision,
        d.outcome.name,
      ],
  ]);
  if (utf8.encode(result).length > _batchReplyMaxBytes) {
    throw _failure(CalendarFailureCode.limitExceeded);
  }
  return result;
}

List<CalendarSchedulingReplyBatchTargetReceipt> _decodeReplyDecisions(
  String vector,
) {
  try {
    if (vector.length > _batchReplyMaxBytes ||
        utf8.encode(vector).length > _batchReplyMaxBytes) {
      throw StateError('Invalid batch evidence size');
    }
    final rows = jsonDecode(vector) as List;
    if (rows.length < 2 || rows.length > 64) {
      throw StateError('Invalid batch evidence count');
    }
    final result = <CalendarSchedulingReplyBatchTargetReceipt>[];
    for (final row in rows.cast<List>()) {
      if (row.length != 5 ||
          (row[3] as int) < 1 ||
          row[3] > CalendarService._maxRevision ||
          row[4] != CalendarSchedulingReplyOutcome.applied.name) {
        throw StateError('Invalid batch decision');
      }
      result.add(
        CalendarSchedulingReplyBatchTargetReceipt(
          sourceId: UuidValue.fromString(row[0] as String),
          originalStart: CalendarEventTiming.fromJson(
            row[1] as Map<String, dynamic>,
          ),
          sequence: row[2] as int?,
          revision: row[3] as int,
          outcome: CalendarSchedulingReplyOutcome.applied,
        ),
      );
    }
    if (_encodeReplyDecisions(result) != vector) {
      throw StateError('Invalid batch evidence');
    }
    return result;
  } catch (_) {
    throw _failure(CalendarFailureCode.unavailable);
  }
}

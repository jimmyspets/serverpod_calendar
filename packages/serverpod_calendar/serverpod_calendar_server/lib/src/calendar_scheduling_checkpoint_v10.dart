part of 'calendar_module.dart';

const _occurrenceTimingKind =
    CalendarSchedulingPublicationKind.occurrenceTimingUpdate;

typedef _OccurrenceTimingProjection = ({
  CalendarEventPolicySnapshot native,
  IcalendarDetachedTimingProjection wire,
  CalendarEventOccurrenceChange change,
});

bool _ordinaryOccurrenceTimingBasis(_SchedulingCheckpoint basis) =>
    basis.kind == CalendarSchedulingPublicationKind.request &&
    basis.instanceVersionProfile &&
    basis.target == null &&
    basis.rangeControl?.active != true &&
    basis.projectionOriginals.isEmpty &&
    basis.individuals.isEmpty &&
    basis.publicationExclusions == null &&
    !basis.message.events.any((event) => event.isThisAndFuture);

_OccurrenceTimingProjection _buildOccurrenceTiming(
  _SchedulingCheckpoint basis,
  CalendarEventTiming original,
  CalendarEventTiming replacement,
  DateTime queuedAt,
  int maxBytes, {
  RecurrenceWorkBudget? sharedWorkBudget,
}) {
  if (!_ordinaryOccurrenceTimingBasis(basis)) {
    throw _failure(CalendarFailureCode.dependencyConflict);
  }
  final current = basis.canonical;
  final selected = basis.message.events
      .where((event) => _replySamePoint(_replyOriginal(event), original))
      .singleOrNull;
  final nativeOverride = current.timingOverrides?.singles
      .where((entry) => _replySamePoint(entry.originalStart, original))
      .singleOrNull;
  if (selected == null ||
      nativeOverride?.replacement == null ||
      nativeOverride!.cancelled ||
      current.timingOverrides?.cancelledFrom != null ||
      (current.timingOverrides?.future.isNotEmpty ?? false)) {
    throw _failure(CalendarFailureCode.dependencyConflict);
  }
  final change = CalendarEventOccurrenceChange(
    eventId: current.eventId,
    expectedRevision: current.revision,
    originalStart: original,
    action: CalendarEventOccurrenceAction.replaceSingleTiming,
    replacement: replacement,
  );
  final edits = changeEventOverrides(
    current.content,
    current.timingOverrides,
    change,
  );
  final now = queuedAt.isBefore(current.updatedAt)
      ? current.updatedAt
      : queuedAt;
  final state = advanceEventProtocol(
    current.protocolState!,
    current.content,
    current.timingOverrides,
    current.content,
    edits,
    now,
  );
  final stamp = eventProtocolInstant(queuedAt);
  final nativeVersion = state.overrides
      .singleWhere(
        (entry) =>
            !entry.isThisAndFuture &&
            _replySamePoint(entry.originalStart, original),
      )
      .version;
  final sequence = max(
    (selected.sequence ?? 0) + 1,
    nativeVersion.sequence ?? 0,
  );
  if (sequence > eventMaxSequence) {
    throw _failure(CalendarFailureCode.limitExceeded);
  }
  if (stamp.isBefore(selected.stamp) || stamp.isBefore(nativeVersion.stamp)) {
    throw _failure(CalendarFailureCode.dependencyConflict);
  }
  final (date, timed) = validateEventTiming(replacement);
  final wire = projectIcalendarDetachedTimingRequest(
    published: basis.message,
    originalStart: selected.originalStart!,
    replacement: date ?? timed!,
    sequence: sequence,
    stamp: stamp,
    syntaxLimits: IcalendarSyntaxLimits(maxBytes: maxBytes),
    sharedWorkBudget: sharedWorkBudget,
  );
  return (
    native: CalendarEventPolicySnapshot(
      current.eventId,
      current.calendarId,
      current.revision + 1,
      current.content,
      current.protocolUid,
      now,
      origin: current.origin,
      timingOverrides: edits,
      protocolState: state,
    ),
    wire: wire,
    change: change,
  );
}

String _occurrenceTimingPayload(
  IcalendarSchedulingMessage message,
  int maxBytes,
) => utf8.decode(
  serializeIcalendarSchedulingMessage(
    message,
    syntaxLimits: IcalendarSyntaxLimits(maxBytes: maxBytes),
  ),
);

String _writeOccurrenceTimingCheckpoint(
  _OccurrenceTimingProjection value,
  CalendarSchedulingPublicationRecord basis,
  String complete,
  CalendarCounterProposalRecord proposal,
) => _schedulingBound(
  jsonEncode({
    'version': 10,
    'kind': _occurrenceTimingKind.name,
    'canonical': _schedulingSnapshotMap(value.native),
    'original': value.change.originalStart.toJson(),
    'replacement': value.change.replacement!.toJson(),
    'basis': _schedulingBasisMap(basis),
    'basisId': basis.id!.toString(),
    'basisGeneration': basis.generation,
    'proposalId': proposal.id!.toString(),
    'proposalDigest': proposal.sourceDigest,
    'complete': complete,
    'completeDigest': _schedulingDigest(complete),
  }),
);

_SchedulingCheckpoint _schedulingReadV10(
  CalendarSchedulingPublicationRecord p,
  Map<String, dynamic> value, {
  RecurrenceWorkBudget? sharedWorkBudget,
}) {
  final work =
      sharedWorkBudget ?? RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
  if (value['kind'] != _occurrenceTimingKind.name ||
      p.method != 'REQUEST' ||
      _schedulingDigest(p.payload) != p.payloadDigest ||
      value['basisGeneration'] != p.generation - 1 ||
      p.generation < 2) {
    throw const FormatException();
  }
  final original = CalendarEventTiming.fromJson(value['original']);
  final replacement = CalendarEventTiming.fromJson(value['replacement']);
  final basisId = UuidValue.fromString(value['basisId'] as String);
  final proposalId = UuidValue.fromString(value['proposalId'] as String);
  final proposalDigest = value['proposalDigest'] as String;
  if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(proposalDigest)) {
    throw const FormatException();
  }
  if (basisId == p.id) throw const FormatException();
  final sourceRecord = _schedulingBasisRecord(p, value['basis']).copyWith(
    id: basisId,
    generation: p.generation - 1,
  );
  final basis = _schedulingReadCheckpoint(sourceRecord, sharedWorkBudget: work);
  final rebuilt = _buildOccurrenceTiming(
    basis,
    original,
    replacement,
    p.createdAt,
    _schedulingCheckpointBytes,
    sharedWorkBudget: work,
  );
  final canonical = _schedulingReadSnapshot(
    value['canonical'],
    sharedWorkBudget: work,
  );
  final complete = value['complete'] as String;
  final outgoing = rebuilt.wire.detached.events.single;
  final ledger = _schedulingComponents(rebuilt.wire.complete);
  if (jsonEncode(_schedulingSnapshotMap(canonical)) !=
          jsonEncode(_schedulingSnapshotMap(rebuilt.native)) ||
      p.expectedRevision != basis.canonical.revision ||
      p.eventRevision != canonical.revision ||
      p.sequence != outgoing.sequence ||
      p.stamp != outgoing.stamp ||
      p.payload !=
          _occurrenceTimingPayload(
            rebuilt.wire.detached,
            _schedulingCheckpointBytes,
          ) ||
      complete !=
          _occurrenceTimingPayload(
            rebuilt.wire.complete,
            _schedulingCheckpointBytes,
          ) ||
      value['completeDigest'] != _schedulingDigest(complete) ||
      p.projection !=
          _schedulingV4Projection(
            _occurrenceTimingKind,
            original,
            ledger,
            version: 10,
          )) {
    throw const FormatException();
  }
  return _SchedulingCheckpoint(
    canonical,
    CalendarEventPolicySnapshot(
      canonical.eventId,
      canonical.calendarId,
      canonical.revision,
      basis.outgoing.content,
      canonical.protocolUid,
      canonical.updatedAt,
      origin: canonical.origin,
      timingOverrides: canonical.timingOverrides,
      protocolState: basis.outgoing.protocolState,
    ),
    rebuilt.wire.detached,
    List.unmodifiable(ledger),
    const [],
    _schedulingMessageOriginals(rebuilt.wire.complete),
    kind: _occurrenceTimingKind,
    target: original,
    nativeMatch: true,
    basisRecord: sourceRecord,
    fullRequestPayload: complete,
    instanceVersionProfile: true,
    counterProposalId: proposalId,
    counterProposalDigest: proposalDigest,
  );
}

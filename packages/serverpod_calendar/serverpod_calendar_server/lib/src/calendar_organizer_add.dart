part of 'calendar_module.dart';

const _organizerAddExpiry = Duration(days: 7);
const _organizerAddRetention = Duration(days: 30);

extension CalendarOrganizerAddOperations on CalendarService {
  Future<CalendarOrganizerAddRecord?> _activeOrganizerAdd(
    CalendarSchedulingMeetingRecord? meeting,
    Transaction tx,
  ) async {
    if (meeting == null) return null;
    final rows = await CalendarOrganizerAddRecord.db.find(
      _session,
      where: (row) =>
          row.meetingId.equals(meeting.id!) & row.absorbedId.equals(null),
      limit: 2,
      transaction: tx,
    );
    final row = rows.firstOrNull;
    if (rows.length > 1 ||
        row != null &&
            (row.scopeKey != meeting.scopeKey ||
                row.generation != meeting.generation ||
                row.basisId != meeting.latestPublicationId ||
                row.absorbedAt != null)) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return row;
  }

  Future<void> _guardOrganizerAdd(
    CalendarSchedulingMeetingRecord? meeting,
    Transaction tx,
  ) async {
    if (await _activeOrganizerAdd(meeting, tx) != null) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
  }

  _SchedulingCheckpoint _organizerAddBasis(
    _Event event,
    CalendarSchedulingMeetingRecord meeting,
    CalendarSchedulingPublicationRecord publication,
  ) {
    final checkpoint = _schedulingReadCheckpoint(publication);
    if (event.data.origin != CalendarEventOrigin.native ||
        event.data.importBaseline != null ||
        publication.scopeKey != meeting.scopeKey ||
        publication.meetingId != meeting.id ||
        publication.protocolUid != event.data.protocolUid ||
        checkpoint.canonical.eventId != event.identity.id ||
        checkpoint.canonical.calendarId != event.identity.calendarId ||
        checkpoint.kind != CalendarSchedulingPublicationKind.request ||
        checkpoint.message.events.length != 1 ||
        checkpoint.ledger.length != 1 ||
        checkpoint.individuals.isNotEmpty ||
        checkpoint.projectionOriginals.isNotEmpty ||
        checkpoint.rangeControl != null ||
        checkpoint.outgoing.content.recurrence == null ||
        checkpoint.outgoing.content.status == CalendarEventStatus.cancelled ||
        checkpoint.canonical.timingOverrides != null ||
        checkpoint.canonical.protocolState!.overrides.isNotEmpty ||
        checkpoint.message.events.single.source.entries.any(
          (entry) => entry is IcalendarSyntaxComponent,
        )) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    return checkpoint;
  }

  CalendarEventContent _organizerAddContent(
    _SchedulingCheckpoint basis,
    CalendarEventTiming original,
    RecurrenceWorkBudget work,
  ) {
    final content = basis.canonical.content;
    if (original.end != null ||
        original.duration != null ||
        original.kind != content.timing.kind ||
        original.zoneId != content.timing.zoneId) {
      throw _failure(CalendarFailureCode.validation);
    }
    _schedulingValue(() => validateEventTiming(original));
    return _invAddAppend(content, original, work);
  }

  bool _organizerAddClean(_Event event, _SchedulingCheckpoint basis) =>
      _schedulingCanonicalKey(event.snapshot) ==
          _schedulingCanonicalKey(basis.canonical) &&
      jsonEncode(event.data.protocolState!.toJson()) ==
          jsonEncode(basis.canonical.protocolState!.toJson());

  String _organizerAddPayload(
    _SchedulingCheckpoint basis,
    CalendarEventTiming original,
    int seq,
    DateTime stamp,
    List<String> recipients,
    RecurrenceWorkBudget work,
  ) => _schedulingValue(() {
    final master = basis.message.events.single;
    final inherited = _invAddAppend(basis.outgoing.content, original, work);
    final occurrence = eventSchedulingOccurrence(
      inherited,
      null,
      original,
      sharedWorkBudget: work,
    )!;
    final writer = EventComponentWriter();
    final span = writer.span(occurrence.timing);
    final media = IcalendarSyntaxDocument([
      IcalendarSyntaxComponent('VCALENDAR', [
        writer.property('VERSION', '2.0'),
        writer.property('PRODID', '-//Serverpod Calendar//Organizer Add//EN'),
        writer.property('METHOD', 'ADD'),
        for (final zone in writer.zones) createIcalendarTimeZone(zone),
        IcalendarSyntaxComponent('VEVENT', [
          writer.text('UID', basis.message.uid),
          writer.property('DTSTAMP', writer.utc(stamp)),
          writer.property('SEQUENCE', seq.toString()),
          ...span,
          for (final entry
              in master.source.entries.whereType<IcalendarSyntaxProperty>())
            if (entry.canonicalName == 'SUMMARY' ||
                entry.canonicalName == 'ORGANIZER')
              entry,
        ]),
      ]),
    ]);
    final bytes = serializeIcalendarSyntax(
      media,
      limits: const IcalendarSyntaxLimits(maxBytes: _invAddBytes),
    );
    final addition = _invAddParse(bytes, work);
    for (final address in recipients) {
      _invAddVerifyProjection(
        basis.message,
        addition,
        CalendarInvitationRecipient(
          scopeKey: '',
          key: '',
          calendarAddress: address,
        ),
      );
    }
    return utf8.decode(bytes);
  });

  Future<CalendarSchedulingAuthority> _organizerAddRoutes(
    CalendarSchedulingMeetingRecord meeting,
    CalendarSchedulingPublicationRecord publication,
    Transaction tx,
  ) async {
    final deliveries = await CalendarSchedulingDeliveryRecord.db.find(
      _session,
      where: (row) => row.publicationId.equals(publication.id!),
      limit: 65,
      transaction: tx,
    );
    if (deliveries.isEmpty ||
        deliveries.any(
          (row) => row.scopeKey != meeting.scopeKey || row.terminalAt == null,
        )) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    return _schedulingAuthority(
      CalendarSchedulingAuthority(
        organizerAddress: meeting.organizerAddress,
        authorityRef: meeting.authorityRef,
        routes: deliveries.map(
          (row) => CalendarSchedulingRoute(row.recipientAddress, row.routeRef),
        ),
      ),
      publication.recipients,
    );
  }

  Future<List<CalendarOrganizerAddDeliveryRecord>> _organizerAddDeliveries(
    CalendarOrganizerAddRecord addition,
    List<String> recipients,
    Transaction tx,
  ) async {
    final rows = await CalendarOrganizerAddDeliveryRecord.db.find(
      _session,
      where: (row) => row.additionId.equals(addition.id!),
      limit: 65,
      transaction: tx,
    );
    if (rows.length != recipients.length ||
        rows.any(
          (row) =>
              row.scopeKey != addition.scopeKey ||
              !recipients.contains(row.recipientAddress),
        )) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return rows;
  }

  CalendarSchedulingPolicyContext _organizerAddContext({
    required _Event event,
    required _SchedulingCheckpoint basis,
    required CalendarSchedulingAuthority authority,
    required CalendarEventPolicySnapshot proposed,
    required CalendarOrganizerAddRecord addition,
    required IcalendarSchedulingMessage message,
    CalendarHostContext? actor,
    CalendarSchedulingRoute? recipient,
  }) => CalendarSchedulingPolicyContext(
    scopeKey: addition.scopeKey,
    actor: actor,
    calendar: event.parent.snapshot,
    currentEvent: event.snapshot,
    proposedEvent: actor == null ? event.snapshot : proposed,
    publicationEvent: proposed,
    publishedRequest: basis.outgoing,
    outgoingMessage: message,
    payloadDigest: addition.payloadDigest,
    authority: authority,
    recipient: recipient,
    intent: CalendarSchedulingIntent(
      organizerAddress: authority.organizerAddress,
      recipients: authority.routes.map((route) => route.address),
      payload: addition.payload,
      publicationId: addition.id,
      generation: addition.generation,
      method: 'ADD',
      publicationKind: CalendarSchedulingPublicationKind.occurrenceAdd,
      originalStart: addition.original.copyWith(),
    ),
  );

  CalendarEventPolicySnapshot _organizerAddSnapshot(
    _SchedulingCheckpoint basis,
    CalendarEventContent content,
    int revision,
    DateTime time,
  ) {
    final canonical = basis.canonical;
    final protocol = _eventProtocolValue(
      () => advanceEventProtocol(
        canonical.protocolState!,
        canonical.content,
        null,
        content,
        null,
        time,
      ),
    );
    return CalendarEventPolicySnapshot(
      canonical.eventId,
      canonical.calendarId,
      revision,
      content,
      canonical.protocolUid,
      time,
      origin: canonical.origin,
      protocolState: protocol,
    );
  }

  Future<CalendarOrganizerAddReceipt> addOccurrenceAndNotify(
    CalendarOrganizerAddCommand input,
  ) async {
    if (_scheduling.addTransport == null) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final original = input.original.copyWith();
    final actor = await _context();
    return _transaction(actor, (tx, scope) async {
      final event = await _event(actor, input.eventId, tx);
      final current = event.snapshot;
      await _schedulingAuthorize(
        actor,
        _schedulingRequests(
          event,
          null,
          write: true,
          proposed: event.snapshot,
          schedulingPermission: CalendarPermission.addOccurrenceScheduling,
        ),
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      final meeting = await _meeting(input.eventId, tx);
      if (meeting == null ||
          meeting.scopeKey != actor.scopeKey ||
          meeting.calendarId != event.identity.calendarId) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      final retained = await CalendarOrganizerAddRecord.db.find(
        _session,
        where: (row) => row.meetingId.equals(meeting.id!),
        limit: 33,
        transaction: tx,
      );
      if (retained.length > 32 ||
          retained.any((row) => row.scopeKey != actor.scopeKey)) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      final prior = retained
          .where((row) => row.commandId == input.commandId)
          .singleOrNull;
      if (prior != null &&
          (prior.actorId != actor.principalId ||
              prior.expectedRevision != input.expectedRevision ||
              prior.basisId != input.basisId ||
              prior.generation != input.generation ||
              jsonEncode(prior.original.toJson()) !=
                  jsonEncode(original.toJson()))) {
        throw _failure(CalendarFailureCode.validation);
      }
      final last = await _latest(meeting, tx);
      final publication = prior == null
          ? last
          : await CalendarSchedulingPublicationRecord.db.findById(
              _session,
              prior.basisId,
              transaction: tx,
            );
      if (publication == null ||
          publication.id != input.basisId ||
          publication.generation != input.generation) {
        throw _failure(CalendarFailureCode.staleRevision);
      }
      final basis = _organizerAddBasis(event, meeting, publication);
      final originalKey = _invTargetKey(original);
      final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
      final now = await _revisionTime(tx);
      if (prior == null) {
        _eventRevision(event, input.expectedRevision);
        await _guardOrganizerAdd(meeting, tx);
        if (!_organizerAddClean(event, basis) ||
            retained.any((row) => row.originalKey == originalKey) ||
            await CalendarSchedulingPublicationRecord.db.count(
                  _session,
                  where: (row) =>
                      row.meetingId.equals(meeting.id!) &
                      row.completedAt.equals(null),
                  limit: 1,
                  transaction: tx,
                ) !=
                0) {
          throw _failure(CalendarFailureCode.dependencyConflict);
        }
        if (retained.length >= 32 ||
            await CalendarOrganizerAddRecord.db.count(
                  _session,
                  where: (row) => row.scopeKey.equals(actor.scopeKey),
                  limit: 1024,
                  transaction: tx,
                ) >=
                1024) {
          throw _failure(CalendarFailureCode.limitExceeded);
        }
        await _organizerAddCapacity(
          actor.scopeKey,
          publication.recipients.length,
          tx,
        );
      }
      _requireRepresentableEventDraft(event);
      final content = _organizerAddContent(basis, original, work);
      final authority = await _organizerAddRoutes(meeting, publication, tx);
      Future<void> verifyRoute() async {
        final actual = _schedulingAuthority(
          await _bounded(
            () => _scheduling.host.resolve(
              _session,
              actor,
              current,
              publication.recipients,
              tx,
            ),
          ),
          publication.recipients,
        );
        if (_schedulingAuthorityKey(actual) !=
            _schedulingAuthorityKey(authority)) {
          throw _failure(CalendarFailureCode.accessDenied);
        }
      }

      await verifyRoute();
      final seq =
          prior?.sequence ??
          retained.fold(
                publication.sequence,
                (floor, r) => max(floor, r.sequence),
              ) +
              1;
      if (seq > eventMaxSequence) {
        throw _failure(CalendarFailureCode.limitExceeded);
      }
      final stamp = prior?.stamp ?? eventProtocolInstant(now);
      final payload = _organizerAddPayload(
        basis,
        original,
        seq,
        stamp,
        publication.recipients,
        work,
      );
      final digest = _schedulingDigest(payload);
      final routeDigest = _schedulingDigest(_schedulingAuthorityKey(authority));
      if (prior != null &&
          (prior.payload != payload ||
              prior.payloadDigest != digest ||
              prior.routeDigest != routeDigest ||
              prior.basisDigest != publication.payloadDigest ||
              prior.originalKey != originalKey ||
              seq <= publication.sequence)) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      final proposed = _organizerAddSnapshot(
        basis,
        content,
        prior?.eventRevision ?? event.identity.revision + 1,
        prior?.eventUpdatedAt ??
            (now.isBefore(event.data.updatedAt) ? event.data.updatedAt : now),
      );
      final row =
          prior ??
          CalendarOrganizerAddRecord(
            scopeKey: actor.scopeKey,
            meetingId: meeting.id!,
            basisId: publication.id!,
            generation: publication.generation,
            commandId: input.commandId,
            actorId: actor.principalId,
            expectedRevision: input.expectedRevision,
            eventRevision: proposed.revision,
            eventUpdatedAt: proposed.updatedAt,
            original: original,
            originalKey: originalKey,
            sequence: seq,
            stamp: stamp,
            payload: payload,
            payloadDigest: digest,
            basisDigest: publication.payloadDigest,
            routeDigest: routeDigest,
            createdAt: now,
            expiresAt: now.add(_organizerAddExpiry),
          );
      final context = _organizerAddContext(
        event: event,
        basis: basis,
        authority: authority,
        proposed: proposed,
        addition: row,
        message: prior == null
            ? _invAddParse(utf8.encode(payload), work)
            : _organizerAddStored(row, publication, basis, authority, work),
        actor: actor,
      );
      final requests = _schedulingRequests(
        event,
        context.intent,
        write: true,
        schedulingPermission: CalendarPermission.addOccurrenceScheduling,
        proposed: prior == null ? proposed : event.snapshot,
      );
      await _schedulingAuthorize(
        actor,
        requests,
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      await _schedulingHostCheck(
        context,
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      var result = prior;
      if (result == null) {
        result = await CalendarOrganizerAddRecord.db.insertRow(
          _session,
          row,
          transaction: tx,
        );
        await CalendarOrganizerAddDeliveryRecord.db.insert(_session, [
          for (final route in authority.routes)
            CalendarOrganizerAddDeliveryRecord(
              scopeKey: actor.scopeKey,
              additionId: result.id!,
              recipientAddress: route.address,
              routeRef: route.routeRef,
              nextAttemptAt: now,
              expiresAt: row.expiresAt,
            ),
        ], transaction: tx);
        event.data.content = content;
        event.data.protocolState = proposed.protocolState;
        event.data.updatedAt = proposed.updatedAt;
        event.identity.revision = proposed.revision;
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
        await _bump(
          scope,
          tx,
          publishedEventCalendar: event.identity.calendarId,
        );
      } else {
        await _organizerAddDeliveries(result, publication.recipients, tx);
      }
      await verifyRoute();
      await _schedulingHostCheck(
        context,
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
      await _schedulingAuthorize(
        actor,
        requests,
        tx,
        CalendarAuthorizationPhase.finalWrite,
      );
      return CalendarOrganizerAddReceipt(
        additionId: result.id!,
        eventRevision: result.eventRevision,
        sequence: result.sequence,
        unchanged: prior != null,
      );
    });
  }

  Future<void> _organizerAddCapacity(
    String scope,
    int additional,
    Transaction tx,
  ) async {
    final additions = await CalendarOrganizerAddDeliveryRecord.db.count(
      _session,
      where: (row) => row.scopeKey.equals(scope) & row.terminalAt.equals(null),
      transaction: tx,
    );
    final full = await CalendarSchedulingDeliveryRecord.db.count(
      _session,
      where: (row) => row.scopeKey.equals(scope) & row.terminalAt.equals(null),
      transaction: tx,
    );
    if (full + additions + additional >
        _scheduling.options.maxScopeDeliveries) {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
  }

  Future<void> _checkOrganizerAddAbsorption(
    CalendarOrganizerAddRecord addition,
    _Event event,
    CalendarSchedulingMeetingRecord meeting,
    CalendarSchedulingPublicationRecord previous,
    CalendarEventPolicySnapshot outgoing,
    IcalendarSchedulingMessage message,
    CalendarSchedulingAuthority authority,
    Transaction tx,
  ) async {
    final basis = _organizerAddBasis(event, meeting, previous);
    final deliveries = await _organizerAddDeliveries(
      addition,
      previous.recipients,
      tx,
    );
    final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
    final parsed = _organizerAddStored(
      addition,
      previous,
      basis,
      authority,
      work,
    );
    final point = addition.original;
    final component = message.events.singleOrNull;
    if (deliveries.any((row) => row.terminalAt == null) ||
        component == null ||
        component.isOverride ||
        (component.sequence ?? 0) <= addition.sequence ||
        outgoing.timingOverrides != null ||
        !((outgoing.content.recurrence?.inclusions ??
                const <CalendarEventTiming>[])
            .any((value) => _invTargetKey(value) == addition.originalKey)) ||
        (outgoing.content.periods ?? const <CalendarEventTiming>[]).any(
          (value) => _invTargetKey(value) == addition.originalKey,
        ) ||
        _invAddInheritedProfile(component) !=
            _invAddInheritedProfile(basis.message.events.single)) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
    final occurrence = _schedulingValue(
      () => eventSchedulingOccurrence(
        outgoing.content,
        null,
        point,
        sharedWorkBudget: work,
      ),
    );
    if (occurrence == null ||
        jsonEncode(occurrence.timing.toJson()) !=
            jsonEncode(_counterTiming(parsed.events.single).toJson())) {
      throw _failure(CalendarFailureCode.dependencyConflict);
    }
  }

  IcalendarSchedulingMessage _organizerAddStored(
    CalendarOrganizerAddRecord addition,
    CalendarSchedulingPublicationRecord publication,
    _SchedulingCheckpoint basis,
    CalendarSchedulingAuthority authority,
    RecurrenceWorkBudget work,
  ) {
    if (addition.basisId != publication.id ||
        addition.basisDigest != publication.payloadDigest ||
        addition.scopeKey != publication.scopeKey ||
        addition.meetingId != publication.meetingId ||
        addition.generation != publication.generation ||
        addition.eventRevision != addition.expectedRevision + 1 ||
        addition.eventUpdatedAt.isBefore(addition.createdAt) ||
        addition.routeDigest !=
            _schedulingDigest(_schedulingAuthorityKey(authority)) ||
        addition.originalKey != _invTargetKey(addition.original) ||
        addition.sequence <= publication.sequence ||
        addition.stamp != eventProtocolInstant(addition.createdAt) ||
        addition.expiresAt != addition.createdAt.add(_organizerAddExpiry) ||
        addition.payloadDigest != _schedulingDigest(addition.payload) ||
        addition.payload !=
            _organizerAddPayload(
              basis,
              addition.original,
              addition.sequence,
              addition.stamp,
              publication.recipients,
              work,
            )) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return _invAddParse(utf8.encode(addition.payload), work);
  }

  Future<CalendarOrganizerAddStatus> organizerAddStatus(UuidValue id) async {
    final actor = await _context();
    return _transaction(actor, (tx, _) async {
      final event = await _event(actor, id, tx);
      await _schedulingAuthorize(
        actor,
        _schedulingRequests(event, null, write: false),
        tx,
        CalendarAuthorizationPhase.read,
      );
      final meeting = await _meeting(id, tx);
      final basis = await _latest(meeting, tx);
      if (basis == null ||
          meeting == null ||
          meeting.scopeKey != actor.scopeKey) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      final active = await _activeOrganizerAdd(meeting, tx);
      var eligible = false;
      if (_scheduling.addTransport != null && active == null) {
        try {
          final checkpoint = _organizerAddBasis(event, meeting, basis);
          eligible =
              basis.completedAt != null &&
              _organizerAddClean(event, checkpoint);
        } on CalendarException catch (error) {
          if (error.code != CalendarFailureCode.dependencyConflict) rethrow;
        }
      }
      final deliveries = active == null
          ? const <CalendarOrganizerAddDeliveryRecord>[]
          : await _organizerAddDeliveries(active, basis.recipients, tx);
      return CalendarOrganizerAddStatus(
        basisId: basis.id!,
        generation: basis.generation,
        eventRevision: event.identity.revision,
        canAdd: eligible,
        activeOriginal: active?.original,
        deliveries: [
          for (final row in deliveries)
            CalendarSchedulingDeliveryView(
              recipientAddress: row.recipientAddress,
              state: row.state,
              attemptCount: row.attemptCount,
              resultCode: row.resultCode,
            ),
        ],
      );
    });
  }
}

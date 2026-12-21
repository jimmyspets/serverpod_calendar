part of 'calendar_module.dart';

const _subjectPublish = 'publishSubject';
const _subjectPublishVersion = 1;
const _subjectReferenceLimit = 328;
const _subjectReconciled = 'subjectHandoffVerified';

extension CalendarSubjectFreeBusyPublishOperations on CalendarService {
  Future<CalendarFreeBusyCommandReceipt> publishSubjectFreeBusy(
    CalendarSubjectFreeBusyPublishRequest request,
  ) async {
    _opaque(request.recipient, maxUtf8Bytes: 4096);
    try {
      validateIcalendarMetadataUri(request.recipient);
    } on ArgumentError {
      throw _failure(CalendarFailureCode.validation);
    }
    final query = _subjectPublishQuery(
      request.subject,
      request.fromUtc,
      request.untilUtc,
    );
    final window = _busyWindow(query.fromUtc, query.untilUtc);
    final criteria = _fbDigest([_subjectPublish, request.toJson()]);
    final actor = await _context();
    return _transaction(actor, (tx, _) async {
      const preliminary = CalendarAuthorizationPhase.preliminaryWrite;
      const finalWrite = CalendarAuthorizationPhase.finalWrite;
      final owner = await _fbOwner(actor, tx, preliminary);
      final old = await CalendarFreeBusyCommandRecord.db.findFirstRow(
        _session,
        where: (t) =>
            t.scopeKey.equals(actor.scopeKey) &
            t.ownerKey.equals(owner) &
            t.commandId.equals(request.commandId),
        transaction: tx,
      );
      if (old != null) {
        final context = CalendarFreeBusyExchangePolicyContext(
          operation: CalendarFreeBusyExchangeOperation.publish,
          scopeKey: actor.scopeKey,
          ownerKey: owner,
          actor: actor,
          subjectMailbox: _fbCommandSubjectMailbox(old),
          commandId: old.id,
          payloadDigest: old.payloadDigest,
          message: old.payload == null ? null : _fbParse(old.payload!),
          isRetry: true,
        );
        await _fbAuthorize(context, tx, preliminary);
        if (old.action != _subjectPublish || old.criteriaDigest != criteria) {
          throw _failure(CalendarFailureCode.validation);
        }
        if (old.terminalAt == null) {
          final delivery = await CalendarFreeBusyDeliveryRecord.db.findById(
            _session,
            _fbSubjectReceipt(old).deliveryIds.single,
            transaction: tx,
          );
          if (delivery == null || delivery.commandId != old.id) {
            throw _failure(CalendarFailureCode.unavailable);
          }
          try {
            await _fbCheckSubjectDispatch(
              old,
              delivery,
              tx,
              preliminary,
              actor: actor,
            );
            await _fbCheckSubjectDispatch(
              old,
              delivery,
              tx,
              finalWrite,
              actor: actor,
            );
          } on _FreeBusyBasisChanged {
            throw _failure(CalendarFailureCode.unavailable);
          }
        } else {
          await _fbAuthorize(context, tx, finalWrite);
        }
        await _verifySubjectPublishOwner(actor, owner, tx);
        return _fbSubjectReceipt(old);
      }

      final mailbox = await _resolveSubjectPublishMailbox(
        actor.scopeKey,
        owner,
        request.subject,
        tx,
        preliminary,
        actor: actor,
      );
      CalendarFreeBusyExchangePolicyContext context({
        IcalendarFreeBusyMessage? message,
        String? digest,
        CalendarSchedulingRoute? route,
      }) => CalendarFreeBusyExchangePolicyContext(
        operation: CalendarFreeBusyExchangeOperation.publish,
        scopeKey: actor.scopeKey,
        ownerKey: owner,
        actor: actor,
        subjectMailbox: mailbox,
        message: message,
        payloadDigest: digest,
        route: route,
      );
      await _fbAuthorize(context(), tx, preliminary);
      final route = await _subjectPublishRoute(
        context(),
        request.recipient,
        tx,
        preliminary,
      );
      final id = UuidValue.fromString(const Uuid().v4());
      final checked = <List<CalendarAuthorizationRequest>>[];
      final partition = await _subjectPublishPartition(
        mailbox,
        query,
        window,
        id,
        tx,
        authorize: (batch) async {
          await _decide(actor, batch, tx, preliminary);
          checked.add(List.unmodifiable(batch));
        },
      );
      final now = await _revisionTime(tx);
      final stamp = availabilityProtocolInstant(now);
      late final IcalendarFreeBusyMessage message;
      late final List<int> bytes;
      try {
        message = buildCalendarFreeBusyExchange(
          method: IcalendarFreeBusyMethod.publish,
          uid: const Uuid().v4(),
          stamp: stamp,
          window: window,
          organizer: mailbox.address,
          partition: partition.periods,
        );
        bytes = calendarFreeBusyExchangeBytes(message);
      } on IcalendarComponentException catch (error) {
        throw _failure(
          error.kind == IcalendarComponentError.limitExceeded
              ? CalendarFailureCode.limitExceeded
              : CalendarFailureCode.validation,
        );
      } on IcalendarSyntaxException catch (error) {
        throw _failure(
          error.kind == IcalendarSyntaxError.limitExceeded
              ? CalendarFailureCode.limitExceeded
              : CalendarFailureCode.validation,
        );
      } on ArgumentError {
        throw _failure(CalendarFailureCode.validation);
      }
      final payload = utf8.decode(bytes);
      final digest = sha256.convert(bytes).toString();
      final submission = context(
        message: message,
        digest: digest,
        route: route,
      );
      await _fbAuthorize(submission, tx, preliminary);
      await _fbCheckQueueCapacity(
        tx,
        actor.scopeKey,
        owner,
        bytes.length,
        1,
        partition.references.length,
      );
      for (final batch in checked) {
        await _subjectPublishDisclosure(submission, batch, tx, preliminary);
        await _decide(actor, batch, tx, finalWrite);
        await _subjectPublishDisclosure(submission, batch, tx, finalWrite);
      }
      final current = await _resolveSubjectPublishMailbox(
        actor.scopeKey,
        owner,
        request.subject,
        tx,
        finalWrite,
        actor: actor,
        bindingRef: mailbox.bindingRef,
      );
      final finalRoute = await _subjectPublishRoute(
        submission,
        request.recipient,
        tx,
        finalWrite,
      );
      if (_fbDigest(_subjectMailboxJson(current)) !=
              _fbDigest(_subjectMailboxJson(mailbox)) ||
          finalRoute.routeRef != route.routeRef) {
        throw _failure(CalendarFailureCode.accessDenied);
      }
      await _fbAuthorize(submission, tx, finalWrite);
      await _verifySubjectPublishOwner(actor, owner, tx);
      final deliveryId = UuidValue.fromString(const Uuid().v4());
      final receipt = CalendarFreeBusyCommandReceipt(
        id: id,
        commandId: request.commandId,
        deliveryIds: [deliveryId],
        stamp: stamp,
      );
      final expiry = now.add(_fbRuntime.options.reportExpiry);
      await CalendarFreeBusyCommandRecord.db.insertRow(
        _session,
        CalendarFreeBusyCommandRecord(
          id: id,
          scopeKey: actor.scopeKey,
          ownerKey: owner,
          commandId: request.commandId,
          criteriaDigest: criteria,
          method: 'publish',
          action: _subjectPublish,
          subjectBindingRef: mailbox.bindingRef,
          stamp: stamp,
          timezoneIdentity: _occurrenceTimezoneIdentity,
          calculationProfile: _subjectPublishVersion,
          arguments: jsonEncode({
            'kind': _subjectPublish,
            'version': _subjectPublishVersion,
            'subjectMailbox': _subjectMailboxJson(mailbox),
            'fromUtc': window.start.toIso8601String(),
            'untilUtc': window.end.toIso8601String(),
            'recipient': route.address,
            'route': route.routeRef,
          }),
          payload: payload,
          payloadDigest: digest,
          byteCount: bytes.length,
          generation: 1,
          receipt: jsonEncode(receipt.toJson()),
          createdAt: now,
          expiresAt: expiry,
        ),
        transaction: tx,
      );
      await CalendarFreeBusySourceReferenceRecord.db.insert(
        _session,
        partition.references,
        transaction: tx,
      );
      await CalendarFreeBusyDeliveryRecord.db.insertRow(
        _session,
        CalendarFreeBusyDeliveryRecord(
          id: deliveryId,
          scopeKey: actor.scopeKey,
          ownerKey: owner,
          commandId: id,
          recipientAddress: route.address,
          routeRef: route.routeRef,
          authorityRef: mailbox.bindingRef,
          generation: 1,
          state: 'queued',
          nextAttemptAt: now,
          createdAt: now,
          expiresAt: expiry,
        ),
        transaction: tx,
      );
      return receipt;
    });
  }

  Future<void> _verifySubjectPublishOwner(
    CalendarHostContext actor,
    String owner,
    Transaction tx,
  ) async {
    _fbCheckGuarantee();
    if (await _fbOwner(actor, tx, CalendarAuthorizationPhase.finalWrite) !=
        owner) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    await _verifyContext(actor);
    _fbCheckGuarantee();
  }
}

extension on CalendarService {
  Future<int> _retireSubjectFreeBusyBinding(
    String scope,
    String owner,
    String bindingRef,
  ) async {
    _opaque(scope);
    _opaque(owner);
    _opaque(bindingRef);
    return _scopeTransaction(scope, (tx, _) async {
      final commands = await CalendarFreeBusyCommandRecord.db.find(
        _session,
        where: (t) =>
            t.scopeKey.equals(scope) &
            t.ownerKey.equals(owner) &
            t.subjectBindingRef.equals(bindingRef),
        limit: _fbRuntime.options.batchSize,
        orderBy: (t) => t.id,
        transaction: tx,
      );
      final now = await _revisionTime(tx);
      for (final command in commands) {
        _fbCommandSubjectMailbox(command);
        await _fbScrubCommand(command, now, tx);
      }
      return commands.length;
    });
  }

  Future<List<CalendarFreeBusyAttemptRecord>> _uncertainSubjectAttempts(
    CalendarFreeBusyDeliveryRecord delivery,
    Transaction tx,
  ) async {
    if (delivery.state == 'accepted') return [];
    final attempts = await CalendarFreeBusyAttemptRecord.db.find(
      _session,
      where: (t) => t.deliveryId.equals(delivery.id!),
      limit: 9,
      transaction: tx,
    );
    if (attempts.length != delivery.attemptCount || attempts.length > 8) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return attempts
        .where(
          (attempt) =>
              attempt.reasonCode != _subjectReconciled &&
              (attempt.finishedAt == null ||
                  attempt.outcome == null ||
                  attempt.outcome == 'uncertain' ||
                  attempt.outcome == 'superseded'),
        )
        .toList();
  }

  Future<void> _reconcileSubjectFreeBusyHandoff(
    String scope,
    UuidValue deliveryId,
    CalendarSubjectFreeBusyHandoffVerifier verify,
  ) => _scopeTransaction(scope, (tx, _) async {
    final delivery = await CalendarFreeBusyDeliveryRecord.db.findById(
      _session,
      deliveryId,
      transaction: tx,
    );
    if (delivery == null || delivery.scopeKey != scope) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    final command = await CalendarFreeBusyCommandRecord.db.findById(
      _session,
      delivery.commandId,
      transaction: tx,
    );
    final now = await _revisionTime(tx);
    if (command == null ||
        command.action != _subjectPublish ||
        command.scopeKey != scope ||
        command.ownerKey != delivery.ownerKey ||
        delivery.leaseUntil?.isAfter(now) == true) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    _fbCommandSubjectMailbox(command);
    final attempts = await _uncertainSubjectAttempts(delivery, tx);
    if (attempts.isEmpty) return;
    if (attempts.any(
      (attempt) =>
          attempt.scopeKey != scope ||
          attempt.ownerKey != delivery.ownerKey ||
          attempt.payloadDigest != command.payloadDigest,
    )) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    _fbCheckGuarantee();
    final result = await _bounded(
      () => verify(
        _session,
        scope,
        command.ownerKey,
        deliveryId,
        command.payloadDigest,
        tx,
      ),
    );
    _fbCheckGuarantee();
    if (result == CalendarSubjectFreeBusyHandoff.unresolved) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final resolvedAt = await _revisionTime(tx);
    for (final attempt in attempts) {
      attempt
        ..reasonCode = _subjectReconciled
        ..finishedAt ??= resolvedAt
        ..outcome ??= 'uncertain';
      await CalendarFreeBusyAttemptRecord.db.updateRow(
        _session,
        attempt,
        transaction: tx,
      );
    }
    delivery
      ..terminalAt ??= resolvedAt
      ..state = result == CalendarSubjectFreeBusyHandoff.accepted
          ? 'accepted'
          : 'withdrawn'
      ..leaseUntil = null
      ..leaseOwner = null
      ..leaseToken = null;
    command.terminalAt ??= resolvedAt;
    await CalendarFreeBusyDeliveryRecord.db.updateRow(
      _session,
      delivery,
      transaction: tx,
    );
    await CalendarFreeBusyCommandRecord.db.updateRow(
      _session,
      command,
      transaction: tx,
    );
  });

  CalendarSubjectFreeBusyMailbox? _fbCommandSubjectMailbox(
    CalendarFreeBusyCommandRecord command,
  ) {
    if (command.action != _subjectPublish) {
      if (command.subjectBindingRef != null) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      return null;
    }
    if (command.scrubbedAt != null) return null;
    try {
      final args = jsonDecode(command.arguments!) as Map<String, dynamic>;
      final saved = args['subjectMailbox'] as Map<String, dynamic>;
      final calendars = saved['calendars'] as List<dynamic>;
      if (args['kind'] != _subjectPublish ||
          args['version'] != _subjectPublishVersion ||
          command.calendarId != null ||
          command.sourceId != null ||
          command.method != 'publish' ||
          command.subjectBindingRef == null ||
          saved['binding'] != command.subjectBindingRef ||
          saved['scope'] != command.scopeKey ||
          saved['owner'] != command.ownerKey ||
          calendars.isEmpty ||
          calendars.length > 8) {
        throw StateError('Invalid subject publication binding');
      }
      return CalendarSubjectFreeBusyMailbox(
        scopeKey: command.scopeKey,
        ownerKey: command.ownerKey,
        subject: CalendarAvailabilityTarget.fromJson(
          saved['subject'] as Map<String, dynamic>,
        ),
        address: saved['address'] as String,
        bindingRef: command.subjectBindingRef!,
        bindingRevision: saved['bindingRevision'] as String,
        contributors: CalendarSubjectResolution(
          complete: true,
          revision: saved['resolutionRevision'] as String,
          calendarIds: [
            for (final id in calendars) UuidValue.fromString(id as String),
          ],
        ),
      );
    } catch (_) {
      throw _failure(CalendarFailureCode.unavailable);
    }
  }

  Future<void> _fbCheckSubjectDispatch(
    CalendarFreeBusyCommandRecord command,
    CalendarFreeBusyDeliveryRecord delivery,
    Transaction tx,
    CalendarAuthorizationPhase phase, {
    CalendarHostContext? actor,
  }) async {
    if (command.payload == null ||
        command.arguments == null ||
        delivery.recipientAddress == null ||
        delivery.routeRef == null ||
        delivery.scopeKey != command.scopeKey ||
        delivery.ownerKey != command.ownerKey ||
        delivery.generation != command.generation ||
        sha256.convert(utf8.encode(command.payload!)).toString() !=
            command.payloadDigest) {
      throw _FreeBusyBasisChanged();
    }
    final mailbox = _fbCommandSubjectMailbox(command)!;
    final arguments = jsonDecode(command.arguments!) as Map<String, dynamic>;
    final message = _fbParse(command.payload!);
    final route = CalendarSchedulingRoute(
      delivery.recipientAddress!,
      delivery.routeRef!,
    );
    final component = message.components.single;
    if (command.timezoneIdentity != _occurrenceTimezoneIdentity ||
        command.calculationProfile != _subjectPublishVersion ||
        delivery.authorityRef != mailbox.bindingRef ||
        arguments['recipient'] != route.address ||
        arguments['route'] != route.routeRef ||
        message.method != IcalendarFreeBusyMethod.publish ||
        component.stamp != command.stamp ||
        component.organizer.address != mailbox.address ||
        component.attendees.isNotEmpty ||
        component.window.start.toIso8601String() != arguments['fromUtc'] ||
        component.window.end.toIso8601String() != arguments['untilUtc']) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    final current = await _resolveSubjectPublishMailbox(
      command.scopeKey,
      command.ownerKey,
      mailbox.subject,
      tx,
      phase,
      bindingRef: mailbox.bindingRef,
      actor: actor,
    );
    if (_fbDigest(_subjectMailboxJson(current)) !=
        _fbDigest(_subjectMailboxJson(mailbox))) {
      throw _FreeBusyBasisChanged();
    }
    final context = CalendarFreeBusyExchangePolicyContext(
      operation: actor == null
          ? CalendarFreeBusyExchangeOperation.dispatch
          : CalendarFreeBusyExchangeOperation.publish,
      scopeKey: command.scopeKey,
      ownerKey: command.ownerKey,
      subjectMailbox: mailbox,
      commandId: command.id,
      payloadDigest: command.payloadDigest,
      message: message,
      route: route,
      actor: actor,
      isRetry: actor != null,
    );
    await _fbAuthorize(context, tx, phase);
    final resolvedRoute = await _subjectPublishRoute(
      context,
      route.address,
      tx,
      phase,
    );
    if (resolvedRoute.routeRef != route.routeRef) throw _FreeBusyBasisChanged();
    var denied = false;
    final query = _subjectPublishQuery(
      mailbox.subject,
      component.window.start,
      component.window.end,
    );
    try {
      final actual = await _subjectPublishPartition(
        mailbox,
        query,
        component.window,
        command.id!,
        tx,
        authorize: (batch) async {
          try {
            if (actor != null) await _decide(actor, batch, tx, phase);
            await _subjectPublishDisclosure(
              context,
              List.unmodifiable(batch),
              tx,
              phase,
            );
          } on CalendarException catch (error) {
            denied = error.code == CalendarFailureCode.accessDenied;
            rethrow;
          }
        },
      );
      final recorded = await CalendarFreeBusySourceReferenceRecord.db.find(
        _session,
        where: (t) => t.commandId.equals(command.id!),
        limit: _subjectReferenceLimit + 1,
        transaction: tx,
      );
      final byKey = {for (final row in recorded) row.sourceKey: row};
      if (recorded.length != actual.references.length ||
          recorded.length != byKey.length ||
          actual.references.any((wanted) {
            final row = byKey[wanted.sourceKey];
            return row == null ||
                row.scopeKey != wanted.scopeKey ||
                row.ownerKey != wanted.ownerKey ||
                row.calendarId != wanted.calendarId ||
                row.eventId != wanted.eventId ||
                row.availabilityId != wanted.availabilityId ||
                row.revision != wanted.revision ||
                row.contentDigest != wanted.contentDigest;
          })) {
        throw _FreeBusyBasisChanged();
      }
      final expected = buildCalendarFreeBusyExchange(
        method: IcalendarFreeBusyMethod.publish,
        uid: component.uid,
        stamp: component.stamp,
        window: component.window,
        organizer: mailbox.address,
        attendees: const [],
        partition: actual.periods,
      );
      if (utf8.decode(calendarFreeBusyExchangeBytes(expected)) !=
          command.payload) {
        throw _FreeBusyBasisChanged();
      }
    } on CalendarException {
      if (denied) throw _failure(CalendarFailureCode.accessDenied);
      rethrow;
    }
  }

  CalendarSubjectFreeBusyExchangeHost get _subjectPublishHost {
    final host = _fbRuntime.host;
    if (host is CalendarSubjectFreeBusyExchangeHost) return host;
    throw _failure(CalendarFailureCode.unavailable);
  }

  CalendarAvailabilitySearchQuery _subjectPublishQuery(
    CalendarAvailabilityTarget subject,
    DateTime from,
    DateTime until,
  ) => _searchQuery(
    CalendarAvailabilitySearchQuery(
      targets: [subject],
      fromUtc: from,
      untilUtc: until,
      mode: CalendarAvailabilitySearchMode.perTarget,
      minimumSeconds: 1,
    ),
  );

  CalendarFreeBusyCommandReceipt _fbSubjectReceipt(
    CalendarFreeBusyCommandRecord command,
  ) => CalendarFreeBusyCommandReceipt.fromJson(
    jsonDecode(command.receipt) as Map<String, dynamic>,
  );

  Future<CalendarSubjectFreeBusyMailbox> _resolveSubjectPublishMailbox(
    String scope,
    String owner,
    CalendarAvailabilityTarget subject,
    Transaction tx,
    CalendarAuthorizationPhase phase, {
    CalendarHostContext? actor,
    String? bindingRef,
  }) async {
    _fbCheckGuarantee();
    final mailbox = await _bounded(
      () => _subjectPublishHost.resolveSubjectMailbox(
        _session,
        scopeKey: scope,
        ownerKey: owner,
        subject: subject,
        actor: actor,
        retainedBindingRef: bindingRef,
        transaction: tx,
        phase: phase,
      ),
    );
    _fbCheckGuarantee();
    if (mailbox.scopeKey != scope ||
        mailbox.ownerKey != owner ||
        _targetKey(mailbox.subject) != _targetKey(subject) ||
        !mailbox.contributors.complete ||
        mailbox.contributors.calendarIds.isEmpty ||
        mailbox.contributors.calendarIds.length > 8) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    for (final value in [
      mailbox.bindingRef,
      mailbox.bindingRevision,
      mailbox.contributors.revision,
    ]) {
      _opaque(value, maxUtf8Bytes: 512);
    }
    _opaque(mailbox.address, maxUtf8Bytes: 4096);
    final ids = mailbox.contributors.calendarIds.toSet().toList()
      ..sort((a, b) => a.toString().compareTo(b.toString()));
    return CalendarSubjectFreeBusyMailbox(
      scopeKey: scope,
      ownerKey: owner,
      subject: subject,
      address: mailbox.address,
      bindingRef: mailbox.bindingRef,
      bindingRevision: mailbox.bindingRevision,
      contributors: CalendarSubjectResolution(
        complete: true,
        revision: mailbox.contributors.revision,
        calendarIds: ids,
      ),
    );
  }

  Future<CalendarSchedulingRoute> _subjectPublishRoute(
    CalendarFreeBusyExchangePolicyContext context,
    String recipient,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    final routes = await _bounded(
      () => _fbRuntime.host.resolveRoutes(
        _session,
        context,
        List.unmodifiable([recipient]),
        tx,
        phase,
      ),
    );
    if (routes.length != 1 || routes.single.address != recipient) {
      throw _failure(CalendarFailureCode.accessDenied);
    }
    _opaque(routes.single.routeRef, maxUtf8Bytes: 512);
    return routes.single;
  }

  Future<void> _subjectPublishDisclosure(
    CalendarFreeBusyExchangePolicyContext context,
    List<CalendarAuthorizationRequest> batch,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    _fbCheckGuarantee();
    final verdict = await _bounded(
      () => _subjectPublishHost.authorizeSubjectDisclosure(
        _session,
        context,
        batch,
        tx,
        phase,
      ),
    );
    _fbCheckGuarantee();
    if (verdict != CalendarAuthorizationVerdict.allow) {
      throw _failure(
        verdict == CalendarAuthorizationVerdict.deny
            ? CalendarFailureCode.accessDenied
            : CalendarFailureCode.unavailable,
      );
    }
  }

  Future<
    ({
      List<AvailabilityInterval> periods,
      List<CalendarFreeBusySourceReferenceRecord> references,
    })
  >
  _subjectPublishPartition(
    CalendarSubjectFreeBusyMailbox mailbox,
    CalendarAvailabilitySearchQuery query,
    UtcWindow window,
    UuidValue commandId,
    Transaction tx, {
    required Future<void> Function(List<CalendarAuthorizationRequest>)
    authorize,
  }) async {
    final target = query.targets.single;
    final budget = _BusyBudget();
    final sources = <List<AvailabilityInterval>>[];
    final references = <CalendarFreeBusySourceReferenceRecord>[];
    CalendarFreeBusySourceReferenceRecord reference(
      String key,
      int revision,
      String digest, {
      UuidValue? calendarId,
      UuidValue? eventId,
      UuidValue? availabilityId,
    }) => CalendarFreeBusySourceReferenceRecord(
      scopeKey: mailbox.scopeKey,
      ownerKey: mailbox.ownerKey,
      commandId: commandId,
      sourceKey: key,
      revision: revision,
      contentDigest: digest,
      calendarId: calendarId,
      eventId: eventId,
      availabilityId: availabilityId,
    );
    await authorize([_sr(query, target)]);
    for (final id in mailbox.contributors.calendarIds) {
      final parent = await _activeInScope(mailbox.scopeKey, id, tx);
      final calendarQuery = CalendarFreeBusyQuery(
        calendarId: id,
        fromUtc: window.start,
        untilUtc: window.end,
      );
      await authorize([
        _er(
          parent,
          CalendarPermission.projectCalendarAvailability,
          freeBusy: calendarQuery,
          search: query,
          target: target,
        ),
      ]);
      references.add(
        reference(
          'calendar:$id',
          parent.identity.revision,
          _fbDigest([
            parent.data.availabilityZoneId,
            parent.data.noRuleFallback.name,
          ]),
          calendarId: id,
        ),
      );
      final projections = <CalendarAuthorizationRequest>[];
      final busy = await _calendarBusyAuthorized(
        parent,
        calendarQuery,
        window,
        tx,
        budget,
        search: query,
        target: target,
        authorize: authorize,
        authorizedSources: projections,
      );
      if (busy.coverage != CalendarFreeBusyCoverage.complete) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      sources.add(_partition(busy.periods));
      for (final projection in projections) {
        final event = projection.currentEvent;
        final rule = projection.currentAvailability;
        if (event != null) {
          references.add(
            reference(
              'event:${event.eventId}',
              event.revision,
              freeBusyEventSourceDigest(event.content, event.timingOverrides),
              eventId: event.eventId,
            ),
          );
        } else if (rule != null) {
          references.add(
            reference(
              'availability:${rule.availabilityId}',
              rule.revision,
              freeBusyAvailabilitySourceDigest(
                rule.content,
                rule.timingOverrides,
              ),
              availabilityId: rule.availabilityId,
            ),
          );
        } else {
          throw _failure(CalendarFailureCode.unavailable);
        }
      }
    }
    if (references.length > _subjectReferenceLimit) {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
    try {
      return (
        periods: combineCompleteAvailability(
          window: window,
          sources: sources,
          maxSources: 8,
          maxInputIntervals: 8000,
          maxOutputIntervals: 1000,
        ),
        references: references,
      );
    } on AvailabilityLimitException {
      throw _failure(CalendarFailureCode.limitExceeded);
    }
  }
}

Map<String, Object> _subjectMailboxJson(
  CalendarSubjectFreeBusyMailbox mailbox,
) => {
  'scope': mailbox.scopeKey,
  'owner': mailbox.ownerKey,
  'subject': mailbox.subject.toJson(),
  'address': mailbox.address,
  'binding': mailbox.bindingRef,
  'bindingRevision': mailbox.bindingRevision,
  'resolutionRevision': mailbox.contributors.revision,
  'calendars': [
    for (final id in mailbox.contributors.calendarIds) id.toString(),
  ],
};

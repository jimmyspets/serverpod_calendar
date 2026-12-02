part of 'calendar_module.dart';

Uint8List _adoptionBytes(CalendarSourceAdoptionRequest input) {
  if (input.bytes.lengthInBytes > const IcalendarSyntaxLimits().maxBytes) {
    throw _failure(CalendarFailureCode.limitExceeded);
  }
  for (final revision in [
    input.expectedCalendarRevision,
    input.expectedItemRevision,
  ]) {
    if (revision < 1 || revision > CalendarService._maxRevision) {
      throw _failure(CalendarFailureCode.validation);
    }
  }
  return Uint8List.fromList(
    input.bytes.buffer.asUint8List(
      input.bytes.offsetInBytes,
      input.bytes.lengthInBytes,
    ),
  );
}

extension CalendarSourceAdoptionOperations on CalendarService {
  Future<List<CalendarAuthorizationDecision>> _authorizeAdoption(
    CalendarHostContext context,
    List<CalendarAuthorizationRequest> requests,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    final mutationDecisions = <CalendarAuthorizationDecision>[];
    await _verifyContext(context);
    for (
      var start = 0;
      start < requests.length;
      start += _options.policyBatchSize
    ) {
      final chunk = requests.sublist(
        start,
        min(start + _options.policyBatchSize, requests.length),
      );
      final decisions = phase == CalendarAuthorizationPhase.finalWrite
          ? await _final(context, chunk, tx)
          : await _decide(context, chunk, tx, phase);
      for (final request in chunk) {
        final decision = decisions[request.key]!;
        switch (request.operation) {
          case CalendarPermission.readTask:
            if (!decision.taskDisclosedGroups.containsAll(
              CalendarTaskFieldGroup.values,
            )) {
              throw _failure(CalendarFailureCode.accessDenied);
            }
          case CalendarPermission.readTaskSource:
          case CalendarPermission.readAvailability:
            break;
          default:
            mutationDecisions.add(decision);
        }
      }
    }
    await _verifyContext(context);
    return mutationDecisions;
  }

  Future<CalendarTaskReceipt?> adoptTaskSource(
    CalendarSourceAdoptionRequest input,
  ) async {
    final bytes = _adoptionBytes(input);
    final context = await _context();
    final parsed = _taskValue(() => parseIcalendarTaskCalendar(bytes));
    if (parsed.series.length != 1) {
      throw _failure(CalendarFailureCode.validation);
    }
    final incoming = _taskValue(
      () => taskStorageProposal(parsed.series.single),
    );
    return _transaction(context, (tx, scope) async {
      final parent = await _active(context, input.calendarId, tx);
      const preliminary = CalendarAuthorizationPhase.preliminaryWrite;
      const finalWrite = CalendarAuthorizationPhase.finalWrite;
      const adopt = CalendarPermission.adoptTaskSource;
      const importPermission = CalendarPermission.importTasks;
      final collectionRequests = [
        _tr(parent, adopt),
        _tr(parent, importPermission),
      ];
      await _authorizeAdoption(context, collectionRequests, tx, preliminary);
      final identity = await CalendarTaskRecord.db.findFirstRow(
        _session,
        where: (t) =>
            t.id.equals(input.itemId) & t.calendarId.equals(input.calendarId),
        transaction: tx,
      );
      if (identity == null) {
        throw _failure(CalendarFailureCode.accessDenied);
      }
      final task = await _task(
        context,
        input.itemId,
        tx,
        identity: identity,
        parent: parent,
      );
      List<CalendarAuthorizationRequest> requests([
        CalendarTaskSourceState? source,
      ]) => [
        ...collectionRequests,
        _tr(parent, importPermission, task: task, sourceState: source),
        _tr(
          parent,
          adopt,
          task: task,
          content: source?.master.content,
          progress: source?.master.progress,
          assignees: task.data.assignees,
          version: source?.master.version,
          sourceState: source,
        ),
        _tr(
          parent,
          CalendarPermission.readTask,
          task: task,
          groups: CalendarTaskFieldGroup.values.toSet(),
        ),
        _tr(parent, CalendarPermission.readTaskSource, task: task),
      ];
      await _authorizeAdoption(context, requests(), tx, preliminary);
      if (parent.identity.revision != input.expectedCalendarRevision) {
        throw _failure(CalendarFailureCode.staleRevision);
      }
      _taskRevision(task, input.expectedItemRevision);
      if (task.data.importBaseline != null ||
          task.data.cancelledFrom != null ||
          incoming.protocolUid != task.data.protocolUid) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      final rows = await _taskRecords(task, tx);
      final source = task.data.sourceState;
      if (rows.any(
            (row) =>
                row.futureContentRules != null || _taskNativeContentOnly(row),
          ) ||
          (source == null || source.nativeMetadataOnly == true) &&
              rows.isNotEmpty) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      final current = _taskValue(
        () => validateTaskSourceState(
          task.data.protocolUid,
          _taskExportSource(task, rows),
        ),
      );
      final baseline = _taskValue(
        () => taskImportBaseline(task.data.protocolUid, current),
      );
      if (baseline.canonicalValue != incoming.importBaseline.canonicalValue) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      final proposedRequests = requests(current);
      await _authorizeAdoption(context, proposedRequests, tx, preliminary);
      final now = await _revisionTime(tx, previous: task.data.updatedAt);
      final decisions = await _authorizeAdoption(
        context,
        proposedRequests,
        tx,
        finalWrite,
      );
      // The baseline is independent of task provenance. Keep native task
      // behavior until an ordinary changed replacement actually applies source.
      task.data.importBaseline = baseline;
      task.data.updatedAt = now;
      task.identity.revision++;
      await CalendarTaskDataRecord.db.updateRow(
        _session,
        task.data,
        columns: (t) => [t.importBaseline, t.updatedAt],
        transaction: tx,
      );
      await CalendarTaskRecord.db.updateRow(
        _session,
        task.identity,
        columns: (t) => [t.revision],
        transaction: tx,
      );
      await _bump(scope, tx);
      return _taskReceipt(task, decisions);
    });
  }

  Future<CalendarAvailabilityReceipt?> adoptAvailabilitySource(
    CalendarSourceAdoptionRequest input,
  ) async {
    final bytes = _adoptionBytes(input);
    final context = await _context();
    final extensions = _availabilityWireExtensions();
    final parsed = _taskValue(
      () => parseIcalendarAvailabilityCalendar(bytes, extensions: extensions),
    );
    if (parsed.definitions.length != 1) {
      throw _failure(CalendarFailureCode.validation);
    }
    final incoming = parsed.definitions.single;
    return _transaction(context, (tx, scope) async {
      final parent = await _active(context, input.calendarId, tx);
      const preliminary = CalendarAuthorizationPhase.preliminaryWrite;
      const finalWrite = CalendarAuthorizationPhase.finalWrite;
      const adopt = CalendarPermission.adoptAvailabilitySource;
      const importPermission = CalendarPermission.importAvailability;
      final collectionRequests = [
        _ar(parent, adopt),
        _ar(parent, importPermission),
      ];
      await _authorizeAdoption(context, collectionRequests, tx, preliminary);
      final rule = await _availability(
        context,
        input.itemId,
        tx,
        parent: parent,
      );
      final preliminaryRequests = [
        ...collectionRequests,
        _ar(parent, importPermission, rule: rule),
        _ar(parent, adopt, rule: rule),
        _ar(parent, CalendarPermission.readAvailability, rule: rule),
      ];
      await _authorizeAdoption(context, preliminaryRequests, tx, preliminary);
      if (parent.identity.revision != input.expectedCalendarRevision) {
        throw _failure(CalendarFailureCode.staleRevision);
      }
      _availabilityRevision(rule, input.expectedItemRevision);
      if (rule.data.importBaseline case final existing?) {
        try {
          validateAvailabilityImportBaseline(existing, rule.data.protocolUid);
        } catch (_) {
          throw _failure(CalendarFailureCode.unavailable);
        }
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      if (incoming.uid != rule.data.protocolUid) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      final openings = {
        for (final opening in rule.data.content.openings)
          opening.protocolUid!: opening.uid!,
      };
      if (incoming.openings.length != openings.length ||
          incoming.openings.any((o) => !openings.containsKey(o.master.uid))) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      var index = 0;
      final proposed = _availabilityValue(
        () => availabilityStorageProposal(
          incoming,
          newOpeningId: () => openings[incoming.openings[index++].master.uid]!,
        ),
      );
      final baseline = _availabilityValue(
        () => availabilityImportBaseline(
          rule.data.protocolUid,
          rule.data.content,
          rule.data.timingOverrides,
          rule.data.protocolState!,
        ),
      );
      final submitted = _availabilityValue(
        () => availabilityImportBaseline(
          proposed.protocolUid,
          proposed.content,
          proposed.edits,
          proposed.protocolState,
        ),
      );
      if (baseline.canonicalValue != submitted.canonicalValue) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      _availabilityValue(
        () => _taskValue(
          () => availabilityExportBytes([rule.view], extensions: extensions),
        ),
      );
      final member = _ar(
        parent,
        adopt,
        rule: rule,
        proposed: rule.data.content,
        edits: rule.data.timingOverrides,
        protocol: rule.data.protocolState,
      );
      final requests = [
        ...collectionRequests,
        _ar(
          parent,
          importPermission,
          rule: rule,
          proposed: rule.data.content,
          edits: rule.data.timingOverrides,
          protocol: rule.data.protocolState,
        ),
        member,
        _ar(parent, CalendarPermission.readAvailability, rule: rule),
      ];
      await _authorizeAdoption(context, requests, tx, preliminary);
      await _approveAvailabilityMetadata(context, member, tx, preliminary);
      final now = await _revisionTime(tx, previous: rule.data.updatedAt);
      final decisions = await _authorizeAdoption(
        context,
        requests,
        tx,
        finalWrite,
      );
      await _approveAvailabilityMetadata(context, member, tx, finalWrite);
      rule.data.importBaseline = baseline;
      rule.data.updatedAt = now;
      rule.identity.revision++;
      await CalendarAvailabilityDataRecord.db.updateRow(
        _session,
        rule.data,
        columns: (t) => [t.importBaseline, t.updatedAt, t.protocolState],
        transaction: tx,
      );
      await CalendarAvailabilityRecord.db.updateRow(
        _session,
        rule.identity,
        columns: (t) => [t.revision],
        transaction: tx,
      );
      await _bump(scope, tx);
      return _availabilityReceipt(rule, decisions);
    });
  }
}

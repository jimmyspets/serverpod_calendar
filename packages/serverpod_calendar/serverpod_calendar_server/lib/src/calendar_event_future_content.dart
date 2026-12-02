part of 'calendar_module.dart';

void _requireRepresentableEventDraft(_Event event) {
  if (event.data.futureContentRules != null) {
    throw _failure(CalendarFailureCode.dependencyConflict);
  }
}

extension CalendarEventFutureContentOperations on CalendarService {
  Future<CalendarEventReceipt?> changeEventFutureContent(
    CalendarEventFutureContentRequest input,
  ) async {
    if (input.changes.isEmpty || input.changes.length > 3) {
      throw _failure(CalendarFailureCode.validation);
    }
    input = input.copyWith(changes: List.unmodifiable(input.changes));
    final context = await _context();
    return _transaction(context, (tx, scope) async {
      final event = await _event(context, input.eventId, tx);
      final groups = Set<CalendarEventFieldGroup>.unmodifiable({
        CalendarEventFieldGroup.timing,
        for (final change in input.changes)
          eventFutureContentFieldGroups[change.field]!,
      });
      final before = event.data.futureContentRules;
      List<CalendarAuthorizationRequest> requests({
        CalendarEventFutureContentIntent? intent,
        CalendarEventProtocolState? state,
      }) => [
        for (final operation in [
          CalendarPermission.updateEvent,
          CalendarPermission.updateEventFutureContent,
        ])
          _er(
            event.parent,
            operation,
            event: event,
            groups: groups,
            futureContentChange: input,
            futureContent: intent,
            proposedState: state,
          ),
        for (final operation in [
          CalendarPermission.readEvent,
          CalendarPermission.previewEventOccurrences,
        ])
          _er(event.parent, operation, event: event, groups: groups),
      ];
      Future<Map<String, CalendarAuthorizationDecision>> authorize(
        List<CalendarAuthorizationRequest> requests, {
        bool finalCheck = false,
      }) async {
        final decisions = <String, CalendarAuthorizationDecision>{};
        for (
          var start = 0;
          start < requests.length;
          start += _options.policyBatchSize
        ) {
          final batch = requests.sublist(
            start,
            min(start + _options.policyBatchSize, requests.length),
          );
          decisions.addAll(
            finalCheck
                ? await _final(context, batch, tx)
                : await _decide(
                    context,
                    batch,
                    tx,
                    CalendarAuthorizationPhase.preliminaryWrite,
                  ),
          );
        }
        if (requests
            .skip(2)
            .any(
              (request) => !decisions[request.key]!.eventDisclosedGroups
                  .containsAll(groups),
            )) {
          throw _failure(CalendarFailureCode.accessDenied);
        }
        return decisions;
      }

      await authorize(requests());
      _eventRevision(event, input.expectedRevision);
      final proposed = _eventProtocolValue(
        () => changeEventFutureContentRules(
          event.data.content,
          event.data.timingOverrides,
          before,
          input,
        ),
      );
      final own = eventOriginalContent(
        event.data.timingOverrides,
        input.originalStart,
      );
      final current = resolveEventFutureContent(
        event.data.content,
        own,
        input.originalStart,
        before,
        groups,
      );
      final next = resolveEventFutureContent(
        event.data.content,
        own,
        input.originalStart,
        proposed,
        groups,
      );
      final changed = jsonEncode(before) != jsonEncode(proposed);
      final now = await _revisionTime(tx, previous: event.data.updatedAt);
      final state = _eventProtocolValue(
        () => advanceEventProtocol(
          event.data.protocolState!,
          event.data.content,
          event.data.timingOverrides,
          event.data.content,
          event.data.timingOverrides,
          now,
          nativeMasterChanged: changed,
        ),
      );
      final intent = CalendarEventFutureContentIntent(
        proposedRules: proposed,
        current: eventDisclosedOccurrenceContent(current.$1, groups),
        proposed: eventDisclosedOccurrenceContent(next.$1, groups),
      );
      final finalRequests = requests(intent: intent, state: state);
      await authorize(finalRequests);
      final decisions = await authorize(finalRequests, finalCheck: true);

      event.data.futureContentRules = proposed;
      event.data.protocolState = state;
      event.data.updatedAt = now;
      event.identity.revision++;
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
        publishedEventCalendar: changed ? event.identity.calendarId : null,
      );
      return _eventReceipt(event, decisions.values);
    });
  }
}

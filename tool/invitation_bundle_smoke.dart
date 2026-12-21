import 'dart:io';

import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

Future<void> invitationBundleSmoke(List<Client> clients) async {
  await invitationDetachedBundleSmoke(clients);
  await invitationBundleOccurrenceResponseSmoke(clients);
  final a = clients.first, b = clients.last;
  final api = a.modules.serverpod_calendar;
  final calendar = (await api.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Synthetic bundled invitation',
      availabilityZoneId: 'UTC',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!.calendarId;
  final uid = const cal.Uuid().v4obj(), key = const cal.Uuid().v4obj();
  cal.CalendarInvitationReceipt? received;
  cal.UuidValue? event;
  void require(bool value, String message) {
    if (!value) throw StateError(message);
  }

  try {
    final intake = await Future.wait(
      clients.map(
        (c) => c.invitationDemo.simulateBundle(
          uid,
          key,
          null,
          'Synthetic complete invitation',
        ),
      ),
    );
    received = intake.first;
    require(
      received.id == intake.last.id,
      'Bundle ingress race changed receipt',
    );
    final view = await b.modules.serverpod_calendar.calendarInvitation
        .getInvitation(received.entryId);
    require(
      view.kind == cal.CalendarInvitationSourceKind.requestBundle &&
          view.recurring,
      'Bundle source profile lost',
    );
    final source = await api.calendarInvitation.source(
      received.entryId,
      received.sourceId,
    );
    require(
      source.text.contains('RANGE=THISANDFUTURE'),
      'Source review lost future component',
    );
    final responseCommand = cal.CalendarInvitationResponseRequest(
      invitationId: received.entryId,
      sourceId: received.sourceId,
      expectedInvitationRevision: received.entryRevision,
      expectedResponseRevision: 0,
      commandId: const cal.Uuid().v4obj(),
      choice: cal.CalendarInvitationResponseChoice.declined,
    );
    final responses = await Future.wait(
      clients.map(
        (c) => c.modules.serverpod_calendar.calendarInvitation
            .sendBundleResponse(responseCommand),
      ),
    );
    require(
      responses.first.id == responses.last.id &&
          (await api.calendarInvitation.bundleResponseActivity(
                received.entryId,
              )).single.sourceSequence ==
              null &&
          await api.calendarInvitation.link(received.entryId) == null,
      'Bundle master response changed source omission, retry identity or adoption',
    );
    final request = cal.CalendarInvitationAdoptionRequest(
      invitationId: received.entryId,
      expectedRevision: 1,
      sourceId: received.sourceId,
      calendarId: calendar,
      expectedCalendarRevision: 1,
    );
    final added = await Future.wait(
      clients.map(
        (c) => c.modules.serverpod_calendar.calendarInvitation.adopt(request),
      ),
    );
    event = added.first.eventId;
    require(
      (await api.calendarInvitation.bundleResponse(received.entryId))
          .appliesToCurrentSource,
      'Calendar adoption withdrew the unchanged master response',
    );
    require(
      added.first.id == added.last.id && added.first.bundledRequest,
      'Bundle adoption race lost identity/profile',
    );
    final preview = await b.modules.serverpod_calendar.calendarEvent.preview(
      cal.CalendarEventOccurrenceQuery(
        eventId: event,
        expectedRevision: 1,
        fromUtc: DateTime.utc(2030),
        untilUtc: DateTime.utc(2030, 1, 9),
        fieldGroups: [cal.CalendarEventFieldGroup.summary],
      ),
    );
    require(
      preview.occurrences.length == 3,
      'Whole-series preview lost an original',
    );
    final retry = await b.modules.serverpod_calendar.calendarInvitation.adopt(
      request,
    );
    require(
      retry.toJson().toString() == added.first.toJson().toString(),
      'Retained bundle adoption changed result',
    );
    cal.CalendarInvitationApplyRequest updateCommand(
      cal.CalendarInvitationBundleApplicationView view,
    ) => cal.CalendarInvitationApplyRequest(
      invitationId: view.invitationId,
      sourceId: view.incomingSourceId!,
      expectedInvitationRevision: view.invitationRevision!,
      linkId: view.linkId,
      expectedEventRevision: view.eventRevision,
      expectedCalendarRevision: view.calendarRevision,
      expectedApplicationRevision: view.applicationRevision,
    );
    await a.invitationDemo.simulateBundleUpdate(
      uid,
      const cal.Uuid().v4obj(),
      1,
      null,
      'Synthetic complete invitation',
    );
    require(
      !(await api.calendarInvitation.bundleResponse(received.entryId))
              .appliesToCurrentSource &&
          (await api.calendarInvitation.sendBundleResponse(responseCommand))
                  .id ==
              responses.first.id &&
          (await api.calendarInvitation.bundleResponseActivity(
                received.entryId,
              )).length ==
              1,
      'Child-only update reactivated or rebased a master response',
    );
    final firstView = await b.modules.serverpod_calendar.calendarInvitation
        .bundleApplication(received.entryId);
    final firstUpdate = updateCommand(firstView);
    final applied = await Future.wait(
      clients.map(
        (c) => c.modules.serverpod_calendar.calendarInvitation
            .applyBundleUpdate(firstUpdate),
      ),
    );
    require(
      applied.first.id == applied.last.id && applied.first.eventRevision == 2,
      'Child-only bundle application lost atomic retry identity',
    );
    require(
      (await api.calendarInvitation.bundleApplication(received.entryId))
              .acceptedComponents
              .singleWhere((v) => v.originalStart == null)
              .sequence ==
          null,
      'Child-only update invented a master version',
    );
    await b.invitationDemo.simulateBundleUpdate(
      uid,
      const cal.Uuid().v4obj(),
      2,
      1,
      'Synthetic updated invitation',
    );
    final secondView = await api.calendarInvitation.bundleApplication(
      received.entryId,
    );
    final secondUpdate = updateCommand(secondView);
    final second = await b.modules.serverpod_calendar.calendarInvitation
        .applyBundleUpdate(secondUpdate);
    require(
      second.eventRevision == 3 && second.applicationRevision == 2,
      'Complete bundle update did not advance once',
    );
    var rejected = false;
    try {
      await b.invitationDemo.simulateBundleUpdate(
        uid,
        const cal.Uuid().v4obj(),
        1,
        2,
        'Synthetic updated invitation',
      );
    } on cal.CalendarException catch (e) {
      rejected = e.code == cal.CalendarFailureCode.validation;
    }
    require(rejected, 'Regressing bundle entered scalar reconciliation');
    var latestCommand = secondUpdate;
    var latestResult = second;
    for (final sequence in [13, 15]) {
      final cancelKey = const cal.Uuid().v4obj();
      final notices = await Future.wait(
        clients.map(
          (c) =>
              c.invitationDemo.simulateCancellation(uid, cancelKey, sequence),
        ),
      );
      require(
        notices.first.id == notices.last.id,
        'Cancellation ingress race changed receipt',
      );
      final cancellation = await api.calendarInvitation.bundleApplication(
        received.entryId,
      );
      require(
        cancellation.canApplyCancellation &&
            cancellation.incomingComponents!.length == 1,
        'Cancellation review confused actual and retained vectors',
      );
      final cancelCommand = updateCommand(cancellation);
      final cancelled = await Future.wait(
        clients.map(
          (c) => c.modules.serverpod_calendar.calendarInvitation
              .applyBundleCancellation(cancelCommand),
        ),
      );
      require(
        cancelled.first.id == cancelled.last.id,
        'Cancellation race changed latest result',
      );
      final status = await b.modules.serverpod_calendar.calendarInvitation
          .bundleApplication(received.entryId);
      require(
        status.currentContent.status == cal.CalendarEventStatus.cancelled &&
            !status.hasLocalChanges &&
            status.acceptedCancellationVersion!.sequence == sequence &&
            status.acceptedComponents.length == 3,
        'Cancelled native state lost distinct source proof',
      );
      await b.invitationDemo.simulateBundleUpdate(
        uid,
        const cal.Uuid().v4obj(),
        2,
        sequence + 1,
        'Synthetic updated invitation',
      );
      final reopening = await api.calendarInvitation.bundleApplication(
        received.entryId,
      );
      require(
        reopening.canReopen,
        'Complete newer REQUEST did not allow explicit reopening',
      );
      latestCommand = updateCommand(reopening);
      final restored = await Future.wait(
        clients.map(
          (c) => c.modules.serverpod_calendar.calendarInvitation
              .applyBundleReopening(latestCommand),
        ),
      );
      latestResult = restored.first;
      require(
        restored.first.id == restored.last.id,
        'Reopening race changed latest result',
      );
    }

    final current = await api.calendarEvent.getEvent(
      event,
      cal.CalendarEventFieldGroup.values,
    );
    await api.calendarEvent.update(
      cal.CalendarEventUpdateRequest(
        eventId: event,
        expectedRevision: current.revision,
        content: cal.CalendarEventContent(
          timing: current.timing!,
          summary: 'Private draft',
          description: current.description,
          location: current.location,
          status: current.status!,
          transparency: current.transparency!,
          recurrence: current.recurrence,
          periods: current.periods,
          textParameters: current.textParameters,
        ),
      ),
    );
    await a.invitationDemo.simulateBundleUpdate(
      uid,
      const cal.Uuid().v4obj(),
      3,
      16,
      'Synthetic updated invitation',
    );
    final dirty = await api.calendarInvitation.bundleApplication(
      received.entryId,
    );
    require(
      dirty.hasLocalChanges && !dirty.canApply,
      'Local bundle edit did not block application',
    );
    require(
      (await b.modules.serverpod_calendar.calendarInvitation
                  .applyBundleReopening(latestCommand))
              .id ==
          latestResult.id,
      'Retained update retry rewrote a private draft',
    );
    stdout.writeln(
      'PASS: two JWT hosts, complete MIME bundles, one-event adoption/application races, child-only/mixed updates, whole cancellation/reopening cycles, independent versions and draft-preserving latest retries.',
    );
  } finally {
    if (received != null) {
      final current = await api.calendarInvitation.getInvitation(
        received.entryId,
      );
      if (current.dismissedAt == null) {
        await api.calendarInvitation.dismiss(current.id, current.revision);
      }
    }
    if (event != null) {
      final current = await api.calendarEvent.getEvent(event, []);
      await api.calendarEvent.deleteEvent(event, current.revision);
    }
    await api.calendar.delete(calendar, 1);
  }
}

Future<void> invitationDetachedBundleSmoke(List<Client> clients) async {
  final a = clients.first, b = clients.last;
  final api = a.modules.serverpod_calendar.calendarInvitation;
  final other = b.modules.serverpod_calendar.calendarInvitation;
  final uid = const cal.Uuid().v4obj();
  final calendar = (await a.modules.serverpod_calendar.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Synthetic detached bundle update',
      availabilityZoneId: 'UTC',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!.calendarId;
  void require(bool value, String message) {
    if (!value) throw StateError(message);
  }

  Future<void> reject(Future<Object?> Function() action) async {
    try {
      await action();
    } on cal.CalendarException catch (error) {
      require(
        error.code == cal.CalendarFailureCode.validation,
        'Unexpected rejection',
      );
      return;
    }
    throw StateError('Expected detached bundle rejection');
  }

  Future<cal.CalendarInvitationReceipt> receive(
    int day,
    int sequence,
    bool detached,
  ) => a.invitationDemo.simulateSingleComponentBundle(
    uid,
    const cal.Uuid().v4obj(),
    day,
    sequence,
    detached,
  );
  cal.CalendarInvitationApplyRequest command(
    cal.CalendarInvitationBundleApplicationView view,
  ) => cal.CalendarInvitationApplyRequest(
    invitationId: view.invitationId,
    sourceId: view.incomingSourceId!,
    expectedInvitationRevision: view.invitationRevision!,
    linkId: view.linkId,
    expectedEventRevision: view.eventRevision,
    expectedCalendarRevision: view.calendarRevision,
    expectedApplicationRevision: view.applicationRevision,
  );

  final full = await receive(3, 1, false);
  await api.adopt(
    cal.CalendarInvitationAdoptionRequest(
      invitationId: full.entryId,
      expectedRevision: full.entryRevision,
      sourceId: full.sourceId,
      calendarId: calendar,
      expectedCalendarRevision: 1,
    ),
  );
  final ingressId = const cal.Uuid().v4obj();
  final detached = await a.invitationDemo.simulateSingleComponentBundle(
    uid,
    ingressId,
    3,
    2,
    true,
  );
  require(
    detached.entryId == full.entryId,
    'Detached update created another inbox entry',
  );
  await reject(() => receive(5, 2, true));
  await reject(() => receive(3, 1, false));
  require(
    (await b.invitationDemo.simulateSingleComponentBundle(
          uid,
          ingressId,
          3,
          2,
          true,
        )).id ==
        detached.id,
    'Retried detached delivery changed its receipt',
  );
  final pending = await other.detachedBundleApplication(detached.entryId);
  final original = pending.incomingComponents!.single.originalStart!;
  require(
    pending.eventRevision == 1 &&
        pending.canApplyDetached &&
        original.start.day == 3 &&
        !(await api.bundleResponse(full.entryId)).canSend,
    'Detached review changed the event or allowed a bundle reply',
  );
  final apply = command(pending);
  final wrong = pending.acceptedComponents.singleWhere(
    (part) => part.originalStart?.start.day == 5,
  );
  await reject(
    () => api.applyDetachedBundleUpdate(apply, wrong.originalStart!),
  );
  final applied = await Future.wait([
    api.applyDetachedBundleUpdate(apply, original),
    other.applyDetachedBundleUpdate(apply, original),
  ]);
  require(
    applied.first.id == applied.last.id && applied.first.eventRevision == 2,
    'Detached Apply race changed its receipt',
  );
  final accepted = await other.detachedBundleApplication(full.entryId);
  require(
    accepted.acceptedTargetOriginal?.start.day == 3 &&
        accepted.acceptedComponents
                .firstWhere((part) => part.originalStart?.start.day == 5)
                .sequence ==
            1,
    'Applied detached checkpoint lost the target or changed its sibling',
  );
  await reject(
    () =>
        a.invitationDemo.simulateCancellation(uid, const cal.Uuid().v4obj(), 3),
  );
  await receive(3, 2, false);
  require(
    !(await api.bundleResponse(full.entryId)).canSend,
    'Pending recovery exposed a reply',
  );
  final recovery = await other.bundleApplication(full.entryId);
  require(
    recovery.canApply,
    'Equal complete packet could not absorb the derived graph',
  );
  await other.applyBundleUpdate(command(recovery));
  final restored = await api.bundleApplication(full.entryId);
  require(
    restored.acceptedTargetOriginal == null &&
        restored.acceptedKind ==
            cal.CalendarInvitationSourceKind.requestBundle &&
        (await api.bundleResponse(full.entryId)).canSend,
    'Complete Apply did not restore complete-source behavior',
  );
  stdout.writeln(
    'PASS: two-host detached bundle intake, explicit Apply, and complete-source recovery.',
  );
}

Future<void> invitationBundleOccurrenceResponseSmoke(
  List<Client> clients,
) async {
  final a = clients.first.modules.serverpod_calendar.calendarInvitation,
      b = clients.last.modules.serverpod_calendar.calendarInvitation;
  final source = await clients.first.invitationDemo.simulateBundle(
    const cal.Uuid().v4obj(),
    const cal.Uuid().v4obj(),
    2,
    'Original response selection',
  );
  final ids = <cal.UuidValue>[];
  try {
    for (final (day, sequence) in [(1, 2), (3, null), (5, 12)]) {
      final original = cal.CalendarEventTiming(
        kind: cal.CalendarEventTimeKind.utc,
        start: cal.CalendarEventCivil(year: 2030, month: 1, day: day, hour: 9),
      );
      final view = await b.bundleOccurrenceResponse(source.entryId, original);
      if (!view.response.canSend ||
          view.componentVersion?.sequence != sequence ||
          view.response.revision != 0) {
        throw StateError(
          'Bundle target selected the wrong original/component version',
        );
      }
      final command = cal.CalendarInvitationBundleOccurrenceResponseRequest(
        originalStart: original,
        request: cal.CalendarInvitationResponseRequest(
          invitationId: source.entryId,
          sourceId: view.currentSourceId!,
          expectedInvitationRevision: view.invitationRevision,
          expectedResponseRevision: 0,
          commandId: const cal.Uuid().v4obj(),
          choice: cal.CalendarInvitationResponseChoice.tentative,
        ),
      );
      final raced = await Future.wait([
        a.sendBundleOccurrenceResponse(command),
        b.sendBundleOccurrenceResponse(command),
      ]);
      if (raced.first.id != raced.last.id || raced.first.stateRevision != 1) {
        throw StateError('Cross-host target retry changed immutable receipt');
      }
      ids.add(raced.first.id);
      final actual = await a.bundleOccurrenceResponse(source.entryId, original);
      final history = await b.bundleOccurrenceResponseActivity(
        source.entryId,
        original,
      );
      if (actual.response.revision != 1 ||
          actual.response.originalStart?.start.day != day ||
          history.single.sourceSequence != sequence ||
          !actual.response.appliesToCurrentSource ||
          await a.link(source.entryId) != null ||
          (await b.bundleResponse(source.entryId)).revision != 0) {
        throw StateError(
          'Target reply changed a sibling/master/adoption or lost selected version',
        );
      }
    }
    if (ids.toSet().length != 3) {
      throw StateError('Distinct originals share reply identity');
    }
    stdout.writeln(
      'PASS: two JWT hosts independently respond to unlisted, moved single and range/PERIOD originals with exact component versions, stable retries and no adoption/master participation.',
    );
  } finally {
    final current = await b.getInvitation(source.entryId);
    if (current.dismissedAt == null) {
      await b.dismiss(current.id, current.revision);
    }
  }
}

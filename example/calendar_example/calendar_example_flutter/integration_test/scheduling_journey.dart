import 'dart:async';

import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/event_scheduling_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

import 'event_counter_journey.dart';
import 'organizer_add_journey.dart';

Future<void> _wait(WidgetTester tester, bool Function() ready) async {
  for (var i = 0; i < 150; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump(const Duration(milliseconds: 100));
    if (ready()) return;
  }
  fail('Scheduling UI did not reach expected state');
}

Future<void> _tap(WidgetTester tester, String key) async {
  final finder = find.byKey(Key(key));
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      250,
      scrollable: find.byType(Scrollable).last,
      maxScrolls: 20,
    );
  }
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pump();
  await _wait(
    tester,
    // The app-bar action stays mounted even when a successful operation
    // disables the pressed button or the lazy list scrolls its row away.
    () =>
        tester
            .widget<TextButton>(find.byKey(const Key('scheduling-reload')))
            .onPressed !=
        null,
  );
}

Future<void> runSchedulingJourney(WidgetTester tester, Client client) async {
  final api = client.modules.serverpod_calendar;
  final calendar = (await api.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Synthetic Flutter scheduling',
      availabilityZoneId: 'Etc/UTC',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!;
  cal.CalendarEventContent content(String title) => cal.CalendarEventContent(
    summary: title,
    recurrence: cal.CalendarEventRecurrence(
      rule: cal.CalendarEventRule(
        frequency: cal.CalendarEventFrequency.daily,
        count: 4,
        byDay: [],
        byMonthDay: [],
        byYearDay: [],
        byWeekNo: [],
        byMonth: [],
        byHour: [],
        byMinute: [],
        bySetPosition: [],
      ),
      inclusions: [],
      exclusions: [],
    ),
    timing: cal.CalendarEventTiming(
      kind: cal.CalendarEventTimeKind.date,
      start: cal.CalendarEventCivil(year: 2026, month: 11, day: 2),
    ),
  );
  final receipt = (await api.calendarEvent.create(
    cal.CalendarEventCreateRequest(
      calendarId: calendar.calendarId,
      content: content('Draft'),
    ),
  ))!;
  await api.calendarEvent.changeOccurrence(
    cal.CalendarEventOccurrenceChange(
      eventId: receipt.eventId,
      expectedRevision: 1,
      originalStart: cal.CalendarEventTiming(
        kind: cal.CalendarEventTimeKind.date,
        start: cal.CalendarEventCivil(year: 2026, month: 11, day: 4),
      ),
      action: cal.CalendarEventOccurrenceAction.replaceSingleTiming,
      replacement: cal.CalendarEventTiming(
        kind: cal.CalendarEventTimeKind.date,
        start: cal.CalendarEventCivil(year: 2026, month: 11, day: 5),
      ),
    ),
  );
  final event = await api.calendarEvent.getEvent(
    receipt.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  unawaited(
    Navigator.of(tester.element(find.byType(Scaffold).first)).push<void>(
      MaterialPageRoute(
        builder: (_) => EventSchedulingScreen(client: client, event: event),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await _wait(
    tester,
    () =>
        find.byKey(const Key('scheduling-status')).evaluate().isNotEmpty &&
        find.byType(LinearProgressIndicator).evaluate().isEmpty,
  );
  await tester.enterText(
    find.byKey(const Key('scheduling-summary')),
    'Explicit Flutter invitation',
  );
  await tester.enterText(
    find.byKey(const Key('scheduling-recipients')),
    'mailto:bob@example.invalid',
  );
  await _tap(tester, 'scheduling-publish');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  expect(find.text('Current saved content is published'), findsOneWidget);
  var published = await api.calendarEvent.schedulingStatus(event.id);
  expect(published.eventRevision, 3);
  expect(published.hasLocalChanges, false);
  await api.calendarEvent.changeOccurrence(
    cal.CalendarEventOccurrenceChange(
      eventId: event.id,
      expectedRevision: published.eventRevision,
      originalStart: cal.CalendarEventTiming(
        kind: cal.CalendarEventTimeKind.date,
        start: cal.CalendarEventCivil(year: 2026, month: 11, day: 4),
      ),
      action: cal.CalendarEventOccurrenceAction.clearSingleTiming,
    ),
  );
  await _tap(tester, 'scheduling-reload');
  expect(find.text('Local changes have not been published'), findsOneWidget);
  await _tap(tester, 'scheduling-publish');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  final resetView = await api.calendarEvent.getEvent(
    event.id,
    cal.CalendarEventFieldGroup.values,
  );
  expect(resetView.timingOverrides, isNull);
  published = await api.calendarEvent.schedulingStatus(event.id);
  expect(published.eventRevision, 5);
  expect(published.hasLocalChanges, false);
  await api.calendarEvent.update(
    cal.CalendarEventUpdateRequest(
      eventId: event.id,
      expectedRevision: 5,
      content: content('Local Flutter edit'),
    ),
  );
  await _tap(tester, 'scheduling-reload');
  expect(find.text('Local changes have not been published'), findsOneWidget);
  expect(
    (await api.calendarEvent.schedulingStatus(event.id)).publicationId,
    published.publicationId,
  );
  await _tap(tester, 'scheduling-publish');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  final updated = await api.calendarEvent.schedulingStatus(event.id);
  expect(updated.publicationId, isNot(published.publicationId));
  expect(updated.eventRevision, 7);
  expect(updated.hasLocalChanges, false);
  await api.calendarEvent.update(
    cal.CalendarEventUpdateRequest(
      eventId: event.id,
      expectedRevision: 7,
      content: content('Saved private draft before cancellation'),
    ),
  );
  await _tap(tester, 'scheduling-reload');
  await _tap(tester, 'scheduling-cancel');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  final cancelled = await api.calendarEvent.schedulingStatus(event.id);
  expect(cancelled.method, 'CANCEL');
  expect(cancelled.eventRevision, 9);
  expect(cancelled.hasLocalChanges, true);
  final saved = await api.calendarEvent.getEvent(
    event.id,
    cal.CalendarEventFieldGroup.values,
  );
  expect(saved.summary, 'Saved private draft before cancellation');
  expect(saved.status, cal.CalendarEventStatus.cancelled);
  expect(find.text('Reopen and notify'), findsOneWidget);
  await _tap(tester, 'scheduling-publish');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  final reopened = await api.calendarEvent.schedulingStatus(event.id);
  expect(reopened.method, 'REQUEST');
  expect(reopened.eventRevision, 10);
  expect(reopened.hasLocalChanges, false);
  await api.calendarEvent.changeOccurrence(
    cal.CalendarEventOccurrenceChange(
      eventId: event.id,
      expectedRevision: 10,
      originalStart: cal.CalendarEventTiming(
        kind: cal.CalendarEventTimeKind.date,
        start: cal.CalendarEventCivil(year: 2026, month: 11, day: 3),
      ),
      action: cal.CalendarEventOccurrenceAction.cancelSingle,
    ),
  );
  await _tap(tester, 'scheduling-reload');
  final publishButton = find.byKey(const Key('scheduling-publish'));
  if (publishButton.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      publishButton,
      250,
      scrollable: find.byType(Scrollable).last,
      maxScrolls: 20,
    );
  }
  await tester.ensureVisible(publishButton);
  expect(tester.widget<FilledButton>(publishButton).onPressed, isNotNull);
  final priorPublication = (await api.calendarEvent.schedulingStatus(event.id))
      .publicationId;
  await _tap(tester, 'scheduling-publish');
  expect(find.byKey(const Key('scheduling-error')), findsOneWidget);
  expect(
    (await api.calendarEvent.schedulingStatus(event.id)).publicationId,
    priorPublication,
  );
  await _tap(tester, 'scheduling-reload');
  await _tap(tester, 'scheduling-cancel');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  final withException = await api.calendarEvent.getEvent(
    event.id,
    cal.CalendarEventFieldGroup.values,
  );
  expect(withException.revision, 12);
  expect(withException.status, cal.CalendarEventStatus.cancelled);
  expect(withException.timingOverrides!.singles.any((v) => v.cancelled), true);
  expect(
    withException.timingOverrides!.singles
        .firstWhere((v) => v.cancelled)
        .originalStart
        .start
        .day,
    3,
  );
  await tester.pageBack();
  await tester.pumpAndSettle();

  final extra = (await api.calendarEvent.create(
    cal.CalendarEventCreateRequest(
      calendarId: calendar.calendarId,
      content: content('Instance publication'),
    ),
  ))!;
  await api.calendarEvent.saveAndNotify(
    cal.CalendarSchedulingSaveRequest(
      eventId: extra.eventId,
      expectedRevision: 1,
      commandId: cal.Uuid().v4obj(),
      content: content('Instance publication'),
      recipients: ['mailto:bob@example.invalid'],
    ),
  );
  var delivered = false;
  for (var i = 0; i < 100; i++) {
    final status = await api.calendarEvent.schedulingStatus(extra.eventId);
    if (status.deliveries.every(
      (d) => d.state == cal.CalendarSchedulingDeliveryState.accepted,
    )) {
      delivered = true;
      break;
    }
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
  }
  expect(delivered, true);
  final oldPoint = cal.CalendarEventTiming(
    kind: cal.CalendarEventTimeKind.date,
    start: cal.CalendarEventCivil(year: 2026, month: 11, day: 3),
  );
  final draft = content('Private Flutter historical draft');
  await api.calendarEvent.update(
    cal.CalendarEventUpdateRequest(
      eventId: extra.eventId,
      expectedRevision: 2,
      content: draft.copyWith(
        recurrence: draft.recurrence!.copyWith(exclusions: [oldPoint]),
      ),
    ),
  );
  final extraView = await api.calendarEvent.getEvent(
    extra.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  unawaited(
    Navigator.of(tester.element(find.byType(Scaffold).first)).push<void>(
      MaterialPageRoute(
        builder: (_) => EventSchedulingScreen(client: client, event: extraView),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await _wait(
    tester,
    () =>
        find.byKey(const Key('scheduling-status')).evaluate().isNotEmpty &&
        find.byType(LinearProgressIndicator).evaluate().isEmpty,
  );
  Future<void> original(String date) async {
    final field = find.byKey(const Key('scheduling-original-date'));
    if (field.evaluate().isEmpty) {
      await tester.scrollUntilVisible(
        field,
        250,
        scrollable: find.byType(Scrollable).last,
        maxScrolls: 20,
      );
    }
    await tester.ensureVisible(field);
    await tester.enterText(field, date);
  }

  await original('2026-11-03');
  await _tap(tester, 'scheduling-cancel-occurrence');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  var instance = await api.calendarEvent.schedulingStatus(extra.eventId);
  expect(
    instance.publicationKind,
    cal.CalendarSchedulingPublicationKind.occurrenceCancel,
  );
  expect(instance.originalStart!.start.day, 3);
  expect(instance.hasOccurrenceCancellations, true);
  final historicalView = await api.calendarEvent.getEvent(
    extra.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  expect(historicalView.summary, 'Private Flutter historical draft');
  expect(historicalView.timingOverrides, isNull);
  for (var i = 0; i < 100; i++) {
    instance = await api.calendarEvent.schedulingStatus(extra.eventId);
    if (instance.deliveries.every(
      (d) => d.state == cal.CalendarSchedulingDeliveryState.accepted,
    )) {
      break;
    }
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
  }
  await original('2026-11-04');
  await _tap(tester, 'scheduling-cancel-occurrence');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  final currentView = await api.calendarEvent.getEvent(
    extra.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  expect(
    currentView.timingOverrides!.singles.single.originalStart.start.day,
    4,
  );
  expect(currentView.timingOverrides!.singles.single.cancelled, true);
  final publish = find.byKey(const Key('scheduling-publish'));
  if (publish.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      publish,
      -250,
      scrollable: find.byType(Scrollable).last,
      maxScrolls: 20,
    );
  }
  await tester.ensureVisible(publish);
  expect(tester.widget<FilledButton>(publish).onPressed, isNull);

  Future<void> terminalExtra() async {
    for (var i = 0; i < 100; i++) {
      final view = await api.calendarEvent.schedulingStatus(extra.eventId);
      if (view.deliveries.every(
        (d) => d.state == cal.CalendarSchedulingDeliveryState.accepted,
      )) {
        return;
      }
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
    }
    fail('Prior cancellation/restoration delivery did not become terminal');
  }

  await terminalExtra();
  await original('2026-11-03');
  await _tap(tester, 'scheduling-restore-occurrence');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  var restored = await api.calendarEvent.schedulingStatus(extra.eventId);
  expect(
    restored.publicationKind,
    cal.CalendarSchedulingPublicationKind.occurrenceRestore,
  );
  expect(restored.hasOccurrenceCancellations, true);
  expect(
    (await api.calendarEvent.getEvent(
      extra.eventId,
      cal.CalendarEventFieldGroup.values,
    )).summary,
    'Private Flutter historical draft',
  );
  await terminalExtra();
  await original('2026-11-04');
  await _tap(tester, 'scheduling-restore-occurrence');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  restored = await api.calendarEvent.schedulingStatus(extra.eventId);
  expect(restored.hasOccurrenceCancellations, false);
  var native = await api.calendarEvent.getEvent(
    extra.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  expect(native.timingOverrides, isNull);
  expect(native.recurrence!.exclusions.single.start.day, 3);
  // The historical original remains excluded from the private draft. Restoration
  // must not silently remove that exclusion to make full publication possible.
  await _tap(tester, 'scheduling-publish');
  expect(find.byKey(const Key('scheduling-error')), findsOneWidget);
  native = await api.calendarEvent.getEvent(
    extra.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  await api.calendarEvent.update(
    cal.CalendarEventUpdateRequest(
      eventId: extra.eventId,
      expectedRevision: native.revision,
      content: content('Private Flutter historical draft'),
      replaceRecurrenceDates: true,
    ),
  );
  expect(
    (await api.calendarEvent.getEvent(
      extra.eventId,
      cal.CalendarEventFieldGroup.values,
    )).recurrence!.exclusions,
    isEmpty,
  );
  await _tap(tester, 'scheduling-reload');
  await _tap(tester, 'scheduling-publish');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  final complete = await api.calendarEvent.schedulingStatus(extra.eventId);
  expect(
    complete.publicationKind,
    cal.CalendarSchedulingPublicationKind.request,
  );
  expect(complete.hasLocalChanges, false);
  expect(
    (await api.calendarEvent.getEvent(
      extra.eventId,
      cal.CalendarEventFieldGroup.values,
    )).timingOverrides,
    isNull,
  );
  await terminalExtra();
  await original('2026-11-03');
  await _tap(tester, 'scheduling-cancel-occurrence');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  await terminalExtra();
  await _tap(tester, 'scheduling-cancel');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  await terminalExtra();
  native = await api.calendarEvent.getEvent(
    extra.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  await api.calendarEvent.update(
    cal.CalendarEventUpdateRequest(
      eventId: extra.eventId,
      expectedRevision: native.revision,
      content: content('Private masked reopening draft')
          .copyWith(status: cal.CalendarEventStatus.cancelled),
    ),
  );
  await _tap(tester, 'scheduling-reload');
  await _tap(tester, 'scheduling-reopen-published');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  var projected = await api.calendarEvent.schedulingStatus(extra.eventId);
  expect(projected.usesPublicationExclusions, true);
  expect(projected.hasOccurrenceCancellations, true);
  native = await api.calendarEvent.getEvent(
    extra.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  expect(native.summary, 'Private masked reopening draft');
  expect(native.status, cal.CalendarEventStatus.confirmed);
  expect(native.timingOverrides!.singles.single.cancelled, true);
  expect(native.recurrence!.exclusions, isEmpty);
  await terminalExtra();
  await original('2026-11-03');
  await _tap(tester, 'scheduling-restore-occurrence');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  projected = await api.calendarEvent.schedulingStatus(extra.eventId);
  expect(
    projected.publicationKind,
    cal.CalendarSchedulingPublicationKind.occurrenceRestoreWithMaster,
  );
  expect(projected.hasOccurrenceCancellations, false);
  expect(projected.hasLocalChanges, true);
  await terminalExtra();
  await _tap(tester, 'scheduling-publish');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  projected = await api.calendarEvent.schedulingStatus(extra.eventId);
  expect(projected.usesPublicationExclusions, false);
  expect(projected.hasLocalChanges, false);
  // A fresh ordinary anchor exercises the range control screen separately from
  // the retained single identities in the preceding historical fixtures.
  await tester.pageBack();
  await tester.pumpAndSettle();
  final rangeEvent = (await api.calendarEvent.create(
    cal.CalendarEventCreateRequest(
      calendarId: calendar.calendarId,
      content: content('Flutter range controls'),
    ),
  ))!;
  final rangeView = await api.calendarEvent.getEvent(
    rangeEvent.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  unawaited(
    Navigator.of(tester.element(find.byType(Scaffold).first)).push<void>(
      MaterialPageRoute(
        builder: (_) => EventSchedulingScreen(client: client, event: rangeView),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await _wait(
    tester,
    () =>
        find.byKey(const Key('scheduling-status')).evaluate().isNotEmpty &&
        find.byType(LinearProgressIndicator).evaluate().isEmpty,
  );
  final recipients = find.byKey(const Key('scheduling-recipients'));
  await tester.scrollUntilVisible(
    recipients,
    250,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.enterText(recipients, 'mailto:bob@example.invalid');
  await _tap(tester, 'scheduling-publish');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  cal.UuidValue? exceptionalId;
  Future<void> rangeTerminal([bool exceptional = false]) async {
    for (var i = 0; i < 150; i++) {
      final status = await api.calendarEvent.schedulingStatus(
        exceptional ? exceptionalId! : rangeEvent.eventId,
      );
      if (status.deliveries.every(
        (d) => d.state == cal.CalendarSchedulingDeliveryState.accepted,
      )) {
        return;
      }
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    fail('Range publication delivery did not finish');
  }

  await rangeTerminal();
  await original('2026-11-03');
  for (var cycle = 0; cycle < 2; cycle++) {
    await _tap(tester, 'scheduling-cancel-future');
    expect(find.byKey(const Key('scheduling-error')), findsNothing);
    expect(
      (await api.calendarEvent.schedulingStatus(rangeEvent.eventId))
          .hasPublishedRangeCancellation,
      true,
    );
    await rangeTerminal();
    if (cycle == 0) {
      await _tap(tester, 'scheduling-cancel');
      expect(find.byKey(const Key('scheduling-error')), findsNothing);
      var status = await api.calendarEvent.schedulingStatus(rangeEvent.eventId);
      expect(
        status.publicationKind,
        cal.CalendarSchedulingPublicationKind.seriesCancel,
      );
      expect(status.hasPublishedRangeCancellation, isTrue);
      await rangeTerminal();
      await _tap(tester, 'scheduling-reopen-published');
      expect(find.byKey(const Key('scheduling-error')), findsNothing);
      status = await api.calendarEvent.schedulingStatus(rangeEvent.eventId);
      expect(
        status.publicationKind,
        cal.CalendarSchedulingPublicationKind.seriesReopen,
      );
      expect(status.hasPublishedRangeCancellation, isTrue);
      await rangeTerminal();
    }
    await _tap(tester, 'scheduling-restore-future');
    expect(find.byKey(const Key('scheduling-error')), findsNothing);
    expect(
      (await api.calendarEvent.schedulingStatus(rangeEvent.eventId))
          .hasPublishedRangeCancellation,
      false,
    );
    expect(
      (await api.calendarEvent.getEvent(
        rangeEvent.eventId,
        cal.CalendarEventFieldGroup.values,
      )).timingOverrides,
      isNull,
    );
    await rangeTerminal();
  }
  await tester.pageBack();
  await tester.pumpAndSettle();
  final exceptionalEvent = (await api.calendarEvent.create(
    cal.CalendarEventCreateRequest(
      calendarId: calendar.calendarId,
      content: content('Flutter exceptional range'),
    ),
  ))!;
  exceptionalId = exceptionalEvent.eventId;
  await api.calendarEvent.changeOccurrence(
    cal.CalendarEventOccurrenceChange(
      eventId: exceptionalEvent.eventId,
      expectedRevision: 1,
      originalStart: cal.CalendarEventTiming(
        kind: cal.CalendarEventTimeKind.date,
        start: cal.CalendarEventCivil(year: 2026, month: 11, day: 3),
      ),
      action: cal.CalendarEventOccurrenceAction.replaceSingleTiming,
      replacement: cal.CalendarEventTiming(
        kind: cal.CalendarEventTimeKind.date,
        start: cal.CalendarEventCivil(year: 2026, month: 11, day: 4),
      ),
    ),
  );
  final exceptionalEventView = await api.calendarEvent.getEvent(
    exceptionalEvent.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  unawaited(
    Navigator.of(tester.element(find.byType(Scaffold).first)).push<void>(
      MaterialPageRoute(
        builder: (_) => EventSchedulingScreen(
          client: client,
          event: exceptionalEventView,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await _wait(
    tester,
    () =>
        find.byKey(const Key('scheduling-status')).evaluate().isNotEmpty &&
        find.byType(LinearProgressIndicator).evaluate().isEmpty,
  );
  await tester.enterText(
    find.byKey(const Key('scheduling-recipients')),
    'mailto:bob@example.invalid',
  );
  await _tap(tester, 'scheduling-publish');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  await rangeTerminal(true);
  await original('2026-11-03');
  await _tap(tester, 'scheduling-cancel-future');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  await rangeTerminal(true);
  await _tap(tester, 'scheduling-restore-future');
  expect(find.byKey(const Key('scheduling-error')), findsNothing);
  final exceptionalView = await api.calendarEvent.getEvent(
    exceptionalEvent.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  expect(exceptionalView.timingOverrides!.singles, hasLength(1));
  expect(exceptionalView.timingOverrides!.cancelledFrom, isNull);
  await rangeTerminal(true);
  await tester.pageBack();
  await tester.pumpAndSettle();
  await runEventRefreshJourney(tester, client, calendar.calendarId);
  await runEventCounterJourney(tester, client);
  await runOrganizerAddJourney(tester, client);
  // This profile deliberately has no binding deletion API. The root harness
  // owns and resets this isolated synthetic storage; no cleanup endpoint exists.
}

Future<void> runEventRefreshJourney(
  WidgetTester tester,
  Client client,
  cal.UuidValue calendarId,
) async {
  final api = client.modules.serverpod_calendar.calendarEvent;
  final content = cal.CalendarEventContent(
    summary: 'Synthetic Flutter REFRESH',
    timing: cal.CalendarEventTiming(
      kind: cal.CalendarEventTimeKind.date,
      start: cal.CalendarEventCivil(year: 2026, month: 11, day: 15),
    ),
  );
  final created = (await api.create(
    cal.CalendarEventCreateRequest(calendarId: calendarId, content: content),
  ))!;
  final eventId = created.eventId;
  const attendee = 'mailto:bob@example.invalid';
  final published = await api.saveAndNotify(
    cal.CalendarSchedulingSaveRequest(
      eventId: eventId,
      expectedRevision: 1,
      commandId: cal.Uuid().v4obj(),
      content: content,
      recipients: [attendee],
    ),
  );
  Future<void> waitFor(Future<bool> Function() current) async {
    for (var i = 0; i < 250; i++) {
      if (await current()) return;
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    fail('REFRESH delivery did not finish');
  }

  await waitFor(
    () async =>
        (await api.schedulingStatus(eventId)).deliveries.single.state ==
        cal.CalendarSchedulingDeliveryState.accepted,
  );
  final resend = await client.schedulingDemo.simulateRefresh(
    eventId,
    cal.Uuid().v4obj(),
    attendee,
    null,
  );
  final dismiss = await client.schedulingDemo.simulateRefresh(
    eventId,
    cal.Uuid().v4obj(),
    attendee,
    null,
  );
  final view = await api.getEvent(eventId, cal.CalendarEventFieldGroup.values);
  unawaited(
    Navigator.of(tester.element(find.byType(Scaffold).first)).push<void>(
      MaterialPageRoute(
        builder: (_) => EventSchedulingScreen(client: client, event: view),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await _wait(
    tester,
    () => find
        .byKey(const Key('scheduling-refresh-requests'))
        .evaluate()
        .isNotEmpty,
  );
  await tester.tap(find.byKey(const Key('scheduling-refresh-requests')));
  await tester.pumpAndSettle();
  await _wait(
    tester,
    () =>
        find.byKey(ValueKey('refresh-dismiss-$dismiss')).evaluate().isNotEmpty,
  );
  await tester.tap(find.byKey(ValueKey('refresh-dismiss-$dismiss')));
  await _wait(tester, () => find.text('Dismissed').evaluate().isNotEmpty);
  await tester.tap(find.byKey(ValueKey('refresh-resend-$resend')));
  await waitFor(() async {
    final page = await api.listEventRefresh(eventId, 16, null);
    return page.entries
            .singleWhere((row) => row.requestId == resend)
            .resendState ==
        cal.CalendarSchedulingDeliveryState.accepted;
  });
  expect(
    (await api.schedulingStatus(eventId)).publicationId,
    published.publicationId,
  );
  expect(find.byKey(const Key('refresh-error')), findsNothing);
  await tester.pageBack();
  await tester.pumpAndSettle();
  await tester.pageBack();
  await tester.pumpAndSettle();
}

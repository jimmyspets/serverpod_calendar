import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/event_scheduling_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

Future<void> runOrganizerAddJourney(WidgetTester tester, Client client) async {
  final module = client.modules.serverpod_calendar;
  final api = module.calendarEvent;
  const uuid = cal.Uuid();
  const recipient = 'mailto:bob@example.invalid';
  final collection = (await module.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Organizer ADD ${uuid.v4obj()}',
      availabilityZoneId: 'UTC',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!;
  final content = cal.CalendarEventContent(
    summary: 'Add a synthetic occurrence',
    timing: cal.CalendarEventTiming(
      kind: cal.CalendarEventTimeKind.utc,
      start: cal.CalendarEventCivil(year: 2030, month: 1, day: 1, hour: 9),
      end: cal.CalendarEventCivil(year: 2030, month: 1, day: 1, hour: 10),
    ),
    recurrence: cal.CalendarEventRecurrence(
      inclusions: [],
      exclusions: [],
      rule: const cal.CalendarEventRule(
        frequency: cal.CalendarEventFrequency.daily,
        count: 2,
        byDay: [],
        byMonthDay: [],
        byYearDay: [],
        byWeekNo: [],
        byMonth: [],
        byHour: [],
        byMinute: [],
        bySetPosition: [],
      ),
    ),
  );
  final event = (await api.create(
    cal.CalendarEventCreateRequest(
      calendarId: collection.calendarId,
      content: content,
    ),
  ))!;
  final first = await api.saveAndNotify(
    cal.CalendarSchedulingSaveRequest(
      eventId: event.eventId,
      expectedRevision: 1,
      commandId: uuid.v4obj(),
      content: content,
      recipients: [recipient],
    ),
  );
  await client.schedulingDemo.processSchedulingForDemo(
    event.eventId,
    recipient,
  );
  final detail = await api.getEvent(
    event.eventId,
    cal.CalendarEventFieldGroup.values,
  );
  final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
  Future<void> waitFor(Finder target) async {
    for (var i = 0; i < 150 && target.evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(target, findsOneWidget);
  }

  Future<void> tap(Finder target) async {
    await waitFor(target);
    await tester.ensureVisible(target);
    await tester.pump(const Duration(milliseconds: 300));
    expect(target.hitTestable(), findsOneWidget);
    await tester.tap(target);
    await tester.pump();
  }

  navigator.push(
    MaterialPageRoute<void>(
      builder: (_) => EventSchedulingScreen(client: client, event: detail),
    ),
  );
  await tester.pump();
  await tap(find.byKey(const Key('scheduling-organizer-add')));
  final field = find.byKey(const Key('organizer-add-original'));
  await waitFor(field);
  await tester.enterText(field, '2030-01-09T09:00:00');
  await tap(find.byKey(const Key('send-organizer-add')));
  final active = find.byKey(const Key('organizer-add-active'));
  await waitFor(active);
  expect(tester.widget<Text>(active).data, contains('2030-01-09'));
  expect(
    (await api.schedulingStatus(event.eventId)).publicationId,
    first.publicationId,
  );
  await client.schedulingDemo.processSchedulingForDemo(
    event.eventId,
    recipient,
  );
  await tap(find.text('Reload addition status'));
  await waitFor(find.text('$recipient — accepted'));
  final status = await api.organizerAddStatus(event.eventId);
  final second = await api.saveAndNotify(
    cal.CalendarSchedulingSaveRequest(
      eventId: event.eventId,
      expectedRevision: status.eventRevision,
      commandId: uuid.v4obj(),
      content: content.copyWith(
        recurrence: content.recurrence!.copyWith(
          inclusions: [status.activeOriginal!],
        ),
      ),
      recipients: [recipient],
    ),
  );
  expect(second.publicationId, isNot(first.publicationId));
  await tap(find.text('Reload addition status'));
  await waitFor(
    find.text(
      'Publish the current event and wait for delivery to finish before adding an occurrence.',
    ),
  );
  navigator.pop();
  await tester.pumpAndSettle();
  navigator.pop();
  await tester.pumpAndSettle();
}

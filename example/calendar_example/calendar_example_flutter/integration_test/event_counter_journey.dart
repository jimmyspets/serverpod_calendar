import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/event_scheduling_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

Future<void> runEventCounterJourney(WidgetTester tester, Client client) async {
  final module = client.modules.serverpod_calendar;
  final api = module.calendarEvent;
  const uuid = cal.Uuid();
  final calendar = (await module.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Counterproposal calendar ${uuid.v4obj()}',
      availabilityZoneId: 'UTC',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!;
  final content = cal.CalendarEventContent(
    summary: 'Synthetic counterproposal meeting',
    timing: cal.CalendarEventTiming(
      kind: cal.CalendarEventTimeKind.utc,
      start: cal.CalendarEventCivil(year: 2030, month: 1, day: 2, hour: 9),
      end: cal.CalendarEventCivil(year: 2030, month: 1, day: 2, hour: 10),
    ),
  );
  final eventId = (await api.create(
    cal.CalendarEventCreateRequest(
      calendarId: calendar.calendarId,
      content: content,
    ),
  ))!.eventId;
  const participants = [
    'mailto:bob@example.invalid',
    'mailto:carol@example.invalid',
  ];
  final before = await api.saveAndNotify(
    cal.CalendarSchedulingSaveRequest(
      eventId: eventId,
      expectedRevision: 1,
      commandId: uuid.v4obj(),
      content: content,
      recipients: participants,
    ),
  );
  final declined = await client.schedulingDemo.simulateCounter(
    eventId,
    uuid.v4obj(),
    participants.first,
  );
  final accepted = await client.schedulingDemo.simulateCounter(
    eventId,
    uuid.v4obj(),
    participants.last,
  );
  final detail = await api.getEvent(
    eventId,
    cal.CalendarEventFieldGroup.values,
  );
  final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
  Future<void> waitFor(Finder target) async {
    for (var i = 0; i < 160 && target.evaluate().isEmpty; i++) {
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

  await tester.pump();
  navigator.push(
    MaterialPageRoute<void>(
      builder: (_) => EventSchedulingScreen(client: client, event: detail),
    ),
  );
  await tester.pump();
  await tap(find.byKey(const Key('scheduling-counter-proposals')));
  await tap(find.byKey(ValueKey('source-counter-$declined')));
  final source = find.byKey(const Key('event-counter-source'));
  await waitFor(source);
  expect(
    tester.widget<SelectableText>(source).data,
    contains('METHOD:COUNTER'),
  );
  await tap(
    find.descendant(of: find.byType(AlertDialog), matching: find.text('Close')),
  );
  await tap(find.byKey(ValueKey('decline-counter-$declined')));
  await waitFor(
    find.descendant(
      of: find.byKey(ValueKey('event-counter-$declined')),
      matching: find.text('Decision declined'),
    ),
  );
  final afterDecline = await api.schedulingStatus(eventId);
  expect(afterDecline.publicationId, before.publicationId);
  expect(afterDecline.eventRevision, before.eventRevision);
  await tap(find.byKey(ValueKey('accept-counter-$accepted')));
  await waitFor(
    find.descendant(
      of: find.byKey(ValueKey('event-counter-$accepted')),
      matching: find.text('Decision accepted'),
    ),
  );
  final afterAccept = await api.schedulingStatus(eventId);
  expect(afterAccept.publicationId, isNot(before.publicationId));
  expect(afterAccept.eventRevision, before.eventRevision + 1);
  expect(
    (await api.getEvent(eventId, [
      cal.CalendarEventFieldGroup.timing,
    ])).timing!.start.day,
    15,
  );
  navigator.pop();
  await tester.pumpAndSettle();
  navigator.pop();
  await tester.pumpAndSettle();
}

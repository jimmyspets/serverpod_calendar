import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/attendee_counter_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

Future<void> runInstanceCounterJourney(
  WidgetTester tester,
  Client client, {
  bool accept = false,
}) async {
  final id = cal.UuidValue.fromString(
    accept
        ? const String.fromEnvironment('ACCEPTED_INSTANCE_COUNTER_INVITATION')
        : const String.fromEnvironment('INSTANCE_COUNTER_INVITATION'),
  );
  final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
  navigator.push(
    MaterialPageRoute<void>(
      builder: (_) => AttendeeCounterScreen(client: client, id: id),
    ),
  );
  await tester.pump();
  Future<void> waitFor(Finder target) async {
    for (var i = 0; i < 150 && target.evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(target, findsOneWidget);
  }

  final start = find.byKey(const Key('counter-start'));
  final end = find.byKey(const Key('counter-end'));
  await waitFor(start);
  expect(find.textContaining('Original occurrence'), findsOneWidget);
  await tester.ensureVisible(start);
  await tester.enterText(start, '2030-01-02T14:00:00');
  await tester.ensureVisible(end);
  await tester.enterText(end, '2030-01-02T15:00:00');
  final send = find.byKey(const Key('send-attendee-counter'));
  await tester.ensureVisible(send);
  await tester.pump(const Duration(milliseconds: 300));
  expect(send.hitTestable(), findsOneWidget);
  await tester.tap(send.hitTestable());
  await waitFor(find.text('Delivery queued'));
  final review = await client.modules.serverpod_calendar.calendarInvitation
      .attendeeCounters(id);
  expect(review.proposals.single.timing.start.hour, 14);
  navigator.pop();
  await tester.pumpAndSettle();
}

Future<void> runAttendeeCounterJourney(
  WidgetTester tester,
  Client client,
) async {
  const fixture = String.fromEnvironment('ATTENDEE_COUNTER_REVIEW_ID');
  if (fixture.isEmpty) {
    fail('Attendee counterproposal fixture was not supplied');
  }
  final id = cal.UuidValue.fromString(fixture);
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
      builder: (_) => AttendeeCounterScreen(client: client, id: id),
    ),
  );
  await tester.pump();
  await waitFor(find.text('Declined by organizer'));
  await tap(find.text('View source'));
  final source = find.descendant(
    of: find.byType(AlertDialog),
    matching: find.byType(SelectableText),
  );
  await waitFor(source);
  expect(
    tester.widget<SelectableText>(source).data,
    contains('METHOD:DECLINECOUNTER'),
  );
  expect(
    tester.widget<SelectableText>(source).data,
    contains('METHOD:COUNTER'),
  );
  await tap(
    find.descendant(of: find.byType(AlertDialog), matching: find.text('Close')),
  );
  final start = find.byKey(const Key('counter-start'));
  final end = find.byKey(const Key('counter-end'));
  await tester.ensureVisible(start);
  await tester.enterText(start, '2030-01-15T13:00:00');
  await tester.ensureVisible(end);
  await tester.enterText(end, '2030-01-15T14:00:00');
  await tap(find.byKey(const Key('send-attendee-counter')));
  await waitFor(find.text('Delivery queued'));
  final results = await client.modules.serverpod_calendar.calendarInvitation
      .attendeeCounters(id);
  expect(results.proposals, hasLength(2));
  expect(
    results.proposals.where((item) => item.declinedAt != null),
    hasLength(1),
  );
  expect(
    results.proposals
        .singleWhere((item) => item.declinedAt == null)
        .timing
        .start
        .hour,
    13,
  );
  navigator.pop();
  await tester.pumpAndSettle();
}

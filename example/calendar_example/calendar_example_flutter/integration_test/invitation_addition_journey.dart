import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/invitation_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

Future<void> runInvitationAdditionJourney(
  WidgetTester tester,
  Client client,
) async {
  const uuid = cal.Uuid();
  final module = client.modules.serverpod_calendar;
  final api = module.calendarInvitation;
  final parent = (await module.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Addition calendar ${uuid.v4obj()}',
      availabilityZoneId: 'UTC',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!;
  final master = await client.invitationDemo.simulateRecurring(
    uuid.v4obj(),
    uuid.v4obj(),
    0,
    'Synthetic series with an addition',
  );
  final adopted = await api.adopt(
    cal.CalendarInvitationAdoptionRequest(
      invitationId: master.entryId,
      sourceId: master.sourceId,
      expectedRevision: master.entryRevision,
      calendarId: parent.calendarId,
      expectedCalendarRevision: parent.revision,
    ),
  );
  Future<cal.CalendarEventView> readEvent() => module.calendarEvent.getEvent(
    adopted.eventId,
    [cal.CalendarEventFieldGroup.timing],
  );
  final accepted = await readEvent();
  final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
  Future<void> waitFor(Finder target) async {
    for (var retry = 0; retry < 150 && target.evaluate().isEmpty; retry++) {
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
    await tester.pumpAndSettle();
    expect(target.hitTestable(), findsOneWidget);
    await tester.tap(target);
    await tester.pump();
  }

  try {
    final received = await client.invitationDemo.simulateAddition(
      master.entryId,
      uuid.v4obj(),
      1,
    );
    expect(
      (await readEvent()).revision,
      accepted.revision,
    );
    navigator.push(
      MaterialPageRoute<void>(builder: (_) => InvitationScreen(client: client)),
    );
    await tester.pumpAndSettle();
    await tap(find.byKey(const Key('invitation-additions')));
    final apply = find.byKey(
      ValueKey('apply-invitation-addition-${received.noticeId}'),
    );
    await waitFor(apply);
    expect(find.text('Synthetic series with an addition'), findsOneWidget);
    await tap(apply);
    await waitFor(find.byKey(const Key('invitation-addition-applied')));
    final resulting = await readEvent();
    expect(resulting.revision, accepted.revision + 1);
    expect(resulting.recurrence!.inclusions.single.start.day, 7);
    expect(await api.additions(null), isEmpty);
    navigator.pop();
    await tester.pumpAndSettle();
    navigator.pop();
    await tester.pumpAndSettle();
  } finally {
    final event = await readEvent();
    await module.calendarEvent.deleteEvent(event.id, event.revision);
    await module.calendar.delete(parent.calendarId, parent.revision);
  }
}

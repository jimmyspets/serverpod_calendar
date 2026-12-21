import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/attendee_refresh_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

Future<void> runRecurringRefreshJourney(
  WidgetTester tester,
  Client client, {
  bool instance = false,
}) async {
  final fixture = instance
      ? const String.fromEnvironment('INSTANCE_REFRESH_INVITATION')
      : const String.fromEnvironment('RECURRING_REFRESH_INVITATION');
  final invitation = cal.UuidValue.fromString(fixture);
  final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
  navigator.push(
    MaterialPageRoute<void>(
      builder: (_) => AttendeeRefreshScreen(client: client, id: invitation),
    ),
  );
  await tester.pump();
  Future<void> waitFor(bool Function() ready) async {
    for (var i = 0; i < 150 && !ready(); i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(ready(), isTrue);
  }

  final send = find.byKey(const Key('send-attendee-refresh'));
  await waitFor(
    () =>
        send.evaluate().isNotEmpty &&
        tester.widget<FilledButton>(send).onPressed != null,
  );
  if (instance) {
    expect(find.textContaining('Original occurrence'), findsOneWidget);
  }
  await tester.ensureVisible(send);
  await tester.pump(const Duration(milliseconds: 200));
  await tester.tap(send);
  await waitFor(() => find.text('Delivery queued').evaluate().isNotEmpty);
  final status = await client.modules.serverpod_calendar.calendarInvitation
      .attendeeRefresh(invitation);
  expect(status.deliveryId, isNotNull);
  expect(
    status.state,
    isIn([
      cal.CalendarInvitationResponseDeliveryState.queued,
      cal.CalendarInvitationResponseDeliveryState.claimed,
      cal.CalendarInvitationResponseDeliveryState.retrying,
      cal.CalendarInvitationResponseDeliveryState.accepted,
    ]),
  );
  if (status.state != cal.CalendarInvitationResponseDeliveryState.accepted) {
    expect(status.canRequest, isFalse);
  }
  navigator.pop();
  await tester.pumpAndSettle();
}

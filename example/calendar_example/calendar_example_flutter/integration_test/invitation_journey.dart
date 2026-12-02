import 'recurring_occurrence_response_journey.dart';
import 'bundle_occurrence_response_journey.dart';
import 'invitation_cancellation_application_journey.dart';
import 'invitation_adoption_journey.dart';
import 'invitation_addition_journey.dart';
import 'invitation_response_journey.dart';
import 'instance_invitation_journey.dart';
import 'range_invitation_journey.dart';
import 'instance_invitation_application_journey.dart';
import 'range_invitation_application_journey.dart';

import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/invitation_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

Future<void> runInvitationJourney(WidgetTester tester, Client client) async {
  final api = client.modules.serverpod_calendar.calendarInvitation;
  final id = const cal.Uuid().v4obj(), command = const cal.Uuid().v4obj();
  final receipt = await client.invitationDemo.simulate(
    id,
    command,
    null,
    'Synthetic invitation review',
  );
  final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
  final card = find.byKey(ValueKey('invitation-${receipt.entryId}'));
  final inboxList = find
      .descendant(
        of: find.byType(InvitationScreen),
        matching: find.byType(Scrollable),
      )
      .first;
  Future<void> loaded() async {
    for (var n = 0; n < 150; n++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byType(LinearProgressIndicator).evaluate().isEmpty) break;
    }
    expect(find.byType(LinearProgressIndicator), findsNothing);
  }

  Future<void> tap(Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    expect(target.hitTestable(), findsOneWidget);
    await tester.tap(target.hitTestable());
    await tester.pump();
    await loaded();
  }

  Future<void> showCard() async {
    if (card.evaluate().isEmpty) {
      tester.state<ScrollableState>(inboxList).position.jumpTo(0);
      await tester.pump();
      await tester.scrollUntilVisible(card, 240, scrollable: inboxList);
    }
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
  }

  try {
    navigator.push(
      MaterialPageRoute<void>(builder: (_) => InvitationScreen(client: client)),
    );
    await tester.pumpAndSettle();
    await loaded();
    final visibleInvitations = await api.list();
    expect(
      visibleInvitations.any((entry) => entry.id == receipt.entryId),
      isTrue,
    );
    await showCard();
    expect(card, findsOneWidget);
    expect(find.text('Synthetic invitation review'), findsOneWidget);
    expect(
      find.byKey(ValueKey('invitation-add-${receipt.entryId}')),
      findsOneWidget,
    );
    await tap(find.byKey(ValueKey('invitation-refresh-${receipt.entryId}')));
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('Request current invitation'),
      ),
      findsOneWidget,
    );
    await tap(find.byKey(const Key('send-attendee-refresh')));
    final refresh = await api.attendeeRefresh(receipt.entryId);
    expect(refresh.deliveryId, isNotNull);
    expect(refresh.state, isNotNull);
    expect(
      (await api.getInvitation(receipt.entryId)).revision,
      receipt.entryRevision,
    );
    navigator.pop();
    await tester.pumpAndSettle();
    await tap(find.byKey(ValueKey('invitation-source-${receipt.entryId}')));
    await tap(find.byKey(ValueKey('invitation-history-${receipt.sourceId}')));
    final document = tester
        .widget<SelectableText>(find.byKey(const Key('invitation-document')))
        .data!;
    expect(document, contains('METHOD:REQUEST'));
    expect(document, isNot(contains('SEQUENCE:')));
    navigator.pop();
    await tester.pumpAndSettle();
    await client.invitationDemo.simulate(
      id,
      const cal.Uuid().v4obj(),
      1,
      'Updated invitation review',
    );
    await tap(find.byKey(ValueKey('invitation-dismiss-${receipt.entryId}')));
    expect(find.byKey(const Key('invitation-error')), findsOneWidget);
    expect((await api.getInvitation(receipt.entryId)).dismissedAt, isNull);
    await tap(find.byKey(const Key('invitations-refresh')));
    expect(find.byKey(const Key('invitation-error')), findsNothing);
    expect(find.text('Updated invitation review'), findsOneWidget);
    await tap(find.byKey(ValueKey('invitation-cancel-${receipt.entryId}')));
    final cancellation = await api.getInvitation(receipt.entryId);
    expect(
      cancellation.kind,
      cal.CalendarInvitationSourceKind.meetingCancellation,
    );
    expect(cancellation.timing, isNull);
    expect(find.byKey(const Key('invitation-error')), findsNothing);
    await showCard();
    for (final text in [
      'Meeting cancellation notice',
      'No start time supplied.',
      'Review only. The calendar event is unchanged.',
    ]) {
      expect(
        find.descendant(of: card, matching: find.text(text)),
        findsOneWidget,
      );
    }
    await tap(find.byKey(ValueKey('invitation-refresh-${receipt.entryId}')));
    expect(
      tester
          .widget<FilledButton>(find.byKey(const Key('send-attendee-refresh')))
          .onPressed,
      isNull,
    );
    navigator.pop();
    await tester.pumpAndSettle();
    await tap(find.byKey(ValueKey('invitation-source-${receipt.entryId}')));
    await tap(
      find.byKey(ValueKey('invitation-history-${cancellation.sourceId}')),
    );
    expect(
      tester
          .widget<SelectableText>(find.byKey(const Key('invitation-document')))
          .data,
      contains('METHOD:CANCEL'),
    );
    navigator.pop();
    await tester.pumpAndSettle();
    await tap(find.byKey(ValueKey('invitation-dismiss-${receipt.entryId}')));
    expect(find.byKey(ValueKey('invitation-${receipt.entryId}')), findsNothing);
    final retained = await client.invitationDemo.simulate(
      id,
      command,
      null,
      'Synthetic invitation review',
    );
    expect(retained.id, receipt.id);
    expect((await api.getInvitation(receipt.entryId)).dismissedAt, isNotNull);
    navigator.pop();
    await tester.pumpAndSettle();
  } finally {
    final current = await api.getInvitation(receipt.entryId);
    if (current.dismissedAt == null) {
      await api.dismiss(current.id, current.revision);
    }
  }
  if (const bool.fromEnvironment('ATTENDEE_REFRESH_ONLY')) return;
  await runInvitationAdditionJourney(tester, client);
  await runInvitationAdoptionJourney(tester, client);
  await runInvitationCancellationApplicationJourney(tester, client);
  await runInvitationResponseJourney(tester, client);
  await runInvitationAdoptionJourney(tester, client, recurring: true);
  await runInvitationAdoptionJourney(
    tester,
    client,
    recurring: true,
    bundle: true,
  );
  await runInvitationCancellationApplicationJourney(
    tester,
    client,
    recurring: true,
  );
  await runInvitationResponseJourney(tester, client, recurring: true);
  await runInvitationResponseJourney(tester, client, instance: true);
  await runInvitationResponseJourney(tester, client, bundleMaster: true);
  await runBundleOccurrenceResponseJourney(tester, client);
  await runRecurringOccurrenceResponseJourney(tester, client);
  await runInstanceInvitationJourney(tester, client);
  await runRangeInvitationJourney(tester, client);
  await runInstanceInvitationApplicationJourney(tester, client);
  await runRangeInvitationApplicationJourney(tester, client);
}

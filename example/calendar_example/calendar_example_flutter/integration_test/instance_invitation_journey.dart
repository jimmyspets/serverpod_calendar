import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/invitation_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

Future<void> runInstanceInvitationJourney(
  WidgetTester tester,
  Client client,
) async {
  final id = const cal.Uuid().v4obj();
  final master = await client.invitationDemo.simulateRecurring(
    id,
    const cal.Uuid().v4obj(),
    null,
    'Instance journey basis',
  );
  cal.CalendarInvitationView? instance;
  final api = client.modules.serverpod_calendar.calendarInvitation;
  final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
  Future<void> loaded() async {
    for (var i = 0; i < 150; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byType(LinearProgressIndicator).evaluate().isEmpty) break;
    }
    expect(find.byType(LinearProgressIndicator), findsNothing);
  }

  Future<void> reveal(Finder target) async {
    await tester.pumpAndSettle();
    if (target.evaluate().isEmpty) {
      final scrollable = find.byType(Scrollable).last;
      expect(scrollable, findsOneWidget);
      final position = tester.state<ScrollableState>(scrollable).position;
      position.jumpTo(position.minScrollExtent);
      await tester.pump();
      for (var step = 0; step < 30 && target.evaluate().isEmpty; step++) {
        if (position.pixels >= position.maxScrollExtent) break;
        position.jumpTo(
          (position.pixels + 240).clamp(
            position.minScrollExtent,
            position.maxScrollExtent,
          ),
        );
        await tester.pump();
      }
    }
    expect(target, findsOneWidget);
    await tester.ensureVisible(target);
  }

  Future<void> tap(Finder target) async {
    await reveal(target);
    await tester.pumpAndSettle();
    expect(target.hitTestable(), findsOneWidget);
    await tester.tap(target.hitTestable());
    await tester.pumpAndSettle();
    await loaded();
  }

  try {
    navigator.push(
      MaterialPageRoute<void>(builder: (_) => InvitationScreen(client: client)),
    );
    await tester.pumpAndSettle();
    await loaded();
    await tap(find.byKey(ValueKey('invitation-instance-${master.entryId}')));
    final uid = (await api.getInvitation(master.entryId)).uid;
    instance = (await api.list()).singleWhere(
      (v) => v.uid == uid && v.originalStart != null,
    );
    final card = find.byKey(ValueKey('invitation-${instance.id}'));
    await reveal(card);
    expect(
      find.descendant(
        of: card,
        matching: find.text('Unapplied occurrence update'),
      ),
      findsOneWidget,
    );
    expect(
      find.byKey(ValueKey('invitation-response-${instance.id}')),
      findsOneWidget,
    );
    expect((await api.response(instance.id)).canSend, isFalse);
    final response = await api.recurringOccurrenceResponse(
      instance.id,
      instance.originalStart!,
    );
    expect(response.canSend, isTrue);
    expect(response.originalStart.start.day, 5);
    expect(find.byKey(ValueKey('invitation-add-${instance.id}')), findsNothing);
    await tap(find.byKey(ValueKey('invitation-source-${instance.id}')));
    expect(find.text('Private invitation source'), findsOneWidget);
    expect(find.byKey(const Key('invitation-source-error')), findsNothing);
    await tap(find.byKey(ValueKey('invitation-history-${instance.sourceId}')));
    expect(
      tester
          .widget<SelectableText>(find.byKey(const Key('invitation-document')))
          .data,
      contains('RECURRENCE-ID:20300105T090000Z'),
    );
    navigator.pop();
    await tester.pumpAndSettle();
    await tap(find.byKey(ValueKey('invitation-instance-${instance.id}')));
    await reveal(card);
    expect(
      find.descendant(
        of: card,
        matching: find.text('Unapplied occurrence cancellation'),
      ),
      findsOneWidget,
    );
    final current = await api.getInvitation(instance.id);
    expect(current.timing, isNull);
    expect(current.originalStart!.start.day, 5);
    await tap(find.byKey(ValueKey('invitation-dismiss-${instance.id}')));
    for (var i = 0; i < 150 && card.evaluate().isNotEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(card, findsNothing);
    expect((await api.getInvitation(instance.id)).dismissedAt, isNotNull);
    expect((await api.getInvitation(master.entryId)).revision, 1);
    navigator.pop();
    await tester.pumpAndSettle();
  } finally {
    for (final entry in [master.entryId, if (instance != null) instance.id]) {
      final current = await api.getInvitation(entry);
      if (current.dismissedAt == null) {
        await api.dismiss(entry, current.revision);
      }
    }
  }
}

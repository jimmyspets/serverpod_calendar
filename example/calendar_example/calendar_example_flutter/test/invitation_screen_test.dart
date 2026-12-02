import 'dart:async';

import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/invitation_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

void main() {
  testWidgets('a scrolled inbox keeps stale-dismiss feedback visible', (
    tester,
  ) async {
    final client = _InboxClient();
    addTearDown(client.close);
    await tester.pumpWidget(
      MaterialApp(home: InvitationScreen(client: client)),
    );
    await tester.pumpAndSettle();

    final entry = client.entries.last;
    final dismiss = find.byKey(ValueKey('invitation-dismiss-${entry.id}'));
    await tester.scrollUntilVisible(dismiss, 320, maxScrolls: 30);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const Key('invitation-simulate')).hitTestable(),
      findsNothing,
    );

    await tester.tap(dismiss);
    await tester.pump();
    expect(find.byType(LinearProgressIndicator).hitTestable(), findsOneWidget);
    expect(client.dismissedRevision, entry.revision);

    client.entries[client.entries.length - 1] = entry.copyWith(
      revision: 2,
      summary: 'Updated synthetic invitation',
    );
    client.dismissal.completeError(
      cal.CalendarException(
        code: cal.CalendarFailureCode.staleRevision,
        message: 'The invitation changed. Refresh and try again.',
      ),
    );
    await tester.pumpAndSettle();
    final error = find.byKey(const Key('invitation-error'));
    expect(error.hitTestable(), findsOneWidget);
    expect(
      tester.widget<Text>(error).data,
      'The invitation changed. Refresh and try again.',
    );
    expect(find.text('Updated synthetic invitation'), findsNothing);

    await tester.tap(find.byKey(const Key('invitations-refresh')));
    await tester.pumpAndSettle();
    expect(error, findsNothing);
    expect(client.loads, 2);
    expect(find.text('Updated synthetic invitation'), findsOneWidget);
  });
}

class _InboxClient extends Client {
  _InboxClient() : super('http://localhost/');

  final entries = List.generate(
    12,
    (index) => cal.CalendarInvitationView(
      id: const cal.Uuid().v4obj(),
      revision: 1,
      uid: 'synthetic-invitation-$index',
      organizer: 'mailto:organizer@example.test',
      stamp: DateTime.utc(2026, 12, 2),
      summary: 'Synthetic invitation $index',
    ),
  );
  final dismissal = Completer<Never>();
  int? dismissedRevision;
  int loads = 0;

  @override
  Future<T> callServerEndpoint<T>(
    String endpoint,
    String method,
    Map<String, dynamic> args, {
    bool authenticated = true,
  }) async {
    expect(endpoint, 'serverpod_calendar.calendarInvitation');
    switch (method) {
      case 'list':
        loads++;
        return List.of(entries) as T;
      case 'dismiss':
        dismissedRevision = args['expectedRevision'] as int;
        return await dismissal.future;
      default:
        throw StateError('Unexpected invitation method: $method');
    }
  }
}

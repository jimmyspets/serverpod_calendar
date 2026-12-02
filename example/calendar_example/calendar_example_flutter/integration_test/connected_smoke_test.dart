import 'incoming_publications_journey.dart';
import 'information_publication_journey.dart';
import 'subject_free_busy_export_journey.dart';
import 'free_busy_exchange_journey.dart';
import 'occurrence_query_journey.dart';
import 'native_future_journey.dart';
import 'invitation_journey.dart';
import 'item_category_search_journey.dart';
import 'item_text_metadata_journey.dart';
import 'event_descriptive_journey.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'feed_journey.dart';
import 'scheduling_journey.dart';
import 'attendee_counter_journey.dart';
import 'recurring_refresh_journey.dart';
import 'attendee_reply_journey.dart';

import 'package:calendar_example_flutter/personal_alarm_screen.dart';
import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:calendar_example_flutter/main.dart';
import 'package:flutter/foundation.dart' show debugPrintSynchronously;
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('real host sign-in, generated module calls and sign-out', (
    tester,
  ) async {
    final elapsed = Stopwatch()..start();
    void begin(String phase) => debugPrintSynchronously(
      'Connected browser [${elapsed.elapsed.inSeconds}s] $phase',
    );

    begin('Sign in and verify the host');
    final label = 'Flutter ${DateTime.now().microsecondsSinceEpoch}';
    final renamedLabel = '$label renamed';
    const password = String.fromEnvironment('DEMO_PASSWORD');
    expect(
      password,
      isNotEmpty,
      reason: 'Pass --dart-define-from-file=.local/test_defines.json',
    );
    final client = Client(
      const String.fromEnvironment(
        'API_URL',
        defaultValue: 'http://localhost:18180/',
      ),
    )..authSessionManager = FlutterAuthSessionManager();
    addTearDown(client.close);
    await tester.pumpWidget(CalendarExampleApp(client: client));
    await tester.enterText(
      find.byKey(const Key('email')),
      const String.fromEnvironment('DEMO_EMAIL'),
    );
    await tester.enterText(find.byKey(const Key('password')), password);
    await tester.tap(find.byKey(const Key('sign-in')));
    await _waitFor(tester, find.byKey(const Key('check')));
    await tester.tap(find.byKey(const Key('check')));
    await _waitFor(tester, find.byKey(const Key('result')));
    expect(
      find.textContaining('Connected: host, calendar and notifications'),
      findsOneWidget,
    );
    begin('Calendar editing and pagination');
    await _tap(tester, 'open-calendars');
    await _tap(tester, 'calendar-create');
    await tester.enterText(
      find.byKey(const Key('calendar-name')),
      label,
    );
    await tester.enterText(
      find.byKey(const Key('calendar-description')),
      '  Native notes\n',
    );
    await tester.enterText(find.byKey(const Key('calendar-color')), '#a0b1c2');
    await _tap(tester, 'calendar-submit-create');
    await _waitFor(tester, find.byKey(const Key('calendar-refresh')));
    await _idle(tester);
    final createdCalendar = await _findCalendar(client, label);
    await _openCalendarRow(tester, createdCalendar.id, label);
    final protocolUid = find.byKey(const Key('calendar-protocol-uid'));
    await _waitFor(tester, protocolUid);
    final initialProtocolLabel = tester
        .widget<SelectableText>(protocolUid)
        .data!;
    expect(find.byKey(const Key('calendar-protocol-modified')), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('calendar-name')),
      renamedLabel,
    );
    await _tap(tester, 'calendar-save-name');
    await tester.enterText(find.byKey(const Key('calendar-zone')), 'UTC');
    await _tap(tester, 'calendar-save-settings');
    expect(find.text('UTC'), findsOneWidget);
    expect(find.text('#A0B1C2'), findsOneWidget);
    await _tap(tester, 'protocol-name-add');
    await tester.enterText(
      find.byKey(const Key('protocol-name-language-0')),
      'sv',
    );
    await tester.enterText(
      find.byKey(const Key('protocol-name-value-0')),
      'Protocol Swedish',
    );
    await _tap(tester, 'protocol-copy-name');
    await _tap(tester, 'protocol-copy-description');
    await tester.enterText(find.byKey(const Key('protocol-color')), 'red');
    await _tap(tester, 'protocol-save');
    final calendar = await _findCalendar(client, renamedLabel);
    expect(calendar.id, createdCalendar.id);
    expect(
      'Protocol UID: ${calendar.protocolIdentity!.uid}',
      initialProtocolLabel,
    );
    expect(calendar.protocolIdentity!.uid, isNot(calendar.id.toString()));
    expect(calendar.protocolIdentity!.lastModified.isUtc, isTrue);
    expect(calendar.protocolIdentity!.lastModified.millisecond, 0);
    expect(calendar.protocolIdentity!.lastModified.microsecond, 0);
    expect(calendar.protocolMetadata!.names.length, 2);
    expect(calendar.protocolMetadata!.names.first.value, renamedLabel);
    expect(calendar.protocolMetadata!.names.last.value, 'Protocol Swedish');
    expect(calendar.protocolMetadata!.names.last.language, 'sv');
    expect(
      calendar.protocolMetadata!.descriptions.single.value,
      '  Native notes\n',
    );
    expect(calendar.protocolMetadata!.color, 'red');
    expect(calendar.color, '#A0B1C2');
    // Another native edit must retain saved protocol text and color.
    await tester.enterText(
      find.byKey(const Key('calendar-description')),
      'Changed native description',
    );
    await _tap(tester, 'calendar-save-name');
    final retained = await client.modules.serverpod_calendar.calendar
        .getCalendar(calendar.id, cal.CalendarFieldGroup.values);
    expect(retained.description, 'Changed native description');
    expect(
      retained.protocolMetadata!.descriptions.single.value,
      '  Native notes\n',
    );
    await client.modules.serverpod_calendar.calendar.updateProtocolMetadata(
      cal.CalendarProtocolMetadataUpdateRequest(
        calendarId: calendar.id,
        expectedRevision: retained.revision,
        metadata: cal.CalendarProtocolMetadata(
          names: retained.protocolMetadata!.names,
          descriptions: [cal.CalendarTextVariant(value: 'External change')],
          color: 'blue',
        ),
      ),
    );
    await tester.enterText(
      find.byKey(const Key('calendar-description')),
      'Stale draft',
    );
    await _tap(tester, 'calendar-save-name');
    expect(find.byKey(const Key('calendar-error')), findsOneWidget);
    final afterConflict = await client.modules.serverpod_calendar.calendar
        .getCalendar(calendar.id, cal.CalendarFieldGroup.values);
    expect(afterConflict.description, 'Changed native description');
    expect(
      afterConflict.protocolMetadata!.descriptions.single.value,
      'External change',
    );
    await _tap(tester, 'calendar-reload');
    expect(find.text('External change'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('metadata-url')),
      'https://example.invalid/calendar',
    );
    await _tap(tester, 'metadata-category-add');
    await tester.enterText(
      find.byKey(const Key('metadata-category-value-0')),
      'Work',
    );
    await tester.enterText(
      find.byKey(const Key('metadata-category-language-0')),
      'sv',
    );
    await _tap(tester, 'metadata-image-add');
    await tester.enterText(
      find.byKey(const Key('metadata-image-uri-0')),
      'https://example.invalid/image.png',
    );
    await tester.enterText(
      find.byKey(const Key('metadata-image-display-0')),
      'BADGE,X-PRIVATE',
    );
    await tester.enterText(
      find.byKey(const Key('metadata-image-type-0')),
      'image/png',
    );
    await _tap(tester, 'metadata-refresh-enabled');
    await tester.enterText(
      find.byKey(const Key('metadata-refresh-hours')),
      '24',
    );
    await _tap(tester, 'metadata-save');
    final links = await client.modules.serverpod_calendar.calendar.getCalendar(
      calendar.id,
      cal.CalendarFieldGroup.values,
    );
    expect(links.supplementalMetadata!.url, 'https://example.invalid/calendar');
    expect(links.supplementalMetadata!.refreshHint!.days, 0);
    expect(links.supplementalMetadata!.refreshHint!.hours, 24);
    expect(links.supplementalMetadata!.images.single.display, [
      'BADGE',
      'X-PRIVATE',
    ]);
    expect(
      links.protocolMetadata!.descriptions.single.value,
      'External change',
    );
    await tester.pageBack();
    await _idle(tester);
    // A row opened from a later page leaves the collection scrolled down.
    // Return to its real filters before editing them.
    await tester.pumpAndSettle();
    final calendarListScroll = find
        .descendant(
          of: find.byType(ListView).first,
          matching: find.byType(Scrollable),
        )
        .first;
    tester.state<ScrollableState>(calendarListScroll).position.jumpTo(0);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('calendar-category-search')),
      'Work',
    );
    await tester.enterText(
      find.byKey(const Key('calendar-category-language')),
      'SV',
    );
    await _tap(tester, 'calendar-category-apply');
    expect(find.text(renamedLabel), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('calendar-category-search')),
      'work',
    );
    await _tap(tester, 'calendar-category-apply');
    expect(find.text(renamedLabel), findsNothing);
    await tester.enterText(
      find.byKey(const Key('calendar-category-search')),
      '',
    );
    await tester.enterText(
      find.byKey(const Key('calendar-category-language')),
      '',
    );
    await _tap(tester, 'calendar-category-apply');
    // Unfiltered results may span pages or lie outside the visible list.
    // Reopen through the already-verified exact filter instead of assuming
    // this UUID sorts into the first unfiltered page.
    await tester.enterText(
      find.byKey(const Key('calendar-category-search')),
      'Work',
    );
    await tester.enterText(
      find.byKey(const Key('calendar-category-language')),
      'SV',
    );
    await _tap(tester, 'calendar-category-apply');
    await tester.ensureVisible(find.text(renamedLabel));
    await tester.tap(find.text(renamedLabel));
    await _idle(tester);
    await _tap(tester, 'calendar-events');
    begin('Event editing and recurrence');
    await _tap(tester, 'event-create');
    await _tap(tester, 'event-end-form-omitted');
    await tester.tap(find.text('duration').last);
    await _idle(tester);
    await tester.enterText(
      find.byKey(const Key('event-duration-2')),
      'invalid',
    );
    await _tap(tester, 'event-end-form-duration');
    await tester.tap(find.text('omitted').last);
    await _idle(tester);
    await _tap(tester, 'event-save');
    await _waitFor(tester, find.text('Untitled event'));
    final events = client.modules.serverpod_calendar.calendarEvent;
    final event = (await events.list(
      calendar.id,
      pageSize: 10,
      fieldGroups: cal.CalendarEventFieldGroup.values,
    )).events.single;
    expect(event.summary, isNull);
    await tester.tap(find.text('Untitled event'));
    await _idle(tester);
    await tester.enterText(
      find.byKey(const Key('event-summary')),
      'Local draft',
    );
    await events.update(
      cal.CalendarEventUpdateRequest(
        eventId: event.id,
        expectedRevision: 1,
        replaceTextParameters: true,
        content: cal.CalendarEventContent(
          summary: 'External event',
          textParameters: cal.CalendarEventTextParameters(
            summary: cal.CalendarTextParameters(
              language: 'sv',
              alternativeUri: 'cid:synthetic@example.invalid',
            ),
          ),
          timing: event.timing!,
        ),
      ),
    );
    await _tap(tester, 'event-save');
    expect(find.byKey(const Key('event-error')), findsOneWidget);
    expect(
      (await events.getEvent(
        event.id,
        cal.CalendarEventFieldGroup.values,
      )).summary,
      'External event',
    );
    await _tap(tester, 'event-reload');
    final summaryField = find.byKey(const Key('event-summary'));
    await _enabledField(tester, summaryField);
    expect(
      tester.widget<TextField>(summaryField).controller!.text,
      'External event',
    );
    final eventLabel = '$renamedLabel event';
    await tester.ensureVisible(summaryField);
    await tester.tap(summaryField);
    await _idle(tester);
    await tester.enterText(summaryField, eventLabel);
    await tester.pump();
    expect(tester.widget<TextField>(summaryField).controller!.text, eventLabel);
    await _tap(tester, 'event-save');
    await _enabledField(tester, summaryField);
    expect(
      (await events.getEvent(
        event.id,
        cal.CalendarEventFieldGroup.values,
      )).summary,
      eventLabel,
    );
    final annotated = await events.getEvent(
      event.id,
      cal.CalendarEventFieldGroup.values,
    );
    expect(annotated.textParameters!.summary!.language, 'sv');
    expect(annotated.protocolVersion!.sequence, 2);
    expect(find.textContaining('annotations are retained'), findsOneWidget);
    await _tap(tester, 'event-clear-parameters');
    await _tap(tester, 'event-save');
    await _enabledField(tester, summaryField);
    expect(
      (await events.getEvent(
        event.id,
        cal.CalendarEventFieldGroup.values,
      )).textParameters?.summary,
      isNull,
    );
    // Persist recurrence through Flutter and preview through the real endpoint.
    await tester.enterText(find.byKey(const Key('event-start')), '2026-03-29');
    await _tap(tester, 'event-frequency-none');
    await tester.tap(find.text('daily').last);
    await _idle(tester);
    await tester.ensureVisible(find.byKey(const Key('event-rule-count')));
    await tester.enterText(find.byKey(const Key('event-rule-count')), '3');
    await tester.ensureVisible(find.byKey(const Key('event-inclusions')));
    await tester.enterText(
      find.byKey(const Key('event-inclusions')),
      '2026-03-27',
    );
    await tester.ensureVisible(find.byKey(const Key('event-exclusions')));
    await tester.enterText(
      find.byKey(const Key('event-exclusions')),
      '2026-03-30',
    );
    await _tap(tester, 'event-save');
    await _tap(tester, 'event-preview');
    await tester.enterText(find.byKey(const Key('preview-from')), '2026-03-01');
    await tester.enterText(
      find.byKey(const Key('preview-until')),
      '2026-04-01',
    );
    await _tap(tester, 'preview-load');
    await _waitFor(tester, find.text('3 occurrences'));
    expect(find.text('2026-03-27'), findsOneWidget);
    expect(find.text('2026-03-29'), findsOneWidget);
    expect(find.text('2026-03-31'), findsOneWidget);
    // Use the supported simulated keyboard for dialogs and later source editors.
    tester.testTextInput.register();
    addTearDown(tester.testTextInput.unregister);
    await _tap(tester, 'event-content-2026-03-29T00:00:00');
    await _tap(tester, 'event-content-action-summary');
    await tester.tap(find.text('Set own value').last);
    await _idle(tester);
    await tester.enterText(
      find.byKey(const Key('event-content-value-summary')),
      'Occurrence title',
    );
    await _tap(tester, 'event-content-save');
    await _showOccurrence(
      tester,
      find.textContaining('Summary: Occurrence title'),
    );
    await _waitFor(tester, find.textContaining('Summary: Occurrence title'));
    final contentSaved = await events.getEvent(
      event.id,
      cal.CalendarEventFieldGroup.values,
    );
    expect(contentSaved.timingOverrides!.singles.single.replacement, isNull);
    expect(
      contentSaved.timingOverrides!.singles.single.contentOverrides!.summary,
      'Occurrence title',
    );
    await _tap(tester, 'event-content-2026-03-29T00:00:00');
    await _tap(tester, 'event-content-action-summary');
    await tester.tap(find.text('Follow series').last);
    await _idle(tester);
    await _tap(tester, 'event-content-save');
    await _waitFor(tester, find.text('3 occurrences'));
    expect(
      (await events.getEvent(
        event.id,
        cal.CalendarEventFieldGroup.values,
      )).timingOverrides,
      isNull,
    );
    final untilField = find.byKey(const Key('preview-until'));
    await _enabledField(tester, untilField);
    await tester.tap(untilField);
    await _idle(tester);
    await tester.enterText(untilField, '2026-04-05');
    expect(tester.widget<TextField>(untilField).controller!.text, '2026-04-05');
    await _tap(tester, 'preview-load');
    await _tap(tester, 'occurrence-edit-2026-03-29T00:00:00');
    await tester.enterText(
      find.byKey(const Key('occurrence-start')),
      '2026-03-28',
    );
    final savedForRace = await events.getEvent(
      event.id,
      cal.CalendarEventFieldGroup.values,
    );
    await events.update(
      cal.CalendarEventUpdateRequest(
        eventId: event.id,
        expectedRevision: savedForRace.revision,
        content: cal.CalendarEventContent(
          summary: savedForRace.summary,
          timing: savedForRace.timing!,
          recurrence: savedForRace.recurrence,
        ),
      ),
    );
    await _tap(tester, 'occurrence-save');
    expect(find.byKey(const Key('occurrence-edit-error')), findsOneWidget);
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('occurrence-start')))
          .controller!
          .text,
      '2026-03-28',
    );
    expect(
      (await events.getEvent(
        event.id,
        cal.CalendarEventFieldGroup.values,
      )).timingOverrides,
      isNull,
    );
    await tester.pageBack();
    await _idle(tester);
    await _tap(tester, 'preview-reload-series');
    await _tap(tester, 'occurrence-edit-2026-03-29T00:00:00');
    await tester.enterText(
      find.byKey(const Key('occurrence-start')),
      '2026-03-28',
    );
    await _tap(tester, 'occurrence-save');
    await _waitFor(tester, find.text('2026-03-28'));
    await _tap(tester, 'occurrence-future-2026-03-31T00:00:00');
    await tester.enterText(
      find.byKey(const Key('occurrence-start')),
      '2026-04-02',
    );
    await _tap(tester, 'occurrence-save');
    await _showOccurrence(tester, find.text('2026-04-02'));
    expect(find.text('2026-04-02'), findsOneWidget);
    await _tap(tester, 'occurrence-cancel-2026-03-29T00:00:00');
    await _showOccurrence(tester, find.text('2 occurrences'));
    expect(find.text('2 occurrences'), findsOneWidget);
    await _tap(tester, 'occurrence-restore-2026-03-29T00:00:00');
    await _showOccurrence(tester, find.text('3 occurrences'));
    expect(find.text('2026-03-28'), findsOneWidget);
    await _tap(tester, 'occurrence-clear-future-2026-03-31T00:00:00');
    await _tap(tester, 'occurrence-clear-single-2026-03-29T00:00:00');
    expect(
      (await events.getEvent(
        event.id,
        cal.CalendarEventFieldGroup.values,
      )).timingOverrides,
      isNull,
    );
    expect(find.text('2026-03-29'), findsOneWidget);
    expect(find.text('2026-03-31'), findsOneWidget);
    await tester.pageBack();
    await _idle(tester);
    await _tap(tester, 'event-status-cancelled');
    expect(find.text('Status: cancelled'), findsOneWidget);
    await tester.pageBack();
    await _idle(tester);
    await tester.pageBack();
    await _idle(tester);
    final busyExample = (await events.create(
      cal.CalendarEventCreateRequest(
        calendarId: calendar.id,
        content: cal.CalendarEventContent(
          summary: 'Never show private busy title',
          status: cal.CalendarEventStatus.tentative,
          timing: cal.CalendarEventTiming(
            kind: cal.CalendarEventTimeKind.utc,
            start: cal.CalendarEventCivil(
              year: 2026,
              month: 3,
              day: 29,
              hour: 9,
            ),
            duration: cal.CalendarEventDuration(hours: 1),
          ),
        ),
      ),
    ))!;
    await _tap(tester, 'calendar-free-busy');
    await tester.enterText(
      find.byKey(const Key('busy-from')),
      '2026-03-29T00:00:00Z',
    );
    await tester.enterText(
      find.byKey(const Key('busy-until')),
      '2026-03-30T00:00:00Z',
    );
    await _tap(tester, 'busy-load');
    await _waitFor(tester, find.byKey(const Key('busy-complete')));
    expect(find.text('tentative'), findsOneWidget);
    expect(find.text('Never show private busy title'), findsNothing);
    await _tap(tester, 'busy-export');
    await _waitFor(tester, find.byKey(const Key('busy-export-source')));
    final freeBusyFile = tester
        .widget<SelectableText>(find.byKey(const Key('busy-export-source')))
        .data!;
    expect(freeBusyFile, contains('BEGIN:VFREEBUSY\r\n'));
    expect(freeBusyFile, contains('FREEBUSY;FBTYPE=BUSY-TENTATIVE:'));
    expect(freeBusyFile, isNot(contains('Never show private busy title')));
    expect(freeBusyFile, isNot(contains(busyExample.eventId.toString())));
    expect(freeBusyFile, isNot(contains(calendar.id.toString())));

    await tester.pageBack();
    await _idle(tester);
    await events.deleteEvent(busyExample.eventId, 1);
    await _tap(tester, 'calendar-tasks');
    begin('Task editing, occurrence progress and alarms');
    await _tap(tester, 'task-create');
    await _tap(tester, 'task-save');
    await _waitFor(tester, find.text('Untitled task'));
    await tester.tap(find.text('Untitled task'));
    await _idle(tester);
    await tester.enterText(
      find.byKey(const Key('task-summary')),
      'Example durable task',
    );
    await tester.enterText(find.byKey(const Key('task-priority')), '3');
    await _tap(tester, 'task-save');
    await _tap(tester, 'task-assign-me');
    expect(find.text('1 assignee(s)'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('task-percentage')), '65');
    await _tap(tester, 'task-progress-setPercentage');
    expect(find.text('Status: inProcess; 65%'), findsOneWidget);
    await _tap(tester, 'task-progress-complete');
    expect(
      find.textContaining('Status: completed; 100%; completion '),
      findsOneWidget,
    );
    await _tap(tester, 'task-progress-cancel');
    expect(find.text('Status: cancelled; 100%'), findsOneWidget);
    expect(find.textContaining('; completion '), findsNothing);
    await _tap(tester, 'task-progress-reopen');
    expect(find.text('Status: needsAction; 0%'), findsOneWidget);
    final tasks = client.modules.serverpod_calendar.calendarTask;
    final task = (await tasks.list(
      calendar.id,
      pageSize: 10,
      fieldGroups: cal.CalendarTaskFieldGroup.values,
    )).tasks.single;
    await tester.enterText(
      find.byKey(const Key('task-summary')),
      'Unsaved task draft',
    );
    await tasks.update(
      cal.CalendarTaskUpdateRequest(
        taskId: task.id,
        expectedRevision: task.revision,
        content: cal.CalendarTaskContent(
          summary: 'Changed task elsewhere',
          timing: task.timing!,
          priority: task.priority,
        ),
      ),
    );
    await _tap(tester, 'task-save');
    await _waitFor(tester, find.byKey(const Key('task-error')));
    expect(find.text('Unsaved task draft'), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byKey(const Key('task-save'))).onPressed,
      isNull,
    );
    await _tap(tester, 'task-reload');
    await _waitFor(tester, find.text('Changed task elsewhere'));
    await _tap(tester, 'task-clear-assignees');
    expect(find.text('0 assignee(s)'), findsOneWidget);
    await tester.pageBack();
    await _idle(tester);
    await _personalAlarmJourney(
      tester,
      client,
      cal.CalendarAlarmParent(
        kind: cal.CalendarAlarmParentKind.task,
        id: task.id,
      ),
    );
    await tester.tap(find.byKey(ValueKey('task-${task.id}')));
    await _idle(tester);

    await _tap(tester, 'task-delete');
    await _tap(tester, 'task-confirm-delete');
    expect(
      (await tasks.list(
        calendar.id,
        pageSize: 10,
        fieldGroups: cal.CalendarTaskFieldGroup.values,
      )).tasks,
      isEmpty,
    );
    await _tap(tester, 'task-create');
    await tester.enterText(
      find.byKey(const Key('task-summary')),
      'Recurring example task',
    );
    await _tap(tester, 'task-kind-undated');
    await tester.tap(find.text('date').last);
    await _idle(tester);
    await tester.enterText(find.byKey(const Key('task-start')), '2026-03-28');
    await _tap(tester, 'task-frequency-none');
    await tester.tap(find.text('daily').last);
    await _idle(tester);
    await tester.enterText(find.byKey(const Key('task-count')), '3');
    await _tap(tester, 'task-save');
    await _waitFor(tester, find.text('Recurring example task'));
    await tester.tap(find.text('Recurring example task'));
    await _idle(tester);
    await _tap(tester, 'task-occurrences');
    await _tap(tester, 'task-preview-load');
    await _tap(tester, 'task-occurrence-0-complete');
    expect(
      tester
          .widget<Text>(find.byKey(const Key('task-occurrence-state-0')))
          .data,
      startsWith('completed; 100%; completion '),
    );
    expect(
      tester
          .widget<Text>(find.byKey(const Key('task-occurrence-state-1')))
          .data,
      'needsAction; 0%',
    );
    await _tap(tester, 'task-occurrence-0-timing');
    await tester.enterText(
      find.byKey(const Key('task-timing-start')),
      '2026-03-31',
    );
    await _tap(tester, 'task-timing-save');
    expect(
      tester
          .widget<Text>(find.byKey(const Key('task-occurrence-state-2')))
          .data,
      startsWith('completed; 100%; completion '),
    );
    expect(
      tester
          .widget<Text>(find.byKey(const Key('task-occurrence-actual-2')))
          .data,
      contains('2026-03-31'),
    );
    await _tap(tester, 'task-occurrence-2-clear-timing');
    expect(
      tester
          .widget<Text>(find.byKey(const Key('task-occurrence-state-0')))
          .data,
      startsWith('completed; 100%; completion '),
    );
    await _tap(tester, 'task-occurrence-0-future');
    await tester.enterText(
      find.byKey(const Key('task-timing-start')),
      '2026-03-29',
    );
    await _tap(tester, 'task-timing-save');
    expect(
      tester
          .widget<Text>(find.byKey(const Key('task-occurrence-actual-0')))
          .data,
      contains('2026-03-29'),
    );
    expect(
      tester
          .widget<Text>(find.byKey(const Key('task-occurrence-state-0')))
          .data,
      startsWith('completed; 100%; completion '),
    );
    expect(
      tester
          .widget<Text>(find.byKey(const Key('task-occurrence-state-1')))
          .data,
      'needsAction; 0%',
    );
    await _tap(tester, 'task-occurrence-0-clear-future');
    expect(
      tester
          .widget<Text>(find.byKey(const Key('task-occurrence-actual-0')))
          .data,
      contains('2026-03-28'),
    );
    await _tap(tester, 'task-occurrence-0-content');
    await _tap(tester, 'task-content-action-summary');
    await tester.tap(find.text('Set own value').last);
    await _idle(tester);
    await tester.enterText(
      find.byKey(const Key('task-content-value-summary')),
      'Occurrence only',
    );
    await _tap(tester, 'task-content-save');
    expect(
      tester
          .widget<Text>(
            find.byKey(const Key('task-occurrence-content-summary-0')),
          )
          .data,
      'Summary: Occurrence only',
    );
    expect(
      tester
          .widget<Text>(
            find.byKey(const Key('task-occurrence-content-summary-1')),
          )
          .data,
      'Summary: Recurring example task',
    );
    await _tap(tester, 'task-occurrence-0-content');
    await _tap(tester, 'task-content-action-summary');
    await tester.tap(find.text('Clear value').last);
    await _idle(tester);
    await _tap(tester, 'task-content-save');
    expect(
      tester
          .widget<Text>(
            find.byKey(const Key('task-occurrence-content-summary-0')),
          )
          .data,
      'Summary: (cleared)',
    );
    await _tap(tester, 'task-occurrence-0-content');
    await _tap(tester, 'task-content-action-summary');
    await tester.tap(find.text('Follow series').last);
    await _idle(tester);
    await _tap(tester, 'task-content-save');
    expect(
      tester
          .widget<Text>(
            find.byKey(const Key('task-occurrence-content-summary-0')),
          )
          .data,
      'Summary: Recurring example task',
    );
    await _tap(tester, 'task-occurrence-1-complete');
    await _tap(tester, 'task-occurrence-0-history');
    expect(find.byKey(const Key('task-history-2')), findsOneWidget);
    await tester.pageBack();
    await _idle(tester);
    await tester.enterText(find.byKey(const Key('task-count')), '1');
    await _tap(tester, 'task-save');
    await _waitFor(tester, find.byKey(const Key('task-error')));
    final series = (await tasks.list(
      calendar.id,
      pageSize: 10,
      fieldGroups: cal.CalendarTaskFieldGroup.values,
    )).tasks.single;
    expect(series.recurrence!.rule!.count, 3);
    await _tap(tester, 'task-reload');
    await _tap(tester, 'task-delete');
    await _tap(tester, 'task-confirm-delete');
    expect(
      (await tasks.list(
        calendar.id,
        pageSize: 10,
        fieldGroups: cal.CalendarTaskFieldGroup.values,
      )).tasks,
      isEmpty,
    );

    begin('Task source import, export and replacement');
    await _tap(tester, 'task-import');
    await _tap(tester, 'task-import-example');
    await _tap(tester, 'task-import-submit');
    await _waitFor(tester, find.text('Imported example task'));
    final importedTask = (await tasks.list(
      calendar.id,
      pageSize: 10,
      fieldGroups: cal.CalendarTaskFieldGroup.values,
    )).tasks.single;
    expect(importedTask.progress!.status, isNull);
    expect(importedTask.progress!.percentComplete, 25);
    expect(importedTask.assignees, isEmpty);
    expect(importedTask.protocolVersion!.sequence, isNull);
    await _tap(tester, 'task-export-${importedTask.id}');
    await _waitFor(tester, find.byKey(const Key('task-export-source')));
    final taskExportText = tester
        .widget<SelectableText>(find.byKey(const Key('task-export-source')))
        .data!;
    expect(taskExportText, contains('BEGIN:VTODO'));
    expect(taskExportText, contains('BEGIN:VALARM'));
    expect(taskExportText, contains('PERCENT-COMPLETE:25'));
    expect(taskExportText, isNot(contains('STATUS:')));
    expect(taskExportText, isNot(contains(importedTask.id.toString())));
    await tester.pageBack();
    await _idle(tester);
    await _tap(tester, 'task-replace-${importedTask.id}');
    await _waitFor(tester, find.byKey(const Key('task-replace-submit')));
    await _idle(tester);
    await _tap(tester, 'task-replace-submit');
    await _waitFor(tester, find.text('Identical source; nothing changed.'));
    await tester.enterText(
      find.byKey(const Key('task-replace-source')),
      taskExportText.replaceFirst(
        'END:VTODO',
        'DESCRIPTION:Replacement example\r\nEND:VTODO',
      ),
    );
    await tester.pump();
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('task-replace-source')))
          .controller!
          .text,
      contains('DESCRIPTION:Replacement example'),
    );
    await _tap(tester, 'task-replace-submit');
    final replacementError = find.byKey(const Key('task-replace-error'));
    expect(
      replacementError,
      findsNothing,
      reason: replacementError.evaluate().isEmpty
          ? null
          : tester.widget<Text>(replacementError).data,
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('task-replace-result'))).data,
      'Task replaced.',
    );
    expect(
      (await tasks.getTask(
        importedTask.id,
        cal.CalendarTaskFieldGroup.values,
      )).description,
      'Replacement example',
    );
    await tester.pageBack();
    await _idle(tester);
    await _tap(tester, 'task-import');
    await _tap(tester, 'task-import-example');
    await _tap(tester, 'task-import-submit');
    await _waitFor(tester, find.byKey(const Key('task-import-error')));
    await tester.pageBack();
    await _idle(tester);
    await tester.tap(find.text('Imported example task'));
    await _idle(tester);
    await _tap(tester, 'task-delete');
    await _tap(tester, 'task-confirm-delete');
    expect(
      (await tasks.list(
        calendar.id,
        pageSize: 10,
        fieldGroups: cal.CalendarTaskFieldGroup.values,
      )).tasks,
      isEmpty,
    );

    await tester.pageBack();
    await _idle(tester);

    await _tap(tester, 'calendar-availability');
    begin('Availability editing, calculation and interchange');
    await _tap(tester, 'availability-create');
    await tester.enterText(
      find.byKey(const Key('availability-summary')),
      'Example working hours',
    );
    await tester.enterText(
      find.byKey(const Key('availability-zone')),
      'Europe/Stockholm',
    );
    await tester.enterText(
      find.byKey(const Key('availability-start')),
      '2026-03-30T09:00:00',
    );
    await tester.enterText(
      find.byKey(const Key('availability-end')),
      '2026-03-30T17:00:00',
    );
    await tester.enterText(
      find.byKey(const Key('availability-from')),
      '2026-03-30T00:00:00',
    );
    await _tap(tester, 'availability-duration-envelope');
    await tester.enterText(
      find.byKey(const Key('availability-duration-1')),
      '7',
    );
    await _tap(tester, 'availability-save');
    await _waitFor(tester, find.text('Example working hours'));
    final rulesApi = client.modules.serverpod_calendar.calendarAvailability;
    var rules = await rulesApi.list(calendar.id);
    expect(rules, hasLength(1));
    expect(rules.single.content.validDuration!.days, 7);
    expect(rules.single.content.validUntil, isNull);
    expect(rules.single.protocolState.sequence, 0);
    final protocolCreated = rules.single.protocolState.created;

    final hoursQuery = await client.modules.serverpod_calendar.calendar
        .freeBusy(
          cal.CalendarFreeBusyQuery(
            calendarId: calendar.id,
            fromUtc: DateTime.utc(2026, 3, 30),
            untilUtc: DateTime.utc(2026, 3, 31),
          ),
        );
    expect(hoursQuery.coverage, cal.CalendarFreeBusyCoverage.complete);
    expect(hoursQuery.periods[1].kind, cal.CalendarFreeBusyKind.free);
    expect(hoursQuery.periods[1].startUtc, DateTime.utc(2026, 3, 30, 7));
    await _tap(tester, 'availability-metadata-${rules.single.id}');
    await tester.enterText(
      find.byKey(const Key('availability-meta-description')),
      'Opening notes',
    );
    await tester.enterText(
      find.byKey(const Key('availability-meta-categories')),
      'Work',
    );
    await _tap(tester, 'availability-comment-add');
    await tester.enterText(
      find.byKey(const Key('availability-comment-0')),
      'Synthetic comment',
    );
    await _tap(tester, 'availability-text-parameters');
    await tester.enterText(
      find.byKey(const Key('availability-description-language')),
      'SV',
    );
    await tester.enterText(
      find.byKey(const Key('availability-description-altrep')),
      'cid:notes@example.invalid',
    );
    await tester.ensureVisible(find.text('Organizer publication label'));
    await tester.tap(find.text('Organizer publication label'));
    await tester.pumpAndSettle();
    await _tap(tester, 'availability-organizer-self');
    await _idle(tester);
    await tester.enterText(
      find.byKey(const Key('availability-organizer-name')),
      'Demo organizer',
    );
    await tester.ensureVisible(find.text('Private host extensions'));
    await tester.tap(find.text('Private host extensions'));
    await tester.pumpAndSettle();
    await _tap(tester, 'availability-extension-add');
    await tester.enterText(
      find.byKey(const Key('availability-extension-0-value')),
      'Demo label',
    );
    await _tap(tester, 'availability-metadata-save');
    await _waitFor(tester, find.text('Example working hours'));
    final openingUid = rules.single.content.openings.single.uid!;
    await _tap(tester, 'opening-preview-$openingUid');
    await _enabledField(tester, find.byKey(const Key('opening-from')));
    await tester.enterText(
      find.byKey(const Key('opening-from')),
      '2026-03-30T00:00:00Z',
    );
    await tester.enterText(
      find.byKey(const Key('opening-until')),
      '2026-03-31T00:00:00Z',
    );
    await _tap(tester, 'opening-load');
    await _waitFor(tester, find.byKey(const Key('opening-preview-complete')));
    await _tap(tester, 'opening-single-2026-03-30T09:00:00');
    await tester.enterText(
      find.byKey(const Key('occurrence-start')),
      '2026-03-30T10:00:00',
    );
    await tester.enterText(
      find.byKey(const Key('occurrence-end')),
      '2026-03-30T18:00:00',
    );
    await _tap(tester, 'occurrence-save');
    await _tap(tester, 'opening-load');
    await _waitFor(tester, find.byKey(const Key('opening-preview-complete')));
    await _tap(tester, 'opening-skip-2026-03-30T09:00:00');
    await _tap(tester, 'opening-restore-2026-03-30T09:00:00');
    await _tap(tester, 'opening-clear-single-2026-03-30T09:00:00');
    await tester.pageBack();
    await _idle(tester);
    rules = await rulesApi.list(calendar.id);
    expect(rules.single.content.description, 'Opening notes');
    expect(rules.single.content.textParameters!.description!.language, 'SV');
    expect(
      rules.single.content.textParameters!.description!.alternativeUri,
      'cid:notes@example.invalid',
    );
    expect(rules.single.content.organizer!.commonName, 'Demo organizer');
    expect(rules.single.content.extensions!.single.value, 'Demo label');
    expect(rules.single.protocolState.sequence, 5);
    expect(rules.single.protocolState.created, protocolCreated);
    expect(rules.single.content.validDuration!.days, 7);

    expect(rules.single.content.categories, ['Work']);
    expect(rules.single.timingOverrides, isNull);
    await _tap(tester, 'availability-edit-${rules.single.id}');
    await tester.enterText(
      find.byKey(const Key('availability-summary')),
      'Unsaved hours draft',
    );
    await rulesApi.update(
      cal.CalendarAvailabilityUpdateRequest(
        availabilityId: rules.single.id,
        expectedRevision: rules.single.revision,
        content: rules.single.content.copyWith(summary: 'Changed elsewhere'),
      ),
    );
    await _tap(tester, 'availability-save');
    await _waitFor(tester, find.byKey(const Key('availability-editor-error')));
    expect(find.text('Unsaved hours draft'), findsOneWidget);
    expect(
      (tester.widget<ElevatedButton>(
        find.byKey(const Key('availability-save')),
      )).onPressed,
      isNull,
    );
    await tester.pageBack();
    await _waitFor(tester, find.text('Changed elsewhere'));
    await _tap(tester, 'availability-delete-${rules.single.id}');
    await _idle(tester);
    expect(await rulesApi.list(calendar.id), isEmpty);

    await _tap(tester, 'availability-import');
    await _tap(tester, 'availability-import-example');
    await _tap(tester, 'availability-import-submit');
    await _waitFor(tester, find.text('Imported example hours'));
    final importedHours = (await rulesApi.list(calendar.id)).single;
    expect(importedHours.protocolUid, 'example-hours@example.invalid');
    expect(
      importedHours.content.contacts!.single.value,
      'Example contact only',
    );
    expect(importedHours.protocolState.sequence, isNull);
    await _tap(tester, 'availability-import');
    await _tap(tester, 'availability-import-example');
    await _tap(tester, 'availability-import-submit');
    await _waitFor(tester, find.byKey(const Key('availability-import-error')));
    expect((await rulesApi.list(calendar.id)).length, 1);
    await tester.pageBack();
    await _idle(tester);

    await _tap(tester, 'availability-export-${importedHours.id}');
    await _waitFor(tester, find.byKey(const Key('availability-export-source')));
    final exportedText = tester
        .widget<SelectableText>(
          find.byKey(const Key('availability-export-source')),
        )
        .data!;
    expect(exportedText, contains('BEGIN:VCALENDAR\r\n'));
    expect(exportedText, contains('UID:example-hours@example.invalid\r\n'));
    expect(exportedText, contains('CONTACT:Example contact only\r\n'));
    expect(exportedText, isNot(contains(importedHours.id.toString())));
    await tester.pageBack();
    await _idle(tester);

    await _tap(tester, 'availability-replace-${importedHours.id}');
    await _tap(tester, 'availability-import-example');
    await _tap(tester, 'availability-import-submit');
    await _waitFor(tester, find.text('Imported example hours'));
    expect((await rulesApi.getRule(importedHours.id)).revision, 1);
    await _tap(tester, 'availability-replace-${importedHours.id}');
    await tester.enterText(
      find.byKey(const Key('availability-import-source')),
      exportedText.replaceAll(
        'Imported example hours',
        'Replaced example hours',
      ),
    );
    await _tap(tester, 'availability-import-submit');
    await _waitFor(tester, find.text('Replaced example hours'));
    final replacedHours = await rulesApi.getRule(importedHours.id);
    expect(replacedHours.revision, 2);
    expect(
      replacedHours.content.openings.single.uid,
      importedHours.content.openings.single.uid,
    );
    await rulesApi.updateMetadata(
      cal.CalendarAvailabilityUpdateRequest(
        availabilityId: replacedHours.id,
        expectedRevision: 2,
        content: replacedHours.content.copyWith(summary: 'Local hours edit'),
      ),
    );
    await _tap(tester, 'availability-reload');
    await _waitFor(tester, find.text('Local hours edit'));
    await _tap(tester, 'availability-replace-${importedHours.id}');
    await _tap(tester, 'availability-import-example');
    await _tap(tester, 'availability-import-submit');
    await _waitFor(tester, find.byKey(const Key('availability-import-error')));
    expect(
      (await rulesApi.getRule(importedHours.id)).content.summary,
      'Local hours edit',
    );
    await tester.pageBack();
    await _idle(tester);

    await _tap(tester, 'availability-delete-${importedHours.id}');
    await _idle(tester);
    expect(await rulesApi.list(calendar.id), isEmpty);

    await tester.pageBack();
    await _idle(tester);

    await _tap(tester, 'calendar-delete');
    await _tap(tester, 'calendar-confirm-delete');
    expect(find.byKey(const Key('calendar-error')), findsOneWidget);
    await _tap(tester, 'calendar-events');
    await _waitFor(tester, find.text(eventLabel));
    await _personalAlarmJourney(
      tester,
      client,
      cal.CalendarAlarmParent(
        kind: cal.CalendarAlarmParentKind.event,
        id: event.id,
      ),
    );
    await tester.tap(find.text(eventLabel));
    await _idle(tester);
    await _tap(tester, 'event-status-confirmed');
    await _tap(tester, 'event-delete');
    await _tap(tester, 'event-confirm-delete');
    expect(find.text(eventLabel), findsNothing);
    begin('Event source import, export and replacement');
    await _tap(tester, 'event-import');
    await _tap(tester, 'event-import-example');
    await _tap(tester, 'event-import-submit');
    await _waitFor(tester, find.text('Imported example event'));
    final imported = (await events.list(
      calendar.id,
      pageSize: 10,
      fieldGroups: cal.CalendarEventFieldGroup.values,
    )).events.single;
    expect(imported.protocolUid, 'example-event@example.invalid');
    expect(imported.periods!.single.duration!.hours, 2);
    expect(imported.protocolVersion!.sequence, isNull);
    expect(imported.textParameters!.summary!.language, 'en');
    await tester.tap(find.text('Imported example event'));
    await _idle(tester);
    await _tap(tester, 'event-export');
    await _waitFor(tester, find.byKey(const Key('event-export-source')));
    final exportedEvent = tester
        .widget<SelectableText>(find.byKey(const Key('event-export-source')))
        .data!;
    expect(exportedEvent, contains('UID:example-event@example.invalid'));
    expect(exportedEvent, contains('CLASS:PRIVATE'));
    expect(exportedEvent, contains('Unarmed source reminder'));
    expect(exportedEvent, contains('RELTYPE=SNOOZE:source-alarm'));
    expect(exportedEvent, contains('urn:source:file'));
    expect(exportedEvent, contains('unresolved-source@example.invalid'));
    expect(exportedEvent, contains('source-attendee@example.invalid'));
    expect(exportedEvent, contains('CATEGORIES;LANGUAGE=en:Demo,Demo'));
    expect(exportedEvent, contains('Synthetic event desk'));
    expect(exportedEvent, contains('cid:event-desk@example.invalid'));
    expect(
      exportedEvent,
      contains('SUMMARY;LANGUAGE=en:Imported example event'),
    );
    expect(exportedEvent, isNot(contains(imported.id.toString())));
    await tester.pageBack();
    await _idle(tester);
    await _tap(tester, 'event-replace');
    await _idle(tester);
    await _tap(tester, 'event-replace-submit');
    expect(find.text('Identical source; nothing changed.'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('event-replace-source')),
      exportedEvent.replaceFirst(
        'END:VEVENT',
        'DESCRIPTION:Replacement event example\r\nEND:VEVENT',
      ),
    );
    await tester.pump();
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('event-replace-source')))
          .controller!
          .text,
      contains('DESCRIPTION:Replacement event example'),
    );
    await _tap(tester, 'event-replace-submit');
    final eventReplacementError = find.byKey(const Key('event-replace-error'));
    expect(
      eventReplacementError,
      findsNothing,
      reason: eventReplacementError.evaluate().isEmpty
          ? null
          : tester.widget<Text>(eventReplacementError).data,
    );
    expect(find.text('Event replaced.'), findsOneWidget);
    expect(
      (await events.getEvent(
        imported.id,
        cal.CalendarEventFieldGroup.values,
      )).description,
      'Replacement event example',
    );
    await tester.pageBack();
    await _idle(tester);
    await tester.pageBack();
    await _idle(tester);

    await _tap(tester, 'event-import');
    await _tap(tester, 'event-import-example');
    await _tap(tester, 'event-import-submit');
    await _waitFor(tester, find.byKey(const Key('event-import-error')));
    expect(
      (await events.list(
        calendar.id,
        pageSize: 10,
        fieldGroups: cal.CalendarEventFieldGroup.values,
      )).events,
      hasLength(1),
    );
    final source = find.byKey(const Key('event-import-source'));
    await tester.ensureVisible(source);
    await tester.enterText(
      source,
      'BEGIN:VCALENDAR\nVERSION:2.0\nPRODID:-//Synthetic//EN\nBEGIN:VTODO\nUID:unsupported\nEND:VTODO\nEND:VCALENDAR\n',
    );
    await _tap(tester, 'event-import-submit');
    await _waitFor(tester, find.byKey(const Key('event-import-error')));
    await tester.pageBack();
    await _idle(tester);
    final replacedEvent = await events.getEvent(imported.id, []);
    expect(replacedEvent.revision, 2);
    await events.deleteEvent(imported.id, replacedEvent.revision);
    await tester.pageBack();
    await _idle(tester);
    begin('Subject search and calendar deletion');
    await _tap(tester, 'calendar-attach-self');
    await _tap(tester, 'calendar-subject-search');
    await _enabledField(tester, find.byKey(const Key('search-from')));
    await tester.enterText(
      find.byKey(const Key('search-from')),
      '2026-03-29T00:00:00Z',
    );
    await tester.enterText(
      find.byKey(const Key('search-until')),
      '2026-03-30T00:00:00Z',
    );
    await _tap(tester, 'search-load');
    await _waitFor(tester, find.byKey(const Key('search-common-complete')));
    expect(find.byKey(const Key('search-target-complete-0')), findsOneWidget);
    await _tap(tester, 'search-add');
    expect(find.byKey(const Key('search-common-complete')), findsNothing);
    await tester.enterText(
      find.byKey(const Key('search-reference-1')),
      'not-a-demo-user',
    );
    await _tap(tester, 'search-load');
    await _waitFor(tester, find.byKey(const Key('search-common-unknown')));
    expect(find.byKey(const Key('search-target-complete-0')), findsOneWidget);
    expect(find.byKey(const Key('search-target-unknown-1')), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('search-mode')));
    await tester.tap(find.byKey(const Key('search-mode')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Per person/resource').last);
    await tester.pumpAndSettle();
    await _tap(tester, 'search-load');
    await _waitFor(tester, find.byKey(const Key('search-per-target')));
    expect(find.byKey(const Key('search-common-unknown')), findsNothing);
    await tester.pageBack();
    await _idle(tester);

    await _tap(tester, 'calendar-delete');
    await _tap(tester, 'calendar-confirm-delete');
    expect(find.byKey(const Key('calendar-error')), findsOneWidget);
    await _tap(tester, 'calendar-detach');
    await _tap(tester, 'calendar-delete');
    await _tap(tester, 'calendar-confirm-delete');
    expect(find.text(renamedLabel), findsNothing);
    await tester.pageBack();
    await _idle(tester);
    begin('Imported alarm adoption');
    await _alarmAdoptionJourney(tester, client);
    begin('Subscription feed');
    await runFeedJourney(tester, client);
    begin('Organizer scheduling');
    await runSchedulingJourney(tester, client);
    begin('Organizer review of attendee replies');
    await runAttendeeReplyJourney(tester, client);
    begin('Event and task metadata and category search');
    await runEventDescriptiveJourney(tester, client);
    await runItemTextMetadataJourney(tester, client);
    await runItemCategorySearchJourney(tester, client);
    begin('Attendee invitation review');
    await runInvitationJourney(tester, client);
    begin('Counterproposals and invitation refresh');
    if (const String.fromEnvironment('ATTENDEE_COUNTER_REVIEW_ID').isNotEmpty) {
      await runAttendeeCounterJourney(tester, client);
    }
    if (const String.fromEnvironment('RECURRING_REFRESH_INVITATION')
        .isNotEmpty) {
      await runRecurringRefreshJourney(tester, client);
    }
    if (const String.fromEnvironment('INSTANCE_REFRESH_INVITATION')
        .isNotEmpty) {
      await runRecurringRefreshJourney(tester, client, instance: true);
    }
    if (const String.fromEnvironment('INSTANCE_COUNTER_INVITATION')
        .isNotEmpty) {
      await runInstanceCounterJourney(tester, client);
    }
    if (const String.fromEnvironment('ACCEPTED_INSTANCE_COUNTER_INVITATION')
        .isNotEmpty) {
      await runInstanceCounterJourney(tester, client, accept: true);
    }
    begin('Free/busy exchange and subject export');
    await runFreeBusyExchangeJourney(tester, client);
    await runSubjectFreeBusyExportJourney(tester, client);
    begin('Outgoing and incoming information publications');
    await runInformationPublicationJourney(tester, client);
    await runIncomingPublicationJourney(tester, client);
    await runIncomingPublicationJourney(tester, client, bundled: true);
    begin('Occurrence queries and future changes');
    await runOccurrenceQueryJourney(tester, client);
    await runNativeFutureJourney(tester, client);
    begin('Live reminder recovery');
    await _liveReminderJourney(tester, client);
    begin('Sign out');
    await tester.tap(find.byKey(const Key('sign-out')));
    await _waitFor(tester, find.byKey(const Key('sign-in')));
    expect(find.byKey(const Key('result')), findsNothing);
    expect(find.byKey(const Key('live-notifications')), findsNothing);
  });
}

Future<cal.CalendarView> _findCalendar(Client client, String label) async {
  String? cursor;
  for (var page = 0; page < 40; page++) {
    final result = await client.modules.serverpod_calendar.calendar.list(
      pageSize: 25,
      fieldGroups: cal.CalendarFieldGroup.values,
      cursor: cursor,
    );
    final matching = result.calendars.where((v) => v.displayName == label);
    if (matching.isNotEmpty) return matching.single;
    cursor = result.nextCursor;
    if (cursor == null) break;
  }
  fail('Created calendar was absent from bounded authorized pages');
}

Future<void> _openCalendarRow(
  WidgetTester tester,
  cal.UuidValue id,
  String label,
) async {
  final row = find.byKey(ValueKey('calendar-$id'));
  final more = find.byKey(const Key('calendar-more'));
  for (var page = 0; page < 40; page++) {
    await _idle(tester);
    await tester.pumpAndSettle();
    final scrollable = find
        .descendant(
          of: find.byType(ListView).first,
          matching: find.byType(Scrollable),
        )
        .first;
    tester.state<ScrollableState>(scrollable).position.jumpTo(0);
    await tester.pump();
    for (var step = 0; step < 100; step++) {
      if (row.evaluate().isNotEmpty) {
        final title = find.descendant(of: row, matching: find.text(label));
        await tester.ensureVisible(row);
        await tester.pumpAndSettle();
        expect(tester.widget<ListTile>(row).onTap, isNotNull);
        expect(title.hitTestable(), findsOneWidget);
        await tester.tap(title.hitTestable());
        await tester.pumpAndSettle();
        expect(find.text('Edit calendar'), findsOneWidget);
        return;
      }
      if (more.evaluate().isNotEmpty) {
        await tester.ensureVisible(more);
        await tester.pumpAndSettle();
        expect(tester.widget<TextButton>(more).onPressed, isNotNull);
        expect(more.hitTestable(), findsOneWidget);
        await tester.tap(more.hitTestable());
        await tester.pump();
        break;
      }
      await tester.drag(scrollable, const Offset(0, -300));
      await tester.pump(const Duration(milliseconds: 100));
      if (step == 99) fail('Calendar list exhausted before its created row');
    }
  }
  fail('Created calendar was not reachable through bounded UI pagination');
}

Future<void> _waitFor(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 120; i++) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return;
    final activityErrors = find.byKey(const Key('alarm-activity-error'));
    if (activityErrors.evaluate().isNotEmpty) {
      fail(
        'Unexpected alarm action error: ${tester.widget<Text>(activityErrors).data}',
      );
    }
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
  }
  fail('Timed out waiting for $finder');
}

Future<void> _tap(WidgetTester tester, String key) async {
  final finder = find.byKey(Key(key));
  if (key.startsWith('occurrence-') ||
      key.startsWith('preview-') ||
      key.startsWith('event-content-2026-')) {
    await _showOccurrence(tester, finder);
  } else {
    await _waitFor(tester, finder);
  }
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await _idle(tester, step: key);
}

Future<void> _idle(WidgetTester tester, {String step = 'calendar'}) async {
  await tester.pump(const Duration(milliseconds: 300));
  for (var i = 0; i < 120; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump(const Duration(milliseconds: 100));
    if (find.byType(AlertDialog).evaluate().isNotEmpty ||
        find.byType(LinearProgressIndicator).evaluate().isEmpty) {
      return;
    }
  }
  fail('Calendar request did not become idle: $step');
}

Future<void> _enabledField(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 120; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty &&
        tester.widget<TextField>(finder).enabled == true) {
      return;
    }
  }
  fail('Event editor did not become editable');
}

// Preview rows are lazily built by ListView. Scroll the real list to find
// offscreen actions/results instead of treating an unbuilt row as absent data.
Future<void> _showOccurrence(WidgetTester tester, Finder finder) async {
  final list = find.byType(ListView).last;
  final scrollable = find
      .descendant(of: list, matching: find.byType(Scrollable))
      .first;
  await tester.drag(scrollable, const Offset(0, 10000));
  await tester.pump(const Duration(milliseconds: 200));
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: scrollable,
    maxScrolls: 30,
  );
  await tester.pump();
}

Future<void> _personalAlarmJourney(
  WidgetTester tester,
  Client client,
  cal.CalendarAlarmParent parent,
) async {
  final prefix = parent.kind.name;
  await _tap(tester, '$prefix-alarms-${parent.id}');
  await _waitFor(tester, find.text('No personal alarm definitions.'));
  await _tap(tester, 'alarm-create');
  if (parent.kind == cal.CalendarAlarmParentKind.task) {
    await _tap(tester, 'alarm-relative');
    await tester.enterText(
      find.byKey(const Key('alarm-absolute')),
      '2026-03-29T12:00:00Z',
    );
  }
  await _tap(tester, 'alarm-save');
  final api = client.modules.serverpod_calendar.calendarAlarm;
  await _waitFor(
    tester,
    find.textContaining('Unarmed: current master anchor available'),
  );
  final alarm = (await api.list(parent)).single;
  expect(alarm.revision, 1);
  expect(alarm.anchorCompatible, isTrue);
  await _tap(tester, 'alarm-${alarm.id}');
  if (parent.kind == cal.CalendarAlarmParentKind.event) {
    await tester.enterText(find.byKey(const Key('alarm-offset-3')), '10');
  } else {
    await tester.enterText(
      find.byKey(const Key('alarm-absolute')),
      '2026-03-29T12:30:00Z',
    );
  }
  await _tap(tester, 'alarm-save');
  await _waitFor(
    tester,
    parent.kind == cal.CalendarAlarmParentKind.event
        ? find.textContaining('10m')
        : find.textContaining('12:30:00'),
  );
  expect((await api.list(parent)).single.revision, 2);
  await tester.tap(find.byTooltip('Arm personal alarm'));
  await _waitFor(tester, find.textContaining('Armed:'));
  expect((await api.list(parent)).single.armed, isTrue);
  await tester.tap(find.byTooltip('Disarm personal alarm'));
  await _waitFor(
    tester,
    find.textContaining('Unarmed: current master anchor available'),
  );
  expect((await api.list(parent)).single.armed, isFalse);
  expect((await api.list(parent)).single.revision, 4);
  await _tap(tester, 'alarm-delete-${alarm.id}');
  await _waitFor(tester, find.text('No personal alarm definitions.'));
  expect(await api.list(parent), isEmpty);
  if (parent.kind == cal.CalendarAlarmParentKind.event) {
    // The surrounding journey deliberately left its event cancelled. Use an
    // independent active fixture; native snooze must reject cancelled parents.
    final events = client.modules.serverpod_calendar.calendarEvent;
    final original = await events.getEvent(
      parent.id,
      cal.CalendarEventFieldGroup.values,
    );
    final source = (await events.create(
      cal.CalendarEventCreateRequest(
        calendarId: original.calendarId,
        content: cal.CalendarEventContent(
          summary: 'Active personal action fixture',
          timing: cal.CalendarEventTiming(
            kind: cal.CalendarEventTimeKind.utc,
            start: cal.CalendarEventCivil(year: 2026, month: 10, day: 25),
          ),
        ),
      ),
    ))!;
    final actionParent = cal.CalendarAlarmParent(
      kind: cal.CalendarAlarmParentKind.event,
      id: source.eventId,
    );
    unawaited(
      Navigator.of(tester.element(find.byType(PersonalAlarmScreen))).push<void>(
        MaterialPageRoute(
          builder: (_) => PersonalAlarmScreen(
            client: client,
            parent: actionParent,
            initialZone: 'Etc/UTC',
          ),
        ),
      ),
    );
    await _waitFor(tester, find.text('No personal alarm definitions.'));
    final due = DateTime.fromMillisecondsSinceEpoch(
      (DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000 - 60) * 1000,
      isUtc: true,
    );
    final actionAlarm = (await api.create(
      cal.CalendarAlarmCreateRequest(
        parent: actionParent,
        definition: cal.CalendarAlarmDefinition(absoluteUtc: due),
      ),
    ))!;
    await api.setArmed(
      actionParent,
      actionAlarm.id,
      actionAlarm.revision,
      true,
    );
    final deadline = DateTime.now().add(const Duration(seconds: 45));
    while (DateTime.now().isBefore(deadline)) {
      final activity = await api.activity(
        actionParent,
        actionAlarm.id,
        cal.CalendarAlarmActivityKind.firings,
        20,
        null,
      );
      if (activity.firings.isNotEmpty) break;
      await tester.pump(const Duration(milliseconds: 250));
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
    await _tap(tester, 'alarms-refresh');
    await _waitFor(tester, find.byTooltip('Personal alarm activity'));
    await tester.tap(find.byTooltip('Personal alarm activity'));
    await _waitFor(tester, find.text('Snooze'));
    await tester.tap(find.text('Snooze'));
    await _waitFor(tester, find.byKey(const Key('alarm-snooze-utc')));
    await _tap(tester, 'alarm-snooze-confirm');
    await _waitFor(tester, find.textContaining('Action revision 1'));
    await tester.tap(find.text('Acknowledge'));
    await _waitFor(tester, find.textContaining('Action revision 2'));
    await tester.tap(find.text('Dismiss'));
    await _waitFor(tester, find.textContaining('Action revision 3'));
    await tester.tap(find.text('Persistent actions'));
    await _waitFor(tester, find.text('Reset'));
    await tester.tap(find.text('Reset'));
    await _waitFor(tester, find.textContaining('Reset cutoff: 20'));
    final actions = await api.activity(
      actionParent,
      actionAlarm.id,
      cal.CalendarAlarmActivityKind.actions,
      20,
      null,
    );
    expect(actions.actions.single.resetAt, isNotNull);
    expect(actions.actions.single.pendingSnoozeAt, isNull);
    await tester.pageBack();
    await _idle(tester);
    await api.delete(actionParent, actionAlarm.id, 2);
    await tester.pageBack();
    await _idle(tester);
    await events.deleteEvent(source.eventId, 1);
  }
  await tester.pageBack();
  await _idle(tester);
}

Future<void> _liveReminderJourney(WidgetTester tester, Client client) async {
  final api = client.modules.serverpod_calendar;
  final calendar = (await api.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Synthetic Flutter live notification',
      availabilityZoneId: 'Etc/UTC',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!;
  final event = (await api.calendarEvent.create(
    cal.CalendarEventCreateRequest(
      calendarId: calendar.calendarId,
      content: cal.CalendarEventContent(
        summary: 'Synthetic connected reminder',
        timing: cal.CalendarEventTiming(
          kind: cal.CalendarEventTimeKind.utc,
          start: cal.CalendarEventCivil(year: 2026, month: 10, day: 25),
        ),
      ),
    ),
  ))!;
  try {
    final parent = cal.CalendarAlarmParent(
      kind: cal.CalendarAlarmParentKind.event,
      id: event.eventId,
    );
    final due = DateTime.fromMillisecondsSinceEpoch(
      (DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000 - 30) * 1000,
      isUtc: true,
    );
    final alarm = (await api.calendarAlarm.create(
      cal.CalendarAlarmCreateRequest(
        parent: parent,
        definition: cal.CalendarAlarmDefinition(absoluteUtc: due),
      ),
    ))!;
    await api.calendarAlarm.setArmed(parent, alarm.id, alarm.revision, true);
    final deadline = DateTime.now().add(const Duration(seconds: 50));
    while (DateTime.now().isBefore(deadline) &&
        find.text('Synthetic connected reminder').evaluate().isEmpty) {
      await tester.pump(const Duration(milliseconds: 250));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 250)),
      );
    }
    expect(find.text('Synthetic connected reminder'), findsOneWidget);
    expect(find.byKey(const Key('notifications-error')), findsNothing);
    final status = find.byKey(const Key('notification-stream-status'));
    final connected = find.descendant(
      of: status,
      matching: find.text('Connected'),
      matchRoot: true,
    );
    await _waitFor(tester, connected);
    final page = await client.modules.serverpod_notifications.notification
        .recover(100, null);
    final item = page.notifications.singleWhere(
      (v) => v.title == 'Synthetic connected reminder',
    );
    final reminder = find.byKey(ValueKey('notification-${item.id}'));
    expect(reminder, findsOneWidget);
    await _tap(tester, 'notifications-toggle');
    expect(
      tester.widget<Text>(status).data,
      'Updates paused; saved alarms remain armed.',
    );
    expect(reminder, findsNothing);
    await _tap(tester, 'notifications-toggle');
    await _waitFor(tester, connected);
    await _waitFor(tester, reminder);
    await _tap(tester, 'notification-ack-${item.id}');
    expect(find.text('Synthetic connected reminder'), findsNothing);
    expect(find.byKey(const Key('notifications-error')), findsNothing);
  } finally {
    await api.calendarEvent.deleteEvent(event.eventId, event.revision);
    await api.calendar.delete(calendar.calendarId, calendar.revision);
  }
}

Future<void> _alarmAdoptionJourney(WidgetTester tester, Client client) async {
  final api = client.modules.serverpod_calendar;
  final calendar = (await api.calendar.create(
    cal.CalendarCreateRequest(
      displayName: 'Synthetic Flutter source adoption',
      availabilityZoneId: 'Europe/Stockholm',
      noRuleFallback: cal.CalendarNoRuleFallback.free,
    ),
  ))!;
  final source = [
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    'PRODID:Synthetic',
    'BEGIN:VTODO',
    'UID:adoption-task@example.invalid',
    'DTSTAMP:20260301T000000Z',
    'DTSTART;VALUE=DATE:20260329',
    'SUMMARY:Current task text',
    'BEGIN:VALARM',
    'ACTION:DISPLAY',
    'DESCRIPTION:Never copy this source text',
    'TRIGGER:-PT5M',
    'UID:untrusted-task-alarm',
    'ACKNOWLEDGED:20260301T000000Z',
    'END:VALARM',
    'END:VTODO',
    'END:VCALENDAR',
    '',
  ].join('\r\n');
  final task = (await api.calendarTask.importTasks(
    cal.CalendarTaskImportRequest(
      calendarId: calendar.calendarId,
      expectedRevision: 1,
      bytes: ByteData.sublistView(Uint8List.fromList(utf8.encode(source))),
    ),
  )).receipts.single;
  final parent = cal.CalendarAlarmParent(
    kind: cal.CalendarAlarmParentKind.task,
    id: task.taskId,
  );
  try {
    unawaited(
      Navigator.of(tester.element(find.byKey(const Key('live-notifications'))))
          .push<void>(
            MaterialPageRoute(
              builder: (_) => PersonalAlarmScreen(
                client: client,
                parent: parent,
                initialZone: 'Europe/Stockholm',
              ),
            ),
          ),
    );
    await _waitFor(tester, find.text('No personal alarm definitions.'));
    await _tap(tester, 'alarm-source-review');
    await _waitFor(tester, find.byKey(const Key('alarm-source-adopt-0')));
    expect(find.text('Never copy this source text'), findsNothing);
    await _tap(tester, 'alarm-source-adopt-0');
    await _waitFor(
      tester,
      find.text('Unarmed: current master anchor available'),
    );
    final copied = (await api.calendarAlarm.list(parent)).single;
    expect(copied.armed, isFalse);
    expect(copied.definition.dateZoneId, 'Europe/Stockholm');
    expect(copied.definition.relativeDuration!.minutes, 5);
    expect(
      (await api.calendarAlarm.activity(
        parent,
        copied.id,
        cal.CalendarAlarmActivityKind.actions,
        10,
        null,
      )).actions,
      isEmpty,
    );
    expect(
      (await api.calendarTask.getTask(
        task.taskId,
        cal.CalendarTaskFieldGroup.values,
      )).revision,
      task.revision,
    );
    await tester.pageBack();
    await _idle(tester);
  } finally {
    await api.calendarTask.deleteTask(task.taskId, task.revision);
    await api.calendar.delete(calendar.calendarId, calendar.revision);
  }
}

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:test/test.dart';

import 'calendar_test.dart' show TestPolicy, createInput, failure;
import 'event_future_cancellation_test.dart' show daily, timing;
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('native event future content', (builder, _) {
    late Session session;
    late TestPolicy policy;
    late CalendarService api;
    late UuidValue calendar;
    setUp(() async {
      session = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'alice',
              {},
            ),
          )
          .build();
      policy = TestPolicy();
      CalendarModule.install(
        session.serverpod,
        policy: policy,
        options: const CalendarModuleOptions(
          requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
        ),
      );
      api = CalendarModule.service(session);
      calendar = (await api.create(createInput()))!.calendarId;
    });

    Future<CalendarEventReceipt> create(CalendarEventTimeKind kind) async =>
        (await api.createEvent(
          CalendarEventCreateRequest(
            calendarId: calendar,
            content: CalendarEventContent(
              summary: 'Master',
              description: 'Notes',
              timing: timing(1, kind, span: true),
              recurrence: CalendarEventRecurrence(
                rule: daily(),
                inclusions: [],
                exclusions: [],
              ),
            ),
          ),
        ))!;

    for (final kind in [
      CalendarEventTimeKind.date,
      CalendarEventTimeKind.utc,
      CalendarEventTimeKind.zoned,
    ]) {
      test(
        '${kind.name} applies independent rules and protects disclosure',
        () async {
          final event = await create(kind);
          var revision = event.revision;
          Future<CalendarEventOccurrencePreview> preview({bool text = true}) =>
              api.previewOccurrences(
                CalendarEventOccurrenceQuery(
                  eventId: event.eventId,
                  expectedRevision: revision,
                  fromDate: kind == CalendarEventTimeKind.date
                      ? timing(1, kind).start
                      : null,
                  untilDate: kind == CalendarEventTimeKind.date
                      ? timing(8, kind).start
                      : null,
                  fromUtc: kind == CalendarEventTimeKind.date
                      ? null
                      : DateTime.utc(2026, 1, 1),
                  untilUtc: kind == CalendarEventTimeKind.date
                      ? null
                      : DateTime.utc(2026, 1, 8),
                  fieldGroups: text
                      ? [
                          CalendarEventFieldGroup.summary,
                          CalendarEventFieldGroup.description,
                        ]
                      : [],
                ),
              );
          Future<void> change(
            int day,
            List<CalendarEventFutureContentChange> changes,
          ) async {
            final receipt = await api.changeEventFutureContent(
              CalendarEventFutureContentRequest(
                eventId: event.eventId,
                expectedRevision: revision,
                originalStart: timing(day, kind),
                changes: changes,
              ),
            );
            revision = receipt!.revision;
          }

          await change(2, [
            CalendarEventFutureContentChange(
              field: CalendarEventContentField.summary,
              action: CalendarEventFutureContentAction.setValue,
              text: 'Future',
            ),
            CalendarEventFutureContentChange(
              field: CalendarEventContentField.description,
              action: CalendarEventFutureContentAction.clearValue,
            ),
          ]);
          await change(3, [
            CalendarEventFutureContentChange(
              field: CalendarEventContentField.summary,
              action: CalendarEventFutureContentAction.followMaster,
            ),
          ]);
          final single = await api.changeOccurrenceContent(
            CalendarEventOccurrenceContentRequest(
              eventId: event.eventId,
              expectedRevision: revision,
              originalStart: timing(4, kind),
              changes: [
                CalendarEventOccurrenceContentChange(
                  field: CalendarEventContentField.summary,
                  action: CalendarEventContentAction.setValue,
                  text: 'Single',
                ),
              ],
            ),
          );
          revision = single!.revision;
          final views = (await preview()).occurrences;
          expect(views.map((row) => row.content!.summary), [
            'Master',
            'Future',
            'Master',
            'Single',
            'Master',
          ]);
          expect(views.map((row) => row.content!.description), [
            'Notes',
            '',
            '',
            '',
            '',
          ]);
          expect(views[1].futureContentAnchors, hasLength(2));
          expect(
            views[3].futureContentAnchors!.single.field,
            CalendarEventContentField.description,
          );
          expect(
            (await preview(text: false)).occurrences.every(
              (row) => row.futureContentAnchors == null && row.content == null,
            ),
            isTrue,
          );
          final moved = await api.changeOccurrence(
            CalendarEventOccurrenceChange(
              eventId: event.eventId,
              expectedRevision: revision,
              originalStart: timing(2, kind),
              action: CalendarEventOccurrenceAction.replaceSingleTiming,
              replacement: timing(6, kind, span: true),
            ),
          );
          revision = moved!.revision;
          final movedOriginal = (await preview()).occurrences.singleWhere(
            (row) => row.originalStart.day == 2,
          );
          expect(movedOriginal.start.day, 6);
          expect(movedOriginal.content!.summary, 'Future');
          await change(3, [
            CalendarEventFutureContentChange(
              field: CalendarEventContentField.summary,
              action: CalendarEventFutureContentAction.removeRule,
            ),
          ]);
          expect(
            (await preview()).occurrences
                .singleWhere(
                  (row) => row.originalStart.day == 5,
                )
                .content!
                .summary,
            'Future',
          );
          final cutoff = await api.changeOccurrence(
            CalendarEventOccurrenceChange(
              eventId: event.eventId,
              expectedRevision: revision,
              originalStart: timing(2, kind),
              action: CalendarEventOccurrenceAction.cancelFuture,
            ),
          );
          revision = cutoff!.revision;
          await change(2, [
            CalendarEventFutureContentChange(
              field: CalendarEventContentField.summary,
              action: CalendarEventFutureContentAction.removeRule,
            ),
          ]);
          final restored = await api.changeOccurrence(
            CalendarEventOccurrenceChange(
              eventId: event.eventId,
              expectedRevision: revision,
              originalStart: timing(2, kind),
              action: CalendarEventOccurrenceAction.restoreFuture,
            ),
          );
          revision = restored!.revision;
          final lastOriginal = (await preview()).occurrences.singleWhere(
            (row) => row.originalStart.day == 5,
          );
          expect(lastOriginal.content!.summary, 'Master');
          expect(lastOriginal.content!.description, '');
        },
      );
    }

    test(
      'aggregate future text rejects without changing retained rules',
      () async {
        final event = await create(CalendarEventTimeKind.utc);
        final text = List.filled(16384, 'a').join();
        var revision = event.revision;
        CalendarEventFutureContentRequest command(int day, String value) =>
            CalendarEventFutureContentRequest(
              eventId: event.eventId,
              expectedRevision: revision,
              originalStart: timing(day, CalendarEventTimeKind.utc),
              changes: [
                CalendarEventFutureContentChange(
                  field: CalendarEventContentField.description,
                  action: CalendarEventFutureContentAction.setValue,
                  text: value,
                ),
              ],
            );
        for (var day = 1; day <= 4; day++) {
          revision = (await api.changeEventFutureContent(command(day, text)))!
              .revision;
        }
        await expectLater(
          api.changeEventFutureContent(command(5, 'b')),
          failure(CalendarFailureCode.limitExceeded),
        );
        expect((await api.getEvent(event.eventId, [])).revision, revision);
      },
    );

    test(
      'denial rolls back and the retained rule blocks standalone export',
      () async {
        final event = await create(CalendarEventTimeKind.utc);
        final request = CalendarEventFutureContentRequest(
          eventId: event.eventId,
          expectedRevision: event.revision,
          originalStart: timing(2, CalendarEventTimeKind.utc),
          changes: [
            CalendarEventFutureContentChange(
              field: CalendarEventContentField.summary,
              action: CalendarEventFutureContentAction.setValue,
              text: 'Future',
            ),
          ],
        );
        policy.denyFinal = true;
        await expectLater(
          api.changeEventFutureContent(request),
          failure(CalendarFailureCode.accessDenied),
        );
        policy.denyFinal = false;
        final saved = (await api.changeEventFutureContent(request))!;
        final data = (await CalendarEventDataRecord.db.findFirstRow(
          session,
          where: (t) => t.eventId.equals(event.eventId),
        ))!;
        expect(data.futureContentRules!.single.changes.single.text, 'Future');
        expect(data.protocolState!.overrides, isEmpty);
        expect(data.protocolState!.version.sequence, 1);
        await expectLater(
          api.updateEvent(
            CalendarEventUpdateRequest(
              eventId: event.eventId,
              expectedRevision: saved.revision,
              content: data.content.copyWith(
                recurrence: data.content.recurrence!.copyWith(rule: daily(1)),
              ),
            ),
          ),
          failure(CalendarFailureCode.validation),
        );
        await expectLater(
          api.exportEvents(
            CalendarEventExportRequest(
              calendarId: calendar,
              expectedRevision: 1,
              selection: [
                CalendarEventExportSelection(
                  eventId: event.eventId,
                  expectedRevision: saved.revision,
                ),
              ],
            ),
          ),
          throwsA(isA<CalendarException>()),
        );
      },
    );
  });
}

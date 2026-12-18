import 'dart:convert';
import 'dart:io';

import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

import 'client_smoke.dart' show MemoryAuthStorage;

Future<void> main(List<String> args) async {
  final phase = args.first;
  final leaveEmpty = args.length == 2 && args.last == '--leave-empty';
  final fixturePath =
      Platform.environment['CALENDAR_TIMEZONE_REHEARSAL_ACTIVE_FIXTURE'];
  final fixture = fixturePath == null ? null : File(fixturePath);
  final publishWithdrawalFixture =
      Platform.environment['CALENDAR_TIMEZONE_REHEARSAL_WITHDRAWAL'] == 'true';
  final oldPort = int.parse(
    Platform.environment['CALENDAR_TIMEZONE_REHEARSAL_OLD_PORT'] ?? '18180',
  );
  final candidatePort = int.parse(
    Platform.environment['CALENDAR_TIMEZONE_REHEARSAL_CANDIDATE_PORT'] ??
        '18280',
  );
  final clients = [oldPort, candidatePort]
      .map(
        (port) => Client('http://127.0.0.1:$port/')
          ..authSessionManager = ClientAuthSessionManager(
            storage: MemoryAuthStorage(),
          ),
      )
      .toList();
  try {
    final values =
        (jsonDecode(
              File(
                Platform.environment['CALENDAR_TIMEZONE_REHEARSAL_CREDENTIALS'] ??
                    '.local/credentials.json',
              ).readAsStringSync(),
            ) as Map)['test']
            as Map;
    final auth = await clients.first.emailIdp.login(
      email: 'alice@example.invalid',
      password: values['demoAlicePassword'] as String,
    );
    for (var index = 0; index < clients.length; index++) {
      final client = clients[index];
      await client.auth.updateSignedInUser(auth);
      final expectAllowed =
          phase == 'old' && index == 0 || phase == 'candidate' && index == 1;
      var allowed = false;
      try {
        final receipt = await client.modules.serverpod_calendar.calendar.create(
          cal.CalendarCreateRequest(
            displayName: 'Synthetic timezone admission',
            availabilityZoneId: 'Test/Activation',
            noRuleFallback: cal.CalendarNoRuleFallback.free,
          ),
        );
        allowed = true;
        if (leaveEmpty) {
          if (receipt == null) {
            throw StateError(
              'The fixture calendar receipt is required for cleanup',
            );
          }
          await client.modules.serverpod_calendar.calendar.delete(
            receipt.calendarId,
            receipt.revision,
          );
        }
      } on cal.CalendarException catch (error) {
        if (error.code != cal.CalendarFailureCode.unavailable) rethrow;
      }
      if (allowed != expectAllowed) {
        throw StateError('Wrong admission result for host $index');
      }
      if (fixture != null) {
        await _checkActiveEvent(
          client,
          fixture,
          expectAllowed,
          publishWithdrawalFixture,
          (id) async {
            final unauthorized = Client('http://127.0.0.1:$candidatePort/')
              ..authSessionManager = ClientAuthSessionManager(
                storage: MemoryAuthStorage(),
              );
            try {
              final bob = await unauthorized.emailIdp.login(
                email: 'bob@example.invalid',
                password: values['demoBobPassword'] as String,
              );
              await unauthorized.auth.updateSignedInUser(bob);
              try {
                await unauthorized.modules.serverpod_calendar.calendarEvent
                    .schedulingStatus(id);
                throw StateError(
                  'Historical scheduling status was disclosed across accounts',
                );
              } on cal.CalendarException catch (error) {
                if (error.code != cal.CalendarFailureCode.accessDenied) rethrow;
              }
            } finally {
              unauthorized.close();
            }
          },
        );
      }
    }
    stdout.writeln('PASS: expected host admission for $phase');
  } finally {
    for (final client in clients) {
      client.close();
    }
  }
}

Future<void> _checkActiveEvent(
  Client client,
  File fixture,
  bool expectAllowed,
  bool publishWithdrawalFixture,
  Future<void> Function(cal.UuidValue) verifyDenied,
) async {
  final module = client.modules.serverpod_calendar;
  const summary = 'Synthetic retained timezone rehearsal event';
  if (!fixture.existsSync()) {
    if (!expectAllowed) {
      throw StateError('The retained event fixture is missing');
    }
    final calendar = (await module.calendar.create(
      cal.CalendarCreateRequest(
        displayName: 'Synthetic retained timezone rehearsal calendar',
        availabilityZoneId: 'Test/Activation',
        noRuleFallback: cal.CalendarNoRuleFallback.free,
      ),
    ))!.calendarId;
    final content = cal.CalendarEventContent(
      summary: summary,
      transparency: publishWithdrawalFixture
          ? cal.CalendarEventTransparency.transparent
          : cal.CalendarEventTransparency.opaque,
      timing: cal.CalendarEventTiming(
        kind: publishWithdrawalFixture
            ? cal.CalendarEventTimeKind.zoned
            : cal.CalendarEventTimeKind.utc,
        zoneId: publishWithdrawalFixture ? 'Test/Activation' : null,
        start: cal.CalendarEventCivil(year: 2030, month: 1, day: 4, hour: 9),
        duration: cal.CalendarEventDuration(hours: 1),
      ),
    );
    final event = (await module.calendarEvent.create(
      cal.CalendarEventCreateRequest(calendarId: calendar, content: content),
    ))!;
    final publication = publishWithdrawalFixture
        ? await module.calendarEvent.saveAndNotify(
            cal.CalendarSchedulingSaveRequest(
              eventId: event.eventId,
              expectedRevision: event.revision,
              commandId: const Uuid().v4obj(),
              content: content,
              recipients: ['mailto:queued-rehearsal@example.invalid'],
            ),
          )
        : null;
    fixture.writeAsStringSync(
      jsonEncode({
        'eventId': event.eventId.toString(),
        'calendarId': calendar.toString(),
        'revision': publication?.eventRevision ?? event.revision,
        'publicationId': publication?.publicationId.toString(),
        'historical':
            Platform.environment['CALENDAR_TIMEZONE_REHEARSAL_HISTORICAL'] ==
            'true',
      }),
    );
  }

  final expected = jsonDecode(fixture.readAsStringSync()) as Map;
  final id = cal.UuidValue.fromString(expected['eventId'] as String);
  final timingKind = publishWithdrawalFixture
      ? cal.CalendarEventTimeKind.zoned
      : cal.CalendarEventTimeKind.utc;
  try {
    final event = await module.calendarEvent.getEvent(
      id,
      cal.CalendarEventFieldGroup.values,
    );
    if (!expectAllowed ||
        event.summary != summary ||
        event.calendarId.toString() != expected['calendarId'] ||
        event.revision != expected['revision'] ||
        event.timing?.kind != timingKind ||
        event.timing?.start.hour != 9 ||
        event.timing?.duration?.hours != 1) {
      throw StateError('The retained event or its access changed unexpectedly');
    }
    if (expectAllowed && expected['terminalHistorical'] == true) {
      final status = await module.calendarEvent.schedulingStatus(id);
      if (status.publicationId.toString() !=
              expected['replacementPublicationId'] ||
          status.deliveries.single.state !=
              cal.CalendarSchedulingDeliveryState.accepted) {
        throw StateError(
          'The rollback host lost the terminal replacement status',
        );
      }
    }
    if (expectAllowed &&
        expected['withdrawn'] == true &&
        expected['controlDeliveryKey'] == null) {
      // The old packet's checkpoint can be incompatible on the new build.
      // Trigger a real worker sweep through a valid UTC publication and
      // verify that the transport processed the control from that sweep.
      if (expected['historical'] == true) {
        final status = await module.calendarEvent.schedulingStatus(id);
        if (status.publicationId.toString() != expected['publicationId'] ||
            status.publicationKind !=
                cal.CalendarSchedulingPublicationKind.request ||
            status.deliveries.single.state !=
                cal.CalendarSchedulingDeliveryState.superseded) {
          throw StateError(
            'The old checkpoint status lost the withdrawn publication',
          );
        }
        await verifyDenied(id);
        const recipient = 'mailto:queued-rehearsal@example.invalid';
        final replacement = cal.CalendarSchedulingSaveRequest(
          eventId: id,
          expectedRevision: event.revision,
          commandId: const Uuid().v4obj(),
          content: cal.CalendarEventContent(
            summary: summary,
            transparency: cal.CalendarEventTransparency.transparent,
            timing: event.timing!,
          ),
          recipients: [recipient],
        );
        try {
          await module.calendarEvent.saveAndNotify(
            replacement.copyWith(expectedRevision: event.revision + 1),
          );
          throw StateError(
            'A stale request replaced the historical publication',
          );
        } on cal.CalendarException catch (error) {
          if (error.code != cal.CalendarFailureCode.staleRevision) rethrow;
        }
        final published = await module.calendarEvent.saveAndNotify(replacement);
        final retry = await module.calendarEvent.saveAndNotify(replacement);
        final key = await client.schedulingDemo.processSchedulingForDemo(
          id,
          recipient,
        );
        if (retry.publicationId != published.publicationId ||
            !retry.unchanged ||
            key == null) {
          throw StateError(
            'The candidate did not preserve the exact replacement retry and submission',
          );
        }
        expected['revision'] = published.eventRevision;
        expected['replacementPublicationId'] = published.publicationId
            .toString();
        expected['controlDeliveryKey'] = key.toString();
        fixture.writeAsStringSync(jsonEncode(expected));
        return;
      }
      const recipient = 'mailto:queued-rehearsal-control@example.invalid';
      final content = cal.CalendarEventContent(
        summary: 'Synthetic withdrawal rehearsal control',
        transparency: cal.CalendarEventTransparency.transparent,
        timing: cal.CalendarEventTiming(
          kind: cal.CalendarEventTimeKind.utc,
          start: cal.CalendarEventCivil(year: 2030, month: 1, day: 5, hour: 9),
          duration: cal.CalendarEventDuration(hours: 1),
        ),
      );
      final control = (await module.calendarEvent.create(
        cal.CalendarEventCreateRequest(
          calendarId: event.calendarId,
          content: content,
        ),
      ))!;
      await module.calendarEvent.saveAndNotify(
        cal.CalendarSchedulingSaveRequest(
          eventId: control.eventId,
          expectedRevision: control.revision,
          commandId: const Uuid().v4obj(),
          content: content,
          recipients: [recipient],
        ),
      );
      final key = await client.schedulingDemo.processSchedulingForDemo(
        control.eventId,
        recipient,
      );
      if (key == null) {
        throw StateError(
          'The candidate worker did not submit the synthetic control',
        );
      }
      expected['controlDeliveryKey'] = key.toString();
      fixture.writeAsStringSync(jsonEncode(expected));
    }
  } on cal.CalendarException catch (error) {
    if (expectAllowed || error.code != cal.CalendarFailureCode.unavailable) {
      rethrow;
    }
  }
}

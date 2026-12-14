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
  final clients = [18180, 18280]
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
        await _checkActiveEvent(client, fixture, expectAllowed);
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
    final event = (await module.calendarEvent.create(
      cal.CalendarEventCreateRequest(
        calendarId: calendar,
        content: cal.CalendarEventContent(
          summary: summary,
          timing: cal.CalendarEventTiming(
            kind: cal.CalendarEventTimeKind.utc,
            start: cal.CalendarEventCivil(
              year: 2030,
              month: 1,
              day: 4,
              hour: 9,
            ),
            duration: cal.CalendarEventDuration(hours: 1),
          ),
        ),
      ),
    ))!;
    fixture.writeAsStringSync(
      jsonEncode({
        'eventId': event.eventId.toString(),
        'calendarId': calendar.toString(),
        'revision': event.revision,
      }),
    );
  }

  final expected = jsonDecode(fixture.readAsStringSync()) as Map;
  try {
    final event = await module.calendarEvent.getEvent(
      cal.UuidValue.fromString(expected['eventId'] as String),
      cal.CalendarEventFieldGroup.values,
    );
    if (!expectAllowed ||
        event.summary != summary ||
        event.calendarId.toString() != expected['calendarId'] ||
        event.revision != expected['revision'] ||
        event.timing?.kind != cal.CalendarEventTimeKind.utc ||
        event.timing?.start.hour != 9 ||
        event.timing?.duration?.hours != 1) {
      throw StateError('The retained event or its access changed unexpectedly');
    }
  } on cal.CalendarException catch (error) {
    if (expectAllowed || error.code != cal.CalendarFailureCode.unavailable) {
      rethrow;
    }
  }
}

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
    }
    stdout.writeln('PASS: expected host admission for $phase');
  } finally {
    for (final client in clients) {
      client.close();
    }
  }
}

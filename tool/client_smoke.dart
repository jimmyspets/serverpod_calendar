import 'incoming_publication_smoke.dart';
import 'information_publication_smoke.dart';
import 'subject_freebusy_smoke.dart';
import 'freebusy_smoke.dart';
import 'occurrence_query_smoke.dart';
import 'native_future_smoke.dart';
import 'invitation_smoke.dart';
import 'item_category_smoke.dart';
import 'source_adoption_smoke.dart';

import 'dart:convert';
import 'dart:io';

import 'calendar_smoke.dart';
import 'notification_smoke.dart';
import 'alarm_adoption_smoke.dart';
import 'feed_smoke.dart';
import 'scheduling_smoke.dart';
import 'scheduling_reply_smoke.dart';

import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';

class MemoryAuthStorage implements ClientAuthSuccessStorage {
  AuthSuccess? value;
  @override
  Future<AuthSuccess?> get() async => value;
  @override
  Future<void> set(AuthSuccess? data) async {
    value = data;
  }
}

Future<void> main(List<String> args) async {
  final mode = args.contains('--development') ? 'development' : 'test';
  final urls = args.where((a) => a.startsWith('http')).toList();
  if (urls.isEmpty) {
    urls.add(
      mode == 'test' ? 'http://localhost:18180/' : 'http://localhost:18080/',
    );
  }
  final values =
      (jsonDecode(await File('.local/credentials.json').readAsString())
              as Map)[mode]
          as Map;
  final clients = urls
      .map(
        (url) => Client(url)
          ..authSessionManager = ClientAuthSessionManager(
            storage: MemoryAuthStorage(),
          ),
      )
      .toList();
  try {
    final first = clients.first;
    var rejected = false;
    try {
      await first.smoke.whoAmI();
    } on ServerpodClientUnauthorized {
      rejected = true;
    }
    if (!rejected) {
      throw StateError('Unauthenticated host call was not rejected.');
    }
    for (final module in [
      () => first.modules.serverpod_calendar.calendarDiagnostics.check(),
      () => first.modules.serverpod_calendar.calendarInvitation.list(),
      () =>
          first.modules.serverpod_notifications.notificationDiagnostics.check(),
      () =>
          first.modules.serverpod_notifications.notification.recover(10, null),
      () => first.modules.serverpod_calendar_feed.calendarFeed.list(),
    ]) {
      rejected = false;
      try {
        await module();
      } on ServerpodClientUnauthorized {
        rejected = true;
      }
      if (!rejected) {
        throw StateError('Unauthenticated module call was not rejected.');
      }
    }
    var auth = await first.emailIdp.login(
      email: 'alice@example.invalid',
      password: values['demoAlicePassword'] as String,
    );
    for (final client in clients) {
      await client.auth.updateSignedInUser(auth);
      final id = await client.smoke.whoAmI();
      if (id != auth.authUserId.toString()) {
        throw StateError('Identity mismatch.');
      }
      final calendar = await client
          .modules
          .serverpod_calendar
          .calendarDiagnostics
          .check();
      final notifications = await client
          .modules
          .serverpod_notifications
          .notificationDiagnostics
          .check();
      if (calendar != 'calendar:ready:$id' ||
          notifications != 'notifications:ready:$id') {
        throw StateError('Module identity mismatch.');
      }
    }
    if (auth.authStrategy != AuthStrategy.jwt.name ||
        auth.refreshToken == null) {
      throw StateError('Expected JWT access and refresh credentials.');
    }
    final sourceAdoptionOnly = args.contains('--source-adoption-only');
    if (mode == 'test' &&
        clients.length == 2 &&
        (sourceAdoptionOnly ||
            !args.any((v) => v.endsWith('-only') || v == '--feeds'))) {
      await sourceAdoptionSmoke(clients);
    }
    if (sourceAdoptionOnly) return;
    if (args.contains('--task-future-only')) {
      await nativeTaskFutureSmoke(clients);
      return;
    }
    if (args.contains('--feeds-only')) {
      await feedSmoke(
        clients,
        setTimezoneMaintenance:
            mode != 'test' || !args.contains('--timezone-activation')
            ? null
            : (closed) async {
                final result = await Process.run('python', [
                  'tool/timezone_activation_smoke.py',
                  closed ? 'maintenance' : 'active',
                ]);
                if (result.exitCode != 0) {
                  throw StateError('Synthetic timezone mode fixture failed');
                }
              },
        setPublisherBlocked: mode != 'test'
            ? null
            : (blocked) async {
                final result = await Process.run('python', [
                  'tool/notification_access_probe.py',
                  '${auth.authUserId}',
                  blocked ? 'block' : 'unblock',
                ]);
                if (result.exitCode != 0) {
                  throw StateError('Synthetic publisher fixture failed');
                }
              },
      );
      return;
    }
    if (args.contains('--notifications-only')) {
      await notificationSmoke(clients);
      return;
    }
    if (mode == 'test' &&
        clients.length == 2 &&
        (args.contains('--incoming-publications-only') ||
            !args.any((v) => v.endsWith('-only') || v == '--feeds'))) {
      await incomingPublicationSmoke(
        clients,
        values['demoBobPassword'] as String,
      );
      await incomingPublicationSmoke(
        clients,
        values['demoBobPassword'] as String,
        bundled: true,
      );
    }
    if (args.contains('--incoming-publications-only')) return;
    if (mode == 'test' &&
        clients.length == 2 &&
        (args.contains('--information-only') ||
            !args.any((v) => v.endsWith('-only') || v == '--feeds'))) {
      await informationPublicationSmoke(
        clients,
        values['demoBobPassword'] as String,
      );
    }
    if (args.contains('--information-only')) return;
    if (mode == 'test' &&
        clients.length == 2 &&
        (args.contains('--subject-freebusy-only') ||
            !args.any(
              {
                '--freebusy-only',
                '--feeds',
                '--invitations-only',
                '--replies-only',
                '--scheduling-only',
                '--occurrences-only',
                '--native-future-only',
              }.contains,
            ))) {
      await subjectFreeBusySmoke(clients, values['demoBobPassword'] as String);
    }
    if (args.contains('--subject-freebusy-only')) {
      stdout.writeln(
        'PASS: focused subject snapshot JWT clients; unrelated journeys skipped.',
      );
      return;
    }
    if (mode == 'test' &&
        clients.length == 2 &&
        (args.contains('--freebusy-only') ||
            !args.any(
              {
                '--feeds',
                '--invitations-only',
                '--replies-only',
                '--scheduling-only',
                '--occurrences-only',
                '--native-future-only',
              }.contains,
            ))) {
      await freeBusyExchangeSmoke(clients, values['demoBobPassword'] as String);
    }
    if (args.contains('--freebusy-only')) {
      stdout.writeln(
        'PASS: focused private busy-message JWT clients; unrelated journeys skipped.',
      );
      return;
    }
    if (mode == 'test' &&
        clients.length == 2 &&
        !args.any(
          {
            '--feeds',
            '--invitations-only',
            '--replies-only',
            '--scheduling-only',
          }.contains,
        )) {
      await nativeFutureSmoke(clients);
      if (!args.contains('--native-future-only')) {
        await occurrenceQuerySmoke(clients);
      }
    }
    if (args.contains('--occurrences-only') ||
        args.contains('--native-future-only')) {
      stdout.writeln(
        'PASS: focused occurrence clients; unrelated feature/recovery and JWT-refresh flows skipped.',
      );
      return;
    }
    Future<void> runFeeds() => feedSmoke(
      clients,
      setPublisherBlocked: mode != 'test'
          ? null
          : (blocked) async {
              final result = await Process.run('python', [
                'tool/notification_access_probe.py',
                '${auth.authUserId}',
                blocked ? 'block' : 'unblock',
              ]);
              if (result.exitCode != 0) {
                throw StateError('Synthetic publisher fixture failed');
              }
            },
    );
    if (mode == 'test' &&
        clients.length == 2 &&
        !args.contains('--scheduling-only') &&
        !args.contains('--replies-only')) {
      await invitationSmoke(clients);
    }
    if (mode == 'test' &&
        clients.length == 2 &&
        !args.contains('--scheduling-only') &&
        !args.contains('--replies-only') &&
        !args.contains('--invitations-only')) {
      await itemCategorySmoke(clients);
    }
    if (mode == 'test' &&
        !args.contains('--replies-only') &&
        !args.contains('--invitations-only')) {
      await schedulingSmoke(clients);
    }
    if (mode == 'test' &&
        !args.contains('--invitations-only') &&
        !args.contains('--scheduling-only')) {
      await schedulingReplySmoke(clients);
    }
    if (args.contains('--invitations-only')) {
      stdout.writeln(
        'PASS: focused invitation clients; unrelated domain/feed/worker prerequisites skipped.',
      );
    } else if (args.contains('--replies-only')) {
      stdout.writeln(
        'PASS: focused reply clients; unrelated domain/feed/notification journeys skipped.',
      );
    } else if (args.contains('--scheduling-only')) {
      stdout.writeln(
        'PASS: focused scheduling clients; unrelated domain/notification journeys skipped.',
      );
    } else if (args.contains('--feeds')) {
      await runFeeds();
    } else {
      await calendarSmoke(clients, values['demoBobPassword'] as String);
      if (clients.length > 1) {
        await alarmAdoptionSmoke(clients);
        await runFeeds();
        await notificationSmoke(clients);
      }
    }
    final verifier = clients.length > 1 ? clients.last : first;
    // Exercise real refresh/rotation on another host before revoking the pair.
    final refreshed = await verifier.refreshJwtTokens.refreshAccessToken(
      refreshToken: auth.refreshToken!,
    );
    if (refreshed.authUserId != auth.authUserId ||
        refreshed.refreshToken == null ||
        refreshed.refreshToken == auth.refreshToken) {
      throw StateError(
        'JWT refresh did not preserve identity and rotate secret.',
      );
    }
    auth = refreshed;
    for (final client in clients) {
      await client.auth.updateSignedInUser(auth);
      if (await client.smoke.whoAmI() != auth.authUserId.toString()) {
        throw StateError('Refreshed JWT identity mismatch.');
      }
    }
    if (!await first.auth.signOutDevice() || first.auth.isAuthenticated) {
      throw StateError('Sign-out failed or retained local authentication.');
    }
    rejected = false;
    try {
      await first.smoke.whoAmI();
    } on ServerpodClientUnauthorized {
      rejected = true;
    }
    if (!rejected) {
      throw StateError('Signed-out local call was not rejected.');
    }
    // Logout revokes refresh credentials; a copied access JWT stays valid until
    // expiry. Use a separate client even in the single-host development smoke.
    final copied = Client(urls.last)
      ..authSessionManager = ClientAuthSessionManager(
        storage: MemoryAuthStorage(),
      );
    try {
      await copied.auth.updateSignedInUser(auth);
      if (await copied.smoke.whoAmI() != auth.authUserId.toString()) {
        throw StateError(
          'Unexpired copied JWT should remain valid after logout.',
        );
      }
      rejected = false;
      try {
        await copied.refreshJwtTokens.refreshAccessToken(
          refreshToken: auth.refreshToken!,
        );
      } on RefreshTokenNotFoundException {
        rejected = true;
      }
      if (!rejected) {
        throw StateError('Revoked JWT refresh credential was accepted.');
      }
    } finally {
      copied.close();
    }
    stdout.writeln(
      'PASS: JWT login, module identity, cross-host refresh/rotation, local '
      'logout and refresh revocation on ${clients.length} host(s).',
    );
  } finally {
    for (final client in clients) {
      client.close();
    }
  }
}

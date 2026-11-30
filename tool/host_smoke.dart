import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

import 'notification_smoke.dart';

/// Runs real, independent example hosts against isolated shared test storage.
/// Compose test services must already be healthy. All child processes are owned
/// by this harness and are stopped in finally, including on test failure.
Future<void> main(List<String> args) async {
  final browserOnly = args.contains('--browser-only');
  final taskFutureOnly = args.contains('--task-future-only');
  if (browserOnly && !args.contains('--flutter')) {
    throw ArgumentError('--browser-only requires --flutter');
  }
  final requestedPort = Platform.environment['CALENDAR_TEST_BROWSER_API_PORT'];
  final apiPort = int.tryParse(requestedPort ?? '18180');
  if (apiPort == null ||
      apiPort < 1 ||
      apiPort > 65333 ||
      requestedPort != null &&
          !browserOnly &&
          !taskFutureOnly &&
          !args.contains('--replies-only')) {
    throw ArgumentError(
      'A custom API port requires focused browser, REPLY or task mode.',
    );
  }
  final root = Directory.current.absolute.path;
  final server = '$root/example/calendar_example/calendar_example_server';
  final hosts = <Process>[];
  _RecurringInvitationSmoke? recurringRefresh;
  _RecurringInvitationSmoke? instanceRefresh;
  _RecurringInvitationSmoke? instanceCounter;
  _RecurringInvitationSmoke? acceptedInstanceCounter;
  final exited = <int>{};
  Future<void> stop(Process process) async {
    if (exited.contains(process.pid)) return;
    if (Platform.isWindows) {
      await Process.run('taskkill', ['/PID', '${process.pid}', '/T', '/F']);
    } else {
      process.kill();
    }
  }

  final logSinks = <IOSink>[];
  await Directory('.local').create(recursive: true);
  final executable =
      '$root/.local/host/bundle/bin/main${Platform.isWindows ? '.exe' : ''}';
  if (!File(executable).existsSync()) {
    throw StateError('Build the host bundle before running the smoke harness.');
  }
  Future<void> start(String id, int port) async {
    final ready = Completer<void>();
    final log = File('.local/host-$id.log').openWrite();
    logSinks.add(log);
    final process = await Process.start(
      executable,
      ['--mode=test', '--server-id=$id', '--apply-migrations'],
      workingDirectory: server,
      environment: {
        'CALENDAR_EXAMPLE_SEED_DEMO': 'true',
        'CALENDAR_EXAMPLE_FEED_TRANSPORT_PROBE': 'true',
        'SERVERPOD_API_SERVER_PORT': '$port',
        'SERVERPOD_INSIGHTS_SERVER_PORT': '${port + 1}',
        'SERVERPOD_WEB_SERVER_PORT': '${port + 2}',
      },
    );
    hosts.add(process);
    void line(String line) {
      log.writeln(line);
      if (line.contains('Synthetic demo accounts are ready') &&
          !ready.isCompleted) {
        ready.complete();
      }
    }

    process.stdout
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .listen(line);
    process.stderr
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .listen(line);
    unawaited(
      process.exitCode.then((code) {
        exited.add(process.pid);
        if (!ready.isCompleted) {
          ready.completeError(
            StateError('Host $id exited ($code); see .local/host-$id.log'),
          );
        }
      }),
    );
    await ready.future.timeout(const Duration(seconds: 90));
    stdout.writeln('Host $id ready on $port.');
  }

  try {
    await start('smoke-a', apiPort);
    await start('smoke-b', apiPort + 100);
    final settings =
        (jsonDecode(await File('.local/credentials.json').readAsString())
                as Map)['test']
            as Map;
    if (!args.contains('--browser-only')) {
      final client = await Process.start(Platform.resolvedExecutable, [
        'run',
        'tool/client_smoke.dart',
        if (args.contains('--notifications-only')) '--notifications-only',
        if (args.contains('--information-only')) '--information-only',
        if (args.contains('--incoming-publications-only'))
          '--incoming-publications-only',
        if (args.contains('--freebusy-only')) '--freebusy-only',
        if (args.contains('--subject-freebusy-only')) '--subject-freebusy-only',
        if (args.contains('--feeds')) '--feeds',
        if (args.contains('--feeds-only')) '--feeds-only',
        if (args.contains('--replies-only')) '--replies-only',
        if (args.contains('--invitations-only')) '--invitations-only',
        if (args.contains('--occurrences-only')) '--occurrences-only',
        if (args.contains('--native-future-only')) '--native-future-only',
        if (taskFutureOnly) '--task-future-only',
        if (args.contains('--scheduling-only')) '--scheduling-only',
        'http://localhost:$apiPort/',
        'http://localhost:${apiPort + 100}/',
      ], workingDirectory: root);
      final out = client.stdout.transform(utf8.decoder).listen(stdout.write);
      final err = client.stderr.transform(utf8.decoder).listen(stderr.write);
      // The complete sequence includes all feature probes, category races,
      // source application and live-reminder recovery. Bound individual waits
      // separately; allow the complete growing sequence six minutes.
      // Keep narrower reply/invitation-only probes on their existing budget.
      final code = await client.exitCode.timeout(
        Duration(
          seconds:
              args.contains('--notifications-only') ||
                  args.contains('--incoming-publications-only') ||
                  args.contains('--information-only') ||
                  args.contains('--subject-freebusy-only') ||
                  args.contains('--freebusy-only') ||
                  args.contains('--occurrences-only') ||
                  args.contains('--native-future-only') ||
                  args.contains('--replies-only') ||
                  args.contains('--invitations-only') ||
                  args.contains('--scheduling-only')
              ? 180
              : 360,
        ),
        onTimeout: () {
          unawaited(stop(client));
          throw TimeoutException('Generated-client smoke timed out.');
        },
      );
      await out.cancel();
      await err.cancel();
      if (code != 0) throw StateError('Real-client smoke failed ($code).');
      if ((args.contains('--feeds') ||
              args.contains('--feeds-only') ||
              taskFutureOnly) &&
          !args.contains('--flutter')) {
        return;
      }
      if (!args.contains('--incoming-publications-only') &&
          !args.contains('--information-only') &&
          !args.contains('--subject-freebusy-only') &&
          !args.contains('--freebusy-only') &&
          !args.contains('--occurrences-only') &&
          !args.contains('--native-future-only') &&
          !taskFutureOnly &&
          !args.contains('--feeds') &&
          !args.contains('--replies-only') &&
          !args.contains('--invitations-only') &&
          !args.contains('--scheduling-only')) {
        final recoveryClients = [
          for (final port in [18180, 18280])
            Client('http://localhost:$port/')
              ..authSessionManager = ClientAuthSessionManager(
                storage: _RecoveryStorage(),
              ),
        ];
        try {
          final auth = await recoveryClients.first.emailIdp.login(
            email: 'alice@example.invalid',
            password: settings['demoAlicePassword'] as String,
          );
          for (final c in recoveryClients) {
            await c.auth.updateSignedInUser(auth);
          }
          await notificationSmoke(
            recoveryClients,
            setRecipientBlocked: (blocked) async {
              final result = await Process.run('python', [
                'tool/notification_access_probe.py',
                '${auth.authUserId}',
                blocked ? 'block' : 'unblock',
              ], workingDirectory: root);
              if (result.exitCode != 0) {
                throw StateError('Synthetic access fixture failed');
              }
            },
            loseProducer: () async {
              await stop(hosts.first);
              await hosts.first.exitCode;
            },
          );
          stdout.writeln(
            'PASS: producer host actually terminated; survivor reauthorized and recovered the same live notification.',
          );
        } finally {
          for (final c in recoveryClients) {
            c.close();
          }
        }
        // Restore the owned host so the complete Flutter journey still uses A/B.
        await start('smoke-a-recovered', 18180);
      }
    } else {
      stdout.writeln(
        'Focused browser only: generated-client and worker-loss prerequisites skipped.',
      );
    }
    if (args.contains('--flutter')) {
      if (args.contains('--recurring-refresh') || args.length == 1) {
        recurringRefresh = await _RecurringInvitationSmoke.seed(
          apiPort,
          settings,
        );
      }
      if (args.contains('--instance-refresh') || args.length == 1) {
        instanceRefresh = await _RecurringInvitationSmoke.seed(
          apiPort,
          settings,
          instance: true,
        );
      }
      if (args.contains('--instance-counter') || args.length == 1) {
        instanceCounter = await _RecurringInvitationSmoke.seed(
          apiPort,
          settings,
          instance: true,
          publishNewer: false,
        );
      }
      final attendeeCounterReview =
          args.contains('--attendee-counter') || args.length == 1
          ? await _attendeeCounterRoundTrip(apiPort, settings)
          : null;
      if (args.contains('--accept-instance-counter') || args.length == 1) {
        acceptedInstanceCounter = await _RecurringInvitationSmoke.seed(
          apiPort,
          settings,
          instance: true,
          publishNewer: false,
        );
      }
      final driverPort = int.tryParse(
        Platform.environment['CALENDAR_TEST_CHROMEDRIVER_PORT'] ?? '18444',
      );
      if (driverPort == null || driverPort < 1 || driverPort > 65535) {
        throw ArgumentError('Invalid ChromeDriver test port.');
      }
      final driverPath =
          Platform.environment['CHROMEDRIVER'] ??
          '$root/.local/webdriver/chromedriver-win64/chromedriver.exe';
      if (!File(driverPath).existsSync()) {
        throw StateError('Set CHROMEDRIVER or run tool/setup-webdriver.ps1.');
      }
      final driver = await Process.start(driverPath, [
        '--port=$driverPort',
        '--allowed-ips=127.0.0.1',
      ]);
      hosts.add(driver);
      unawaited(
        driver.exitCode.then((_) {
          exited.add(driver.pid);
        }),
      );
      final driverLog = File('.local/webdriver.log').openWrite();
      logSinks.add(driverLog);
      driver.stdout.transform(utf8.decoder).listen(driverLog.write);
      driver.stderr.transform(utf8.decoder).listen(driverLog.write);
      final http = HttpClient();
      var driverReady = false;
      try {
        for (var i = 0; i < 50; i++) {
          try {
            final request = await http.getUrl(
              Uri.parse('http://localhost:$driverPort/status'),
            );
            final response = await request.close();
            await response.drain<void>();
            if (response.statusCode == 200) {
              driverReady = true;
              break;
            }
          } on SocketException {
            /* Wait for the owned driver to bind. */
          }
          await Future<void>.delayed(const Duration(milliseconds: 100));
        }
      } finally {
        http.close(force: true);
      }
      if (!driverReady) {
        throw StateError(
          'ChromeDriver did not start; see .local/webdriver.log.',
        );
      }

      final packageConfig = jsonDecode(
        await File('.dart_tool/package_config.json').readAsString(),
      ) as Map;
      final flutterPackage = (packageConfig['packages'] as List)
          .cast<Map>()
          .firstWhere((p) => p['name'] == 'flutter');
      final flutterRoot = Directory.fromUri(
        Uri.parse(flutterPackage['rootUri'] as String),
      ).parent.parent.path;
      final flutter = '$flutterRoot/bin/cache/flutter_tools.snapshot';
      final result = await Process.start(Platform.resolvedExecutable, [
        flutter,
        'drive',
        '--no-pub',
        '-d',
        'web-server',
        '--driver=test_driver/integration_test.dart',
        args.contains('--incoming-publications')
            ? '--target=integration_test/incoming_publications_smoke_test.dart'
            : args.contains('--information')
            ? '--target=integration_test/information_publication_smoke_test.dart'
            : args.contains('--subject-freebusy')
            ? '--target=integration_test/subject_free_busy_export_smoke_test.dart'
            : args.contains('--freebusy')
            ? '--target=integration_test/free_busy_exchange_smoke_test.dart'
            : args.contains('--recurring-responses')
            ? '--target=integration_test/recurring_occurrence_response_smoke_test.dart'
            : args.contains('--bundle-occurrence-responses')
            ? '--target=integration_test/bundle_occurrence_response_smoke_test.dart'
            : args.contains('--bundle-responses')
            ? '--target=integration_test/bundle_response_smoke_test.dart'
            : args.contains('--bundles')
            ? '--target=integration_test/bundle_update_smoke_test.dart'
            : args.contains('--native-future')
            ? '--target=integration_test/native_future_smoke_test.dart'
            : args.contains('--occurrences')
            ? '--target=integration_test/occurrence_query_smoke_test.dart'
            : args.contains('--range-applications')
            ? '--target=integration_test/range_invitation_application_smoke_test.dart'
            : args.contains('--ranges')
            ? '--target=integration_test/range_invitation_smoke_test.dart'
            : args.contains('--instance-responses')
            ? '--target=integration_test/instance_invitation_response_smoke_test.dart'
            : args.contains('--occurrence-applications')
            ? '--target=integration_test/instance_invitation_application_smoke_test.dart'
            : args.contains('--invitations') ||
                  args.contains('--instance-invitation') ||
                  args.contains('--attendee-refresh') ||
                  args.contains('--known-add')
            ? '--target=integration_test/invitation_smoke_test.dart'
            : args.contains('--categories')
            ? '--target=integration_test/item_category_search_smoke_test.dart'
            : args.contains('--text-metadata')
            ? '--target=integration_test/item_text_metadata_smoke_test.dart'
            : args.contains('--descriptive')
            ? '--target=integration_test/event_descriptive_smoke_test.dart'
            : args.contains('--replies')
            ? '--target=integration_test/attendee_replies_smoke_test.dart'
            : args.contains('--scheduling') ||
                  args.contains('--refresh') ||
                  args.contains('--counter') ||
                  args.contains('--attendee-counter') ||
                  args.contains('--organizer-add') ||
                  args.contains('--instance-counter') ||
                  args.contains('--accept-instance-counter') ||
                  args.contains('--instance-refresh') ||
                  args.contains('--recurring-refresh')
            ? '--target=integration_test/scheduling_smoke_test.dart'
            : args.contains('--feeds')
            ? '--target=integration_test/feed_smoke_test.dart'
            : args.contains('--event-content')
            ? '--target=integration_test/event_content_smoke_test.dart'
            : args.contains('--task-replacement')
            ? '--target=integration_test/task_replace_smoke_test.dart'
            : args.contains('--event-replacement')
            ? '--target=integration_test/event_replace_smoke_test.dart'
            : '--target=integration_test/connected_smoke_test.dart',
        '--driver-port=$driverPort',
        '--web-port=${apiPort + 200}',
        '--web-hostname=localhost',
        '--headless',
        '--dart-define-from-file=$root/.local/test_defines.json',
        if (requestedPort != null)
          '--dart-define=API_URL=http://localhost:$apiPort/',
        if (args.contains('--refresh')) '--dart-define=REFRESH_ONLY=true',
        if (args.contains('--counter')) '--dart-define=COUNTER_ONLY=true',
        if (args.contains('--organizer-add'))
          '--dart-define=ORGANIZER_ADD_ONLY=true',
        if (args.contains('--recurring-refresh') ||
            args.contains('--instance-refresh'))
          '--dart-define=RECURRING_REFRESH_ONLY=true',
        if (recurringRefresh != null)
          '--dart-define=RECURRING_REFRESH_INVITATION=${recurringRefresh.invitation.entryId}',
        if (instanceRefresh != null)
          '--dart-define=INSTANCE_REFRESH_INVITATION=${instanceRefresh.invitation.entryId}',
        if (args.contains('--instance-counter') ||
            args.contains('--accept-instance-counter'))
          '--dart-define=INSTANCE_COUNTER_ONLY=true',
        if (instanceCounter != null)
          '--dart-define=INSTANCE_COUNTER_INVITATION=${instanceCounter.invitation.entryId}',
        if (acceptedInstanceCounter != null)
          '--dart-define=ACCEPTED_INSTANCE_COUNTER_INVITATION=${acceptedInstanceCounter.invitation.entryId}',
        if (args.contains('--attendee-counter'))
          '--dart-define=ATTENDEE_COUNTER_ONLY=true',
        if (attendeeCounterReview != null)
          '--dart-define=ATTENDEE_COUNTER_REVIEW_ID=$attendeeCounterReview',
        if (args.contains('--attendee-refresh'))
          '--dart-define=ATTENDEE_REFRESH_ONLY=true',
        if (args.contains('--known-add'))
          '--dart-define=INVITATION_ADD_ONLY=true',
        if (args.contains('--instance-invitation'))
          '--dart-define=INSTANCE_INVITATION_ONLY=true',
      ], workingDirectory: '$server/../calendar_example_flutter');
      unawaited(
        result.exitCode.then((_) {
          exited.add(result.pid);
        }),
      );
      final output = result.stdout.transform(utf8.decoder).listen(stdout.write);
      final error = result.stderr.transform(utf8.decoder).listen(stderr.write);
      final focused =
          args.contains('--incoming-publications') ||
          args.contains('--information') ||
          args.contains('--subject-freebusy') ||
          args.contains('--freebusy') ||
          args.contains('--recurring-responses') ||
          args.contains('--bundle-occurrence-responses') ||
          args.contains('--bundle-responses') ||
          args.contains('--bundles') ||
          args.contains('--native-future') ||
          args.contains('--range-applications') ||
          args.contains('--ranges') ||
          args.contains('--instance-responses') ||
          args.contains('--occurrence-applications') ||
          args.contains('--occurrences') ||
          args.contains('--invitations') ||
          args.contains('--instance-invitation') ||
          args.contains('--attendee-refresh') ||
          args.contains('--known-add') ||
          args.contains('--categories') ||
          args.contains('--text-metadata') ||
          args.contains('--descriptive') ||
          args.contains('--replies') ||
          args.contains('--scheduling') ||
          args.contains('--refresh') ||
          args.contains('--counter') ||
          args.contains('--attendee-counter') ||
          args.contains('--organizer-add') ||
          args.contains('--instance-counter') ||
          args.contains('--accept-instance-counter') ||
          args.contains('--instance-refresh') ||
          args.contains('--recurring-refresh') ||
          args.contains('--feeds') ||
          args.contains('--task-replacement') ||
          args.contains('--event-replacement') ||
          args.contains('--event-content');
      // The full journey includes all delivered features, occurrence source
      // application and process shutdown. Its aggregate budget grows with the
      // sequence; focused suites and per-action waits remain short.
      // The 10-minute full budget expired during active invitation progress after
      // adding combined source-history checks. Keep focused/per-action bounds.
      final browserCode = await result.exitCode.timeout(
        Duration(minutes: focused ? 4 : 15),
        onTimeout: () {
          unawaited(stop(result));
          throw TimeoutException('Flutter browser smoke timed out.');
        },
      );
      await output.cancel();
      await error.cancel();
      if (browserCode != 0) {
        throw StateError('Flutter browser smoke failed ($browserCode).');
      }
      await recurringRefresh?.finish();
      await instanceRefresh?.finish();
      await instanceCounter?.finishCounter();
      await acceptedInstanceCounter?.finishCounter(accept: true);
    }
  } finally {
    recurringRefresh?.close();
    instanceRefresh?.close();
    instanceCounter?.close();
    acceptedInstanceCounter?.close();
    for (final process in hosts.reversed) {
      await stop(process);
    }
    for (final process in hosts.reversed) {
      await process.exitCode.timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          process.kill(ProcessSignal.sigkill);
          return -1;
        },
      );
    }
    for (final sink in logSinks) {
      await sink.close();
    }
  }
}

Future<cal.UuidValue> _attendeeCounterRoundTrip(
  int apiPort,
  Map settings,
) async {
  final attendee = Client(
    'http://localhost:$apiPort/',
  )..authSessionManager = ClientAuthSessionManager(storage: _RecoveryStorage());
  final organizer = Client(
    'http://localhost:${apiPort + 100}/',
  )..authSessionManager = ClientAuthSessionManager(storage: _RecoveryStorage());
  try {
    final recipient = await attendee.emailIdp.login(
      email: 'alice@example.invalid',
      password: settings['demoAlicePassword'] as String,
    );
    final sender = await organizer.emailIdp.login(
      email: 'bob@example.invalid',
      password: settings['demoBobPassword'] as String,
    );
    await attendee.auth.updateSignedInUser(recipient);
    await organizer.auth.updateSignedInUser(sender);
    final address = 'mailto:demo-${recipient.authUserId}@example.invalid';
    final module = organizer.modules.serverpod_calendar;
    final access = attendee.modules.serverpod_calendar.calendarInvitation;
    final events = module.calendarEvent;
    const uuids = cal.Uuid();
    final collection = (await module.calendar.create(
      cal.CalendarCreateRequest(
        displayName: 'Synthetic COUNTER round trip ${uuids.v4obj()}',
        availabilityZoneId: 'UTC',
        noRuleFallback: cal.CalendarNoRuleFallback.free,
      ),
    ))!;
    final content = cal.CalendarEventContent(
      summary: 'Synthetic negotiation',
      timing: cal.CalendarEventTiming(
        kind: cal.CalendarEventTimeKind.utc,
        start: cal.CalendarEventCivil(year: 2030, month: 1, day: 15, hour: 9),
        end: cal.CalendarEventCivil(year: 2030, month: 1, day: 15, hour: 10),
      ),
    );
    final event = (await events.create(
      cal.CalendarEventCreateRequest(
        calendarId: collection.calendarId,
        content: content,
      ),
    ))!;
    final published = await events.saveAndNotify(
      cal.CalendarSchedulingSaveRequest(
        eventId: event.eventId,
        expectedRevision: 1,
        commandId: uuids.v4obj(),
        content: content,
        recipients: [address],
      ),
    );
    final delivery = (await organizer.schedulingDemo.processSchedulingForDemo(
      event.eventId,
      address,
    ))!;
    final invitation = await attendee.schedulingDemo
        .receivePublishedInvitationForDemo(delivery);
    final proposal = await access.proposeAttendeeCounter(
      cal.CalendarAttendeeCounterCommand(
        invitationId: invitation.entryId,
        expectedInvitationRevision: invitation.entryRevision,
        commandId: uuids.v4obj(),
        timing: cal.CalendarEventTiming(
          kind: cal.CalendarEventTimeKind.utc,
          start: cal.CalendarEventCivil(
            year: 2030,
            month: 1,
            day: 15,
            hour: 11,
          ),
          end: cal.CalendarEventCivil(year: 2030, month: 1, day: 15, hour: 12),
        ),
        comment: 'Synthetic proposal from attendee',
      ),
    );
    await organizer.schedulingDemo.processSchedulingForDemo(
      event.eventId,
      address,
    );
    final received = await organizer.schedulingDemo
        .receiveAttendeeCounterForDemo(event.eventId, proposal.proposalId);
    final candidates = await events.listEventCounters(event.eventId);
    final review = candidates.singleWhere((row) => row.proposalId == received);
    final resolution = await events.decideEventCounter(
      cal.CalendarEventCounterDecision(
        eventId: event.eventId,
        proposalId: review.proposalId,
        publicationId: review.publicationId,
        generation: review.publicationGeneration,
        expectedEventRevision: review.eventRevision,
        sourceDigest: review.sourceDigest,
        commandId: uuids.v4obj(),
        accept: false,
      ),
    );
    await organizer.schedulingDemo.processSchedulingForDemo(
      event.eventId,
      address,
    );
    final decline = resolution.declineDeliveryId!;
    try {
      await attendee.schedulingDemo.receiveCorrelatedDeclineForDemo(
        decline,
        uuids.v4obj(),
      );
      throw StateError('Incorrect correlation was accepted');
    } on cal.CalendarException catch (error) {
      if (error.code != cal.CalendarFailureCode.accessDenied) rethrow;
    }
    final match = await attendee.schedulingDemo.receiveCorrelatedDeclineForDemo(
      decline,
      proposal.proposalId,
    );
    final retry = await attendee.schedulingDemo.receiveCorrelatedDeclineForDemo(
      decline,
      proposal.proposalId,
    );
    final state = await access.attendeeCounters(invitation.entryId);
    final source = await access.attendeeCounterSource(
      invitation.entryId,
      proposal.proposalId,
    );
    if (match != proposal.proposalId ||
        retry != match ||
        !state.canPropose ||
        state.proposals.single.declinedAt == null ||
        !source.proposal.contains('METHOD:COUNTER') ||
        !source.decline!.contains('METHOD:DECLINECOUNTER') ||
        (await access.getInvitation(invitation.entryId)).revision !=
            invitation.entryRevision ||
        (await events.schedulingStatus(event.eventId)).publicationId !=
            published.publicationId) {
      throw StateError(
        'Synthetic COUNTER round trip changed invitation or publication state',
      );
    }
    stdout.writeln(
      'PASS: two authenticated users on independent hosts completed the synthetic COUNTER and correlated decline round trip.',
    );
    return invitation.entryId;
  } finally {
    attendee.close();
    organizer.close();
  }
}

final class _RecurringInvitationSmoke {
  const _RecurringInvitationSmoke(
    this.attendee,
    this.organizer,
    this.address,
    this.eventId,
    this.invitation,
    this.current, {
    this.original,
  });
  final Client attendee, organizer;
  final String address;
  final cal.UuidValue eventId;
  final cal.CalendarInvitationReceipt invitation;
  final cal.CalendarSchedulingReceipt current;
  final cal.CalendarEventTiming? original;

  static Future<_RecurringInvitationSmoke> seed(
    int port,
    Map settings, {
    bool instance = false,
    bool publishNewer = true,
  }) async {
    final attendee = Client('http://localhost:$port/')
      ..authSessionManager = ClientAuthSessionManager(
        storage: _RecoveryStorage(),
      );
    final organizer = Client('http://localhost:${port + 100}/')
      ..authSessionManager = ClientAuthSessionManager(
        storage: _RecoveryStorage(),
      );
    try {
      final recipient = await attendee.emailIdp.login(
        email: 'alice@example.invalid',
        password: settings['demoAlicePassword'] as String,
      );
      final owner = await organizer.emailIdp.login(
        email: 'bob@example.invalid',
        password: settings['demoBobPassword'] as String,
      );
      await attendee.auth.updateSignedInUser(recipient);
      await organizer.auth.updateSignedInUser(owner);
      final address = 'mailto:demo-${recipient.authUserId}@example.invalid';
      final module = organizer.modules.serverpod_calendar;
      final events = module.calendarEvent;
      const uuid = cal.Uuid();
      final calendar = (await module.calendar.create(
        cal.CalendarCreateRequest(
          displayName: 'Recurring REFRESH ${uuid.v4obj()}',
          availabilityZoneId: 'UTC',
          noRuleFallback: cal.CalendarNoRuleFallback.free,
        ),
      ))!;
      final content = cal.CalendarEventContent(
        summary: 'Original recurring meeting',
        timing: cal.CalendarEventTiming(
          kind: cal.CalendarEventTimeKind.utc,
          start: cal.CalendarEventCivil(year: 2030, month: 1, day: 1, hour: 9),
          duration: cal.CalendarEventDuration(hours: 1),
        ),
        recurrence: cal.CalendarEventRecurrence(
          inclusions: [],
          exclusions: [],
          rule: const cal.CalendarEventRule(
            frequency: cal.CalendarEventFrequency.daily,
            count: 3,
            byDay: [],
            byMonthDay: [],
            byYearDay: [],
            byWeekNo: [],
            byMonth: [],
            byHour: [],
            byMinute: [],
            bySetPosition: [],
          ),
        ),
      );
      final event = (await events.create(
        cal.CalendarEventCreateRequest(
          calendarId: calendar.calendarId,
          content: content,
        ),
      ))!;
      Future<cal.CalendarSchedulingReceipt> publish(
        cal.CalendarEventContent data,
        int revision,
      ) => events.saveAndNotify(
        cal.CalendarSchedulingSaveRequest(
          eventId: event.eventId,
          expectedRevision: revision,
          commandId: uuid.v4obj(),
          content: data,
          recipients: [address],
        ),
      );
      final first = await publish(content, 1);
      final initial = (await organizer.schedulingDemo.processSchedulingForDemo(
        event.eventId,
        address,
      ))!;
      final invitation = await attendee.schedulingDemo
          .receivePublishedInvitationForDemo(initial);
      if (instance) {
        final attendeeModule = attendee.modules.serverpod_calendar;
        final destination = (await attendeeModule.calendar.create(
          cal.CalendarCreateRequest(
            displayName: 'Occurrence refresh destination ${uuid.v4obj()}',
            availabilityZoneId: 'UTC',
            noRuleFallback: cal.CalendarNoRuleFallback.free,
          ),
        ))!;
        await attendeeModule.calendarInvitation.adopt(
          cal.CalendarInvitationAdoptionRequest(
            invitationId: invitation.entryId,
            expectedRevision: invitation.entryRevision,
            sourceId: invitation.sourceId,
            calendarId: destination.calendarId,
            expectedCalendarRevision: destination.revision,
          ),
        );
        final original = content.timing.copyWith(
          start: content.timing.start.copyWith(day: 2),
          duration: null,
        );
        Future<cal.CalendarSchedulingReceipt> move(
          int hour,
          int revision,
        ) async {
          await events.changeOccurrence(
            cal.CalendarEventOccurrenceChange(
              eventId: event.eventId,
              expectedRevision: revision,
              originalStart: original,
              action: cal.CalendarEventOccurrenceAction.replaceSingleTiming,
              replacement: original.copyWith(
                start: original.start.copyWith(hour: hour),
                duration: cal.CalendarEventDuration(hours: 1),
              ),
            ),
          );
          return publish(content, revision + 1);
        }

        final prior = await move(11, first.eventRevision);
        await organizer.schedulingDemo.processSchedulingForDemo(
          event.eventId,
          address,
        );
        final seededRequest = await organizer.schedulingDemo.simulateRefresh(
          event.eventId,
          uuid.v4obj(),
          address,
          original,
        );
        final review = await events.listEventRefresh(event.eventId, 1, null);
        final seededResend = await events.resendEventRefresh(
          cal.CalendarRefreshResendCommand(
            eventId: event.eventId,
            requestId: seededRequest,
            publicationId: prior.publicationId,
            generation: review.generation!,
            commandId: uuid.v4obj(),
          ),
        );
        final deadline = DateTime.now().add(const Duration(seconds: 15));
        while (true) {
          await organizer.schedulingDemo.processSchedulingForDemo(
            event.eventId,
            address,
          );
          final row = (await events.listEventRefresh(
            event.eventId,
            1,
            null,
          )).entries.single;
          if (row.resendState == cal.CalendarSchedulingDeliveryState.accepted) {
            break;
          }
          if (DateTime.now().isAfter(deadline)) {
            throw StateError(
              'Synthetic detached REFRESH resend did not accept: ${row.resendState}',
            );
          }
          await Future<void>.delayed(const Duration(milliseconds: 200));
        }
        final detached = await attendee.schedulingDemo
            .receivePublishedInvitationForDemo(seededResend.resendId);
        final current = publishNewer
            ? await move(13, prior.eventRevision)
            : prior;
        return _RecurringInvitationSmoke(
          attendee,
          organizer,
          address,
          event.eventId,
          detached,
          current,
          original: original,
        );
      }
      final current = await publish(
        content.copyWith(summary: 'Updated recurring meeting'),
        first.eventRevision,
      );
      return _RecurringInvitationSmoke(
        attendee,
        organizer,
        address,
        event.eventId,
        invitation,
        current,
      );
    } catch (_) {
      attendee.close();
      organizer.close();
      rethrow;
    }
  }

  Future<void> finish() async {
    final access = attendee.modules.serverpod_calendar.calendarInvitation;
    final events = organizer.modules.serverpod_calendar.calendarEvent;
    await organizer.schedulingDemo.processSchedulingForDemo(eventId, address);
    final queued = await access.attendeeRefresh(invitation.entryId);
    final request = await organizer.schedulingDemo
        .receiveAttendeeRefreshForDemo(eventId, queued.deliveryId!);
    final page = await events.listEventRefresh(eventId, 8, null);
    final review = page.entries.singleWhere((row) => row.requestId == request);
    if (jsonEncode(review.originalStart?.toJson()) !=
            jsonEncode(original?.toJson()) ||
        page.publicationId != current.publicationId) {
      throw StateError(
        'Recurring REFRESH did not resolve the current publication',
      );
    }
    final resend = await events.resendEventRefresh(
      cal.CalendarRefreshResendCommand(
        eventId: eventId,
        requestId: request,
        publicationId: page.publicationId!,
        generation: page.generation!,
        commandId: const cal.Uuid().v4obj(),
      ),
    );
    await organizer.schedulingDemo.processSchedulingForDemo(eventId, address);
    final returned = await attendee.schedulingDemo
        .receivePublishedInvitationForDemo(resend.resendId);
    final reviewed = await access.getInvitation(invitation.entryId);
    if (returned.entryId != invitation.entryId ||
        returned.sourceId == invitation.sourceId ||
        (original == null
            ? reviewed.summary != 'Updated recurring meeting'
            : reviewed.timing?.start.hour != 13 ||
                  reviewed.originalStart?.start.hour != 9) ||
        !reviewed.recurring) {
      throw StateError(
        'Synthetic recurring REFRESH did not return the current invitation',
      );
    }
    stdout.writeln(
      'PASS: ${original == null ? 'recurring master' : 'single occurrence'} REFRESH round trip across two authenticated synthetic hosts.',
    );
  }

  Future<void> finishCounter({bool accept = false}) async {
    final access = attendee.modules.serverpod_calendar.calendarInvitation;
    final events = organizer.modules.serverpod_calendar.calendarEvent;
    await organizer.schedulingDemo.processSchedulingForDemo(eventId, address);
    final proposal = (await access.attendeeCounters(invitation.entryId))
        .proposals
        .single;
    final received = await organizer.schedulingDemo
        .receiveAttendeeCounterForDemo(eventId, proposal.proposalId);
    final review = (await events.listEventCounters(eventId))
        .singleWhere((row) => row.proposalId == received);
    if ((accept ? !review.canAccept : !review.canDecline) ||
        jsonEncode(review.originalStart?.toJson()) !=
            jsonEncode(original?.toJson())) {
      throw StateError(
        'Detached proposal did not preserve its exact review original',
      );
    }
    final decision = await events.decideEventCounter(
      cal.CalendarEventCounterDecision(
        eventId: eventId,
        proposalId: review.proposalId,
        publicationId: review.publicationId,
        generation: review.publicationGeneration,
        expectedEventRevision: review.eventRevision,
        sourceDigest: review.sourceDigest,
        commandId: const cal.Uuid().v4obj(),
        accept: accept,
      ),
    );
    final delivery = await organizer.schedulingDemo.processSchedulingForDemo(
      eventId,
      address,
    );
    if (accept) {
      final status = await events.schedulingStatus(eventId);
      if (status.publicationKind !=
              cal.CalendarSchedulingPublicationKind.occurrenceTimingUpdate ||
          status.publicationId != decision.publicationId ||
          delivery == null) {
        throw StateError(
          'Occurrence acceptance did not send a detached REQUEST',
        );
      }
      final returned = await attendee.schedulingDemo
          .receivePublishedInvitationForDemo(delivery);
      final pending = await access.occurrenceApplication(invitation.entryId);
      if (returned.entryId != invitation.entryId ||
          !pending.canApply ||
          pending.proposedOccurrence?.timing.start.hour != 14 ||
          pending.currentOccurrence?.timing.start.hour == 14) {
        throw StateError(
          'Detached acceptance did not wait for explicit attendee Apply',
        );
      }
      await access.applyOccurrenceUpdate(
        cal.CalendarInvitationOccurrenceApplyRequest(
          invitationId: pending.invitationId,
          sourceId: pending.incomingSourceId!,
          linkId: pending.linkId,
          expectedInvitationRevision: pending.invitationRevision,
          expectedEventRevision: pending.eventRevision,
          expectedCalendarRevision: pending.calendarRevision,
          expectedApplicationRevision: pending.applicationRevision,
          expectedOccurrenceRevision: pending.occurrenceRevision,
        ),
      );
      if ((await access.occurrenceApplication(invitation.entryId))
              .currentOccurrence
              ?.timing
              .start
              .hour !=
          14) {
        throw StateError(
          'Explicit Apply did not retain the accepted occurrence timing',
        );
      }
      stdout.writeln(
        'PASS: single occurrence COUNTER acceptance and detached Apply across two authenticated synthetic hosts.',
      );
      return;
    }
    final correlated = await attendee.schedulingDemo
        .receiveCorrelatedDeclineForDemo(
          decision.declineDeliveryId!,
          proposal.proposalId,
        );
    final source = await access.attendeeCounterSource(
      invitation.entryId,
      proposal.proposalId,
    );
    const rid = 'RECURRENCE-ID:20300102T090000Z';
    if (correlated != proposal.proposalId ||
        !source.proposal.contains(rid) ||
        source.decline?.contains(rid) != true ||
        (await access.attendeeCounters(invitation.entryId))
                .proposals
                .single
                .declinedAt ==
            null ||
        (await events.schedulingStatus(eventId)).publicationId !=
            current.publicationId) {
      throw StateError(
        'Detached COUNTER decline did not correlate without changing the publication',
      );
    }
    stdout.writeln(
      'PASS: single occurrence COUNTER and correlated decline across two authenticated synthetic hosts.',
    );
  }

  void close() {
    attendee.close();
    organizer.close();
  }
}

final class _RecoveryStorage implements ClientAuthSuccessStorage {
  AuthSuccess? value;
  @override
  Future<AuthSuccess?> get() async => value;
  @override
  Future<void> set(AuthSuccess? data) async {
    value = data;
  }
}

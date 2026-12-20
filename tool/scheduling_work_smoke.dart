import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    show Uuid;

final class _Probe {
  _Probe(this.process, this.lines, this.log);
  final Process process;
  final StreamIterator<String> lines;
  final IOSink log;
  bool stopped = false;
  Completer<void>? submitted;
  Future<Object?> command(Map<String, Object?> input) async {
    process.stdin.writeln(jsonEncode(input));
    await process.stdin.flush();
    while (await lines.moveNext().timeout(const Duration(seconds: 60))) {
      log.writeln(lines.current);
      if (lines.current == 'SCHEDULING_SUBMITTED') submitted?.complete();
      if (lines.current.startsWith('SCHEDULING_RESULT ')) {
        return jsonDecode(lines.current.substring('SCHEDULING_RESULT '.length));
      }
    }
    throw StateError('Owned scheduling probe exited without result');
  }

  Future<void> stop() async {
    if (!stopped) {
      stopped = true;
      if (Platform.isWindows) {
        await Process.run('taskkill', ['/PID', '${process.pid}', '/T', '/F']);
      } else {
        process.kill(ProcessSignal.sigkill);
      }
      await process.exitCode;
    }
    await lines.cancel();
    await log.close();
  }
}

/// Real independent Serverpod processes, leases, actual holder loss and takeover.
Future<void> main(List<String> args) async {
  final root = Directory.current.absolute.path, probes = <_Probe>[];
  final fixtures = <Map<String, dynamic>>[];
  final informationOccurrences = args.contains('--information-occurrences');
  final recurringRefresh = args.contains('--recurring-refresh');
  final instanceRefresh = args.contains('--instance-refresh');
  final refresh =
      args.contains('--refresh') || recurringRefresh || instanceRefresh;
  final acceptsInstance = args.contains('--accept-instance-counter');
  final instanceCounter =
      args.contains('--instance-counter') || acceptsInstance;
  final counter = args.contains('--counter') || instanceCounter;
  final organizerAdd = args.contains('--organizer-add');
  final replyBatch = args.contains('--reply-batch');
  // Avoid recompiling the probe on each Windows process restart.
  final compiled =
      Platform.isWindows ||
      informationOccurrences ||
      args.contains('--compiled') ||
      refresh ||
      counter ||
      organizerAdd ||
      replyBatch;
  final compiledProbe =
      '$root/.local/scheduling-work-probe${Platform.isWindows ? '.exe' : ''}';
  if (compiled) {
    final build = await Process.run(
      Platform.resolvedExecutable,
      [
        'compile',
        'exe',
        'test/support/scheduling_work_probe.dart',
        '-o',
        compiledProbe,
      ],
      workingDirectory:
          '$root/example/calendar_example/calendar_example_server',
    );
    if (build.exitCode != 0) {
      throw StateError(
        'Owned scheduling probe compilation failed: ${build.stderr}',
      );
    }
  }
  Future<_Probe> start(String name) async {
    final p = await Process.start(
      compiled ? compiledProbe : Platform.resolvedExecutable,
      compiled
          ? [name]
          : ['run', 'test/support/scheduling_work_probe.dart', name],
      workingDirectory:
          '$root/example/calendar_example/calendar_example_server',
      environment: {
        // The probe uses stdin and stdout. Let the OS bind every listener
        // directly, including on replacement workers after process loss.
        'SERVERPOD_API_SERVER_PORT': '0',
        'SERVERPOD_INSIGHTS_SERVER_PORT': '0',
        'SERVERPOD_WEB_SERVER_PORT': '0',
        if (counter ||
            organizerAdd ||
            recurringRefresh ||
            instanceRefresh ||
            replyBatch)
          'CALENDAR_SCHEDULING_COUNTER_PROBE': 'true',
      },
    );
    final log = File('$root/.local/scheduling-worker-$name.log').openWrite();
    p.stderr.listen(log.add);
    final lines = StreamIterator(
      p.stdout.transform(utf8.decoder).transform(const LineSplitter()),
    );
    final probe = _Probe(p, lines, log);
    probes.add(probe);
    while (await lines.moveNext().timeout(const Duration(seconds: 90))) {
      log.writeln(lines.current);
      if (lines.current == 'SCHEDULING_READY') return probe;
    }
    throw StateError(
      'Owned scheduling probe $name failed to start. '
      'See .local/scheduling-worker-$name.log.',
    );
  }

  Future<void> drainPublication(
    _Probe probe,
    Map<String, dynamic> fixture,
  ) async {
    final deadline = DateTime.now().add(const Duration(seconds: 60));
    while (DateTime.now().isBefore(deadline)) {
      await probe.command({'command': 'work'});
      final state =
          (await probe.command({'command': 'inspect', ...fixture})) as Map;
      if (state['state'] == 'accepted') return;
      if (!{'pending', 'claimed'}.contains(state['state'])) {
        throw StateError(
          'Range prerequisite publication did not accept: ${state['state']}',
        );
      }
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    throw StateError(
      'Range prerequisite publication did not drain within its bounded deadline',
    );
  }

  try {
    var a = await start('a');
    final b = await start('b');
    if (organizerAdd) {
      for (final pause in ['before', 'after']) {
        final fixture = (await b.command({
          'command': 'seed',
          'plainRecurring': true,
        })) as Map<String, dynamic>;
        fixtures.add(fixture);
        await drainPublication(b, fixture);
        Future<Map> inspect({bool expire = false}) async => (await b.command({
          'command': 'inspect-organizer-add',
          ...fixture,
          'expireLease': expire,
        })) as Map;
        Future<void> lose(
          String stage,
          Map<String, Object?> packet,
          Future<void> Function() check,
        ) async {
          a.submitted = Completer<void>();
          final lost = a
              .command({...packet, 'pause': pause})
              .then<void>((_) {}, onError: (Object _, StackTrace _) {});
          await a.submitted!.future.timeout(const Duration(seconds: 40));
          await check();
          await a.stop();
          await lost;
          a = await start('organizer-add-$stage-$pause');
        }

        final input = {
          'command': 'organizer-add',
          ...fixture,
          'key': Uuid().v4(),
        };
        await lose('commit', input, () async {
          final view = await inspect();
          if (view['originals'] != (pause == 'after' ? 1 : 0) ||
              (view['addition'] != null) != (pause == 'after') ||
              view['publication'] != fixture['publicationId']) {
            throw StateError(
              'ADD native, basis and outbox changes became partially visible',
            );
          }
        });
        final responses = (await Future.wait([
          a.command(input),
          b.command(input),
        ])).cast<Map>();
        final stable = responses.first['additionId'];
        if (stable == null || stable != responses.last['additionId']) {
          throw StateError(
            'Competing organizer ADD commands lost the same receipt',
          );
        }
        await lose(
          'submit',
          {'command': 'work', 'organizerAdd': true},
          () async {
            await b.command({'command': 'work'});
            final row = await inspect();
            if (row['state'] != 'claimed' || row['attempts'] != 1) {
              throw StateError('A competing host bypassed the ADD lease');
            }
          },
        );
        await inspect(expire: true);
        await b.command({'command': 'work'});
        final row = await inspect();
        if (row['state'] != 'accepted' || row['attempts'] != 2) {
          throw StateError(
            'ADD delivery did not recover after actual process loss',
          );
        }
        final evidence = [
          for (final line in await File(
            '$root/.local/scheduling-worker-organizer-add-acceptance.jsonl',
          ).readAsLines())
            if ((jsonDecode(line) as Map)['publication'] == stable)
              jsonDecode(line) as Map,
        ];
        if (evidence.length != (pause == 'after' ? 2 : 1) ||
            evidence.any(
              (item) =>
                  item['key'] != row['key'] ||
                  item['digest'] != item['decodedDigest'] ||
                  item['digest'] != evidence.first['digest'] ||
                  item['mimeDigest'] != evidence.first['mimeDigest'],
            )) {
          throw StateError(
            'ADD transport changed its stable delivery identity or MIME',
          );
        }
      }
      stdout.writeln(
        'PASS: organizer ADD recovered atomic commit and fenced submission across two independent hosts.',
      );
      return;
    }
    if (counter) {
      for (final pause in ['before', 'after']) {
        final fixture = (await b.command({
          'command': 'seed',
          'method': instanceCounter ? 'REQUEST' : 'REPLY',
          if (acceptsInstance) 'nativeInstanceCounter': true,
        })) as Map<String, dynamic>;
        fixtures.add(fixture);
        await drainPublication(b, fixture);
        Future<Map> inspect([Map<String, Object?> fields = const {}]) async =>
            (await b.command({
              'command': 'inspect-counter',
              ...fixture,
              ...fields,
            })) as Map;
        Future<void> lose(
          String name,
          Map<String, Object?> input,
          Future<void> Function() during,
        ) async {
          a.submitted = Completer<void>();
          final lost = a
              .command({...input, 'pause': pause})
              .then<void>((_) {}, onError: (Object _, StackTrace _) {});
          await a.submitted!.future.timeout(const Duration(seconds: 40));
          await during();
          await a.stop();
          await lost;
          a = await start('counter-$name-$pause');
        }

        final after = pause == 'after';
        final intake = {
          'command': 'counter',
          ...fixture,
          'key': Uuid().v4(),
          if (instanceCounter) 'original': '20261103T090000Z',
          if (instanceCounter) 'point': '20261103T110000Z',
        };
        await lose('intake', intake, () async {
          if ((await inspect())['proposals'] != (after ? 1 : 0)) {
            throw StateError('COUNTER receipt became partially visible');
          }
        });
        final raced = (await Future.wait([
          a.command(intake),
          b.command(intake),
        ])).cast<Map>();
        if (raced.first['id'] == null ||
            raced.first['id'] != raced.last['id']) {
          throw StateError('Cross-host COUNTER receipt race did not converge');
        }
        final decline = {
          ...intake,
          'key': Uuid().v4(),
          'proposalId': raced.first['id'],
        };
        await lose('decision', decline, () async {
          final state = await inspect();
          if ((state['status'] as List).single !=
                  (after ? 'declined' : 'pending') ||
              state['publication'] != fixture['publicationId']) {
            throw StateError(
              'Decline commit changed the publication or lost atomicity',
            );
          }
        });
        final resolution = (await b.command(decline)) as Map;
        if (resolution['unchanged'] != after ||
            resolution['declineDeliveryId'] == null) {
          throw StateError('COUNTER decline receipt did not recover');
        }
        final delivery = {'declineId': resolution['declineDeliveryId']};
        await lose('transport', {'command': 'work', 'counter': true}, () async {
          await b.command({'command': 'work'});
          final claimed = await inspect(delivery);
          if (claimed['state'] != 'claimed' ||
              (claimed['attempts'] as List).length != 1) {
            throw StateError(
              'Competing host bypassed the COUNTER decline lease',
            );
          }
        });
        await inspect({...delivery, 'expireLease': true});
        await b.command({'command': 'work'});
        final recovered = await inspect(delivery);
        if (recovered['state'] != 'accepted' ||
            recovered['instance'] != instanceCounter ||
            jsonEncode(recovered['attempts']) !=
                jsonEncode(['uncertain', 'accepted'])) {
          throw StateError(
            'COUNTER decline did not recover one fenced transport',
          );
        }
        final evidence = [
          for (final line in await File(
            '$root/.local/scheduling-worker-counter-acceptance.jsonl',
          ).readAsLines())
            if ((jsonDecode(line) as Map)['key'] ==
                resolution['declineDeliveryId'])
              jsonDecode(line) as Map,
        ];
        if (evidence.length != (after ? 2 : 1) ||
            evidence.any(
              (row) =>
                  row['digest'] != row['decodedDigest'] ||
                  row['digest'] != evidence.first['digest'] ||
                  row['mimeDigest'] != evidence.first['mimeDigest'],
            )) {
          throw StateError('COUNTER decline recovery changed immutable bytes');
        }
        if (instanceCounter && !acceptsInstance) continue;
        final second = (await b.command({
          ...intake,
          'key': Uuid().v4(),
          'point': '20261104T090000Z',
        })) as Map;
        final accept = {
          ...intake,
          'key': Uuid().v4(),
          'proposalId': second['id'],
          'accept': true,
        };
        await lose('acceptance', accept, () async {
          final state = await inspect();
          if (((state['status'] as List).contains('accepted')) != after ||
              (state['publication'] != fixture['publicationId']) != after) {
            throw StateError(
              'Acceptance did not expose the REQUEST and decision together',
            );
          }
        });
        final accepted = (await b.command(accept)) as Map;
        if (accepted['unchanged'] != after ||
            accepted['publicationId'] == fixture['publicationId'] ||
            accepted['publicationId'] == null) {
          throw StateError(
            'COUNTER acceptance did not recover its committed REQUEST',
          );
        }
        final publication = {
          ...fixture,
          'publicationId': accepted['publicationId'],
        };
        if (!acceptsInstance) {
          await drainPublication(b, publication);
          continue;
        }
        final inspectPublication = {'command': 'inspect', ...publication};
        await lose('request-transport', {'command': 'work'}, () async {
          await b.command({'command': 'work'});
          final state = (await b.command(inspectPublication)) as Map;
          if (state['state'] != 'claimed' ||
              (state['attempts'] as List).length != 1) {
            throw StateError(
              'Competing host bypassed the detached REQUEST lease',
            );
          }
        });
        await Future<void>.delayed(const Duration(seconds: 7));
        await drainPublication(b, publication);
        final recoveredRequest = (await b.command(inspectPublication)) as Map;
        final requestEvidence = [
          for (final line in await File(
            '$root/.local/scheduling-worker-acceptance.jsonl',
          ).readAsLines())
            if ((jsonDecode(line) as Map)['publication'] ==
                accepted['publicationId'])
              jsonDecode(line) as Map,
        ];
        if (jsonEncode(recoveredRequest['attempts']) !=
                jsonEncode(['uncertain', 'accepted']) ||
            requestEvidence.length != (after ? 2 : 1) ||
            requestEvidence.any(
              (row) =>
                  row['key'] != recoveredRequest['key'] ||
                  row['digest'] != row['decodedDigest'] ||
                  row['digest'] != requestEvidence.first['digest'] ||
                  row['mimeDigest'] != requestEvidence.first['mimeDigest'],
            )) {
          throw StateError(
            'Detached REQUEST recovery changed immutable bytes or identity',
          );
        }
      }
      stdout.writeln(
        acceptsInstance
            ? 'PASS: two-host occurrence COUNTER intake, decline and acceptance recover across actual commit and detached REQUEST transport loss.'
            : instanceCounter
            ? 'PASS: two-host single-occurrence COUNTER intake and decline recover across actual commit and transport loss.'
            : 'PASS: two-host COUNTER intake and decision races, actual commit and transport loss, atomic accepted REQUEST and exact single-recipient decline recovery.',
      );
      return;
    }
    if (args.contains('--information') ||
        informationOccurrences ||
        args.contains('--information-commands')) {
      for (final restore in [false, true]) {
        for (final pause in ['before', 'after']) {
          final fixture = (await b.command({
            'command': 'seed',
            'method': restore ? 'INFORMATION_CANCEL' : 'INFORMATION',
            'occurrences': informationOccurrences,
          })) as Map<String, dynamic>;
          fixtures.add(fixture);
          final command = {
            'command': 'information-command',
            'eventId': fixture['eventId'],
            'revision': int.parse(fixture['revision'] as String),
            'restore': restore,
            'key': Uuid().v4obj().toString(),
          };
          a.submitted = Completer<void>();
          final lost = a
              .command({...command, 'pause': pause})
              .then<void>((_) {}, onError: (Object _, StackTrace _) {});
          await a.submitted!.future.timeout(const Duration(seconds: 30));
          await a.stop();
          await lost;
          final recovered = (await b.command(command)) as Map<String, dynamic>;
          final retry = (await b.command(command)) as Map<String, dynamic>;
          if (recovered['unchanged'] != (pause == 'after') ||
              retry['unchanged'] != true ||
              recovered['publicationId'] != retry['publicationId'] ||
              recovered['publications'] !=
                  (restore ? 3 : 2) + (informationOccurrences ? 1 : 0)) {
            throw StateError(
              'Information lifecycle commit loss changed atomic receipt/intent identity',
            );
          }
          a = await start('a-information-command-$restore-$pause');
        }
      }
      stdout.writeln(
        'PASS: information cancel/reopen actual loss before/after commit, atomic one-intent recovery and stable cross-process command receipts.',
      );
      if (args.contains('--information-commands')) return;
    }
    if (args.contains('--replies') || replyBatch) {
      final instances = args.contains('--instances') || replyBatch;
      final fixture = (await b.command({
        'command': 'seed',
        'plainRecurring': replyBatch,
        'method': instances
            ? 'INSTANCE_REPLY'
            : args.contains('--recurring')
            ? 'RECURRING_REPLY'
            : 'REPLY',
      })) as Map<String, dynamic>;
      fixtures.add(fixture);
      final raced = await Future.wait([
        for (final probe in [a, b])
          probe.command({
            'command': 'reply',
            ...fixture,
            'key': 'raced',
            'instance': instances,
            'batch': replyBatch,
          }),
      ]);
      final r0 = raced.first as Map, r1 = raced.last as Map;
      if (r0['receiptId'] != r1['receiptId'] ||
          [r0, r1].where((r) => r['unchanged'] == false).length != 1) {
        throw StateError('Independent-host reply deduplication failed');
      }
      if (replyBatch) {
        final mixed = (await b.command({
          'command': 'seed',
          'plainRecurring': true,
          'method': 'INSTANCE_REPLY',
        })) as Map<String, dynamic>;
        fixtures.add(mixed);
        final replyResults = (await Future.wait([
          a.command({
            'command': 'reply',
            ...mixed,
            'key': 'scalar-race',
            'instance': true,
          }),
          b.command({
            'command': 'reply',
            ...mixed,
            'key': 'batch-race',
            'batch': true,
            'allowConflict': true,
          }),
        ])).cast<Map>();
        final scalar = replyResults.first, grouped = replyResults.last;
        if (scalar['outcome'] == 'applied') {
          if (grouped['error'] != 'staleRevision' || scalar['responses'] != 1) {
            throw StateError('Scalar winner allowed a partial grouped reply');
          }
        } else if (scalar['outcome'] != 'conflict' ||
            grouped['outcome'] != 'applied' ||
            grouped['responses'] != 3 ||
            scalar['responses'] != 3) {
          throw StateError('Grouped winner failed to retain all exact targets');
        }
      }
      for (final pause in ['before', 'after']) {
        final fixture = (await b.command({
          'command': 'seed',
          'plainRecurring': replyBatch,
          'method': instances
              ? 'INSTANCE_REPLY'
              : args.contains('--recurring')
              ? 'RECURRING_REPLY'
              : 'REPLY',
        })) as Map<String, dynamic>;
        fixtures.add(fixture);
        a.submitted = Completer<void>();
        final lost = a
            .command({
              'command': 'reply',
              'instance': instances,
              'batch': replyBatch,
              ...fixture,
              'key': 'recover-$pause',
              'pause': pause,
            })
            .then<void>((_) {}, onError: (Object _, StackTrace _) {});
        await a.submitted!.future.timeout(const Duration(seconds: 30));
        await a.stop();
        await lost;
        final recovered = (await b.command({
          'command': 'reply',
          'instance': instances,
          'batch': replyBatch,
          ...fixture,
          'key': 'recover-$pause',
        })) as Map;
        if (recovered['unchanged'] != (pause == 'after') ||
            recovered['sources'] != (replyBatch ? 3 : 1) ||
            recovered['receipts'] != 1 ||
            recovered['responses'] != (replyBatch ? 3 : 1) ||
            recovered['outcome'] != 'applied' ||
            recovered['instance'] != instances) {
          throw StateError('Reply process-loss recovery violated atomicity');
        }
        if (pause == 'before') a = await start('reply-recovered');
      }
      stdout.writeln(
        'PASS: independent ${replyBatch
            ? 'finite-suffix'
            : instances
            ? 'instance'
            : args.contains('--recurring')
            ? 'recurring-master'
            : 'non-recurring'} reply hosts, raced stable keys, actual loss before commit and after commit, atomic recovery.',
      );
      return;
    }
    if (refresh) {
      final fixture = (await b.command({
        'command': 'seed',
        'method': recurringRefresh || instanceRefresh ? 'REQUEST' : 'REPLY',
        'plainRecurring': recurringRefresh,
      })) as Map<String, dynamic>;
      fixtures.add(fixture);
      await drainPublication(b, fixture);
      final intake = {
        'command': 'refresh',
        ...fixture,
        'key': Uuid().v4(),
        if (instanceRefresh) 'original': '20261103T090000Z',
      };
      final raced = (await Future.wait([a.command(intake), b.command(intake)]))
          .cast<Map>();
      if (raced.first['id'] != raced.last['id'] ||
          raced.any((row) => row['count'] != 1)) {
        throw StateError(
          'Competing REFRESH intake did not converge on one request',
        );
      }
      Future<void> lose(String name, Map<String, Object?> command) async {
        final submitted = a.submitted = Completer<void>();
        final pending = a.command(command);
        await Future.any<void>([
          submitted.future,
          pending.then<void>((_) {
            if (!submitted.isCompleted) {
              throw StateError(
                'REFRESH $name returned before the crash boundary',
              );
            }
          }),
        ]).timeout(const Duration(seconds: 30));
        await a.stop();
        await pending.then<void>((_) {}, onError: (Object _, StackTrace _) {});
        a = await start('refresh-$name');
      }

      for (final pause in ['before', 'after']) {
        final next = {...intake, 'key': Uuid().v4()};
        await lose('intake-$pause', {...next, 'pause': pause});
        final request = (await b.command(next)) as Map;
        final resend = {
          ...next,
          'requestId': request['id'],
          'key': Uuid().v4(),
        };
        await lose('resend-$pause', {...resend, 'pause': pause});
        final receipt = (await b.command(resend)) as Map;
        if (receipt['unchanged'] != (pause == 'after')) {
          throw StateError(
            'REFRESH resend receipt did not recover across hosts',
          );
        }
        final inspect = {
          'command': 'inspect-refresh',
          'resendId': receipt['id'],
        };
        try {
          await lose('transport-$pause', {'command': 'work', 'pause': pause});
        } catch (error) {
          final state = await b.command(inspect);
          throw StateError(
            'REFRESH transport $pause failed with $state: $error',
          );
        }
        final interrupted =
            (await b.command({...inspect, 'expireLease': true})) as Map;
        if (interrupted['state'] != 'claimed') {
          throw StateError(
            'REFRESH resend did not retain its interrupted lease',
          );
        }
        await b.command({'command': 'work'});
        final recovered = (await b.command(inspect)) as Map;
        if (recovered['state'] != 'accepted' ||
            recovered['instance'] != instanceRefresh ||
            jsonEncode(recovered['attempts']) !=
                jsonEncode(['uncertain', 'accepted'])) {
          throw StateError(
            'REFRESH resend did not recover one fenced delivery',
          );
        }
      }
      stdout.writeln(
        'PASS: two-host REFRESH intake race, receipt and resend recovery, and fenced synthetic transport recovery.',
      );
      return;
    }
    if (args.contains('--cutoff-lifecycle')) {
      for (final pause in ['before', 'after']) {
        final fixture = (await b.command({
          'command': 'seed',
          'method': 'REQUEST',
          'exceptionalRange': pause == 'after',
        })) as Map<String, dynamic>;
        fixtures.add(fixture);
        await drainPublication(b, fixture);
        var revision = 2;
        var expectedPublications = 1;
        for (final action in ['range', 'cancel', 'reopen', 'restore']) {
          final command = {
            'command': 'range-command',
            ...fixture,
            'wholeAction': action == 'cancel' || action == 'reopen'
                ? action
                : null,
            'restore': action == 'restore',
            'revision': revision,
            'key': Uuid().v4(),
          };
          if (action != 'range') {
            a.submitted = Completer<void>();
            final lost = a
                .command({...command, 'pause': pause})
                .then<void>((_) {}, onError: (Object _, StackTrace _) {});
            await a.submitted!.future.timeout(const Duration(seconds: 30));
            await a.stop();
            await lost;
          }
          final receipt = (await b.command(command)) as Map;
          if (receipt['publications'] != ++expectedPublications ||
              receipt['revision'] != ++revision ||
              receipt['unchanged'] != (action != 'range' && pause == 'after')) {
            throw StateError('Cutoff lifecycle recovery violated atomicity');
          }
          await drainPublication(b, {
            ...fixture,
            'publicationId': receipt['publicationId'],
          });
          if (action != 'range') {
            a = await start('a-cutoff-$action-$pause');
          }
        }
      }
      stdout.writeln(
        'PASS: cutoff whole-series cancel, reopening and range restoration recover on another host after actual process loss.',
      );
      return;
    }
    if (args.isEmpty ||
        args.contains('--range-commands') ||
        args.contains('--range-group') ||
        args.contains('--exceptional-range') ||
        args.contains('--exceptional-race-only')) {
      if (!args.contains('--exceptional-race-only')) {
        for (final restore in [false, true]) {
          for (final pause in ['before', 'after']) {
            final fixture = (await b.command({
              'command': 'seed',
              'method': 'REQUEST',
              'exceptionalRange': args.contains('--exceptional-range'),
            })) as Map<String, dynamic>;
            fixtures.add(fixture);
            await drainPublication(b, fixture);
            if (restore) {
              final cancellation = (await b.command({
                'command': 'range-command',
                ...fixture,
                'key': Uuid().v4(),
                'revision': 2,
              })) as Map<String, dynamic>;
              await drainPublication(b, {
                ...fixture,
                'publicationId': cancellation['publicationId'],
              });
            }
            final command = {
              'command': 'range-command',
              ...fixture,
              'restore': restore,
              'revision': restore ? 3 : 2,
              'key': Uuid().v4(),
            };
            a.submitted = Completer<void>();
            final lost = a
                .command({...command, 'pause': pause})
                .then<void>((_) {}, onError: (Object _, StackTrace _) {});
            await a.submitted!.future.timeout(const Duration(seconds: 30));
            await a.stop();
            await lost;
            final recovered =
                (await b.command(command)) as Map<String, dynamic>;
            if (recovered['publications'] != (restore ? 3 : 2) ||
                recovered['unchanged'] != (pause == 'after') ||
                recovered['revision'] != (restore ? 4 : 3)) {
              throw StateError(
                'Range command loss failed atomic receipt recovery',
              );
            }
            await drainPublication(b, {
              ...fixture,
              'publicationId': recovered['publicationId'],
            });
            a = await start('a-range-command-$restore-$pause');
          }
        }
      }
      if (args.contains('--exceptional-range') ||
          args.contains('--exceptional-race-only')) {
        final fixture = (await b.command({
          'command': 'seed',
          'method': 'REQUEST',
          'exceptionalRange': true,
        })) as Map<String, dynamic>;
        fixtures.add(fixture);
        await drainPublication(b, fixture);
        for (final restore in [false, true]) {
          final command = {
            'command': 'range-command',
            ...fixture,
            'restore': restore,
            'revision': restore ? 3 : 2,
            'key': Uuid().v4(),
          };
          final results = await Future.wait([
            a.command(command),
            b.command(command),
          ]);
          final first = results[0] as Map, second = results[1] as Map;
          if (first['publicationId'] != second['publicationId'] ||
              first['unchanged'] == second['unchanged'] ||
              first['publications'] != (restore ? 3 : 2) ||
              second['publications'] != (restore ? 3 : 2)) {
            throw StateError('Exceptional range race duplicated publication');
          }
          await drainPublication(b, {
            ...fixture,
            'publicationId': first['publicationId'],
          });
        }
        stdout.writeln(
          'PASS: exceptional range cancellation and restoration share one receipt across competing hosts.',
        );
        final competing = (await b.command({
          'command': 'seed',
          'method': 'REQUEST',
          'exceptionalRange': true,
        })) as Map<String, dynamic>;
        fixtures.add(competing);
        await drainPublication(b, competing);
        for (final restore in [false, true]) {
          final base = {
            'command': 'range-command',
            ...competing,
            'restore': restore,
            'revision': restore ? 3 : 2,
            'allowConflict': true,
          };
          final results = await Future.wait([
            a.command({...base, 'key': Uuid().v4()}),
            b.command({...base, 'key': Uuid().v4()}),
          ]);
          final rows = results.cast<Map>();
          final winners = rows
              .where((row) => row['publicationId'] != null)
              .toList();
          final losers = rows.where((row) => row['error'] != null).toList();
          if (winners.length != 1 ||
              losers.length != 1 ||
              !{
                'staleRevision',
                'dependencyConflict',
              }.contains(losers.single['error']) ||
              winners.single['publications'] != (restore ? 3 : 2)) {
            throw StateError(
              'Competing exceptional range commands were not fenced',
            );
          }
          await drainPublication(b, {
            ...competing,
            'publicationId': winners.single['publicationId'],
          });
        }
        stdout.writeln(
          'PASS: different exceptional range commands are fenced across competing hosts.',
        );
      }
      if (!args.contains('--exceptional-race-only')) {
        stdout.writeln(
          'PASS: outgoing range cancel/restore actual process loss before transaction commit and after commit, exact receipt recovery and atomic single-intent writes.',
        );
      }
      if (args.contains('--range-commands') ||
          args.contains('--exceptional-range') ||
          args.contains('--exceptional-race-only')) {
        return;
      }
    }
    final methods = args.contains('--information') || informationOccurrences
        ? ['INFORMATION', 'INFORMATION_CANCEL', 'INFORMATION_REOPEN']
        : args.contains('--range-only') || args.contains('--range-group')
        ? ['RANGE_CANCEL', 'RANGE_RESTORE']
        : args.contains('--mime-only')
        ? ['REQUEST', 'CANCEL']
        : args.contains('--projected-only')
        ? ['REOPEN', 'MASKRESTORE']
        : args.contains('--restore-only')
        ? ['RESTORE']
        : [
            'REQUEST',
            'CANCEL',
            'INSTANCE',
            'RESTORE',
            'REOPEN',
            'MASKRESTORE',
            'RANGE_CANCEL',
            'RANGE_RESTORE',
          ];
    for (final method in methods) {
      final first = (await a.command({
        'command': 'seed',
        'method': method,
        'occurrences': informationOccurrences,
      })) as Map<String, dynamic>;
      fixtures.add(first);
      await Future.wait([
        a.command({'command': 'work'}),
        b.command({'command': 'work'}),
      ]);
      final raced = (await b.command({
        'command': 'inspect',
        ...first,
      })) as Map<String, dynamic>;
      if (raced['state'] != 'accepted' ||
          (raced['attempts'] as List).length != 1) {
        throw StateError('Competing workers duplicated a live claim');
      }
      for (final pause in ['before', 'after']) {
        final fixture = (await b.command({
          'command': 'seed',
          'method': method,
          'occurrences': informationOccurrences,
        })) as Map<String, dynamic>;
        fixtures.add(fixture);
        a.submitted = Completer<void>();
        final lost = a
            .command({'command': 'work', 'pause': pause})
            .then<void>((_) {}, onError: (Object _, StackTrace _) {});
        await a.submitted!.future.timeout(const Duration(seconds: 30));
        await a.stop();
        await lost;
        await Future<void>.delayed(const Duration(seconds: 7));
        await b.command({'command': 'work'});
        final recovered = (await b.command({
          'command': 'inspect',
          ...fixture,
        })) as Map<String, dynamic>;
        if (recovered['state'] != 'accepted' ||
            jsonEncode(recovered['attempts']) !=
                jsonEncode(['uncertain', 'accepted'])) {
          throw StateError(
            'Actual holder loss did not recover with retained uncertain attempt',
          );
        }
        final accepted = await File(
          '$root/.local/scheduling-worker-acceptance.jsonl',
        ).readAsLines();
        final recorded = accepted
            .map((line) => jsonDecode(line) as Map<String, dynamic>)
            .where((v) => v['publication'] == fixture['publicationId'])
            .toList();
        if (recorded.length != (pause == 'after' ? 2 : 1) ||
            recorded.any((v) => v['key'] != recovered['key']) ||
            recorded.map((v) => v['digest']).toSet().length != 1 ||
            recorded.map((v) => v['mimeDigest']).toSet().length != 1 ||
            recorded.any(
              (v) =>
                  v['mimeDigest'] is! String ||
                  v['decodedDigest'] != v['digest'],
            )) {
          throw StateError(
            'Recovered $method submissions changed identity or bytes',
          );
        }
        if (pause == 'before' || method != methods.last) {
          a = await start('a-recovered-$method-$pause');
        }
      }
    }
    stdout.writeln(
      'PASS: ${methods.join(', ')} on two independent scheduling workers, competing claims, actual loss before/after synthetic acceptance, fenced stable-key recovery and byte-identical MIME/decoded payloads.',
    );
  } finally {
    try {
      final live = probes.where((p) => !p.stopped).toList();
      if (live.isNotEmpty) {
        for (final fixture in fixtures) {
          await live.first.command({'command': 'cleanup', ...fixture});
        }
      }
    } finally {
      for (final probe in probes) {
        if (!probe.stopped) await probe.stop();
      }
    }
  }
}

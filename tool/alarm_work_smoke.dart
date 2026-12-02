import 'dart:async';
import 'dart:convert';
import 'dart:io';

final class _Probe {
  _Probe(this.process, this.lines, this.errorLog, this.channel);
  final Process process;
  final StreamIterator<String> lines;
  final IOSink errorLog;
  bool exited = false;
  final File channel;
  int nonce = 0;
  Future<Object?> command(Map<String, Object?> value) async {
    await channel.writeAsString(
      jsonEncode({...value, 'nonce': ++nonce}),
      flush: true,
    );
    while (await lines.moveNext().timeout(const Duration(seconds: 30))) {
      errorLog.writeln('stdout: ${lines.current}');
      if (lines.current.startsWith('ALARM_WORK_RESULT ')) {
        return jsonDecode(lines.current.substring('ALARM_WORK_RESULT '.length));
      }
    }
    await errorLog.flush();
    throw StateError(
      'Worker probe exited without a result; inspect its ignored log',
    );
  }

  Future<void> stop() async {
    if (!exited) {
      if (Platform.isWindows) {
        await Process.run('taskkill', ['/PID', '${process.pid}', '/T', '/F']);
      } else {
        process.kill(ProcessSignal.sigkill);
      }
      await process.exitCode;
    }
    await lines.cancel();
    await errorLog.close();
  }
}

/// Two real independent Serverpod worker processes share only synthetic storage.
Future<void> main(List<String> args) async {
  final taskCutoff = args.contains('--task-cutoff');
  final eventFuture = args.contains('--event-future-content');
  final managedProbe = taskCutoff || eventFuture;
  final root = Directory.current.absolute.path;
  final probes = <_Probe>[];
  Map<String, dynamic>? fixture;
  Future<_Probe> start(String name) async {
    final channel = File('$root/.local/alarm-worker-$name.command.json');
    if (await channel.exists()) await channel.delete();
    final process = await Process.start(
      Platform.resolvedExecutable,
      [
        'run',
        'test/support/alarm_work_probe.dart',
        '$root/.local/alarm-worker-$name.command.json',
        name,
        if (taskCutoff) '--task-cutoff',
        if (eventFuture) '--event-future-content',
      ],
      workingDirectory:
          '$root/example/calendar_example/calendar_example_server',
      environment: {
        'SERVERPOD_API_SERVER_PORT': managedProbe
            ? (name == 'a' ? '20380' : '20480')
            : (name == 'a' ? '18380' : '18480'),
        'SERVERPOD_INSIGHTS_SERVER_PORT': managedProbe
            ? (name == 'a' ? '20381' : '20481')
            : (name == 'a' ? '18381' : '18481'),
        'SERVERPOD_WEB_SERVER_PORT': managedProbe
            ? (name == 'a' ? '20382' : '20482')
            : (name == 'a' ? '18382' : '18482'),
      },
    );
    final log = File('$root/.local/alarm-worker-$name.err.log').openWrite();
    process.stderr.listen(log.add);
    final lines = StreamIterator(
      process.stdout.transform(utf8.decoder).transform(const LineSplitter()),
    );
    final probe = _Probe(
      process,
      lines,
      log,
      File('$root/.local/alarm-worker-$name.command.json'),
    );
    probes.add(probe);
    unawaited(
      process.exitCode.then((_) {
        probe.exited = true;
      }),
    );
    while (await lines.moveNext().timeout(const Duration(seconds: 90))) {
      log.writeln('startup: ${lines.current}');
      if (lines.current == 'ALARM_WORK_READY') return probe;
    }
    throw StateError('Worker probe failed to initialize');
  }

  try {
    final both = [await start('a'), await start('b')];
    fixture =
        (await both.first.command({'command': 'seed'})) as Map<String, dynamic>;
    final claims = await Future.wait([
      for (final p in both) p.command({'command': 'claim'}),
    ]);
    final winners = [
      for (var i = 0; i < claims.length; i++)
        if ((claims[i] as List).isNotEmpty) i,
    ];
    if (winners.length != 1) {
      throw StateError('Competing processes claimed the same plan');
    }
    final winner = winners.single, survivor = 1 - winner;
    final old = (claims[winner] as List).single as Map<String, dynamic>;
    if (await both[survivor].command({'command': 'validate', 'lease': old}) !=
        true) {
      throw StateError('Committed ownership was not visible across processes');
    }
    await both[winner].stop(); // Actual process loss, not a rewritten lease.
    if (managedProbe) {
      final edited = (await both[survivor].command({
        'command': eventFuture ? 'event-future-content' : 'task-future-content',
        'fixture': fixture,
      })) as Map;
      final refreshed =
          (await both[survivor].command({'command': 'claim'})) as List;
      if (edited['saved'] != true ||
          edited['generation'] != 1 ||
          edited['dirty'] != true ||
          edited['state'] != 'pending' ||
          refreshed.length != 1 ||
          (refreshed.single as Map)['generation'] != 1 ||
          await both[survivor].command({'command': 'validate', 'lease': old}) !=
              false) {
        throw StateError(
          'Future content failed to refresh the lost plan without withdrawing its firing',
        );
      }
      if (eventFuture) {
        await both[survivor].command({
          'command': 'cleanup',
          'fixture': fixture,
        });
        fixture = null;
        stdout.writeln(
          'PASS: event future content refreshed the lost owner’s alarm plan without replacing its pending firing.',
        );
        return;
      }
      final masked = (await both[survivor].command({
        'command': 'task-cutoff',
        'fixture': fixture,
        'revision': 2,
      })) as Map;
      final newClaims =
          (await both[survivor].command({'command': 'claim'})) as List;
      if (masked['saved'] != true ||
          masked['generation'] != 2 ||
          masked['dirty'] != true ||
          masked['state'] != 'suppressed' ||
          newClaims.length != 1 ||
          (newClaims.single as Map)['generation'] != 2 ||
          await both[survivor].command({
                'command': 'validate',
                'lease': refreshed.single,
              }) !=
              false ||
          await both[survivor].command({'command': 'validate', 'lease': old}) !=
              false) {
        throw StateError('Task cutoff failed to fence the lost alarm worker');
      }
      final restored = (await both[survivor].command({
        'command': 'task-cutoff',
        'fixture': fixture,
        'restore': true,
        'revision': 3,
      })) as Map;
      if (restored['saved'] != true ||
          restored['generation'] != 3 ||
          restored['state'] != 'suppressed' ||
          await both[survivor].command({
                'command': 'validate',
                'lease': newClaims.single,
              }) !=
              false) {
        throw StateError('Task restoration resurrected an old firing or lease');
      }
      await both[survivor].command({'command': 'cleanup', 'fixture': fixture});
      fixture = null;
      stdout.writeln(
        'PASS: future content refreshed a lost task plan without replacing its pending firing. Cutoff and restoration preserved obsolete firing suppression.',
      );
      return;
    }
    await Future<void>.delayed(const Duration(seconds: 6));
    final recovered =
        (await both[survivor].command({'command': 'claim'})) as List;
    if (recovered.length != 1) {
      throw StateError('Survivor did not reclaim expired worker ownership');
    }
    final current = recovered.single as Map<String, dynamic>;
    if (current['fence'] <= old['fence'] ||
        current['owner'] == old['owner'] ||
        await both[survivor].command({'command': 'validate', 'lease': old}) !=
            false ||
        await both[survivor].command({
              'command': 'validate',
              'lease': current,
            }) !=
            true) {
      throw StateError('Stale worker fence remained valid after recovery');
    }
    await both[survivor].command({'command': 'cleanup', 'fixture': fixture});
    fixture = null;
    stdout.writeln(
      'PASS: independent Serverpod workers, competing committed claims, actual instance loss, expiry takeover and stale-owner fencing.',
    );
  } finally {
    if (fixture != null) {
      for (final probe in probes.where((p) => !p.exited)) {
        try {
          await probe.command({'command': 'cleanup', 'fixture': fixture});
          break;
        } catch (_) {}
      }
    }
    for (final probe in probes) {
      await probe.stop();
    }
  }
}

@TestOn('vm')
library;

import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart' show UuidValue;
import 'package:serverpod_calendar_core/serverpod_calendar_core.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:serverpod_calendar_server/src/task_source_values.dart';
import 'package:serverpod_calendar_server/src/availability_import_baseline.dart';
import 'package:serverpod_calendar_server/src/event_protocol_values.dart';
import 'package:test/test.dart';

import '../../../../serverpod_calendar_core/tool/compare_timezone_artifacts.dart';
import '../../tool/timezone_retained_import_source_proof.dart';
import 'availability_import_baseline_test.dart' show fixture;

void main() {
  final id = UuidValue.fromString('10000000-0000-4000-8000-000000000001');
  final now = DateTime.utc(2030, 1, 3);
  final version = NamedZoneResolver.dataVersion;
  final bytes = base64Decode(
    NamedZoneResolver.dataIdentityMaterial.substring(version.length + 1),
  );
  final manifest = jsonDecode(
    File('../../../toolchain.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  final candidate = {
    ...manifest,
    'timezone': {...manifest['timezone'] as Map, 'iana': '2026f'},
  };

  RetainedSourceZoneProof artifacts(Object? currentManifest) =>
      RetainedSourceZoneProof(
        currentBytes: bytes,
        currentToolchain: currentManifest,
        candidateBytes: bytes,
        candidateToolchain: candidate,
      );

  final proof = RetainedImportSourceProof(artifacts(manifest));

  test('requires an old build that matches the exact reviewed artifact', () {
    expect(
      () => RetainedImportSourceProof(artifacts(candidate)),
      throwsFormatException,
    );
  });

  test(
    'proves a clean named event baseline without revealing its contents',
    () {
      const uid = 'synthetic-retained-event@example.invalid';
      final content = CalendarEventContent(
        summary: 'Synthetic private event text',
        timing: CalendarEventTiming(
          kind: CalendarEventTimeKind.zoned,
          zoneId: 'Europe/Stockholm',
          start: CalendarEventCivil(year: 2030, month: 1, day: 3, hour: 9),
        ),
      );
      final protocol = eventProtocolBaseline(content, null, now, now);
      final baseline = eventImportBaseline(uid, content, null, protocol);
      final event = CalendarEventDataRecord(
        eventId: id,
        calendarId: id,
        protocolUid: uid,
        uidDigest: eventUidDigest(uid),
        protocolState: protocol,
        importBaseline: baseline,
        content: content,
        createdAt: now,
        updatedAt: now,
      );

      final evidence = proof.event(event, sourceRevision: 7);
      expect(evidence['outcome'], 'equivalent');
      expect(
        proof.snapshot({
          'family': 'event',
          'row': jsonDecode(jsonEncode(event.toJson())),
          'sourceRevision': 7,
        }),
        evidence,
      );
      expect(evidence['sourceRevision'], 7);
      expect(evidence['baselineDigest'], matches(r'^[0-9a-f]{64}$'));
      final encoded = jsonEncode(evidence);
      expect(encoded, isNot(contains(content.summary!)));
      expect(encoded, isNot(contains(uid)));
      expect(encoded, isNot(contains('Europe/Stockholm')));

      final changed = event.copyWith(
        content: content.copyWith(summary: 'Changed'),
      );
      expect(
        proof.event(changed, sourceRevision: 8)['reason'],
        'currentSourceChanged',
      );
      final obsolete = event.copyWith(
        importBaseline: baseline.copyWith(profile: 'obsolete'),
      );
      expect(
        proof.event(obsolete, sourceRevision: 8)['reason'],
        'baselineProfileMismatch',
      );
      final corrupted = event.copyWith(
        importBaseline: baseline.copyWith(
          canonicalValue: jsonEncode({
            'uid': uid,
            'content': {},
            'protocol': {},
          }),
        ),
      );
      expect(
        proof.event(corrupted, sourceRevision: 8)['reason'],
        'invalidRetainedSource',
      );
      expect(proof.event(event, sourceRevision: 7), evidence);
    },
  );

  test('proves clean availability and blocks a locally edited rule', () {
    final source = fixture();
    final baseline = availabilityImportBaseline(
      source.protocolUid,
      source.content,
      source.edits,
      source.protocolState,
    );
    final data = CalendarAvailabilityDataRecord(
      availabilityId: id,
      calendarId: id,
      protocolUid: source.protocolUid,
      uidDigest: eventUidDigest(source.protocolUid),
      protocolState: source.protocolState,
      importBaseline: baseline,
      timingOverrides: source.edits,
      content: source.content,
      createdAt: now,
      updatedAt: now,
    );

    final evidence = proof.availability(data, sourceRevision: 2);
    expect(evidence['outcome'], 'equivalent');
    expect(jsonEncode(evidence), isNot(contains(source.protocolUid)));
    final edited = data.copyWith(content: data.content.copyWith(priority: 5));
    expect(
      proof.availability(edited, sourceRevision: 3)['reason'],
      'currentSourceChanged',
    );
  });
  test(
    'proves a clean imported task and blocks local progress or detached state',
    () {
      final source = taskStorageProposal(
        parseIcalendarTaskCalendar(
          utf8.encode(
            [
              'BEGIN:VCALENDAR',
              'VERSION:2.0',
              'PRODID:-//Synthetic//EN',
              'BEGIN:VTODO',
              'UID:retained-task@example.invalid',
              'DTSTAMP:20300103T000000Z',
              'DTSTART:20300103T090000Z',
              'DUE:20300103T100000Z',
              'SUMMARY:Synthetic private task text',
              'END:VTODO',
              'END:VCALENDAR',
              '',
            ].join('\r\n'),
          ),
        ).series.single,
      );
      final master = source.state.master;
      final data = CalendarTaskDataRecord(
        taskId: id,
        calendarId: id,
        protocolUid: source.protocolUid,
        uidDigest: eventUidDigest(source.protocolUid),
        protocolVersion: master.version,
        content: master.content,
        progress: master.progress,
        assignees: [],
        createdAt: now,
        updatedAt: now,
        sourceState: source.state,
        importBaseline: source.importBaseline,
      );
      final evidence = proof.task(
        data,
        sourceRevision: 4,
        hasOccurrenceOrHistory: false,
      );
      expect(evidence['outcome'], 'equivalent');
      expect(jsonEncode(evidence), isNot(contains(source.protocolUid)));
      final edited = data.copyWith(
        progress: CalendarTaskProgress(percentComplete: 15),
      );
      expect(
        proof.task(
          edited,
          sourceRevision: 5,
          hasOccurrenceOrHistory: false,
        )['reason'],
        'currentSourceChanged',
      );
      expect(
        proof.task(
          data,
          sourceRevision: 4,
          hasOccurrenceOrHistory: true,
        )['reason'],
        'unsupportedCurrentSource',
      );
    },
  );
}

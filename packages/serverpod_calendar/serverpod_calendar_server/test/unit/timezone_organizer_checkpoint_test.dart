@TestOn('vm')
library;

import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart' show UuidValue;
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_server/src/calendar_module.dart'
    show verifyRetainedOrganizerCheckpoint;
import 'package:serverpod_calendar_server/src/event_wire_output.dart';
import 'package:serverpod_calendar_server/src/event_wire_storage.dart';
import 'package:test/test.dart';

void main() {
  test('validates retained organizer checkpoint and rejects drift', () {
    final eventId = UuidValue.fromString(
      '50000000-0000-4000-8000-000000000001',
    );
    final calendarId = UuidValue.fromString(
      '50000000-0000-4000-8000-000000000002',
    );
    const organizer = 'mailto:organizer@example.invalid';
    const attendee = 'mailto:attendee@example.invalid';
    final source = utf8.encode(
      [
        'BEGIN:VCALENDAR',
        'VERSION:2.0',
        'PRODID:-//Synthetic timezone fixture//EN',
        'BEGIN:VEVENT',
        'UID:organizer-test@example.invalid',
        'DTSTAMP:20300103T090000Z',
        'SEQUENCE:1',
        'DTSTART:20300104T090000Z',
        'DURATION:PT1H',
        'SUMMARY:Synthetic publication',
        'ORGANIZER:$organizer',
        'ATTENDEE:$attendee',
        'END:VEVENT',
        'END:VCALENDAR',
        '',
      ].join('\r\n'),
    );
    final event = eventStorageProposal(
      parseIcalendarEventCalendar(source).series.single,
    );
    final stamp = DateTime.utc(2030, 1, 3, 9);
    final state = event.protocolState;
    final snapshot = CalendarEventPolicySnapshot(
      eventId,
      calendarId,
      2,
      event.content,
      event.protocolUid,
      stamp,
      origin: CalendarEventOrigin.native,
      protocolState: state,
    );
    final payload = utf8.decode(
      serializeIcalendarSchedulingMessage(
        projectIcalendarRequestFields(
          parseIcalendarEventCalendar(eventExportBytes([snapshot])),
        ),
      ),
    );
    final publication = CalendarSchedulingPublicationRecord(
      scopeKey: 'synthetic',
      meetingId: eventId,
      generation: 1,
      method: 'REQUEST',
      protocolUid: event.protocolUid,
      sequence: 1,
      stamp: stamp,
      snapshot: jsonEncode({
        'eventId': eventId.toString(),
        'calendarId': calendarId.toString(),
        'revision': 2,
        'protocolUid': event.protocolUid,
        'updatedAt': stamp.toIso8601String(),
        'content': event.content.toJson(),
        'state': state.toJson(),
      }),
      projection: jsonEncode([
        event.content.toJson(),
        state.sourceMetadata?.toJson(),
        state.statusPresent,
        state.transparencyPresent,
      ]),
      payload: payload,
      payloadDigest: sha256.convert(utf8.encode(payload)).toString(),
      recipients: [attendee],
      commandId: calendarId,
      actorId: 'synthetic',
      requestDigest: 'synthetic',
      expectedRevision: 1,
      eventRevision: 2,
      createdAt: stamp,
      expiresAt: stamp.add(const Duration(days: 1)),
      outcome: 'pending',
    );
    CalendarSchedulingPublicationKind verify(
      CalendarSchedulingPublicationRecord record, {
      String address = organizer,
    }) => verifyRetainedOrganizerCheckpoint(
      record,
      purpose: CalendarSchedulingBindingPurpose.invitation,
      calendarId: calendarId,
      eventId: eventId,
      organizerAddress: address,
    );
    expect(verify(publication), CalendarSchedulingPublicationKind.request);
    expect(
      () => verify(publication.copyWith(projection: '[]')),
      throwsA(isA<CalendarException>()),
    );
    expect(
      () => verify(publication, address: attendee),
      throwsA(isA<CalendarException>()),
    );
  });
}

import 'dart:convert';

import 'package:enough_mail/mime.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import 'scheduling_mime.dart';

/// Attendee sender, organizer destination. No role/route is inferred from headers.
String composeSyntheticInvitationResponseMime(
  CalendarInvitationResponseSubmission submission, {
  required bool requireProtection,
  bool refresh = false,
  bool counter = false,
}) {
  if (requireProtection) {
    throw const SyntheticSchedulingMimeException(
      SyntheticSchedulingMimeError.protection,
    );
  }
  try {
    final grouped = submission.isOccurrenceSuffix;
    if (refresh && counter ||
        grouped && (refresh || counter) ||
        !isSyntheticSchedulingMailbox(submission.attendeeAddress) ||
        !isSyntheticSchedulingMailbox(submission.organizer.address)) {
      throw const SyntheticSchedulingMimeException(
        SyntheticSchedulingMimeError.profile,
      );
    }
    if (submission.payload.length > 32768) {
      throw const SyntheticSchedulingMimeException(
        SyntheticSchedulingMimeError.limitExceeded,
      );
    }
    final bytes = utf8.encode(submission.payload);
    if (bytes.length > 32768) {
      throw const SyntheticSchedulingMimeException(
        SyntheticSchedulingMimeError.limitExceeded,
      );
    }
    final method = counter
        ? 'COUNTER'
        : refresh
        ? 'REFRESH'
        : 'REPLY';
    final parsed = parseImipCalendarPart(
      ImipDecodedPart(
        mediaType: 'text/calendar',
        parameters: [
          ImipParameter('method', method),
          const ImipParameter('charset', 'UTF-8'),
          const ImipParameter('component', 'VEVENT'),
        ],
        body: bytes,
        protection: ImipProtection.none,
        limits: const ImipPartLimits(maxDecodedBytes: 32768),
      ),
      limits: const ImipPartLimits(maxDecodedBytes: 32768),
    );
    final message = parsed.eventMessage;
    if (message == null ||
        message.method !=
            (counter
                ? IcalendarSchedulingMethod.counter
                : refresh
                ? IcalendarSchedulingMethod.refresh
                : IcalendarSchedulingMethod.reply) ||
        (grouped
            ? message.events.length < 2 || message.events.length > 64
            : message.events.length != 1)) {
      throw const SyntheticSchedulingMimeException(
        SyntheticSchedulingMimeError.profile,
      );
    }
    final first = message.events.first;
    for (final event in message.events) {
      final zone = counter
          ? event.startTime?.zoneId
          : event.originalTime?.zoneId;
      if (event.isThisAndFuture ||
          grouped &&
              (!event.isOverride ||
                  event.stamp != first.stamp ||
                  event
                          .participants
                          .attendees
                          .singleOrNull
                          ?.participationStatus !=
                      first
                          .participants
                          .attendees
                          .singleOrNull
                          ?.participationStatus) ||
          counter &&
              event.isOverride &&
              event.originalTime?.zoneId != event.startTime?.zoneId ||
          counter && event.recurrence != null ||
          message.timeZones.length != (zone == null ? 0 : 1) ||
          zone != null && !message.timeZones.containsKey(zone)) {
        throw const SyntheticSchedulingMimeException(
          SyntheticSchedulingMimeError.profile,
        );
      }
      if (event.participants.organizer?.address !=
              submission.organizer.address ||
          event.participants.attendees.length != 1 ||
          event.participants.attendees.single.address !=
              submission.attendeeAddress ||
          !refresh &&
              !counter &&
              !{
                'ACCEPTED',
                'TENTATIVE',
                'DECLINED',
              }.contains(
                event.participants.attendees.single.participationStatus,
              )) {
        throw const SyntheticSchedulingMimeException(
          SyntheticSchedulingMimeError.profile,
        );
      }
    }
    final calendar = message.source.components.single;
    for (final entry in calendar.entries) {
      if (entry is IcalendarSyntaxProperty) {
        if (!{'VERSION', 'PRODID', 'METHOD'}.contains(entry.canonicalName) ||
            entry.parameters.isNotEmpty) {
          throw const SyntheticSchedulingMimeException(
            SyntheticSchedulingMimeError.profile,
          );
        }
      } else if (entry is IcalendarSyntaxComponent) {
        // The pure adapter validated the single zone used by RECURRENCE-ID.
        if (entry.canonicalName == 'VTIMEZONE') continue;
        if (entry.canonicalName != 'VEVENT') {
          throw const SyntheticSchedulingMimeException(
            SyntheticSchedulingMimeError.profile,
          );
        }
        for (final field in entry.entries) {
          if (field is! IcalendarSyntaxProperty ||
              !(counter
                      ? {
                          'UID',
                          'DTSTAMP',
                          'SEQUENCE',
                          'DTSTART',
                          'DTEND',
                          'DURATION',
                          'RECURRENCE-ID',
                          'SUMMARY',
                          'ORGANIZER',
                          'ATTENDEE',
                          'COMMENT',
                        }
                      : refresh
                      ? {
                          'UID',
                          'DTSTAMP',
                          'RECURRENCE-ID',
                          'ORGANIZER',
                          'ATTENDEE',
                        }
                      : {
                          'UID',
                          'DTSTAMP',
                          'SEQUENCE',
                          'RECURRENCE-ID',
                          'ORGANIZER',
                          'ATTENDEE',
                        })
                  .contains(field.canonicalName) ||
              field.parameters.any(
                (p) => (counter
                    ? switch (field.canonicalName) {
                        'DTSTART' || 'DTEND' || 'RECURRENCE-ID' => !{
                          'VALUE',
                          'TZID',
                        }.contains(p.canonicalName),
                        'SUMMARY' => !{
                          'LANGUAGE',
                          'ALTREP',
                        }.contains(p.canonicalName),
                        _ => true,
                      }
                    : switch (field.canonicalName) {
                        'ATTENDEE' => refresh || p.canonicalName != 'PARTSTAT',
                        'RECURRENCE-ID' => !{
                          'VALUE',
                          'TZID',
                        }.contains(p.canonicalName),
                        _ => true,
                      }),
              )) {
            throw const SyntheticSchedulingMimeException(
              SyntheticSchedulingMimeError.profile,
            );
          }
        }
      }
    }
    final builder =
        MessageBuilder(
            text: submission.payload,
            transferEncoding: TransferEncoding.base64,
            characterSet: CharacterSet.utf8,
          )
          ..from = [MailAddress(null, submission.attendeeAddress.substring(7))]
          ..to = [MailAddress(null, submission.organizer.address.substring(7))]
          ..subject = counter
              ? 'Proposed calendar time'
              : refresh
              ? 'Request for current invitation'
              : 'Calendar response'
          ..date = first.stamp
          ..messageId =
              '<calendar-${method.toLowerCase()}-${submission.deliveryKey}@example.invalid>';
    builder.setContentType(
      MediaType.fromText('text/calendar'),
      characterSet: CharacterSet.utf8,
      parameters: {'method': method, 'component': 'VEVENT'},
    );
    final output = builder.buildMimeMessage().renderMessage();
    if (output.length > 1048576) {
      throw const SyntheticSchedulingMimeException(
        SyntheticSchedulingMimeError.limitExceeded,
      );
    }
    if (output.codeUnits.any((c) => c > 127)) {
      throw const SyntheticSchedulingMimeException(
        SyntheticSchedulingMimeError.unavailable,
      );
    }
    return output;
  } on SyntheticSchedulingMimeException {
    rethrow;
  } on ImipPartException catch (e) {
    throw SyntheticSchedulingMimeException(
      e.kind == ImipPartError.limitExceeded
          ? SyntheticSchedulingMimeError.limitExceeded
          : SyntheticSchedulingMimeError.profile,
    );
  } catch (_) {
    throw const SyntheticSchedulingMimeException(
      SyntheticSchedulingMimeError.unavailable,
    );
  }
}

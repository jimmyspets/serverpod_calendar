import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';

const demoAttendeeCounterNamespace = 'demo-attendee-counter';

String? demoOrganizerId(String address) {
  final match = RegExp(
    r'^mailto:calendar-([0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12})@example\.invalid$',
  ).firstMatch(address);
  return match?.group(1);
}

String _digest(String value) => sha256.convert(utf8.encode(value)).toString();

CalendarException demoCounterDenied() => CalendarException(
  code: CalendarFailureCode.accessDenied,
  message: 'Counterproposal access denied',
);

final class DemoAttendeeCounterHost implements CalendarAttendeeCounterHost {
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;

  CalendarInvitationResponseAuthority _route(
    CalendarAttendeeCounterContext c,
  ) => CalendarInvitationResponseAuthority(
    attendeeAddress: c.recipient.calendarAddress,
    authorityRef: 'demo-counter-recipient:${c.recipient.key}',
    organizer: CalendarSchedulingRoute(
      c.invitation.organizer,
      c.invitation.organizer,
    ),
  );

  Future<bool> _allowed(
    Session session,
    CalendarAttendeeCounterContext c,
    Transaction tx,
  ) async {
    final id = c.recipient.key;
    final organizer = c.invitation.organizer;
    final organizerId = demoOrganizerId(organizer);
    final actorFree =
        c.operation == CalendarAttendeeCounterOperation.dispatch ||
        c.operation == CalendarAttendeeCounterOperation.receiveDecline;
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        c.recipient.scopeKey != 'demo:user:$id' ||
        c.recipient.calendarAddress != 'mailto:demo-$id@example.invalid' ||
        organizerId == null &&
            (organizer != 'mailto:organizer@example.invalid' ||
                !c.invitation.uid.startsWith('synthetic-invitation:$id:')) ||
        (c.actor == null) != actorFree ||
        c.actor != null &&
            (c.actor!.principalId != id ||
                c.actor!.scopeKey != c.recipient.scopeKey)) {
      return false;
    }
    final user = await AuthUser.db.findById(
      session,
      UuidValue.fromString(id),
      transaction: tx,
    );
    if (user == null || user.blocked) return false;
    if (organizerId != null) {
      final sender = await AuthUser.db.findById(
        session,
        UuidValue.fromString(organizerId),
        transaction: tx,
      );
      if (sender == null || sender.blocked) return false;
    }
    final source = c.sourceMessage;
    if (source == null) {
      return c.operation == CalendarAttendeeCounterOperation.read;
    }
    return source.method == IcalendarSchedulingMethod.request &&
        source.uid == c.invitation.uid &&
        source.events.single.participants.organizer?.address == organizer &&
        source.events.single.participants.attendees.any(
          (person) => person.address == c.recipient.calendarAddress,
        );
  }

  @override
  Future<CalendarInvitationResponseAuthority> resolve(
    Session session,
    CalendarAttendeeCounterContext c,
    Transaction tx,
  ) async {
    if (!await _allowed(session, c, tx)) throw demoCounterDenied();
    return _route(c);
  }

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarAttendeeCounterContext c,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (!await _allowed(session, c, tx)) {
      return CalendarAuthorizationVerdict.deny;
    }
    final outgoing = c.outgoingMessage;
    if (outgoing == null) {
      return c.operation == CalendarAttendeeCounterOperation.read
          ? CalendarAuthorizationVerdict.allow
          : CalendarAuthorizationVerdict.deny;
    }
    final expected = _route(c);
    final actual = c.authority;
    return actual != null &&
            actual.attendeeAddress == expected.attendeeAddress &&
            actual.authorityRef == expected.authorityRef &&
            actual.organizer.address == expected.organizer.address &&
            actual.organizer.routeRef == expected.organizer.routeRef &&
            outgoing.method == IcalendarSchedulingMethod.counter &&
            outgoing.uid == c.invitation.uid &&
            outgoing.events.single.participants.organizer?.address ==
                expected.organizer.address &&
            outgoing
                    .events
                    .single
                    .participants
                    .attendees
                    .singleOrNull
                    ?.address ==
                expected.attendeeAddress &&
            sha256
                    .convert(serializeIcalendarSyntax(outgoing.source))
                    .toString() ==
                c.payloadDigest &&
            (c.operation != CalendarAttendeeCounterOperation.receiveDecline ||
                c.declineProof?.proposalId == c.proposalId)
        ? CalendarAuthorizationVerdict.allow
        : CalendarAuthorizationVerdict.deny;
  }

  @override
  Future<CalendarAttendeeDeclineProof> correlateDecline(
    Session session,
    CalendarAttendeeDeclineDelivery delivery,
    IcalendarSchedulingMessage decline,
  ) async {
    final ref = delivery.originReference.split(':');
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        ref.length != 3 ||
        ref.first != 'demo-decline' ||
        delivery.ingressKey != 'demo-decline:${ref[1]}') {
      throw demoCounterDenied();
    }
    final UuidValue declineId, attendeeProposalId;
    try {
      declineId = UuidValue.fromString(ref[1]);
      attendeeProposalId = UuidValue.fromString(ref[2]);
    } on FormatException {
      throw demoCounterDenied();
    }
    final sent = await CalendarCounterDeclineRecord.db.findById(
      session,
      declineId,
    );
    final attendee = await CalendarAttendeeCounterRecord.db.findById(
      session,
      attendeeProposalId,
    );
    if (sent == null ||
        attendee == null ||
        session.authenticated?.userIdentifier != attendee.recipientKey ||
        sent.state != CalendarSchedulingDeliveryState.accepted ||
        sent.attendeeAddress != attendee.attendeeAddress ||
        sent.organizerAddress != attendee.organizerAddress ||
        sent.routeRef != attendee.attendeeAddress ||
        sent.scopeKey !=
            'demo:user:${demoOrganizerId(sent.organizerAddress)}' ||
        sent.payloadDigest != _digest(utf8.decode(delivery.bytes)) ||
        sent.payload != utf8.decode(delivery.bytes)) {
      throw demoCounterDenied();
    }
    final origin =
        'demo-counter:${demoOrganizerId(sent.organizerAddress)}:${attendee.attendeeAddress}';
    final ingress = await CalendarCounterIngressRecord.db.findFirstRow(
      session,
      where: (row) =>
          row.scopeKey.equals(sent.scopeKey) &
          row.deliveryDigest.equals(
            _digest(
              jsonEncode([
                demoAttendeeCounterNamespace,
                attendeeProposalId.toString(),
              ]),
            ),
          ) &
          row.originDigest.equals(
            _digest(jsonEncode([origin, attendee.attendeeAddress])),
          ),
    );
    if (ingress?.proposalId != sent.proposalId) throw demoCounterDenied();
    return CalendarAttendeeDeclineProof(
      recipient: CalendarInvitationRecipient(
        scopeKey: attendee.scopeKey,
        key: attendee.recipientKey,
        calendarAddress: attendee.attendeeAddress,
      ),
      proposalId: attendeeProposalId,
      organizerAddress: sent.organizerAddress,
      authorityRef: sent.organizerAuthorityRef,
      originRouteRef: sent.routeRef,
      correlationRef: '${ingress!.id}:$declineId',
    );
  }
}

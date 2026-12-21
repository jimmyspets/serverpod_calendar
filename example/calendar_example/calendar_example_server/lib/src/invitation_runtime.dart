import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import 'attendee_counter_runtime.dart';

/// Synthetic transport only. Production hosts replace origin verification.
final class DemoInvitationHost implements CalendarInvitationHost {
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;
  CalendarInvitationRecipient _recipient(Session session) {
    final user = session.authenticated?.userIdentifier;
    if (user == null) {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'Invitation access denied',
      );
    }
    return CalendarInvitationRecipient(
      scopeKey: 'demo:user:$user',
      key: user,
      calendarAddress: 'mailto:demo-$user@example.invalid',
    );
  }

  @override
  Future<CalendarInvitationRecipient> resolveDelivery(
    Session session,
    CalendarInvitationDelivery delivery,
    IcalendarSchedulingMessage message,
  ) async {
    final recipient = _recipient(session);
    if ({'development', 'test'}.contains(session.serverpod.runMode) &&
        delivery.namespace == 'example.invitation.native' &&
        delivery.originReference.startsWith('synthetic-published:') &&
        message.method == IcalendarSchedulingMethod.request &&
        message.events.length == 1 &&
        !message.events.single.isThisAndFuture) {
      final deliveryId = UuidValue.fromString(delivery.deliveryKey);
      final record = await CalendarSchedulingDeliveryRecord.db.findFirstRow(
        session,
        where: (row) => row.deliveryKey.equals(deliveryId),
      );
      final resend = record == null
          ? await CalendarRefreshResendRecord.db.findById(session, deliveryId)
          : null;
      final basis = record?.publicationId ?? resend?.publicationId;
      final publication = basis == null
          ? null
          : await CalendarSchedulingPublicationRecord.db.findById(
              session,
              basis,
            );
      final organizer = message.events.single.participants.organizer?.address;
      final organizerId = organizer == null ? null : demoOrganizerId(organizer);
      final scope = record?.scopeKey ?? resend?.scopeKey;
      final payload = resend?.instancePayload ?? publication?.payload;
      final timingPublication =
          record != null &&
          publication != null &&
          (jsonDecode(publication.snapshot) as Map)['kind'] ==
              CalendarSchedulingPublicationKind.occurrenceTimingUpdate.name;
      if (publication != null &&
          organizerId != null &&
          scope == 'demo:user:$organizerId' &&
          publication.scopeKey == scope &&
          (record?.state ?? resend?.state) ==
              CalendarSchedulingDeliveryState.accepted &&
          (record?.recipientAddress ?? resend?.recipientAddress) ==
              recipient.calendarAddress &&
          (resend == null ||
              resend.payloadDigest == publication.payloadDigest) &&
          publication.protocolUid == message.uid &&
          message.events.single.isOverride ==
              (resend?.instancePayload != null || timingPublication) &&
          (resend?.instancePayload == null
              ? resend?.instancePayloadDigest == null
              : resend!.instancePayloadDigest ==
                    sha256.convert(delivery.bytes).toString()) &&
          payload == utf8.decode(delivery.bytes) &&
          delivery.originReference == 'synthetic-published:${publication.id}') {
        return recipient;
      }
      throw demoCounterDenied();
    }
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        delivery.namespace != 'example.invitation' ||
        delivery.originReference != 'synthetic:${recipient.key}' ||
        message.events.any(
          (part) =>
              part.participants.organizer?.address !=
                  'mailto:organizer@example.invalid' ||
              !part.participants.attendees.any(
                (a) => a.address == recipient.calendarAddress,
              ),
        ) ||
        !message.uid.startsWith('synthetic-invitation:${recipient.key}:')) {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'Invitation access denied',
      );
    }
    return recipient;
  }

  @override
  Future<CalendarInvitationRecipient> resolveCurrent(
    Session session,
    CalendarHostContext actor,
    Transaction tx,
  ) async => _recipient(session);
  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarInvitationPolicyContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    final recipient = _recipient(session);
    final user = await AuthUser.db.findById(
      session,
      UuidValue.fromString(recipient.key),
      transaction: tx,
    );
    if (user == null || user.blocked || !recipient.same(context.recipient)) {
      return CalendarAuthorizationVerdict.deny;
    }
    if ({
      CalendarInvitationOperation.receive,
      CalendarInvitationOperation.receiveBundle,
      CalendarInvitationOperation.receiveBundleCancellation,
      CalendarInvitationOperation.receiveDetachedBundleRequest,
      CalendarInvitationOperation.receiveCancellation,
      CalendarInvitationOperation.receiveOccurrence,
      CalendarInvitationOperation.receiveRange,
    }.contains(context.operation)) {
      final resolved = await resolveDelivery(
        session,
        context.delivery!,
        context.message!,
      );
      if (!resolved.same(context.recipient)) {
        return CalendarAuthorizationVerdict.deny;
      }
    } else if (context.actor?.principalId != recipient.key ||
        context.actor?.scopeKey != recipient.scopeKey) {
      return CalendarAuthorizationVerdict.deny;
    }
    if (context.operation == CalendarInvitationOperation.adopt ||
        context.operation == CalendarInvitationOperation.adoptBundle ||
        {
          CalendarInvitationOperation.readLink,
          CalendarInvitationOperation.readBundleApplication,
          CalendarInvitationOperation.applyBundleUpdate,
          CalendarInvitationOperation.readDetachedBundleApplication,
          CalendarInvitationOperation.applyDetachedBundleUpdate,
          CalendarInvitationOperation.applyBundleCancellation,
          CalendarInvitationOperation.reopenBundle,
          CalendarInvitationOperation.apply,
          CalendarInvitationOperation.applyCancellation,
          CalendarInvitationOperation.readApplication,
          CalendarInvitationOperation.readOccurrenceApplication,
          CalendarInvitationOperation.readRangeApplication,
          CalendarInvitationOperation.applyRangeUpdate,
          CalendarInvitationOperation.applyRangeCancellation,
          CalendarInvitationOperation.readRangeRestorationApplication,
          CalendarInvitationOperation.applyRangeRestoration,
          CalendarInvitationOperation.applyOccurrenceUpdate,
          CalendarInvitationOperation.applyOccurrenceCancellation,
          CalendarInvitationOperation.composeAcceptedOccurrences,
          CalendarInvitationOperation.composeAcceptedRangeCancellation,
          CalendarInvitationOperation.composeAcceptedRangeRestoration,
        }.contains(context.operation)) {
      final message = context.message;
      final nativeOrganizer =
          message?.events.singleOrNull?.participants.organizer?.address;
      final nativeFixture =
          {'development', 'test'}.contains(session.serverpod.runMode) &&
          message?.method == IcalendarSchedulingMethod.request &&
          message?.events.singleOrNull?.isThisAndFuture == false &&
          nativeOrganizer != null &&
          demoOrganizerId(nativeOrganizer) != null &&
          message!.events.single.participants.attendees.any(
            (a) => a.address == recipient.calendarAddress,
          );
      if (message != null &&
          !nativeFixture &&
          (!message.uid.startsWith(
                'synthetic-invitation:${recipient.key}:',
              ) ||
              message.events.any(
                (part) =>
                    part.participants.organizer?.address !=
                        'mailto:organizer@example.invalid' ||
                    !part.participants.attendees.any(
                      (a) => a.address == recipient.calendarAddress,
                    ),
              ))) {
        return CalendarAuthorizationVerdict.deny;
      }
      if (context.historicalSourceUnavailable == true &&
          (context.linkSource?.uid != context.currentEvent?.protocolUid ||
              context.linkSource?.organizer !=
                  'mailto:organizer@example.invalid' ||
              context.currentEvent?.protocolUid.startsWith(
                    'synthetic-invitation:${recipient.key}:',
                  ) !=
                  true ||
              context
                      .currentEvent
                      ?.protocolState
                      ?.sourceMetadata
                      ?.organizer
                      ?.address !=
                  'mailto:organizer@example.invalid')) {
        return CalendarAuthorizationVerdict.deny;
      }
    }
    return CalendarAuthorizationVerdict.allow;
  }
}

/// Development/test origin verification for an explicit adopted link.
final class DemoInvitationAddHost implements CalendarInvitationAddHost {
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;

  final _invitation = DemoInvitationHost();

  bool _verified(
    Session session,
    CalendarInvitationRecipient recipient,
    IcalendarSchedulingMessage message,
    String origin,
  ) =>
      {'development', 'test'}.contains(session.serverpod.runMode) &&
      session.authenticated?.userIdentifier == recipient.key &&
      origin == 'synthetic-add:${recipient.key}' &&
      message.uid.startsWith('synthetic-invitation:${recipient.key}:') &&
      message.events.single.participants.organizer?.address ==
          'mailto:organizer@example.invalid';

  @override
  Future<CalendarInvitationAddTarget> resolveDelivery(
    Session session,
    CalendarInvitationDelivery delivery,
    IcalendarSchedulingMessage message,
  ) async {
    final recipient = _invitation._recipient(session);
    const namespace = 'example.invitation.add:';
    if (!delivery.namespace.startsWith(namespace) ||
        !_verified(session, recipient, message, delivery.originReference)) {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'Addition access denied',
      );
    }
    return CalendarInvitationAddTarget(
      recipient,
      UuidValue.fromString(delivery.namespace.substring(namespace.length)),
    );
  }

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarInvitationAddContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    final recipient = _invitation._recipient(session);
    final user = await AuthUser.db.findById(
      session,
      UuidValue.fromString(recipient.key),
      transaction: tx,
    );
    return user != null &&
            !user.blocked &&
            recipient.same(context.recipient) &&
            _verified(
              session,
              recipient,
              context.source,
              context.originReference,
            ) &&
            context.link.uid == context.source.uid &&
            context.current.protocolUid == context.link.uid &&
            (context.actor == null
                ? context.operation == CalendarInvitationAddOperation.receive
                : context.actor!.principalId == recipient.key &&
                      context.actor!.scopeKey == recipient.scopeKey)
        ? CalendarAuthorizationVerdict.allow
        : CalendarAuthorizationVerdict.deny;
  }
}

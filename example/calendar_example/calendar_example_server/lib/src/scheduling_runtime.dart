import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import 'scheduling_mime.dart';

/// Local demo authority only. Synthetic addresses never establish a real mailbox.
final class DemoSchedulingHost implements CalendarSchedulingHost {
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;
  bool _synthetic(String address) =>
      RegExp(r'^mailto:[A-Za-z0-9._+\-]+@example\.invalid$').hasMatch(address);
  String _organizer(String id) => 'mailto:calendar-$id@example.invalid';

  Future<bool> _active(
    Session session,
    String scope,
    String ref,
    Transaction tx,
  ) async {
    if (scope != ref || !scope.startsWith('demo:user:')) return false;
    final id = scope.substring('demo:user:'.length);
    final user = await AuthUser.db.findById(
      session,
      UuidValue.fromString(id),
      transaction: tx,
    );
    return user != null && !user.blocked;
  }

  @override
  Future<CalendarSchedulingAuthority> resolve(
    Session session,
    CalendarHostContext actor,
    CalendarEventPolicySnapshot current,
    List<String> recipientProposals,
    Transaction transaction,
  ) async {
    if (actor.scopeKey != 'demo:user:${actor.principalId}' ||
        !await _active(session, actor.scopeKey, actor.scopeKey, transaction) ||
        recipientProposals.any((r) => !_synthetic(r))) {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'Scheduling denied',
      );
    }
    return CalendarSchedulingAuthority(
      organizerAddress: _organizer(actor.principalId),
      authorityRef: actor.scopeKey,
      routes: recipientProposals.map((r) => CalendarSchedulingRoute(r, r)),
    );
  }

  @override
  Future<CalendarAuthorizationVerdict> authorizeMessage(
    Session session,
    CalendarSchedulingPolicyContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  ) async {
    if (context.intent.method == 'ADD' &&
        (context.intent.publicationKind !=
                CalendarSchedulingPublicationKind.occurrenceAdd ||
            context.intent.originalStart == null ||
            context.publishedRequest == null ||
            context
                    .outgoingMessage
                    .events
                    .singleOrNull
                    ?.participants
                    .attendees
                    .isNotEmpty !=
                false ||
            context.actor == null &&
                !context.authority.routes.any(
                  (route) =>
                      route.address == context.recipient?.address &&
                      route.routeRef == context.recipient?.routeRef,
                ))) {
      return CalendarAuthorizationVerdict.deny;
    }
    if ({
          CalendarSchedulingPublicationKind.occurrenceCancel,
          CalendarSchedulingPublicationKind.occurrenceRestore,
          CalendarSchedulingPublicationKind.occurrenceTimingUpdate,
        }.contains(context.intent.publicationKind) &&
        (context.publishedRequest == null ||
            context.exactNativeMatch == null ||
            context.intent.originalStart == null ||
            context.outgoingMessage.events.length != 1 ||
            !context.outgoingMessage.events.single.isOverride ||
            context.outgoingMessage.events.single.isThisAndFuture ||
            context.currentEvent.eventId != context.publishedRequest!.eventId ||
            context.currentEvent.calendarId !=
                context.publishedRequest!.calendarId)) {
      return CalendarAuthorizationVerdict.deny;
    }
    if (!await _active(
          session,
          context.scopeKey,
          context.authority.authorityRef,
          transaction,
        ) ||
        context.actor != null && context.actor!.scopeKey != context.scopeKey ||
        context.authority.organizerAddress !=
            _organizer(context.scopeKey.substring('demo:user:'.length)) ||
        context.authority.routes.any(
          (r) => !_synthetic(r.address) || r.routeRef != r.address,
        ) ||
        !(context.purpose ==
                    CalendarSchedulingBindingPurpose.informationPublication
                ? {'PUBLISH', 'CANCEL'}
                : {'REQUEST', 'CANCEL', 'ADD'})
            .contains(context.intent.method) ||
        context.purpose != context.intent.purpose ||
        context.purpose ==
                CalendarSchedulingBindingPurpose.informationPublication &&
            context.outgoingMessage.events.any(
              (e) => e.participants.attendees.isNotEmpty,
            ) ||
        context.intent.organizerAddress != context.authority.organizerAddress ||
        context.currentEvent.eventId != context.proposedEvent.eventId ||
        context.currentEvent.calendarId != context.proposedEvent.calendarId ||
        context.currentEvent.eventId != context.publicationEvent.eventId ||
        context.currentEvent.calendarId !=
            context.publicationEvent.calendarId ||
        context.outgoingMessage.events.any(
          (event) =>
              event.participants.organizer?.address !=
                  context.authority.organizerAddress ||
              event.participants.attendees.any(
                (a) => !context.authority.routes.any(
                  (r) => r.address == a.address,
                ),
              ),
        )) {
      return CalendarAuthorizationVerdict.deny;
    }
    // Private-user demo grants all event detail/source/publication operations
    // while the owner is active. Production hosts replace this complete check.
    return CalendarAuthorizationVerdict.allow;
  }
}

/// A development simulation, never proof of ownership of an external mailbox.
final class DemoSchedulingReplyHost
    implements CalendarSchedulingReplyBatchHost {
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;
  @override
  Future<CalendarAuthorizationVerdict> authorizeReply(
    Session session,
    CalendarSchedulingReplyPolicyContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  ) async {
    final id = session.authenticated?.userIdentifier;
    final scope = 'demo:user:$id';
    final attendee =
        context.message.events.single.participants.attendees.single.address;
    return {'development', 'test'}.contains(session.serverpod.runMode) &&
            id != null &&
            context.delivery.namespace == 'demo-synthetic-reply' &&
            context.delivery.scopeKey == scope &&
            context.delivery.originReference == 'demo-owner:$id' &&
            DemoSchedulingHost()._synthetic(attendee) &&
            context.currentEvent.eventId == context.publishedEvent.eventId &&
            await DemoSchedulingHost()._active(
              session,
              scope,
              scope,
              transaction,
            )
        ? CalendarAuthorizationVerdict.allow
        : CalendarAuthorizationVerdict.deny;
  }

  @override
  Future<CalendarAuthorizationVerdict> authorizeReplyBatch(
    Session session,
    CalendarSchedulingReplyBatchPolicyContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  ) async {
    final id = session.authenticated?.userIdentifier;
    final scope = 'demo:user:$id';
    final attendee = context.attendeeAddress;
    final host = DemoSchedulingHost();
    return {'development', 'test'}.contains(session.serverpod.runMode) &&
            id != null &&
            context.delivery.namespace == 'demo-synthetic-reply-batch' &&
            context.delivery.scopeKey == scope &&
            context.delivery.eventId == context.currentEvent.eventId &&
            context.delivery.originReference == 'demo-owner:$id:$attendee' &&
            host._synthetic(attendee) &&
            await host._active(session, scope, scope, transaction)
        ? CalendarAuthorizationVerdict.allow
        : CalendarAuthorizationVerdict.deny;
  }
}

/// Synthetic organizer-side REFRESH authority for the private owner fixture.
final class DemoRefreshHost implements CalendarRefreshHost {
  final _scheduling = DemoSchedulingHost();

  @override
  CalendarAuthorizationGuarantee get guarantee => _scheduling.guarantee;

  @override
  Future<CalendarAuthorizationVerdict> authorizeReceipt(
    Session session,
    CalendarRefreshDelivery delivery,
    CalendarEventPolicySnapshot event,
    String attendeeAddress,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  ) async {
    final id = session.authenticated?.userIdentifier;
    final scope = 'demo:user:$id';
    return {'development', 'test'}.contains(session.serverpod.runMode) &&
            id != null &&
            delivery.scopeKey == scope &&
            delivery.eventId == event.eventId &&
            delivery.namespace == 'demo-synthetic-refresh' &&
            delivery.originReference == 'demo-refresh:$id:$attendeeAddress' &&
            _scheduling._synthetic(attendeeAddress) &&
            await _scheduling._active(session, scope, scope, transaction)
        ? CalendarAuthorizationVerdict.allow
        : CalendarAuthorizationVerdict.deny;
  }

  @override
  Future<CalendarAuthorizationVerdict> authorizeResend(
    Session session,
    CalendarSchedulingPolicyContext context,
    String originReference,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  ) async {
    final route = context.recipient;
    final scope = context.scopeKey;
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        route == null ||
        !scope.startsWith('demo:user:') ||
        context.intent.method != 'REQUEST' ||
        context.intent.recipients.singleOrNull != route.address ||
        !_scheduling._synthetic(route.address) ||
        route.routeRef != route.address ||
        context.actor != null && context.actor!.scopeKey != scope ||
        !await _scheduling._active(
          session,
          scope,
          context.authority.authorityRef,
          transaction,
        )) {
      return CalendarAuthorizationVerdict.deny;
    }
    final id = scope.substring('demo:user:'.length);
    final event = context.outgoingMessage.events.single;
    return originReference == 'demo-refresh:$id:${route.address}' &&
            event.participants.organizer?.address ==
                _scheduling._organizer(id) &&
            event.participants.attendees.any(
              (attendee) => attendee.address == route.address,
            )
        ? CalendarAuthorizationVerdict.allow
        : CalendarAuthorizationVerdict.deny;
  }
}

/// Verified synthetic origin and private organizer access for COUNTER.
final class DemoCounterHost implements CalendarEventCounterHost {
  final _scheduling = DemoSchedulingHost();

  @override
  CalendarAuthorizationGuarantee get guarantee => _scheduling.guarantee;

  @override
  Future<String> resolveAttendee(
    Session session,
    CalendarEventCounterDelivery delivery,
    IcalendarSchedulingMessage proposal,
  ) async {
    final id = session.authenticated?.userIdentifier;
    final prefix = 'demo-counter:$id:';
    if (id == null ||
        delivery.scopeKey != 'demo:user:$id' ||
        !{
          'demo-synthetic-counter',
          'demo-attendee-counter',
        }.contains(delivery.namespace) ||
        !delivery.originReference.startsWith(prefix) ||
        !{'development', 'test'}.contains(session.serverpod.runMode)) {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'Counter access denied',
      );
    }
    final attendee = delivery.originReference.substring(prefix.length);
    if (!_scheduling._synthetic(attendee)) {
      throw CalendarException(
        code: CalendarFailureCode.accessDenied,
        message: 'Counter access denied',
      );
    }
    return attendee;
  }

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarEventCounterContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    const prefix = 'demo:user:';
    if (!context.scopeKey.startsWith(prefix) ||
        !{'development', 'test'}.contains(session.serverpod.runMode)) {
      return CalendarAuthorizationVerdict.deny;
    }
    final id = context.scopeKey.substring(prefix.length);
    final attendee = context.attendeeAddress;
    final organizer = _scheduling._organizer(id);
    final actor = context.actor;
    if (!await _scheduling._active(
          session,
          context.scopeKey,
          context.scopeKey,
          tx,
        ) ||
        !_scheduling._synthetic(attendee) ||
        context.originReference != 'demo-counter:$id:$attendee' ||
        context.current.protocolUid != context.proposal.uid ||
        context.published.uid != context.proposal.uid ||
        context.published.events.single.participants.organizer?.address !=
            organizer ||
        !context.published.events.single.participants.attendees.any(
          (p) => p.address == attendee,
        ) ||
        (actor == null
            ? !{
                CalendarEventCounterOperation.receive,
                CalendarEventCounterOperation.dispatchDecline,
              }.contains(context.operation)
            : actor.principalId != id || actor.scopeKey != context.scopeKey)) {
      return CalendarAuthorizationVerdict.deny;
    }
    if ({
      CalendarEventCounterOperation.decline,
      CalendarEventCounterOperation.dispatchDecline,
    }.contains(context.operation)) {
      final route = context.authority?.routes.singleOrNull;
      final outgoing = context.outgoing;
      if (route?.address != attendee ||
          route?.routeRef != attendee ||
          context.authority?.organizerAddress != organizer ||
          context.authority?.authorityRef != context.scopeKey ||
          outgoing?.method != IcalendarSchedulingMethod.declineCounter ||
          outgoing
                  ?.events
                  .single
                  .participants
                  .attendees
                  .singleOrNull
                  ?.address !=
              attendee) {
        return CalendarAuthorizationVerdict.deny;
      }
    }
    return CalendarAuthorizationVerdict.allow;
  }
}

/// Synthetic MIME recording only: no network provider or body in application logs.
final class DemoSchedulingTransport implements CalendarSchedulingTransport {
  DemoSchedulingTransport({
    this.declineCounter = false,
    this.organizerAdd = false,
  });

  final bool declineCounter;
  final bool organizerAdd;

  @override
  Future<CalendarSchedulingTransportResult> submit(
    Session session,
    CalendarSchedulingSubmission submission,
  ) async {
    if (!{'development', 'test'}.contains(session.serverpod.runMode) ||
        !isSyntheticSchedulingMailbox(submission.organizerAddress) ||
        !isSyntheticSchedulingMailbox(submission.recipient.address)) {
      return const CalendarSchedulingTransportResult(
        CalendarSchedulingTransportOutcome.permanentFailure,
      );
    }
    String mime;
    try {
      mime = composeSyntheticSchedulingMime(
        submission,
        requireProtection: false,
        declineCounter: declineCounter,
        organizerAdd: organizerAdd,
      );
    } on SyntheticSchedulingMimeException catch (e) {
      return CalendarSchedulingTransportResult(
        e.kind == SyntheticSchedulingMimeError.unavailable
            ? CalendarSchedulingTransportOutcome.transientFailure
            : CalendarSchedulingTransportOutcome.permanentFailure,
      );
    }
    final file = File(
      '../../../.local/${organizerAdd
          ? 'organizer-add-mail'
          : declineCounter
          ? 'counter-decline-mail'
          : 'scheduling-mail'}/${submission.deliveryKey}-${Uuid().v4obj()}.json',
    );
    await file.parent.create(recursive: true);
    await file.writeAsString(
      jsonEncode({
        'deliveryKey': submission.deliveryKey.toString(),
        'publicationId': submission.publicationId.toString(),
        'scope': submission.scopeKey,
        'organizer': submission.organizerAddress,
        'recipient': submission.recipient.address,
        'payload': submission.payload,
        'mime': mime,
      }),
      flush: true,
    );
    return CalendarSchedulingTransportResult(
      CalendarSchedulingTransportOutcome.accepted,
      receipt: 'synthetic:${submission.deliveryKey}',
    );
  }
}

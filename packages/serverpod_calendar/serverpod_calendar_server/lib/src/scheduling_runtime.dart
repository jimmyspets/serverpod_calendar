import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import 'calendar_authorization.dart';
import 'generated/calendar_event_timing.dart';
import 'generated/calendar_scheduling_binding_purpose.dart';
import 'inbound_reply_runtime.dart';
import 'refresh_runtime.dart';
import 'event_counter_runtime.dart';

/// Trusted routing result. Neither the stored reference nor address grants access.
final class CalendarSchedulingRoute {
  const CalendarSchedulingRoute(this.address, this.routeRef);
  final String address, routeRef;
}

final class CalendarSchedulingAuthority {
  CalendarSchedulingAuthority({
    required this.organizerAddress,
    required this.authorityRef,
    required Iterable<CalendarSchedulingRoute> routes,
  }) : routes = List.unmodifiable(routes);
  final String organizerAddress, authorityRef;
  final List<CalendarSchedulingRoute> routes;
}

/// Generated publication-only suffix masks, independent of individual masks.
final class CalendarSchedulingSuffixMask {
  CalendarSchedulingSuffixMask(
    CalendarEventTiming cutoff,
    Iterable<CalendarEventTiming> exclusions,
  ) : _cutoff = cutoff.toJson(),
      _exclusions = List.unmodifiable(
        exclusions.map((point) => point.toJson()),
      );

  final Map<String, dynamic> _cutoff;
  final List<Map<String, dynamic>> _exclusions;

  CalendarEventTiming get cutoff => CalendarEventTiming.fromJson(_cutoff);
  List<CalendarEventTiming> get exclusions => List.unmodifiable(
    _exclusions.map(CalendarEventTiming.fromJson),
  );
}

/// Dedicated execution context; background work never fabricates a login.
final class CalendarSchedulingPolicyContext {
  CalendarSchedulingPolicyContext({
    this.purpose = CalendarSchedulingBindingPurpose.invitation,
    required this.scopeKey,
    required this.calendar,
    required this.currentEvent,
    required this.proposedEvent,
    required this.publicationEvent,
    required this.outgoingMessage,
    required this.payloadDigest,
    required this.authority,
    required this.intent,
    this.actor,
    this.recipient,
    this.publishedRequest,
    this.exactNativeMatch,
    this.suffixMask,
    Iterable<CalendarEventTiming> publicationExclusions = const [],
  }) : publicationExclusions = List.unmodifiable(publicationExclusions);
  final CalendarSchedulingBindingPurpose purpose;
  final String scopeKey;
  final CalendarHostContext? actor;
  final CalendarPolicySnapshot calendar;

  /// Actual current and final proposed native state, distinct from publication.
  final CalendarEventPolicySnapshot currentEvent, proposedEvent;

  /// Complete canonical checkpoint at publication time, distinct from live state.
  final CalendarEventPolicySnapshot publicationEvent;

  /// Exact complete immutable message authorized for disclosure. Both command
  /// phases have built candidates; dispatch has the retained immutable message.
  final IcalendarSchedulingMessage outgoingMessage;

  /// SHA-256 of the exact UTF-8 bytes in intent.payload.
  final String payloadDigest;
  final CalendarSchedulingAuthority authority;
  final CalendarSchedulingIntent intent;
  final CalendarSchedulingRoute? recipient;

  /// Historical authorized REQUEST basis, independent of current private drafts.
  final CalendarEventPolicySnapshot? publishedRequest;

  /// Exact current profile/membership result for an instance cancellation.
  final bool? exactNativeMatch;

  /// Module-created exclusions in the last complete published REQUEST. These
  /// are publication state, never canonical recurrence exclusions or authority.
  final List<CalendarEventTiming> publicationExclusions;
  final CalendarSchedulingSuffixMask? suffixMask;
}

abstract interface class CalendarSchedulingHost {
  CalendarAuthorizationGuarantee get guarantee;

  /// Resolve a verified organizer and approved routes; proposals are untrusted.
  Future<CalendarSchedulingAuthority> resolve(
    Session session,
    CalendarHostContext actor,
    CalendarEventPolicySnapshot current,
    List<String> recipientProposals,
    Transaction transaction,
  );

  /// Approve the exact payload and roster for every recipient. During background
  /// dispatch this also enforces current method-specific lifecycle/publication
  /// and full detail/source-disclosure rights. The actor is absent at dispatch;
  /// verify [CalendarSchedulingPolicyContext.recipient] against the host's
  /// current routing policy rather than treating its stored route as authority.
  Future<CalendarAuthorizationVerdict> authorizeMessage(
    Session session,
    CalendarSchedulingPolicyContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  );
}

enum CalendarSchedulingTransportOutcome {
  accepted,
  transientFailure,
  permanentFailure,
  uncertain,
}

final class CalendarSchedulingTransportResult {
  const CalendarSchedulingTransportResult(
    this.outcome, {
    this.receipt,
    this.mimeDigest,
  });
  final CalendarSchedulingTransportOutcome outcome;
  final String? receipt;

  /// Optional SHA-256 of the actual host-composed MIME, never inferred by a worker.
  final String? mimeDigest;
}

final class CalendarSchedulingSubmission {
  const CalendarSchedulingSubmission({
    required this.deliveryKey,
    required this.publicationId,
    required this.scopeKey,
    required this.organizerAddress,
    required this.recipient,
    required this.payload,
  });
  final UuidValue deliveryKey, publicationId;
  final String scopeKey, organizerAddress, payload;
  final CalendarSchedulingRoute recipient;
}

abstract interface class CalendarSchedulingTransport {
  /// Stable deliveryKey survives retries. Acceptance is not receipt or display.
  Future<CalendarSchedulingTransportResult> submit(
    Session session,
    CalendarSchedulingSubmission submission,
  );
}

final class CalendarSchedulingOptions {
  CalendarSchedulingOptions({
    this.maxRecipients = 64,
    this.maxPayloadBytes = 524288,
    this.maxPendingPublications = 16,
    this.maxRetainedPublications = 256,
    this.maxScopeDeliveries = 10000,
    this.maxAttempts = 8,
    this.batchSize = 100,
    this.lease = const Duration(seconds: 120),
    this.transportTimeout = const Duration(seconds: 30),
    this.retryBase = const Duration(seconds: 30),
    this.expiry = const Duration(days: 7),
    this.retention = const Duration(days: 30),
  }) {
    RangeError.checkValueInInterval(maxRecipients, 1, 64);
    RangeError.checkValueInInterval(maxPayloadBytes, 1024, 524288);
    for (final n in [
      maxPendingPublications,
      maxRetainedPublications,
      maxScopeDeliveries,
    ]) {
      RangeError.checkValueInInterval(n, 1, 100000);
    }
    RangeError.checkValueInInterval(maxAttempts, 1, 32);
    RangeError.checkValueInInterval(batchSize, 1, 1000);
    if (maxRetainedPublications < maxPendingPublications ||
        transportTimeout < const Duration(seconds: 1) ||
        transportTimeout > const Duration(seconds: 30) ||
        lease <= transportTimeout ||
        lease > const Duration(hours: 1) ||
        retryBase < const Duration(seconds: 1) ||
        retryBase > const Duration(hours: 1) ||
        expiry < const Duration(seconds: 1) ||
        expiry > const Duration(days: 30) ||
        retention < const Duration(seconds: 1) ||
        retention > const Duration(days: 365)) {
      throw ArgumentError('Invalid scheduling limits');
    }
  }
  final int maxRecipients,
      maxPayloadBytes,
      maxPendingPublications,
      maxRetainedPublications,
      maxScopeDeliveries,
      maxAttempts,
      batchSize;
  final Duration lease, transportTimeout, retryBase, expiry, retention;
}

final class CalendarSchedulingRuntime {
  CalendarSchedulingRuntime({
    required this.host,
    required this.transport,
    this.replies,
    this.refresh,
    this.counters,
    this.addTransport,
    CalendarSchedulingOptions? options,
  }) : options = options ?? CalendarSchedulingOptions();
  final CalendarSchedulingHost host;
  final CalendarSchedulingTransport transport;
  final CalendarSchedulingOptions options;
  final CalendarSchedulingReplyRuntime? replies;
  final CalendarRefreshHost? refresh;
  final CalendarEventCounterRuntime? counters;
  final CalendarSchedulingTransport? addTransport;
}

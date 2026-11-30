import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';

import 'imip_mime_input.dart';

Future<UuidValue> receiveHostImipAttendeeDecline(
  Session session, {
  required List<int> raw,
  required ImipProtection outerProtection,
  required String ingressKey,
  required String originReference,
}) => CalendarModule.receiveAttendeeDecline(
  session,
  CalendarAttendeeDeclineDelivery(
    ingressKey: ingressKey,
    originReference: originReference,
    bytes: Uint8List.fromList(
      _calendar(raw, outerProtection, const {
        IcalendarSchedulingMethod.declineCounter,
      }, 32768),
    ),
  ),
);

/// Dedicated organizer COUNTER ingress with the host's resolved target.
Future<UuidValue> receiveHostImipCounter(
  Session session, {
  required List<int> raw,
  required ImipProtection outerProtection,
  required String scopeKey,
  required UuidValue eventId,
  required String namespace,
  required String deliveryKey,
  required String originReference,
}) => CalendarModule.receiveEventCounter(
  session,
  CalendarEventCounterDelivery(
    scopeKey: scopeKey,
    eventId: eventId,
    namespace: namespace,
    deliveryKey: deliveryKey,
    originReference: originReference,
    bytes: Uint8List.fromList(
      _calendar(
        raw,
        outerProtection,
        const {IcalendarSchedulingMethod.counter},
        32768,
      ),
    ),
  ),
);

/// Dedicated organizer REFRESH ingress using the host's resolved binding.
Future<UuidValue> receiveHostImipRefresh(
  Session session, {
  required List<int> raw,
  required ImipProtection outerProtection,
  required String scopeKey,
  required UuidValue eventId,
  required String namespace,
  required String deliveryKey,
  required String originReference,
}) => CalendarModule.receiveEventRefresh(
  session,
  CalendarRefreshDelivery(
    scopeKey: scopeKey,
    eventId: eventId,
    namespace: namespace,
    deliveryKey: deliveryKey,
    originReference: originReference,
    bytes: Uint8List.fromList(
      _calendar(
        raw,
        outerProtection,
        const {IcalendarSchedulingMethod.refresh},
        32768,
      ),
    ),
  ),
);

List<int> _calendar(
  List<int> raw,
  ImipProtection protection,
  Set<IcalendarSchedulingMethod> methods,
  int maximum,
) {
  final part = parseHostImipMime(raw, outerProtection: protection);
  if (part.eventMessage == null ||
      !methods.contains(part.eventMessage!.method)) {
    throw const HostImipMimeException(HostImipMimeError.profile);
  }
  if (part.source.body.length > maximum) {
    throw const HostImipMimeException(HostImipMimeError.limitExceeded);
  }
  return part.source.body;
}

/// The host selects the dedicated ADD purpose before parsing MIME.
Future<CalendarInvitationAddIngressReceipt> receiveHostImipInvitationAdd(
  Session session, {
  required List<int> raw,
  required ImipProtection outerProtection,
  required String namespace,
  required String deliveryKey,
  required String originReference,
}) => CalendarModule.receiveInvitationAdd(
  session,
  CalendarInvitationDelivery(
    namespace: namespace,
    deliveryKey: deliveryKey,
    originReference: originReference,
    bytes: Uint8List.fromList(
      _calendar(raw, outerProtection, const {
        IcalendarSchedulingMethod.add,
      }, 32768),
    ),
  ),
);

/// Host-only bridge. Metadata must come from trusted integration context and
/// remains subject to the installed invitation host's origin/recipient checks.
/// MIME headers never resolve an actor, recipient, calendar or delivery key.
Future<CalendarInvitationReceipt> receiveHostImipInvitation(
  Session session, {
  required List<int> raw,
  required ImipProtection outerProtection,
  required String namespace,
  required String deliveryKey,
  required String originReference,
}) async {
  final bytes = _calendar(raw, outerProtection, const {
    IcalendarSchedulingMethod.request,
    IcalendarSchedulingMethod.cancel,
  }, 262144);
  return CalendarModule.receiveSchedulingInvitation(
    session,
    CalendarInvitationDelivery(
      namespace: namespace,
      deliveryKey: deliveryKey,
      originReference: originReference,
      bytes: Uint8List.fromList(bytes),
    ),
  );
}

/// The caller supplies an explicitly host-resolved target. Existing module
/// validation and preliminary/final host authorization remain authoritative;
/// this wrapper neither discovers a target nor verifies a production sender.
Future<CalendarSchedulingReplyReceipt> receiveHostImipReply(
  Session session, {
  required List<int> raw,
  required ImipProtection outerProtection,
  required String scopeKey,
  required UuidValue eventId,
  required String namespace,
  required String deliveryKey,
  required String originReference,
}) async {
  final bytes = _calendar(raw, outerProtection, const {
    IcalendarSchedulingMethod.reply,
  }, 524288);
  return CalendarModule.receiveSchedulingReply(
    session,
    CalendarSchedulingReplyDelivery(
      scopeKey: scopeKey,
      eventId: eventId,
      namespace: namespace,
      deliveryKey: deliveryKey,
      originReference: originReference,
      bytes: Uint8List.fromList(bytes),
    ),
  );
}

/// Dedicated batch path. The host verifies the exact route and sender for
/// the complete packet. Component count never selects an ingress handler.
Future<CalendarSchedulingReplyBatchReceipt> receiveHostImipReplyBatch(
  Session session, {
  required List<int> raw,
  required ImipProtection outerProtection,
  required String scopeKey,
  required UuidValue eventId,
  required String namespace,
  required String deliveryKey,
  required String originReference,
}) async {
  final bytes = _calendar(raw, outerProtection, const {
    IcalendarSchedulingMethod.reply,
  }, 32768);
  return CalendarModule.receiveSchedulingReplyBatch(
    session,
    CalendarSchedulingReplyDelivery(
      scopeKey: scopeKey,
      eventId: eventId,
      namespace: namespace,
      deliveryKey: deliveryKey,
      originReference: originReference,
      bytes: Uint8List.fromList(bytes),
    ),
  );
}

/// Explicit publication-purpose bridge. Neither MIME headers nor lack of
/// ATTENDEE chooses this handler; the host must verify its actual route/purpose.
Future<CalendarIncomingPublicationIngressReceipt> receiveHostImipPublication(
  Session session, {
  required List<int> raw,
  required ImipProtection outerProtection,
  required String namespace,
  required String deliveryKey,
  required String originReference,
}) async {
  final bytes = _calendar(raw, outerProtection, const {
    IcalendarSchedulingMethod.publish,
    IcalendarSchedulingMethod.cancel,
  }, 524288);
  return CalendarModule.receiveIncomingPublication(
    session,
    CalendarIncomingPublicationDelivery(
      namespace: namespace,
      deliveryKey: deliveryKey,
      originReference: originReference,
      bytes: Uint8List.fromList(bytes),
    ),
  );
}

import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../calendar_module.dart';
import '../generated/protocol.dart';

class CalendarEventEndpoint extends Endpoint {
  Future<CalendarOrganizerAddStatus> organizerAddStatus(
    Session session,
    UuidValue eventId,
  ) => CalendarModule.service(session).organizerAddStatus(eventId);

  Future<CalendarOrganizerAddReceipt> addOccurrenceAndNotify(
    Session session,
    CalendarOrganizerAddCommand command,
  ) => CalendarModule.service(session).addOccurrenceAndNotify(command);

  Future<CalendarRefreshPage> listEventRefresh(
    Session session,
    UuidValue eventId,
    int pageSize,
    String? cursor,
  ) =>
      CalendarModule.service(session)
          .listEventRefresh(eventId, pageSize, cursor);

  Future<void> dismissEventRefresh(
    Session session,
    UuidValue eventId,
    UuidValue requestId,
  ) => CalendarModule.service(session).dismissEventRefresh(eventId, requestId);

  Future<CalendarRefreshResendReceipt> resendEventRefresh(
    Session session,
    CalendarRefreshResendCommand command,
  ) => CalendarModule.service(session).resendEventRefresh(command);

  Future<CalendarEventOccurrencePage> listOccurrences(
    Session session,
    CalendarEventOccurrenceListQuery query,
  ) => CalendarModule.service(session).listEventOccurrences(query);
  Future<CalendarEventReceipt?> updateTextMetadata(
    Session session,
    CalendarEventTextMetadataRequest request,
  ) => CalendarModule.service(session).updateEventTextMetadata(request);

  Future<CalendarEventReceipt?> updateDescriptiveMetadata(
    Session session,
    CalendarEventDescriptiveRequest request,
  ) => CalendarModule.service(session).updateEventDescriptiveMetadata(request);

  Future<CalendarSchedulingInstanceResponsesView> schedulingInstanceResponses(
    Session session,
    UuidValue eventId,
    CalendarEventTiming originalStart,
  ) =>
      CalendarModule.service(session)
          .schedulingInstanceResponses(eventId, originalStart);

  Future<CalendarSchedulingResponsesView> schedulingResponses(
    Session session,
    UuidValue eventId,
  ) => CalendarModule.service(session).schedulingResponses(eventId);

  Future<List<CalendarSchedulingReplySourceView>> schedulingReplySources(
    Session session,
    UuidValue eventId,
  ) => CalendarModule.service(session).schedulingReplySources(eventId);

  Future<CalendarSchedulingReplyDocument> schedulingReplySource(
    Session session,
    UuidValue eventId,
    UuidValue sourceId,
  ) => CalendarModule.service(session).schedulingReplySource(eventId, sourceId);
  Future<CalendarSchedulingReceipt> reopenPublishedAndNotify(
    Session session,
    CalendarSchedulingReopenRequest request,
  ) => CalendarModule.service(session).reopenPublishedAndNotify(request);
  Future<CalendarSchedulingReceipt> restoreOccurrenceAndNotify(
    Session session,
    CalendarSchedulingOccurrenceRestoreRequest request,
  ) => CalendarModule.service(session).restoreOccurrenceAndNotify(request);
  Future<CalendarSchedulingReceipt> cancelOccurrenceAndNotify(
    Session session,
    CalendarSchedulingOccurrenceCancelRequest request,
  ) => CalendarModule.service(session).cancelOccurrenceAndNotify(request);
  Future<CalendarSchedulingReceipt> cancelFutureAndNotify(
    Session session,
    CalendarSchedulingFutureCancelRequest request,
  ) => CalendarModule.service(session).cancelFutureAndNotify(request);
  Future<CalendarSchedulingReceipt> restoreFutureAndNotify(
    Session session,
    CalendarSchedulingFutureRestoreRequest request,
  ) => CalendarModule.service(session).restoreFutureAndNotify(request);
  @override
  bool get requireLogin => true;
  Future<List<CalendarEventCounterView>> listEventCounters(
    Session session,
    UuidValue eventId,
  ) => CalendarModule.service(session).listEventCounters(eventId);
  Future<void> dismissEventCounter(
    Session session,
    UuidValue eventId,
    UuidValue proposalId,
  ) => CalendarModule.service(session).dismissEventCounter(eventId, proposalId);
  Future<String> eventCounterSource(
    Session session,
    UuidValue eventId,
    UuidValue proposalId,
  ) => CalendarModule.service(session).eventCounterSource(eventId, proposalId);
  Future<CalendarEventCounterReceipt> decideEventCounter(
    Session session,
    CalendarEventCounterDecision decision,
  ) => CalendarModule.service(session).decideEventCounter(decision);
  Future<CalendarSchedulingReceipt> saveAndPublishInformation(
    Session session,
    CalendarSchedulingSaveRequest request,
  ) => CalendarModule.service(session).saveAndPublishInformation(request);
  Future<CalendarSchedulingReceipt> cancelPublishedInformation(
    Session session,
    CalendarSchedulingCancelRequest request,
  ) => CalendarModule.service(session).cancelPublishedInformation(request);
  Future<CalendarSchedulingReceipt> reopenPublishedInformation(
    Session session,
    CalendarSchedulingReopenRequest request,
  ) => CalendarModule.service(session).reopenPublishedInformation(request);
  Future<CalendarSchedulingView> informationPublicationStatus(
    Session session,
    UuidValue eventId,
  ) => CalendarModule.service(session).informationPublicationStatus(eventId);
  Future<CalendarSchedulingReceipt> saveAndNotify(
    Session session,
    CalendarSchedulingSaveRequest request,
  ) => CalendarModule.service(session).saveAndNotify(request);
  Future<CalendarSchedulingReceipt> cancelAndNotify(
    Session session,
    CalendarSchedulingCancelRequest request,
  ) => CalendarModule.service(session).cancelAndNotify(request);
  Future<CalendarSchedulingView> schedulingStatus(
    Session session,
    UuidValue eventId,
  ) => CalendarModule.service(session).schedulingStatus(eventId);
  Future<CalendarEventReplaceResult> replaceFromImport(
    Session session,
    CalendarEventReplaceRequest request,
  ) => CalendarModule.service(session).replaceEventsFromImport(request);
  Future<ByteData> exportEvents(
    Session session,
    CalendarEventExportRequest request,
  ) => CalendarModule.service(session).exportEvents(request);
  Future<CalendarEventImportResult> importEvents(
    Session session,
    CalendarEventImportRequest request,
  ) => CalendarModule.service(session).importEvents(request);
  Future<CalendarEventReceipt?> create(
    Session session,
    CalendarEventCreateRequest request,
  ) => CalendarModule.service(session).createEvent(request);
  Future<CalendarEventView> getEvent(
    Session session,
    UuidValue eventId,
    List<CalendarEventFieldGroup> groups,
  ) => CalendarModule.service(session).getEvent(eventId, groups);
  Future<CalendarEventPage> list(
    Session session,
    UuidValue calendarId, {
    required int pageSize,
    required List<CalendarEventFieldGroup> fieldGroups,
    String? cursor,
    CalendarCategoryFilter? categoryFilter,
  }) => CalendarModule.service(session).listEvents(
    calendarId,
    pageSize: pageSize,
    fieldGroups: fieldGroups,
    cursor: cursor,
    categoryFilter: categoryFilter,
  );
  Future<CalendarEventOccurrencePreview> preview(
    Session session,
    CalendarEventOccurrenceQuery query,
  ) => CalendarModule.service(session).previewOccurrences(query);
  Future<CalendarEventReceipt?> update(
    Session session,
    CalendarEventUpdateRequest request,
  ) => CalendarModule.service(session).updateEvent(request);
  Future<CalendarEventReceipt?> changeStatus(
    Session session,
    CalendarEventStatusRequest request,
  ) => CalendarModule.service(session).changeEventStatus(request);
  Future<CalendarEventReceipt?> changeOccurrence(
    Session session,
    CalendarEventOccurrenceChange request,
  ) => CalendarModule.service(session).changeOccurrence(request);
  Future<CalendarEventReceipt?> changeOccurrenceContent(
    Session session,
    CalendarEventOccurrenceContentRequest request,
  ) => CalendarModule.service(session).changeOccurrenceContent(request);

  Future<CalendarEventReceipt?> changeFutureContent(
    Session session,
    CalendarEventFutureContentRequest request,
  ) => CalendarModule.service(session).changeEventFutureContent(request);
  Future<CalendarEventReceipt?> deleteEvent(
    Session session,
    UuidValue eventId,
    int expectedRevision,
  ) => CalendarModule.service(session).deleteEvent(eventId, expectedRevision);
}

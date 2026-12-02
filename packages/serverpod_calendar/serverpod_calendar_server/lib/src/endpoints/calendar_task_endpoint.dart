import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../calendar_module.dart';
import '../generated/protocol.dart';

class CalendarTaskEndpoint extends Endpoint {
  Future<CalendarTaskReceipt?> cancelFuture(
    Session session,
    CalendarTaskOccurrenceCutoffRequest request,
  ) => CalendarModule.service(session).cancelTaskFuture(request);

  Future<CalendarTaskReceipt?> restoreFuture(
    Session session,
    CalendarTaskOccurrenceCutoffRequest request,
  ) => CalendarModule.service(session).restoreTaskFuture(request);

  Future<CalendarTaskReceipt?> updateTextMetadata(
    Session session,
    CalendarTaskTextMetadataRequest request,
  ) => CalendarModule.service(session).updateTaskTextMetadata(request);

  @override
  bool get requireLogin => true;
  Future<CalendarTaskReceipt?> adoptSource(
    Session session,
    CalendarSourceAdoptionRequest request,
  ) => CalendarModule.service(session).adoptTaskSource(request);

  Future<CalendarTaskReplaceResult> replaceFromImport(
    Session session,
    CalendarTaskReplaceRequest request,
  ) => CalendarModule.service(session).replaceTasksFromImport(request);
  Future<ByteData> exportTasks(
    Session session,
    CalendarTaskExportRequest request,
  ) => CalendarModule.service(session).exportTasks(request);
  Future<CalendarTaskImportResult> importTasks(
    Session session,
    CalendarTaskImportRequest request,
  ) => CalendarModule.service(session).importTasks(request);
  Future<CalendarTaskReceipt?> create(
    Session session,
    CalendarTaskCreateRequest request,
  ) => CalendarModule.service(session).createTask(request);
  Future<CalendarTaskView> getTask(
    Session session,
    UuidValue taskId,
    List<CalendarTaskFieldGroup> groups,
  ) => CalendarModule.service(session).getTask(taskId, groups);
  Future<CalendarTaskPage> list(
    Session session,
    UuidValue calendarId, {
    required int pageSize,
    required List<CalendarTaskFieldGroup> fieldGroups,
    String? cursor,
    CalendarCategoryFilter? categoryFilter,
  }) => CalendarModule.service(session).listTasks(
    calendarId,
    pageSize: pageSize,
    fieldGroups: fieldGroups,
    cursor: cursor,
    categoryFilter: categoryFilter,
  );
  Future<CalendarTaskReceipt?> update(
    Session session,
    CalendarTaskUpdateRequest request,
  ) => CalendarModule.service(session).updateTask(request);
  Future<CalendarTaskReceipt?> changeProgress(
    Session session,
    CalendarTaskProgressRequest request,
  ) => CalendarModule.service(session).changeTaskProgress(request);
  Future<CalendarTaskReceipt?> changeAssignments(
    Session session,
    CalendarTaskAssignmentsRequest request,
  ) => CalendarModule.service(session).changeTaskAssignments(request);
  Future<CalendarTaskReceipt?> deleteTask(
    Session session,
    UuidValue taskId,
    int expectedRevision,
  ) => CalendarModule.service(session).deleteTask(taskId, expectedRevision);
  Future<CalendarTaskOccurrencePreview> previewOccurrences(
    Session session,
    CalendarTaskOccurrenceQuery query,
  ) => CalendarModule.service(session).previewTaskOccurrences(query);
  Future<CalendarTaskReceipt?> changeOccurrenceTiming(
    Session session,
    CalendarTaskOccurrenceTimingRequest request,
  ) => CalendarModule.service(session).changeTaskOccurrenceTiming(request);
  Future<CalendarTaskReceipt?> changeOccurrenceProgress(
    Session session,
    CalendarTaskOccurrenceProgressRequest request,
  ) => CalendarModule.service(session).changeTaskOccurrenceProgress(request);
  Future<CalendarTaskReceipt?> changeOccurrenceContent(
    Session session,
    CalendarTaskOccurrenceContentRequest request,
  ) => CalendarModule.service(session).changeTaskOccurrenceContent(request);

  Future<CalendarTaskReceipt?> changeFutureContent(
    Session session,
    CalendarTaskFutureContentRequest request,
  ) => CalendarModule.service(session).changeTaskFutureContent(request);
  Future<CalendarTaskHistoryPage> occurrenceHistory(
    Session session,
    CalendarTaskHistoryQuery query,
  ) => CalendarModule.service(session).taskOccurrenceHistory(query);
}

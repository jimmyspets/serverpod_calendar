import 'package:serverpod/serverpod.dart';

import '../calendar_module.dart';
import '../generated/protocol.dart';

class CalendarInvitationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;
  Future<CalendarAttendeeCounterReview> attendeeCounters(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).attendeeCounters(id);
  Future<CalendarAttendeeCounterView> proposeAttendeeCounter(
    Session session,
    CalendarAttendeeCounterCommand command,
  ) => CalendarModule.service(session).proposeAttendeeCounter(command);
  Future<CalendarAttendeeCounterSource> attendeeCounterSource(
    Session session,
    UuidValue id,
    UuidValue proposalId,
  ) => CalendarModule.service(session).attendeeCounterSource(id, proposalId);
  Future<List<CalendarInvitationAddView>> additions(
    Session session,
    UuidValue? id,
  ) => CalendarModule.service(session).invitationAdds(id);
  Future<void> dismissAddition(Session session, UuidValue noticeId) =>
      CalendarModule.service(session).dismissInvitationAdd(noticeId);
  Future<CalendarInvitationAddApplyReceipt> applyAddition(
    Session session,
    CalendarInvitationAddCommand command,
  ) => CalendarModule.service(session).applyInvitationAdd(command);
  Future<CalendarAttendeeRefreshView> attendeeRefresh(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).attendeeRefresh(id);
  Future<CalendarAttendeeRefreshView> requestAttendeeRefresh(
    Session session,
    CalendarAttendeeRefreshCommand command,
  ) => CalendarModule.service(session).requestAttendeeRefresh(command);
  Future<List<CalendarInvitationView>> list(Session session) =>
      CalendarModule.service(session).listInvitations();
  Future<CalendarInvitationView> getInvitation(Session session, UuidValue id) =>
      CalendarModule.service(session).getInvitation(id);
  Future<List<CalendarInvitationSourceView>> sources(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).invitationSources(id);
  Future<CalendarInvitationDocument> source(
    Session session,
    UuidValue id,
    UuidValue sourceId,
  ) => CalendarModule.service(session).invitationSource(id, sourceId);
  Future<void> dismiss(Session session, UuidValue id, int expectedRevision) =>
      CalendarModule.service(session).dismissInvitation(id, expectedRevision);
  Future<CalendarInvitationAdoptionReceipt?> link(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).invitationLink(id);
  Future<CalendarInvitationAdoptionReceipt> adopt(
    Session session,
    CalendarInvitationAdoptionRequest request,
  ) => CalendarModule.service(session).adoptInvitation(request);
  Future<CalendarInvitationApplicationView> application(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).invitationApplication(id);
  Future<CalendarInvitationBundleApplicationView> bundleApplication(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).invitationBundleApplication(id);
  Future<CalendarInvitationBundleApplicationView> detachedBundleApplication(
    Session session,
    UuidValue id,
  ) =>
      CalendarModule.service(session)
          .invitationBundleApplication(id, detachedReview: true);
  Future<CalendarInvitationApplyReceipt> applyDetachedBundleUpdate(
    Session session,
    CalendarInvitationApplyRequest request,
    CalendarEventTiming original,
  ) =>
      CalendarModule.service(session)
          .applyInvitationDetachedBundleUpdate(request, original);
  Future<CalendarInvitationApplyReceipt> applyBundleUpdate(
    Session session,
    CalendarInvitationApplyRequest request,
  ) => CalendarModule.service(session).applyInvitationBundleUpdate(request);
  Future<CalendarInvitationApplyReceipt> applyUpdate(
    Session session,
    CalendarInvitationApplyRequest request,
  ) => CalendarModule.service(session).applyInvitationUpdate(request);
  Future<CalendarInvitationApplyReceipt> applyCancellation(
    Session session,
    CalendarInvitationApplyRequest request,
  ) => CalendarModule.service(session).applyInvitationCancellation(request);
  Future<CalendarInvitationOccurrenceApplicationView> occurrenceApplication(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).invitationOccurrenceApplication(id);
  Future<CalendarInvitationOccurrenceApplicationView> rangeApplication(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).invitationRangeApplication(id);
  Future<CalendarInvitationOccurrenceApplicationView>
  rangeRestorationApplication(
    Session session,
    UuidValue id,
  ) =>
      CalendarModule.service(session).invitationRangeRestorationApplication(id);
  Future<CalendarInvitationOccurrenceApplyReceipt> applyRangeRestoration(
    Session session,
    CalendarInvitationOccurrenceApplyRequest request,
  ) => CalendarModule.service(session).applyInvitationRangeRestoration(request);
  Future<CalendarInvitationOccurrenceApplyReceipt> applyRangeUpdate(
    Session session,
    CalendarInvitationOccurrenceApplyRequest request,
  ) => CalendarModule.service(session).applyInvitationRangeUpdate(request);
  Future<CalendarInvitationOccurrenceApplyReceipt> applyRangeCancellation(
    Session session,
    CalendarInvitationOccurrenceApplyRequest request,
  ) =>
      CalendarModule.service(session).applyInvitationRangeCancellation(request);
  Future<CalendarInvitationOccurrenceApplyReceipt> applyOccurrenceUpdate(
    Session session,
    CalendarInvitationOccurrenceApplyRequest request,
  ) => CalendarModule.service(session).applyInvitationOccurrenceUpdate(request);
  Future<CalendarInvitationOccurrenceApplyReceipt> applyOccurrenceCancellation(
    Session session,
    CalendarInvitationOccurrenceApplyRequest request,
  ) =>
      CalendarModule.service(session)
          .applyInvitationOccurrenceCancellation(request);
  Future<CalendarInvitationApplyReceipt> applyBundleCancellation(
    Session session,
    CalendarInvitationApplyRequest request,
  ) =>
      CalendarModule.service(session)
          .applyInvitationBundleCancellation(request);
  Future<CalendarInvitationApplyReceipt> applyBundleReopening(
    Session session,
    CalendarInvitationApplyRequest request,
  ) => CalendarModule.service(session).applyInvitationBundleReopening(request);
  Future<CalendarInvitationResponseView> response(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).invitationResponse(id);
  Future<List<CalendarInvitationResponseActivityView>> responseActivity(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).invitationResponseActivity(id);
  Future<CalendarInvitationResponseReceipt> sendResponse(
    Session session,
    CalendarInvitationResponseRequest request,
  ) => CalendarModule.service(session).sendInvitationResponse(request);
  Future<CalendarInvitationResponseView> bundleResponse(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).invitationBundleResponse(id);
  Future<List<CalendarInvitationResponseActivityView>> bundleResponseActivity(
    Session session,
    UuidValue id,
  ) => CalendarModule.service(session).invitationBundleResponseActivity(id);
  Future<CalendarInvitationResponseReceipt> sendBundleResponse(
    Session session,
    CalendarInvitationResponseRequest request,
  ) => CalendarModule.service(session).sendInvitationBundleResponse(request);
  Future<CalendarInvitationBundleOccurrenceResponseView>
  bundleOccurrenceResponse(
    Session session,
    UuidValue id,
    CalendarEventTiming originalStart,
  ) =>
      CalendarModule.service(session)
          .invitationBundleOccurrenceResponse(id, originalStart);
  Future<List<CalendarInvitationResponseActivityView>>
  bundleOccurrenceResponseActivity(
    Session session,
    UuidValue id,
    CalendarEventTiming originalStart,
  ) =>
      CalendarModule.service(session)
          .invitationBundleOccurrenceResponseActivity(id, originalStart);
  Future<CalendarInvitationResponseReceipt> sendBundleOccurrenceResponse(
    Session session,
    CalendarInvitationBundleOccurrenceResponseRequest request,
  ) =>
      CalendarModule.service(session)
          .sendInvitationBundleOccurrenceResponse(request);
  Future<CalendarInvitationRecurringOccurrenceResponseView>
  recurringOccurrenceResponse(
    Session session,
    UuidValue id,
    CalendarEventTiming originalStart,
  ) =>
      CalendarModule.service(session)
          .recurringOccurrenceResponse(id, originalStart);
  Future<List<CalendarInvitationResponseActivityView>>
  recurringOccurrenceResponseActivity(
    Session session,
    UuidValue id,
    CalendarEventTiming originalStart,
  ) =>
      CalendarModule.service(session)
          .recurringOccurrenceResponseActivity(id, originalStart);
  Future<CalendarInvitationResponseReceipt> sendRecurringOccurrenceResponse(
    Session session,
    CalendarInvitationRecurringOccurrenceResponseRequest request,
  ) => CalendarModule.service(session).sendRecurringOccurrenceResponse(request);

  Future<CalendarInvitationSuffixResponsePreview> occurrenceSuffixResponse(
    Session session,
    UuidValue id,
    CalendarEventTiming firstOriginal,
    CalendarEventTiming lastOriginal,
  ) =>
      CalendarModule.service(session)
          .occurrenceSuffixResponse(id, firstOriginal, lastOriginal);

  Future<CalendarInvitationSuffixResponseReceipt> sendOccurrenceSuffixResponse(
    Session session,
    CalendarInvitationSuffixResponseRequest request,
  ) => CalendarModule.service(session).sendOccurrenceSuffixResponse(request);
}

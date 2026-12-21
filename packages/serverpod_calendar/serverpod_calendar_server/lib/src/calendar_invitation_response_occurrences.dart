part of 'calendar_module.dart';

extension CalendarInvitationResponseOccurrenceOperations on CalendarService {
  Future<
    ({
      CalendarInvitationResponsePolicyContext context,
      CalendarFailureCode? error,
    })
  >
  _irEvidence(
    CalendarInvitationResponsePolicyContext context,
    Transaction tx, {
    RecurrenceWorkBudget? work,
  }) async {
    CalendarInvitationOccurrenceBasis? basis;
    CalendarFailureCode? error;
    CalendarInvitationBundleComponentVersion? componentVersion;
    final responseOriginal = context.responseOriginalStart;
    if (responseOriginal != null) {
      try {
        if (context.sourceMessage == null &&
            context.recurringSelection == null) {
          throw _failure(CalendarFailureCode.unavailable);
        }
        final target = context.recurringSelection == null
            ? _irBundleTarget(context.sourceMessage!, responseOriginal, work)
            : _rrTarget(
                context.recurringSelection!,
                responseOriginal,
                context.recipient.calendarAddress,
                work ?? RecurrenceWorkBudget(maxWork: eventMaxCandidateWork),
              );
        componentVersion = target.componentVersion;
        if (target.cancelled) error = CalendarFailureCode.validation;
      } on CalendarException catch (e) {
        error = e.code == CalendarFailureCode.limitExceeded
            ? CalendarFailureCode.unavailable
            : e.code;
      }
    }
    final original = context.invitation.originalStart;
    if (original != null) {
      try {
        final entry = await _invEntry(
          context.invitation.id,
          context.recipient,
          tx,
        );
        _invNonRange(entry);
        final entries = await _invEntries(context.recipient, tx);
        final master = entries
            .where(
              (e) =>
                  e.correlationDigest == entry.correlationDigest &&
                  e.targetKey == 'master',
            )
            .firstOrNull;
        if (master == null ||
            master.kind == CalendarInvitationSourceKind.request &&
                master.recurring &&
                master.currentSourceId == null) {
          final link = await CalendarInvitationLinkRecord.db.findFirstRow(
            _session,
            where: (t) =>
                t.scopeKey.equals(context.recipient.scopeKey) &
                t.recipientKey.equals(context.recipient.key) &
                t.correlationDigest.equals(entry.correlationDigest),
            transaction: tx,
          );
          if (link == null) throw _failure(CalendarFailureCode.unavailable);
        }
        basis = await _invOccurrenceBasis(
          context.recipient,
          entries,
          entry.correlationDigest,
          entry.uid,
          entry.organizer,
          original,
          tx,
        );
      } on CalendarException catch (e) {
        // Budget exhaustion never proves that an original has disappeared.
        error = e.code == CalendarFailureCode.limitExceeded
            ? CalendarFailureCode.unavailable
            : e.code;
      }
    }
    final source = context.sourceMessage;
    final bundleBlocked =
        _invBundleKind(context.invitation.kind) &&
        await _irDetachedBundleBlocked(
          await _invEntry(context.invitation.id, context.recipient, tx),
          tx,
        );
    final canSend =
        context.currentState.canSend &&
        !bundleBlocked &&
        source?.method == IcalendarSchedulingMethod.request &&
        _invHead(source!).status != IcalendarEventStatus.cancelled &&
        (original == null || basis != null) &&
        (responseOriginal == null ||
            error == null && context.sourceId == context.invitation.sourceId);
    return (
      context: context.withOccurrence(
        basis: basis,
        unavailable: error == CalendarFailureCode.unavailable,
        responseComponentVersion: componentVersion,
        state: context.currentState.copyWith(canSend: canSend),
      ),
      error: error,
    );
  }
}

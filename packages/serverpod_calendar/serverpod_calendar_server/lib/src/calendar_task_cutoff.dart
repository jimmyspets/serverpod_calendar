part of 'calendar_module.dart';

int _taskOccurrenceCapacity(_Task task) =>
    task.data.cancelledFrom == null ? 1000 : 999;

bool _taskMasked(CalendarEventTiming? cutoff, CalendarEventTiming original) =>
    cutoff != null && originalAtOrAfter(cutoff, original);

extension CalendarTaskCutoffOperations on CalendarService {
  Future<CalendarTaskReceipt?> cancelTaskFuture(
    CalendarTaskOccurrenceCutoffRequest input,
  ) => _changeTaskCutoff(input, restore: false);

  Future<CalendarTaskReceipt?> restoreTaskFuture(
    CalendarTaskOccurrenceCutoffRequest input,
  ) => _changeTaskCutoff(input, restore: true);

  Future<CalendarTaskReceipt?> _changeTaskCutoff(
    CalendarTaskOccurrenceCutoffRequest input, {
    required bool restore,
  }) async {
    final c = await _context();
    return _transaction(c, (tx, scope) async {
      final task = await _task(c, input.taskId, tx);
      final records = await _taskRecords(task, tx);
      final before = task.data.cancelledFrom;
      final op = restore
          ? CalendarPermission.restoreTaskFuture
          : CalendarPermission.cancelTaskFuture;
      CalendarAuthorizationRequest request(
        CalendarEventTiming? cutoff,
        CalendarTaskProtocolVersion version,
        CalendarTaskSourceState? source,
      ) => _tr(
        task.parent,
        op,
        task: task,
        content: task.data.content,
        progress: task.data.progress,
        assignees: task.data.assignees,
        version: version,
        sourceState: source,
        cutoffChange: input,
        proposedCutoff: cutoff,
        recordedOccurrences: [
          for (final r in records) _taskRecordValue(r, task: task),
        ],
      );
      await _decide(
        c,
        [request(before, task.data.protocolVersion, task.data.sourceState)],
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      _taskRevision(task, input.expectedRevision);
      _taskValue(
        () => requireTaskOriginals(task.data.content, [
          for (final record in records) record.originalStart,
          ?before,
          input.originalStart,
        ]),
      );
      final CalendarEventTiming? next;
      if (restore) {
        if (before == null ||
            taskOriginalKey(before) != taskOriginalKey(input.originalStart)) {
          throw _failure(CalendarFailureCode.dependencyConflict);
        }
        next = null;
      } else {
        if (before == null && records.length >= _taskOccurrenceCapacity(task)) {
          throw _failure(CalendarFailureCode.limitExceeded);
        }
        next = _taskMasked(before, input.originalStart)
            ? before
            : input.originalStart;
      }
      final changed = before != next;
      final now = await _revisionTime(tx, previous: task.data.updatedAt);
      final version = changed
          ? _taskValue(() => advanceTaskVersion(task.data.protocolVersion, now))
          : task.data.protocolVersion;
      final source = changed && task.data.sourceState != null
          ? _taskValue(
              () => validateTaskSourceState(
                task.data.protocolUid,
                task.data.sourceState!.copyWith(
                  master: task.data.sourceState!.master.copyWith(
                    version: version,
                  ),
                ),
              ),
            )
          : task.data.sourceState;
      final proposed = request(next, version, source);
      await _decide(
        c,
        [proposed],
        tx,
        CalendarAuthorizationPhase.preliminaryWrite,
      );
      final decisions = await _final(c, [proposed], tx);
      if (changed) {
        await _invalidateTaskRelativeAlarms(c.scopeKey, input.taskId, tx);
      }
      task.data
        ..cancelledFrom = next
        ..protocolVersion = version
        ..sourceState = source
        ..updatedAt = now;
      task.identity.revision++;
      await CalendarTaskDataRecord.db.updateRow(
        _session,
        task.data,
        transaction: tx,
      );
      await CalendarTaskRecord.db.updateRow(
        _session,
        task.identity,
        transaction: tx,
      );
      await _bump(scope, tx);
      return _taskReceipt(task, decisions.values);
    });
  }

  Future<void> _invalidateTaskRelativeAlarms(
    String scope,
    UuidValue taskId,
    Transaction tx,
  ) async {
    const relative = '''
"scopeKey"=@scope AND "parentKind"='task'
AND "parentId"=CAST(@task AS uuid) AND definition->>'absoluteUtc' IS NULL''';
    final parameters = QueryParameters.named({
      'scope': scope,
      'task': taskId.toString(),
      'maximum': CalendarService._maxRevision,
    });
    final overflow = await _session.db.unsafeQuery(
      'SELECT 1 FROM serverpod_calendar_alarm WHERE $relative AND generation>=@maximum LIMIT 1',
      parameters: parameters,
      transaction: tx,
    );
    if (overflow.isNotEmpty) throw _failure(CalendarFailureCode.limitExceeded);
    await _session.db.unsafeExecute(
      '''
WITH changed AS (
  UPDATE serverpod_calendar_alarm SET generation=generation+1
  WHERE $relative RETURNING id,generation
), plan_changes AS (
  UPDATE serverpod_calendar_alarm_plan p
  SET generation=a.generation, "timingDigest"=NULL
  FROM changed a WHERE p."alarmId"=a.id
)
UPDATE serverpod_calendar_alarm_firing f SET state='suppressed',
  reason='generationChanged', "terminalAt"=clock_timestamp(),
  "updatedAt"=clock_timestamp(), "leaseOwner"=NULL, "leaseUntil"=NULL,
  "leaseFence"=least("leaseFence"+1,@maximum)
FROM changed a WHERE f."alarmId"=a.id AND f.state='pending'
''',
      parameters: parameters,
      transaction: tx,
    );
  }
}

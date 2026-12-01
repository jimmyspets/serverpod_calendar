part of 'calendar_module.dart';

bool _taskNativeContentOnly(CalendarTaskOccurrenceRecord row) =>
    row.futureContentRules?.nativeOnly ?? false;

CalendarTaskProgress _taskRowProgress(
  _Task task,
  CalendarTaskOccurrenceRecord? row,
) => row == null || _taskNativeContentOnly(row)
    ? task.data.progress
    : row.progress;

CalendarTaskFieldGroup _taskFutureGroup(CalendarTaskContentField field) =>
    CalendarTaskFieldGroup.values.byName(field.name);

bool _taskOwnsContent(
  CalendarTaskOccurrenceContent? own,
  CalendarTaskContentField field,
) => switch (field) {
  CalendarTaskContentField.summary => own?.summary != null,
  CalendarTaskContentField.description => own?.description != null,
  CalendarTaskContentField.location => own?.location != null,
  CalendarTaskContentField.priority => own?.priority != null,
};

CalendarTaskOccurrenceContentChange _taskLocalChange(
  CalendarTaskFutureContentChange change,
) => CalendarTaskOccurrenceContentChange(
  field: change.field,
  action: switch (change.action) {
    CalendarTaskFutureContentAction.setValue =>
      CalendarTaskContentAction.setValue,
    CalendarTaskFutureContentAction.clearValue =>
      CalendarTaskContentAction.clearValue,
    _ => CalendarTaskContentAction.inheritSeries,
  },
  text: change.text,
  priority: change.priority,
);

CalendarTaskFutureContentRules? _taskFutureChanges(
  CalendarTaskFutureContentRules? before,
  List<CalendarTaskFutureContentChange> changes, {
  required bool nativeOnly,
}) {
  changeTaskOccurrenceContentValues(
    null,
    changes.map(_taskLocalChange).toList(),
  );
  final fields = {
    for (final item in before?.changes ?? <CalendarTaskFutureContentChange>[])
      item.field: item,
  };
  for (final change in changes) {
    if (change.action == CalendarTaskFutureContentAction.removeRule) {
      fields.remove(change.field);
    } else {
      fields[change.field] = change;
    }
  }
  if (fields.isEmpty) return null;
  return CalendarTaskFutureContentRules(
    changes: List.unmodifiable([
      for (final field in CalendarTaskContentField.values) ?fields[field],
    ]),
    nativeOnly: nativeOnly,
  );
}

int _taskContentOrder(CalendarEventTiming timing) {
  final c = timing.start;
  return ((c.year * 13 + c.month) * 32 + c.day) * 86400 +
      c.hour * 3600 +
      c.minute * 60 +
      c.second;
}

final class _TaskContentRules {
  _TaskContentRules(Iterable<CalendarTaskOccurrence> records) {
    for (final record in records) {
      for (final change
          in record.futureContentRules?.changes ??
              const <CalendarTaskFutureContentChange>[]) {
        (_fields[change.field] ??= []).add((record.originalStart, change));
      }
    }
    for (final rules in _fields.values) {
      rules.sort(
        (a, b) => _taskContentOrder(a.$1).compareTo(_taskContentOrder(b.$1)),
      );
    }
  }

  final _fields =
      <
        CalendarTaskContentField,
        List<(CalendarEventTiming, CalendarTaskFutureContentChange)>
      >{};

  ({
    CalendarTaskOccurrenceContent content,
    List<CalendarTaskFutureContentAnchor> anchors,
  })
  resolve(
    CalendarTaskContent master,
    CalendarEventTiming original,
    CalendarTaskOccurrenceContent? own,
    Set<CalendarTaskFieldGroup> groups,
  ) {
    final changes = <CalendarTaskOccurrenceContentChange>[];
    final anchors = <CalendarTaskFutureContentAnchor>[];
    final position = _taskContentOrder(original);
    for (final entry in _fields.entries) {
      if (!groups.contains(_taskFutureGroup(entry.key)) ||
          _taskOwnsContent(own, entry.key)) {
        continue;
      }
      final rules = entry.value;
      var lo = 0, hi = rules.length;
      while (lo < hi) {
        final mid = (lo + hi) ~/ 2;
        if (_taskContentOrder(rules[mid].$1) <= position) {
          lo = mid + 1;
        } else {
          hi = mid;
        }
      }
      if (lo == 0) continue;
      final (anchor, change) = rules[lo - 1];
      changes.add(_taskLocalChange(change));
      anchors.add(
        CalendarTaskFutureContentAnchor(
          field: entry.key,
          originalStart: anchor,
          followsMaster:
              change.action == CalendarTaskFutureContentAction.followMaster,
        ),
      );
    }
    final content = taskEffectiveOccurrenceContent(
      master,
      changes.isEmpty ? own : changeTaskOccurrenceContentValues(own, changes),
    );
    return (content: content, anchors: List.unmodifiable(anchors));
  }
}

extension CalendarTaskFutureContentOperations on CalendarService {
  Future<CalendarTaskReceipt?> changeTaskFutureContent(
    CalendarTaskFutureContentRequest input,
  ) async {
    if (input.changes.isEmpty || input.changes.length > 4) {
      throw _failure(CalendarFailureCode.validation);
    }
    final request = input.copyWith(changes: List.unmodifiable(input.changes));
    final key = _taskValue(() => taskOriginalKey(request.originalStart));
    final groups = {
      for (final change in request.changes) _taskFutureGroup(change.field),
    };
    final actor = await _context();
    return _transaction(actor, (tx, scope) async {
      final task = await _task(actor, request.taskId, tx);
      final rows = await _taskRecords(task, tx);
      final row = rows.where((r) => r.originalKey == key).firstOrNull;
      final before = row?.futureContentRules;
      final after = _taskValue(
        () => _taskFutureChanges(
          before,
          request.changes,
          nativeOnly: row == null || _taskNativeContentOnly(row),
        ),
      );
      final records = [for (final r in rows) _taskRecordValue(r, task: task)];
      final existing = records
          .where((r) => taskOriginalKey(r.originalStart) == key)
          .firstOrNull;
      final occurrence = _taskValue(
        () => taskTimingAt(
          task.data.content,
          request.originalStart,
          _taskRowProgress(task, row),
          replacements: {
            for (final r in rows)
              if (r.replacementTiming != null)
                r.originalStart: r.replacementTiming!,
          },
          futureChanges: {
            for (final r in rows)
              if (r.futureTiming != null) r.originalStart: r.futureTiming!,
          },
        ),
      );
      final current = _TaskContentRules(records).resolve(
        task.data.content,
        request.originalStart,
        row?.contentOverrides,
        taskOccurrenceContentGroups,
      );
      final proposed =
          _TaskContentRules([
            ...records.where((r) => r != existing),
            occurrence.copyWith(futureContentRules: after),
          ]).resolve(
            task.data.content,
            request.originalStart,
            row?.contentOverrides,
            taskOccurrenceContentGroups,
          );

      List<CalendarAuthorizationRequest> checks(
        CalendarTaskProtocolVersion version,
        CalendarTaskSourceState? source,
      ) => [
        for (final operation in [
          CalendarPermission.updateTask,
          CalendarPermission.updateTaskFutureContent,
        ])
          _tr(
            task.parent,
            operation,
            task: task,
            groups: groups,
            content: task.data.content,
            progress: task.data.progress,
            assignees: task.data.assignees,
            version: version,
            sourceState: source,
            futureContentChange: request,
            currentOccurrence: occurrence.copyWith(
              content: current.content,
              contentOverrides: row?.contentOverrides,
              futureContentRules: before,
              futureContentAnchors: current.anchors,
            ),
            proposedOccurrence: occurrence.copyWith(
              content: proposed.content,
              contentOverrides: row?.contentOverrides,
              futureContentRules: after,
              futureContentAnchors: proposed.anchors,
            ),
            recordedOccurrences: records,
          ),
      ];
      void requireGroups(Iterable<CalendarAuthorizationDecision> decisions) {
        if (decisions.any((d) => !d.taskDisclosedGroups.containsAll(groups))) {
          throw _failure(CalendarFailureCode.accessDenied);
        }
      }

      requireGroups(
        (await _decide(
          actor,
          checks(task.data.protocolVersion, task.data.sourceState),
          tx,
          CalendarAuthorizationPhase.preliminaryWrite,
        )).values,
      );
      _taskRevision(task, request.expectedRevision);
      _taskValue(
        () => requireTaskOriginals(task.data.content, [
          for (final r in rows) r.originalStart,
          if (row == null) request.originalStart,
        ]),
      );
      if (_taskMasked(task.data.cancelledFrom, request.originalStart) &&
          (before == null ||
              request.changes.any(
                (change) =>
                    change.action != CalendarTaskFutureContentAction.removeRule,
              ))) {
        throw _failure(CalendarFailureCode.dependencyConflict);
      }
      if (row == null &&
          after != null &&
          rows.length >= _taskOccurrenceCapacity(task)) {
        throw _failure(CalendarFailureCode.limitExceeded);
      }
      final changed = before != after;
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
      final writes = checks(version, source);
      requireGroups(
        (await _decide(
          actor,
          writes,
          tx,
          CalendarAuthorizationPhase.preliminaryWrite,
        )).values,
      );
      final decisions = await _final(actor, writes, tx);
      requireGroups(decisions.values);
      if (changed) {
        if (row == null) {
          await CalendarTaskOccurrenceRecord.db.insertRow(
            _session,
            CalendarTaskOccurrenceRecord(
              taskId: request.taskId,
              originalKey: key,
              originalStart: request.originalStart,
              progress: task.data.progress,
              futureContentRules: after,
            ),
            transaction: tx,
          );
        } else if (after == null && _taskNativeContentOnly(row)) {
          await CalendarTaskOccurrenceRecord.db.deleteRow(
            _session,
            row,
            transaction: tx,
          );
        } else {
          row.futureContentRules = after;
          await CalendarTaskOccurrenceRecord.db.updateRow(
            _session,
            row,
            transaction: tx,
          );
        }
      }
      task.data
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
}

/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;

import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_calendar_server/src/generated/protocol.dart'
    as _ix00hwbf;

import 'calendar_event_timing.dart' as _ieswiaty;
import 'calendar_task_future_content_rules.dart' as _ia1d47u3;
import 'calendar_task_occurrence_content.dart' as _irmu5f0n;
import 'calendar_task_progress.dart' as _ikcsq95s;
import 'calendar_task_protocol_version.dart' as _iz9t6x1i;
import 'calendar_task_timing.dart' as _i9h8y8lg;

abstract class CalendarTaskOccurrenceRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CalendarTaskOccurrenceRecord._({
    this.id,
    required this.taskId,
    required this.originalKey,
    required this.originalStart,
    this.replacementTiming,
    this.futureTiming,
    this.contentOverrides,
    this.futureContentRules,
    required this.progress,
    this.protocolVersion,
  });

  factory CalendarTaskOccurrenceRecord({
    int? id,
    required _is.UuidValue taskId,
    required String originalKey,
    required _ieswiaty.CalendarEventTiming originalStart,
    _i9h8y8lg.CalendarTaskTiming? replacementTiming,
    _i9h8y8lg.CalendarTaskTiming? futureTiming,
    _irmu5f0n.CalendarTaskOccurrenceContent? contentOverrides,
    _ia1d47u3.CalendarTaskFutureContentRules? futureContentRules,
    required _ikcsq95s.CalendarTaskProgress progress,
    _iz9t6x1i.CalendarTaskProtocolVersion? protocolVersion,
  }) = _CalendarTaskOccurrenceRecordImpl;

  factory CalendarTaskOccurrenceRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarTaskOccurrenceRecord(
      id: jsonSerialization['id'] as int?,
      taskId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['taskId']),
      originalKey: jsonSerialization['originalKey'] as String,
      originalStart: _ix00hwbf.Protocol()
          .deserialize<_ieswiaty.CalendarEventTiming>(
            jsonSerialization['originalStart'],
          ),
      replacementTiming: jsonSerialization['replacementTiming'] == null
          ? null
          : _ix00hwbf.Protocol().deserialize<_i9h8y8lg.CalendarTaskTiming>(
              jsonSerialization['replacementTiming'],
            ),
      futureTiming: jsonSerialization['futureTiming'] == null
          ? null
          : _ix00hwbf.Protocol().deserialize<_i9h8y8lg.CalendarTaskTiming>(
              jsonSerialization['futureTiming'],
            ),
      contentOverrides: jsonSerialization['contentOverrides'] == null
          ? null
          : _ix00hwbf.Protocol()
                .deserialize<_irmu5f0n.CalendarTaskOccurrenceContent>(
                  jsonSerialization['contentOverrides'],
                ),
      futureContentRules: jsonSerialization['futureContentRules'] == null
          ? null
          : _ix00hwbf.Protocol()
                .deserialize<_ia1d47u3.CalendarTaskFutureContentRules>(
                  jsonSerialization['futureContentRules'],
                ),
      progress: _ix00hwbf.Protocol()
          .deserialize<_ikcsq95s.CalendarTaskProgress>(
            jsonSerialization['progress'],
          ),
      protocolVersion: jsonSerialization['protocolVersion'] == null
          ? null
          : _ix00hwbf.Protocol()
                .deserialize<_iz9t6x1i.CalendarTaskProtocolVersion>(
                  jsonSerialization['protocolVersion'],
                ),
    );
  }

  static final t = CalendarTaskOccurrenceRecordTable();

  static const db = CalendarTaskOccurrenceRecordRepository._();

  @override
  int? id;

  _is.UuidValue taskId;

  String originalKey;

  _ieswiaty.CalendarEventTiming originalStart;

  _i9h8y8lg.CalendarTaskTiming? replacementTiming;

  _i9h8y8lg.CalendarTaskTiming? futureTiming;

  _irmu5f0n.CalendarTaskOccurrenceContent? contentOverrides;

  _ia1d47u3.CalendarTaskFutureContentRules? futureContentRules;

  _ikcsq95s.CalendarTaskProgress progress;

  _iz9t6x1i.CalendarTaskProtocolVersion? protocolVersion;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CalendarTaskOccurrenceRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarTaskOccurrenceRecord copyWith({
    int? id,
    _is.UuidValue? taskId,
    String? originalKey,
    _ieswiaty.CalendarEventTiming? originalStart,
    _i9h8y8lg.CalendarTaskTiming? replacementTiming =
        const _UndefinedCalendarTaskOccurrenceRecord$replacementTiming(),
    _i9h8y8lg.CalendarTaskTiming? futureTiming =
        const _UndefinedCalendarTaskOccurrenceRecord$replacementTiming(),
    _irmu5f0n.CalendarTaskOccurrenceContent? contentOverrides =
        const _UndefinedCalendarTaskOccurrenceRecord$contentOverrides(),
    _ia1d47u3.CalendarTaskFutureContentRules? futureContentRules =
        const _UndefinedCalendarTaskOccurrenceRecord$futureContentRules(),
    _ikcsq95s.CalendarTaskProgress? progress,
    _iz9t6x1i.CalendarTaskProtocolVersion? protocolVersion =
        const _UndefinedCalendarTaskOccurrenceRecord$protocolVersion(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskOccurrenceRecord',
      if (id != null) 'id': id,
      'taskId': taskId.toJson(),
      'originalKey': originalKey,
      'originalStart': originalStart.toJson(),
      if (replacementTiming != null)
        'replacementTiming': replacementTiming?.toJson(),
      if (futureTiming != null) 'futureTiming': futureTiming?.toJson(),
      if (contentOverrides != null)
        'contentOverrides': contentOverrides?.toJson(),
      if (futureContentRules != null)
        'futureContentRules': futureContentRules?.toJson(),
      'progress': progress.toJson(),
      if (protocolVersion != null) 'protocolVersion': protocolVersion?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarTaskOccurrenceRecordInclude include() {
    return CalendarTaskOccurrenceRecordInclude._();
  }

  static CalendarTaskOccurrenceRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarTaskOccurrenceRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTaskOccurrenceRecordTable>? orderByList,
    CalendarTaskOccurrenceRecordInclude? include,
  }) {
    return CalendarTaskOccurrenceRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarTaskOccurrenceRecord.t),
      orderByList: orderByList?.call(CalendarTaskOccurrenceRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedCalendarTaskOccurrenceRecord$replacementTiming
    extends _is.UndefinedSentinel
    implements _i9h8y8lg.CalendarTaskTiming {
  const _UndefinedCalendarTaskOccurrenceRecord$replacementTiming();
}

class _UndefinedCalendarTaskOccurrenceRecord$contentOverrides
    extends _is.UndefinedSentinel
    implements _irmu5f0n.CalendarTaskOccurrenceContent {
  const _UndefinedCalendarTaskOccurrenceRecord$contentOverrides();
}

class _UndefinedCalendarTaskOccurrenceRecord$futureContentRules
    extends _is.UndefinedSentinel
    implements _ia1d47u3.CalendarTaskFutureContentRules {
  const _UndefinedCalendarTaskOccurrenceRecord$futureContentRules();
}

class _UndefinedCalendarTaskOccurrenceRecord$protocolVersion
    extends _is.UndefinedSentinel
    implements _iz9t6x1i.CalendarTaskProtocolVersion {
  const _UndefinedCalendarTaskOccurrenceRecord$protocolVersion();
}

class _CalendarTaskOccurrenceRecordImpl extends CalendarTaskOccurrenceRecord {
  _CalendarTaskOccurrenceRecordImpl({
    int? id,
    required _is.UuidValue taskId,
    required String originalKey,
    required _ieswiaty.CalendarEventTiming originalStart,
    _i9h8y8lg.CalendarTaskTiming? replacementTiming,
    _i9h8y8lg.CalendarTaskTiming? futureTiming,
    _irmu5f0n.CalendarTaskOccurrenceContent? contentOverrides,
    _ia1d47u3.CalendarTaskFutureContentRules? futureContentRules,
    required _ikcsq95s.CalendarTaskProgress progress,
    _iz9t6x1i.CalendarTaskProtocolVersion? protocolVersion,
  }) : super._(
         id: id,
         taskId: taskId,
         originalKey: originalKey,
         originalStart: originalStart,
         replacementTiming: replacementTiming,
         futureTiming: futureTiming,
         contentOverrides: contentOverrides,
         futureContentRules: futureContentRules,
         progress: progress,
         protocolVersion: protocolVersion,
       );

  /// Returns a shallow copy of this [CalendarTaskOccurrenceRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarTaskOccurrenceRecord copyWith({
    Object? id = _Undefined,
    _is.UuidValue? taskId,
    String? originalKey,
    _ieswiaty.CalendarEventTiming? originalStart,
    _i9h8y8lg.CalendarTaskTiming? replacementTiming =
        const _UndefinedCalendarTaskOccurrenceRecord$replacementTiming(),
    _i9h8y8lg.CalendarTaskTiming? futureTiming =
        const _UndefinedCalendarTaskOccurrenceRecord$replacementTiming(),
    _irmu5f0n.CalendarTaskOccurrenceContent? contentOverrides =
        const _UndefinedCalendarTaskOccurrenceRecord$contentOverrides(),
    _ia1d47u3.CalendarTaskFutureContentRules? futureContentRules =
        const _UndefinedCalendarTaskOccurrenceRecord$futureContentRules(),
    _ikcsq95s.CalendarTaskProgress? progress,
    _iz9t6x1i.CalendarTaskProtocolVersion? protocolVersion =
        const _UndefinedCalendarTaskOccurrenceRecord$protocolVersion(),
  }) {
    return CalendarTaskOccurrenceRecord(
      id: id is int? ? id : this.id,
      taskId: taskId ?? this.taskId,
      originalKey: originalKey ?? this.originalKey,
      originalStart: originalStart ?? this.originalStart.copyWith(),
      replacementTiming: replacementTiming is _is.UndefinedSentinel
          ? this.replacementTiming?.copyWith()
          : replacementTiming,
      futureTiming: futureTiming is _is.UndefinedSentinel
          ? this.futureTiming?.copyWith()
          : futureTiming,
      contentOverrides: contentOverrides is _is.UndefinedSentinel
          ? this.contentOverrides?.copyWith()
          : contentOverrides,
      futureContentRules: futureContentRules is _is.UndefinedSentinel
          ? this.futureContentRules?.copyWith()
          : futureContentRules,
      progress: progress ?? this.progress.copyWith(),
      protocolVersion: protocolVersion is _is.UndefinedSentinel
          ? this.protocolVersion?.copyWith()
          : protocolVersion,
    );
  }
}

class CalendarTaskOccurrenceRecordUpdateTable
    extends _is.UpdateTable<CalendarTaskOccurrenceRecordTable> {
  CalendarTaskOccurrenceRecordUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> taskId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.taskId,
        value,
      );

  _is.ColumnValue<String, String> originalKey(String value) => _is.ColumnValue(
    table.originalKey,
    value,
  );

  _is.ColumnValue<_ieswiaty.CalendarEventTiming, _ieswiaty.CalendarEventTiming>
  originalStart(_ieswiaty.CalendarEventTiming value) => _is.ColumnValue(
    table.originalStart,
    value,
  );

  _is.ColumnValue<_i9h8y8lg.CalendarTaskTiming, _i9h8y8lg.CalendarTaskTiming>
  replacementTiming(_i9h8y8lg.CalendarTaskTiming? value) => _is.ColumnValue(
    table.replacementTiming,
    value,
  );

  _is.ColumnValue<_i9h8y8lg.CalendarTaskTiming, _i9h8y8lg.CalendarTaskTiming>
  futureTiming(_i9h8y8lg.CalendarTaskTiming? value) => _is.ColumnValue(
    table.futureTiming,
    value,
  );

  _is.ColumnValue<
    _irmu5f0n.CalendarTaskOccurrenceContent,
    _irmu5f0n.CalendarTaskOccurrenceContent
  >
  contentOverrides(_irmu5f0n.CalendarTaskOccurrenceContent? value) =>
      _is.ColumnValue(
        table.contentOverrides,
        value,
      );

  _is.ColumnValue<
    _ia1d47u3.CalendarTaskFutureContentRules,
    _ia1d47u3.CalendarTaskFutureContentRules
  >
  futureContentRules(_ia1d47u3.CalendarTaskFutureContentRules? value) =>
      _is.ColumnValue(
        table.futureContentRules,
        value,
      );

  _is.ColumnValue<
    _ikcsq95s.CalendarTaskProgress,
    _ikcsq95s.CalendarTaskProgress
  >
  progress(_ikcsq95s.CalendarTaskProgress value) => _is.ColumnValue(
    table.progress,
    value,
  );

  _is.ColumnValue<
    _iz9t6x1i.CalendarTaskProtocolVersion,
    _iz9t6x1i.CalendarTaskProtocolVersion
  >
  protocolVersion(_iz9t6x1i.CalendarTaskProtocolVersion? value) =>
      _is.ColumnValue(
        table.protocolVersion,
        value,
      );
}

class CalendarTaskOccurrenceRecordTable extends _is.Table<int?> {
  CalendarTaskOccurrenceRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_task_occurrence') {
    updateTable = CalendarTaskOccurrenceRecordUpdateTable(this);
    taskId = _is.ColumnUuid(
      'taskId',
      this,
    );
    originalKey = _is.ColumnString(
      'originalKey',
      this,
    );
    originalStart = _is.ColumnSerializable<_ieswiaty.CalendarEventTiming>(
      'originalStart',
      this,
    );
    replacementTiming = _is.ColumnSerializable<_i9h8y8lg.CalendarTaskTiming>(
      'replacementTiming',
      this,
    );
    futureTiming = _is.ColumnSerializable<_i9h8y8lg.CalendarTaskTiming>(
      'futureTiming',
      this,
    );
    contentOverrides =
        _is.ColumnSerializable<_irmu5f0n.CalendarTaskOccurrenceContent>(
          'contentOverrides',
          this,
        );
    futureContentRules =
        _is.ColumnSerializable<_ia1d47u3.CalendarTaskFutureContentRules>(
          'futureContentRules',
          this,
        );
    progress = _is.ColumnSerializable<_ikcsq95s.CalendarTaskProgress>(
      'progress',
      this,
    );
    protocolVersion =
        _is.ColumnSerializable<_iz9t6x1i.CalendarTaskProtocolVersion>(
          'protocolVersion',
          this,
        );
  }

  late final CalendarTaskOccurrenceRecordUpdateTable updateTable;

  late final _is.ColumnUuid taskId;

  late final _is.ColumnString originalKey;

  late final _is.ColumnSerializable<_ieswiaty.CalendarEventTiming>
  originalStart;

  late final _is.ColumnSerializable<_i9h8y8lg.CalendarTaskTiming>
  replacementTiming;

  late final _is.ColumnSerializable<_i9h8y8lg.CalendarTaskTiming> futureTiming;

  late final _is.ColumnSerializable<_irmu5f0n.CalendarTaskOccurrenceContent>
  contentOverrides;

  late final _is.ColumnSerializable<_ia1d47u3.CalendarTaskFutureContentRules>
  futureContentRules;

  late final _is.ColumnSerializable<_ikcsq95s.CalendarTaskProgress> progress;

  late final _is.ColumnSerializable<_iz9t6x1i.CalendarTaskProtocolVersion>
  protocolVersion;

  @override
  List<_is.Column> get columns => [
    id,
    taskId,
    originalKey,
    originalStart,
    replacementTiming,
    futureTiming,
    contentOverrides,
    futureContentRules,
    progress,
    protocolVersion,
  ];
}

class CalendarTaskOccurrenceRecordInclude extends _is.IncludeObject {
  CalendarTaskOccurrenceRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CalendarTaskOccurrenceRecord.t;
}

class CalendarTaskOccurrenceRecordIncludeList extends _is.IncludeList {
  CalendarTaskOccurrenceRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarTaskOccurrenceRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CalendarTaskOccurrenceRecord.t;
}

class CalendarTaskOccurrenceRecordRepository {
  const CalendarTaskOccurrenceRecordRepository._();

  /// Returns a list of [CalendarTaskOccurrenceRecord]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<CalendarTaskOccurrenceRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarTaskOccurrenceRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTaskOccurrenceRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarTaskOccurrenceRecord>(
      where: where?.call(CalendarTaskOccurrenceRecord.t),
      orderBy: orderBy?.call(CalendarTaskOccurrenceRecord.t),
      orderByList: orderByList?.call(CalendarTaskOccurrenceRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarTaskOccurrenceRecord]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `CalendarTaskOccurrenceRecord.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<CalendarTaskOccurrenceRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarTaskOccurrenceRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTaskOccurrenceRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarTaskOccurrenceRecord>(
      where: where?.call(CalendarTaskOccurrenceRecord.t),
      orderBy: orderBy?.call(CalendarTaskOccurrenceRecord.t),
      orderByList: orderByList?.call(CalendarTaskOccurrenceRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarTaskOccurrenceRecord] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<CalendarTaskOccurrenceRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarTaskOccurrenceRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTaskOccurrenceRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarTaskOccurrenceRecord>(
      where: where?.call(CalendarTaskOccurrenceRecord.t),
      orderBy: orderBy?.call(CalendarTaskOccurrenceRecord.t),
      orderByList: orderByList?.call(CalendarTaskOccurrenceRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarTaskOccurrenceRecord] by its [id] or null if no such row exists.
  Future<CalendarTaskOccurrenceRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarTaskOccurrenceRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarTaskOccurrenceRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarTaskOccurrenceRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarTaskOccurrenceRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarTaskOccurrenceRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarTaskOccurrenceRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarTaskOccurrenceRecord] and returns the inserted row.
  ///
  /// The returned [CalendarTaskOccurrenceRecord] will have its `id` field set.
  Future<CalendarTaskOccurrenceRecord> insertRow(
    _is.DatabaseSession session,
    CalendarTaskOccurrenceRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarTaskOccurrenceRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarTaskOccurrenceRecord]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [CalendarTaskOccurrenceRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarTaskOccurrenceRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarTaskOccurrenceRecord> rows, {
    required _is.ColumnSelections<CalendarTaskOccurrenceRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarTaskOccurrenceRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarTaskOccurrenceRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarTaskOccurrenceRecord.t),
      updateColumns: updateColumns?.call(CalendarTaskOccurrenceRecord.t),
      updateWhere: updateWhere?.call(CalendarTaskOccurrenceRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarTaskOccurrenceRecord] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [CalendarTaskOccurrenceRecord] will have its `id` field set.
  Future<CalendarTaskOccurrenceRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarTaskOccurrenceRecord row, {
    required _is.ColumnSelections<CalendarTaskOccurrenceRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarTaskOccurrenceRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarTaskOccurrenceRecord>(
      row,
      conflictColumns: conflictColumns(CalendarTaskOccurrenceRecord.t),
      updateColumns: updateColumns?.call(CalendarTaskOccurrenceRecord.t),
      updateWhere: updateWhere?.call(CalendarTaskOccurrenceRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarTaskOccurrenceRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarTaskOccurrenceRecord>> update(
    _is.DatabaseSession session,
    List<CalendarTaskOccurrenceRecord> rows, {
    _is.ColumnSelections<CalendarTaskOccurrenceRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarTaskOccurrenceRecord>(
      rows,
      columns: columns?.call(CalendarTaskOccurrenceRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarTaskOccurrenceRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarTaskOccurrenceRecord> updateRow(
    _is.DatabaseSession session,
    CalendarTaskOccurrenceRecord row, {
    _is.ColumnSelections<CalendarTaskOccurrenceRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarTaskOccurrenceRecord>(
      row,
      columns: columns?.call(CalendarTaskOccurrenceRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarTaskOccurrenceRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarTaskOccurrenceRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CalendarTaskOccurrenceRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarTaskOccurrenceRecord>(
      id,
      columnValues: columnValues(CalendarTaskOccurrenceRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarTaskOccurrenceRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarTaskOccurrenceRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CalendarTaskOccurrenceRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarTaskOccurrenceRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTaskOccurrenceRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarTaskOccurrenceRecord>(
      columnValues: columnValues(CalendarTaskOccurrenceRecord.t.updateTable),
      where: where(CalendarTaskOccurrenceRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarTaskOccurrenceRecord.t),
      orderByList: orderByList?.call(CalendarTaskOccurrenceRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarTaskOccurrenceRecord]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarTaskOccurrenceRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarTaskOccurrenceRecord> rows, {
    _is.OrderByBuilder<CalendarTaskOccurrenceRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTaskOccurrenceRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarTaskOccurrenceRecord>(
      rows,
      orderBy: orderBy?.call(CalendarTaskOccurrenceRecord.t),
      orderByList: orderByList?.call(CalendarTaskOccurrenceRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarTaskOccurrenceRecord].
  Future<CalendarTaskOccurrenceRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarTaskOccurrenceRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarTaskOccurrenceRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarTaskOccurrenceRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>
    where,
    _is.OrderByBuilder<CalendarTaskOccurrenceRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTaskOccurrenceRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarTaskOccurrenceRecord>(
      where: where(CalendarTaskOccurrenceRecord.t),
      orderBy: orderBy?.call(CalendarTaskOccurrenceRecord.t),
      orderByList: orderByList?.call(CalendarTaskOccurrenceRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarTaskOccurrenceRecord>(
      where: where?.call(CalendarTaskOccurrenceRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarTaskOccurrenceRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarTaskOccurrenceRecordTable>
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarTaskOccurrenceRecord>(
      where: where(CalendarTaskOccurrenceRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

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

abstract class CalendarAttendeeCounterAttemptRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarAttendeeCounterAttemptRecord._({
    this.id,
    required this.deliveryId,
    required this.attemptNumber,
    required this.leaseToken,
    required this.startedAt,
    this.submissionEligibleAt,
    this.finishedAt,
    required this.outcome,
  });

  factory CalendarAttendeeCounterAttemptRecord({
    _is.UuidValue? id,
    required _is.UuidValue deliveryId,
    required int attemptNumber,
    required _is.UuidValue leaseToken,
    required DateTime startedAt,
    DateTime? submissionEligibleAt,
    DateTime? finishedAt,
    required String outcome,
  }) = _CalendarAttendeeCounterAttemptRecordImpl;

  factory CalendarAttendeeCounterAttemptRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarAttendeeCounterAttemptRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      deliveryId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['deliveryId'],
      ),
      attemptNumber: jsonSerialization['attemptNumber'] as int,
      leaseToken: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['leaseToken'],
      ),
      startedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      submissionEligibleAt: jsonSerialization['submissionEligibleAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submissionEligibleAt'],
            ),
      finishedAt: jsonSerialization['finishedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['finishedAt']),
      outcome: jsonSerialization['outcome'] as String,
    );
  }

  static final t = CalendarAttendeeCounterAttemptRecordTable();

  static const db = CalendarAttendeeCounterAttemptRecordRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue deliveryId;

  int attemptNumber;

  _is.UuidValue leaseToken;

  DateTime startedAt;

  DateTime? submissionEligibleAt;

  DateTime? finishedAt;

  String outcome;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarAttendeeCounterAttemptRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarAttendeeCounterAttemptRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? deliveryId,
    int? attemptNumber,
    _is.UuidValue? leaseToken,
    DateTime? startedAt,
    DateTime? submissionEligibleAt = const _is.$UndefinedDateTime(),
    DateTime? finishedAt = const _is.$UndefinedDateTime(),
    String? outcome,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__':
          'serverpod_calendar.CalendarAttendeeCounterAttemptRecord',
      if (id != null) 'id': id?.toJson(),
      'deliveryId': deliveryId.toJson(),
      'attemptNumber': attemptNumber,
      'leaseToken': leaseToken.toJson(),
      'startedAt': startedAt.toJson(),
      if (submissionEligibleAt != null)
        'submissionEligibleAt': submissionEligibleAt?.toJson(),
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
      'outcome': outcome,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarAttendeeCounterAttemptRecordInclude include() {
    return CalendarAttendeeCounterAttemptRecordInclude._();
  }

  static CalendarAttendeeCounterAttemptRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarAttendeeCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    orderByList,
    CalendarAttendeeCounterAttemptRecordInclude? include,
  }) {
    return CalendarAttendeeCounterAttemptRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarAttendeeCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterAttemptRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarAttendeeCounterAttemptRecordImpl
    extends CalendarAttendeeCounterAttemptRecord {
  _CalendarAttendeeCounterAttemptRecordImpl({
    _is.UuidValue? id,
    required _is.UuidValue deliveryId,
    required int attemptNumber,
    required _is.UuidValue leaseToken,
    required DateTime startedAt,
    DateTime? submissionEligibleAt,
    DateTime? finishedAt,
    required String outcome,
  }) : super._(
         id: id,
         deliveryId: deliveryId,
         attemptNumber: attemptNumber,
         leaseToken: leaseToken,
         startedAt: startedAt,
         submissionEligibleAt: submissionEligibleAt,
         finishedAt: finishedAt,
         outcome: outcome,
       );

  /// Returns a shallow copy of this [CalendarAttendeeCounterAttemptRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarAttendeeCounterAttemptRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? deliveryId,
    int? attemptNumber,
    _is.UuidValue? leaseToken,
    DateTime? startedAt,
    DateTime? submissionEligibleAt = const _is.$UndefinedDateTime(),
    DateTime? finishedAt = const _is.$UndefinedDateTime(),
    String? outcome,
  }) {
    return CalendarAttendeeCounterAttemptRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      deliveryId: deliveryId ?? this.deliveryId,
      attemptNumber: attemptNumber ?? this.attemptNumber,
      leaseToken: leaseToken ?? this.leaseToken,
      startedAt: startedAt ?? this.startedAt,
      submissionEligibleAt: submissionEligibleAt is _is.UndefinedSentinel
          ? this.submissionEligibleAt
          : submissionEligibleAt,
      finishedAt: finishedAt is _is.UndefinedSentinel
          ? this.finishedAt
          : finishedAt,
      outcome: outcome ?? this.outcome,
    );
  }
}

class CalendarAttendeeCounterAttemptRecordUpdateTable
    extends _is.UpdateTable<CalendarAttendeeCounterAttemptRecordTable> {
  CalendarAttendeeCounterAttemptRecordUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> deliveryId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.deliveryId,
    value,
  );

  _is.ColumnValue<int, int> attemptNumber(int value) => _is.ColumnValue(
    table.attemptNumber,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> leaseToken(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.leaseToken,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> submissionEligibleAt(DateTime? value) =>
      _is.ColumnValue(
        table.submissionEligibleAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> finishedAt(DateTime? value) =>
      _is.ColumnValue(
        table.finishedAt,
        value,
      );

  _is.ColumnValue<String, String> outcome(String value) => _is.ColumnValue(
    table.outcome,
    value,
  );
}

class CalendarAttendeeCounterAttemptRecordTable
    extends _is.Table<_is.UuidValue?> {
  CalendarAttendeeCounterAttemptRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_attendee_counter_attempt') {
    updateTable = CalendarAttendeeCounterAttemptRecordUpdateTable(this);
    deliveryId = _is.ColumnUuid(
      'deliveryId',
      this,
    );
    attemptNumber = _is.ColumnInt(
      'attemptNumber',
      this,
    );
    leaseToken = _is.ColumnUuid(
      'leaseToken',
      this,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
    );
    submissionEligibleAt = _is.ColumnDateTime(
      'submissionEligibleAt',
      this,
    );
    finishedAt = _is.ColumnDateTime(
      'finishedAt',
      this,
    );
    outcome = _is.ColumnString(
      'outcome',
      this,
    );
  }

  late final CalendarAttendeeCounterAttemptRecordUpdateTable updateTable;

  late final _is.ColumnUuid deliveryId;

  late final _is.ColumnInt attemptNumber;

  late final _is.ColumnUuid leaseToken;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime submissionEligibleAt;

  late final _is.ColumnDateTime finishedAt;

  late final _is.ColumnString outcome;

  @override
  List<_is.Column> get columns => [
    id,
    deliveryId,
    attemptNumber,
    leaseToken,
    startedAt,
    submissionEligibleAt,
    finishedAt,
    outcome,
  ];
}

class CalendarAttendeeCounterAttemptRecordInclude extends _is.IncludeObject {
  CalendarAttendeeCounterAttemptRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarAttendeeCounterAttemptRecord.t;
}

class CalendarAttendeeCounterAttemptRecordIncludeList extends _is.IncludeList {
  CalendarAttendeeCounterAttemptRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarAttendeeCounterAttemptRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarAttendeeCounterAttemptRecord.t;
}

class CalendarAttendeeCounterAttemptRecordRepository {
  const CalendarAttendeeCounterAttemptRecordRepository._();

  /// Returns a list of [CalendarAttendeeCounterAttemptRecord]s matching the given query parameters.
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
  Future<List<CalendarAttendeeCounterAttemptRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarAttendeeCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarAttendeeCounterAttemptRecord>(
      where: where?.call(CalendarAttendeeCounterAttemptRecord.t),
      orderBy: orderBy?.call(CalendarAttendeeCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterAttemptRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarAttendeeCounterAttemptRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarAttendeeCounterAttemptRecord.t`.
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
  _ida.Stream<List<CalendarAttendeeCounterAttemptRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarAttendeeCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarAttendeeCounterAttemptRecord>(
      where: where?.call(CalendarAttendeeCounterAttemptRecord.t),
      orderBy: orderBy?.call(CalendarAttendeeCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterAttemptRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarAttendeeCounterAttemptRecord] matching the given query parameters.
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
  Future<CalendarAttendeeCounterAttemptRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    where,
    int? offset,
    _is.OrderByBuilder<CalendarAttendeeCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarAttendeeCounterAttemptRecord>(
      where: where?.call(CalendarAttendeeCounterAttemptRecord.t),
      orderBy: orderBy?.call(CalendarAttendeeCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterAttemptRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarAttendeeCounterAttemptRecord] by its [id] or null if no such row exists.
  Future<CalendarAttendeeCounterAttemptRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarAttendeeCounterAttemptRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarAttendeeCounterAttemptRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarAttendeeCounterAttemptRecord]s will have their `id` fields set.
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
  Future<List<CalendarAttendeeCounterAttemptRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarAttendeeCounterAttemptRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarAttendeeCounterAttemptRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarAttendeeCounterAttemptRecord] and returns the inserted row.
  ///
  /// The returned [CalendarAttendeeCounterAttemptRecord] will have its `id` field set.
  Future<CalendarAttendeeCounterAttemptRecord> insertRow(
    _is.DatabaseSession session,
    CalendarAttendeeCounterAttemptRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarAttendeeCounterAttemptRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarAttendeeCounterAttemptRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarAttendeeCounterAttemptRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarAttendeeCounterAttemptRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarAttendeeCounterAttemptRecord> rows, {
    required _is.ColumnSelections<CalendarAttendeeCounterAttemptRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarAttendeeCounterAttemptRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarAttendeeCounterAttemptRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarAttendeeCounterAttemptRecord.t),
      updateColumns: updateColumns?.call(
        CalendarAttendeeCounterAttemptRecord.t,
      ),
      updateWhere: updateWhere?.call(CalendarAttendeeCounterAttemptRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarAttendeeCounterAttemptRecord] and returns the resulting row.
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
  /// The returned [CalendarAttendeeCounterAttemptRecord] will have its `id` field set.
  Future<CalendarAttendeeCounterAttemptRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarAttendeeCounterAttemptRecord row, {
    required _is.ColumnSelections<CalendarAttendeeCounterAttemptRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarAttendeeCounterAttemptRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarAttendeeCounterAttemptRecord>(
      row,
      conflictColumns: conflictColumns(CalendarAttendeeCounterAttemptRecord.t),
      updateColumns: updateColumns?.call(
        CalendarAttendeeCounterAttemptRecord.t,
      ),
      updateWhere: updateWhere?.call(CalendarAttendeeCounterAttemptRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarAttendeeCounterAttemptRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarAttendeeCounterAttemptRecord>> update(
    _is.DatabaseSession session,
    List<CalendarAttendeeCounterAttemptRecord> rows, {
    _is.ColumnSelections<CalendarAttendeeCounterAttemptRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarAttendeeCounterAttemptRecord>(
      rows,
      columns: columns?.call(CalendarAttendeeCounterAttemptRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarAttendeeCounterAttemptRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarAttendeeCounterAttemptRecord> updateRow(
    _is.DatabaseSession session,
    CalendarAttendeeCounterAttemptRecord row, {
    _is.ColumnSelections<CalendarAttendeeCounterAttemptRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarAttendeeCounterAttemptRecord>(
      row,
      columns: columns?.call(CalendarAttendeeCounterAttemptRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarAttendeeCounterAttemptRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarAttendeeCounterAttemptRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<
      CalendarAttendeeCounterAttemptRecordUpdateTable
    >
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarAttendeeCounterAttemptRecord>(
      id,
      columnValues: columnValues(
        CalendarAttendeeCounterAttemptRecord.t.updateTable,
      ),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarAttendeeCounterAttemptRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarAttendeeCounterAttemptRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<
      CalendarAttendeeCounterAttemptRecordUpdateTable
    >
    columnValues,
    required _is.WhereExpressionBuilder<
      CalendarAttendeeCounterAttemptRecordTable
    >
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarAttendeeCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarAttendeeCounterAttemptRecord>(
      columnValues: columnValues(
        CalendarAttendeeCounterAttemptRecord.t.updateTable,
      ),
      where: where(CalendarAttendeeCounterAttemptRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarAttendeeCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterAttemptRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarAttendeeCounterAttemptRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarAttendeeCounterAttemptRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarAttendeeCounterAttemptRecord> rows, {
    _is.OrderByBuilder<CalendarAttendeeCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarAttendeeCounterAttemptRecord>(
      rows,
      orderBy: orderBy?.call(CalendarAttendeeCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterAttemptRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarAttendeeCounterAttemptRecord].
  Future<CalendarAttendeeCounterAttemptRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarAttendeeCounterAttemptRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarAttendeeCounterAttemptRecord>(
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
  Future<List<CalendarAttendeeCounterAttemptRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<
      CalendarAttendeeCounterAttemptRecordTable
    >
    where,
    _is.OrderByBuilder<CalendarAttendeeCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarAttendeeCounterAttemptRecord>(
      where: where(CalendarAttendeeCounterAttemptRecord.t),
      orderBy: orderBy?.call(CalendarAttendeeCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterAttemptRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarAttendeeCounterAttemptRecordTable>?
    where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarAttendeeCounterAttemptRecord>(
      where: where?.call(CalendarAttendeeCounterAttemptRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarAttendeeCounterAttemptRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<
      CalendarAttendeeCounterAttemptRecordTable
    >
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarAttendeeCounterAttemptRecord>(
      where: where(CalendarAttendeeCounterAttemptRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

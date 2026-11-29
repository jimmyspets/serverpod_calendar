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

abstract class CalendarCounterAttemptRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarCounterAttemptRecord._({
    this.id,
    required this.declineId,
    required this.attemptNumber,
    required this.leaseToken,
    required this.startedAt,
    this.finishedAt,
    required this.outcome,
  });

  factory CalendarCounterAttemptRecord({
    _is.UuidValue? id,
    required _is.UuidValue declineId,
    required int attemptNumber,
    required _is.UuidValue leaseToken,
    required DateTime startedAt,
    DateTime? finishedAt,
    required String outcome,
  }) = _CalendarCounterAttemptRecordImpl;

  factory CalendarCounterAttemptRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarCounterAttemptRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      declineId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['declineId'],
      ),
      attemptNumber: jsonSerialization['attemptNumber'] as int,
      leaseToken: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['leaseToken'],
      ),
      startedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      finishedAt: jsonSerialization['finishedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['finishedAt']),
      outcome: jsonSerialization['outcome'] as String,
    );
  }

  static final t = CalendarCounterAttemptRecordTable();

  static const db = CalendarCounterAttemptRecordRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue declineId;

  int attemptNumber;

  _is.UuidValue leaseToken;

  DateTime startedAt;

  DateTime? finishedAt;

  String outcome;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarCounterAttemptRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarCounterAttemptRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? declineId,
    int? attemptNumber,
    _is.UuidValue? leaseToken,
    DateTime? startedAt,
    DateTime? finishedAt = const _is.$UndefinedDateTime(),
    String? outcome,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarCounterAttemptRecord',
      if (id != null) 'id': id?.toJson(),
      'declineId': declineId.toJson(),
      'attemptNumber': attemptNumber,
      'leaseToken': leaseToken.toJson(),
      'startedAt': startedAt.toJson(),
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
      'outcome': outcome,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarCounterAttemptRecordInclude include() {
    return CalendarCounterAttemptRecordInclude._();
  }

  static CalendarCounterAttemptRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterAttemptRecordTable>? orderByList,
    CalendarCounterAttemptRecordInclude? include,
  }) {
    return CalendarCounterAttemptRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarCounterAttemptRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarCounterAttemptRecordImpl extends CalendarCounterAttemptRecord {
  _CalendarCounterAttemptRecordImpl({
    _is.UuidValue? id,
    required _is.UuidValue declineId,
    required int attemptNumber,
    required _is.UuidValue leaseToken,
    required DateTime startedAt,
    DateTime? finishedAt,
    required String outcome,
  }) : super._(
         id: id,
         declineId: declineId,
         attemptNumber: attemptNumber,
         leaseToken: leaseToken,
         startedAt: startedAt,
         finishedAt: finishedAt,
         outcome: outcome,
       );

  /// Returns a shallow copy of this [CalendarCounterAttemptRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarCounterAttemptRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? declineId,
    int? attemptNumber,
    _is.UuidValue? leaseToken,
    DateTime? startedAt,
    DateTime? finishedAt = const _is.$UndefinedDateTime(),
    String? outcome,
  }) {
    return CalendarCounterAttemptRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      declineId: declineId ?? this.declineId,
      attemptNumber: attemptNumber ?? this.attemptNumber,
      leaseToken: leaseToken ?? this.leaseToken,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt is _is.UndefinedSentinel
          ? this.finishedAt
          : finishedAt,
      outcome: outcome ?? this.outcome,
    );
  }
}

class CalendarCounterAttemptRecordUpdateTable
    extends _is.UpdateTable<CalendarCounterAttemptRecordTable> {
  CalendarCounterAttemptRecordUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> declineId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.declineId,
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

class CalendarCounterAttemptRecordTable extends _is.Table<_is.UuidValue?> {
  CalendarCounterAttemptRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_counter_attempt') {
    updateTable = CalendarCounterAttemptRecordUpdateTable(this);
    declineId = _is.ColumnUuid(
      'declineId',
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
    finishedAt = _is.ColumnDateTime(
      'finishedAt',
      this,
    );
    outcome = _is.ColumnString(
      'outcome',
      this,
    );
  }

  late final CalendarCounterAttemptRecordUpdateTable updateTable;

  late final _is.ColumnUuid declineId;

  late final _is.ColumnInt attemptNumber;

  late final _is.ColumnUuid leaseToken;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime finishedAt;

  late final _is.ColumnString outcome;

  @override
  List<_is.Column> get columns => [
    id,
    declineId,
    attemptNumber,
    leaseToken,
    startedAt,
    finishedAt,
    outcome,
  ];
}

class CalendarCounterAttemptRecordInclude extends _is.IncludeObject {
  CalendarCounterAttemptRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarCounterAttemptRecord.t;
}

class CalendarCounterAttemptRecordIncludeList extends _is.IncludeList {
  CalendarCounterAttemptRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarCounterAttemptRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarCounterAttemptRecord.t;
}

class CalendarCounterAttemptRecordRepository {
  const CalendarCounterAttemptRecordRepository._();

  /// Returns a list of [CalendarCounterAttemptRecord]s matching the given query parameters.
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
  Future<List<CalendarCounterAttemptRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterAttemptRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarCounterAttemptRecord>(
      where: where?.call(CalendarCounterAttemptRecord.t),
      orderBy: orderBy?.call(CalendarCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarCounterAttemptRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarCounterAttemptRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarCounterAttemptRecord.t`.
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
  _ida.Stream<List<CalendarCounterAttemptRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterAttemptRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarCounterAttemptRecord>(
      where: where?.call(CalendarCounterAttemptRecord.t),
      orderBy: orderBy?.call(CalendarCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarCounterAttemptRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarCounterAttemptRecord] matching the given query parameters.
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
  Future<CalendarCounterAttemptRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterAttemptRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarCounterAttemptRecord>(
      where: where?.call(CalendarCounterAttemptRecord.t),
      orderBy: orderBy?.call(CalendarCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarCounterAttemptRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarCounterAttemptRecord] by its [id] or null if no such row exists.
  Future<CalendarCounterAttemptRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarCounterAttemptRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarCounterAttemptRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarCounterAttemptRecord]s will have their `id` fields set.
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
  Future<List<CalendarCounterAttemptRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarCounterAttemptRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarCounterAttemptRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarCounterAttemptRecord] and returns the inserted row.
  ///
  /// The returned [CalendarCounterAttemptRecord] will have its `id` field set.
  Future<CalendarCounterAttemptRecord> insertRow(
    _is.DatabaseSession session,
    CalendarCounterAttemptRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarCounterAttemptRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarCounterAttemptRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarCounterAttemptRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterAttemptRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarCounterAttemptRecord> rows, {
    required _is.ColumnSelections<CalendarCounterAttemptRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarCounterAttemptRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarCounterAttemptRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarCounterAttemptRecord.t),
      updateColumns: updateColumns?.call(CalendarCounterAttemptRecord.t),
      updateWhere: updateWhere?.call(CalendarCounterAttemptRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarCounterAttemptRecord] and returns the resulting row.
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
  /// The returned [CalendarCounterAttemptRecord] will have its `id` field set.
  Future<CalendarCounterAttemptRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarCounterAttemptRecord row, {
    required _is.ColumnSelections<CalendarCounterAttemptRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarCounterAttemptRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarCounterAttemptRecord>(
      row,
      conflictColumns: conflictColumns(CalendarCounterAttemptRecord.t),
      updateColumns: updateColumns?.call(CalendarCounterAttemptRecord.t),
      updateWhere: updateWhere?.call(CalendarCounterAttemptRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarCounterAttemptRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterAttemptRecord>> update(
    _is.DatabaseSession session,
    List<CalendarCounterAttemptRecord> rows, {
    _is.ColumnSelections<CalendarCounterAttemptRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarCounterAttemptRecord>(
      rows,
      columns: columns?.call(CalendarCounterAttemptRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarCounterAttemptRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarCounterAttemptRecord> updateRow(
    _is.DatabaseSession session,
    CalendarCounterAttemptRecord row, {
    _is.ColumnSelections<CalendarCounterAttemptRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarCounterAttemptRecord>(
      row,
      columns: columns?.call(CalendarCounterAttemptRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarCounterAttemptRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarCounterAttemptRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<CalendarCounterAttemptRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarCounterAttemptRecord>(
      id,
      columnValues: columnValues(CalendarCounterAttemptRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarCounterAttemptRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterAttemptRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CalendarCounterAttemptRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterAttemptRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarCounterAttemptRecord>(
      columnValues: columnValues(CalendarCounterAttemptRecord.t.updateTable),
      where: where(CalendarCounterAttemptRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarCounterAttemptRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarCounterAttemptRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarCounterAttemptRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarCounterAttemptRecord> rows, {
    _is.OrderByBuilder<CalendarCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterAttemptRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarCounterAttemptRecord>(
      rows,
      orderBy: orderBy?.call(CalendarCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarCounterAttemptRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarCounterAttemptRecord].
  Future<CalendarCounterAttemptRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarCounterAttemptRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarCounterAttemptRecord>(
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
  Future<List<CalendarCounterAttemptRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>
    where,
    _is.OrderByBuilder<CalendarCounterAttemptRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterAttemptRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarCounterAttemptRecord>(
      where: where(CalendarCounterAttemptRecord.t),
      orderBy: orderBy?.call(CalendarCounterAttemptRecord.t),
      orderByList: orderByList?.call(CalendarCounterAttemptRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarCounterAttemptRecord>(
      where: where?.call(CalendarCounterAttemptRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarCounterAttemptRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarCounterAttemptRecordTable>
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarCounterAttemptRecord>(
      where: where(CalendarCounterAttemptRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

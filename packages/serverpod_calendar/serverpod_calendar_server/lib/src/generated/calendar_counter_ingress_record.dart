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

abstract class CalendarCounterIngressRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarCounterIngressRecord._({
    this.id,
    required this.scopeKey,
    required this.proposalId,
    required this.deliveryDigest,
    required this.originDigest,
    required this.receivedAt,
  });

  factory CalendarCounterIngressRecord({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue proposalId,
    required String deliveryDigest,
    required String originDigest,
    required DateTime receivedAt,
  }) = _CalendarCounterIngressRecordImpl;

  factory CalendarCounterIngressRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarCounterIngressRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scopeKey: jsonSerialization['scopeKey'] as String,
      proposalId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['proposalId'],
      ),
      deliveryDigest: jsonSerialization['deliveryDigest'] as String,
      originDigest: jsonSerialization['originDigest'] as String,
      receivedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
    );
  }

  static final t = CalendarCounterIngressRecordTable();

  static const db = CalendarCounterIngressRecordRepository._();

  @override
  _is.UuidValue? id;

  String scopeKey;

  _is.UuidValue proposalId;

  String deliveryDigest;

  String originDigest;

  DateTime receivedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarCounterIngressRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarCounterIngressRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? proposalId,
    String? deliveryDigest,
    String? originDigest,
    DateTime? receivedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarCounterIngressRecord',
      if (id != null) 'id': id?.toJson(),
      'scopeKey': scopeKey,
      'proposalId': proposalId.toJson(),
      'deliveryDigest': deliveryDigest,
      'originDigest': originDigest,
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarCounterIngressRecordInclude include() {
    return CalendarCounterIngressRecordInclude._();
  }

  static CalendarCounterIngressRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterIngressRecordTable>? orderByList,
    CalendarCounterIngressRecordInclude? include,
  }) {
    return CalendarCounterIngressRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarCounterIngressRecord.t),
      orderByList: orderByList?.call(CalendarCounterIngressRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarCounterIngressRecordImpl extends CalendarCounterIngressRecord {
  _CalendarCounterIngressRecordImpl({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue proposalId,
    required String deliveryDigest,
    required String originDigest,
    required DateTime receivedAt,
  }) : super._(
         id: id,
         scopeKey: scopeKey,
         proposalId: proposalId,
         deliveryDigest: deliveryDigest,
         originDigest: originDigest,
         receivedAt: receivedAt,
       );

  /// Returns a shallow copy of this [CalendarCounterIngressRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarCounterIngressRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? proposalId,
    String? deliveryDigest,
    String? originDigest,
    DateTime? receivedAt,
  }) {
    return CalendarCounterIngressRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      scopeKey: scopeKey ?? this.scopeKey,
      proposalId: proposalId ?? this.proposalId,
      deliveryDigest: deliveryDigest ?? this.deliveryDigest,
      originDigest: originDigest ?? this.originDigest,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }
}

class CalendarCounterIngressRecordUpdateTable
    extends _is.UpdateTable<CalendarCounterIngressRecordTable> {
  CalendarCounterIngressRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> scopeKey(String value) => _is.ColumnValue(
    table.scopeKey,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> proposalId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.proposalId,
    value,
  );

  _is.ColumnValue<String, String> deliveryDigest(String value) =>
      _is.ColumnValue(
        table.deliveryDigest,
        value,
      );

  _is.ColumnValue<String, String> originDigest(String value) => _is.ColumnValue(
    table.originDigest,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> receivedAt(DateTime value) =>
      _is.ColumnValue(
        table.receivedAt,
        value,
      );
}

class CalendarCounterIngressRecordTable extends _is.Table<_is.UuidValue?> {
  CalendarCounterIngressRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_counter_ingress') {
    updateTable = CalendarCounterIngressRecordUpdateTable(this);
    scopeKey = _is.ColumnString(
      'scopeKey',
      this,
    );
    proposalId = _is.ColumnUuid(
      'proposalId',
      this,
    );
    deliveryDigest = _is.ColumnString(
      'deliveryDigest',
      this,
    );
    originDigest = _is.ColumnString(
      'originDigest',
      this,
    );
    receivedAt = _is.ColumnDateTime(
      'receivedAt',
      this,
    );
  }

  late final CalendarCounterIngressRecordUpdateTable updateTable;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnUuid proposalId;

  late final _is.ColumnString deliveryDigest;

  late final _is.ColumnString originDigest;

  late final _is.ColumnDateTime receivedAt;

  @override
  List<_is.Column> get columns => [
    id,
    scopeKey,
    proposalId,
    deliveryDigest,
    originDigest,
    receivedAt,
  ];
}

class CalendarCounterIngressRecordInclude extends _is.IncludeObject {
  CalendarCounterIngressRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarCounterIngressRecord.t;
}

class CalendarCounterIngressRecordIncludeList extends _is.IncludeList {
  CalendarCounterIngressRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarCounterIngressRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarCounterIngressRecord.t;
}

class CalendarCounterIngressRecordRepository {
  const CalendarCounterIngressRecordRepository._();

  /// Returns a list of [CalendarCounterIngressRecord]s matching the given query parameters.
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
  Future<List<CalendarCounterIngressRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterIngressRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarCounterIngressRecord>(
      where: where?.call(CalendarCounterIngressRecord.t),
      orderBy: orderBy?.call(CalendarCounterIngressRecord.t),
      orderByList: orderByList?.call(CalendarCounterIngressRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarCounterIngressRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarCounterIngressRecord.t`.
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
  _ida.Stream<List<CalendarCounterIngressRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterIngressRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarCounterIngressRecord>(
      where: where?.call(CalendarCounterIngressRecord.t),
      orderBy: orderBy?.call(CalendarCounterIngressRecord.t),
      orderByList: orderByList?.call(CalendarCounterIngressRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarCounterIngressRecord] matching the given query parameters.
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
  Future<CalendarCounterIngressRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarCounterIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterIngressRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarCounterIngressRecord>(
      where: where?.call(CalendarCounterIngressRecord.t),
      orderBy: orderBy?.call(CalendarCounterIngressRecord.t),
      orderByList: orderByList?.call(CalendarCounterIngressRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarCounterIngressRecord] by its [id] or null if no such row exists.
  Future<CalendarCounterIngressRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarCounterIngressRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarCounterIngressRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarCounterIngressRecord]s will have their `id` fields set.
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
  Future<List<CalendarCounterIngressRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarCounterIngressRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarCounterIngressRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarCounterIngressRecord] and returns the inserted row.
  ///
  /// The returned [CalendarCounterIngressRecord] will have its `id` field set.
  Future<CalendarCounterIngressRecord> insertRow(
    _is.DatabaseSession session,
    CalendarCounterIngressRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarCounterIngressRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarCounterIngressRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarCounterIngressRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterIngressRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarCounterIngressRecord> rows, {
    required _is.ColumnSelections<CalendarCounterIngressRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarCounterIngressRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarCounterIngressRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarCounterIngressRecord.t),
      updateColumns: updateColumns?.call(CalendarCounterIngressRecord.t),
      updateWhere: updateWhere?.call(CalendarCounterIngressRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarCounterIngressRecord] and returns the resulting row.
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
  /// The returned [CalendarCounterIngressRecord] will have its `id` field set.
  Future<CalendarCounterIngressRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarCounterIngressRecord row, {
    required _is.ColumnSelections<CalendarCounterIngressRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarCounterIngressRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarCounterIngressRecord>(
      row,
      conflictColumns: conflictColumns(CalendarCounterIngressRecord.t),
      updateColumns: updateColumns?.call(CalendarCounterIngressRecord.t),
      updateWhere: updateWhere?.call(CalendarCounterIngressRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarCounterIngressRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterIngressRecord>> update(
    _is.DatabaseSession session,
    List<CalendarCounterIngressRecord> rows, {
    _is.ColumnSelections<CalendarCounterIngressRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarCounterIngressRecord>(
      rows,
      columns: columns?.call(CalendarCounterIngressRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarCounterIngressRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarCounterIngressRecord> updateRow(
    _is.DatabaseSession session,
    CalendarCounterIngressRecord row, {
    _is.ColumnSelections<CalendarCounterIngressRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarCounterIngressRecord>(
      row,
      columns: columns?.call(CalendarCounterIngressRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarCounterIngressRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarCounterIngressRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<CalendarCounterIngressRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarCounterIngressRecord>(
      id,
      columnValues: columnValues(CalendarCounterIngressRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarCounterIngressRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterIngressRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CalendarCounterIngressRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterIngressRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarCounterIngressRecord>(
      columnValues: columnValues(CalendarCounterIngressRecord.t.updateTable),
      where: where(CalendarCounterIngressRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarCounterIngressRecord.t),
      orderByList: orderByList?.call(CalendarCounterIngressRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarCounterIngressRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarCounterIngressRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarCounterIngressRecord> rows, {
    _is.OrderByBuilder<CalendarCounterIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterIngressRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarCounterIngressRecord>(
      rows,
      orderBy: orderBy?.call(CalendarCounterIngressRecord.t),
      orderByList: orderByList?.call(CalendarCounterIngressRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarCounterIngressRecord].
  Future<CalendarCounterIngressRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarCounterIngressRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarCounterIngressRecord>(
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
  Future<List<CalendarCounterIngressRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>
    where,
    _is.OrderByBuilder<CalendarCounterIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterIngressRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarCounterIngressRecord>(
      where: where(CalendarCounterIngressRecord.t),
      orderBy: orderBy?.call(CalendarCounterIngressRecord.t),
      orderByList: orderByList?.call(CalendarCounterIngressRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarCounterIngressRecord>(
      where: where?.call(CalendarCounterIngressRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarCounterIngressRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarCounterIngressRecordTable>
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarCounterIngressRecord>(
      where: where(CalendarCounterIngressRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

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

abstract class CalendarAttendeeCounterDeclineRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarAttendeeCounterDeclineRecord._({
    this.id,
    required this.proposalId,
    required this.scopeKey,
    required this.recipientKey,
    required this.ingressKey,
    required this.authorityRef,
    required this.originRouteRef,
    required this.correlationRef,
    required this.payload,
    required this.payloadDigest,
    required this.stamp,
    required this.receivedAt,
  });

  factory CalendarAttendeeCounterDeclineRecord({
    _is.UuidValue? id,
    required _is.UuidValue proposalId,
    required String scopeKey,
    required String recipientKey,
    required String ingressKey,
    required String authorityRef,
    required String originRouteRef,
    required String correlationRef,
    required String payload,
    required String payloadDigest,
    required DateTime stamp,
    required DateTime receivedAt,
  }) = _CalendarAttendeeCounterDeclineRecordImpl;

  factory CalendarAttendeeCounterDeclineRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarAttendeeCounterDeclineRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      proposalId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['proposalId'],
      ),
      scopeKey: jsonSerialization['scopeKey'] as String,
      recipientKey: jsonSerialization['recipientKey'] as String,
      ingressKey: jsonSerialization['ingressKey'] as String,
      authorityRef: jsonSerialization['authorityRef'] as String,
      originRouteRef: jsonSerialization['originRouteRef'] as String,
      correlationRef: jsonSerialization['correlationRef'] as String,
      payload: jsonSerialization['payload'] as String,
      payloadDigest: jsonSerialization['payloadDigest'] as String,
      stamp: _is.DateTimeJsonExtension.fromJson(jsonSerialization['stamp']),
      receivedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
    );
  }

  static final t = CalendarAttendeeCounterDeclineRecordTable();

  static const db = CalendarAttendeeCounterDeclineRecordRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue proposalId;

  String scopeKey;

  String recipientKey;

  String ingressKey;

  String authorityRef;

  String originRouteRef;

  String correlationRef;

  String payload;

  String payloadDigest;

  DateTime stamp;

  DateTime receivedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarAttendeeCounterDeclineRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarAttendeeCounterDeclineRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? proposalId,
    String? scopeKey,
    String? recipientKey,
    String? ingressKey,
    String? authorityRef,
    String? originRouteRef,
    String? correlationRef,
    String? payload,
    String? payloadDigest,
    DateTime? stamp,
    DateTime? receivedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__':
          'serverpod_calendar.CalendarAttendeeCounterDeclineRecord',
      if (id != null) 'id': id?.toJson(),
      'proposalId': proposalId.toJson(),
      'scopeKey': scopeKey,
      'recipientKey': recipientKey,
      'ingressKey': ingressKey,
      'authorityRef': authorityRef,
      'originRouteRef': originRouteRef,
      'correlationRef': correlationRef,
      'payload': payload,
      'payloadDigest': payloadDigest,
      'stamp': stamp.toJson(),
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarAttendeeCounterDeclineRecordInclude include() {
    return CalendarAttendeeCounterDeclineRecordInclude._();
  }

  static CalendarAttendeeCounterDeclineRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarAttendeeCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    orderByList,
    CalendarAttendeeCounterDeclineRecordInclude? include,
  }) {
    return CalendarAttendeeCounterDeclineRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarAttendeeCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterDeclineRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarAttendeeCounterDeclineRecordImpl
    extends CalendarAttendeeCounterDeclineRecord {
  _CalendarAttendeeCounterDeclineRecordImpl({
    _is.UuidValue? id,
    required _is.UuidValue proposalId,
    required String scopeKey,
    required String recipientKey,
    required String ingressKey,
    required String authorityRef,
    required String originRouteRef,
    required String correlationRef,
    required String payload,
    required String payloadDigest,
    required DateTime stamp,
    required DateTime receivedAt,
  }) : super._(
         id: id,
         proposalId: proposalId,
         scopeKey: scopeKey,
         recipientKey: recipientKey,
         ingressKey: ingressKey,
         authorityRef: authorityRef,
         originRouteRef: originRouteRef,
         correlationRef: correlationRef,
         payload: payload,
         payloadDigest: payloadDigest,
         stamp: stamp,
         receivedAt: receivedAt,
       );

  /// Returns a shallow copy of this [CalendarAttendeeCounterDeclineRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarAttendeeCounterDeclineRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? proposalId,
    String? scopeKey,
    String? recipientKey,
    String? ingressKey,
    String? authorityRef,
    String? originRouteRef,
    String? correlationRef,
    String? payload,
    String? payloadDigest,
    DateTime? stamp,
    DateTime? receivedAt,
  }) {
    return CalendarAttendeeCounterDeclineRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      proposalId: proposalId ?? this.proposalId,
      scopeKey: scopeKey ?? this.scopeKey,
      recipientKey: recipientKey ?? this.recipientKey,
      ingressKey: ingressKey ?? this.ingressKey,
      authorityRef: authorityRef ?? this.authorityRef,
      originRouteRef: originRouteRef ?? this.originRouteRef,
      correlationRef: correlationRef ?? this.correlationRef,
      payload: payload ?? this.payload,
      payloadDigest: payloadDigest ?? this.payloadDigest,
      stamp: stamp ?? this.stamp,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }
}

class CalendarAttendeeCounterDeclineRecordUpdateTable
    extends _is.UpdateTable<CalendarAttendeeCounterDeclineRecordTable> {
  CalendarAttendeeCounterDeclineRecordUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> proposalId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.proposalId,
    value,
  );

  _is.ColumnValue<String, String> scopeKey(String value) => _is.ColumnValue(
    table.scopeKey,
    value,
  );

  _is.ColumnValue<String, String> recipientKey(String value) => _is.ColumnValue(
    table.recipientKey,
    value,
  );

  _is.ColumnValue<String, String> ingressKey(String value) => _is.ColumnValue(
    table.ingressKey,
    value,
  );

  _is.ColumnValue<String, String> authorityRef(String value) => _is.ColumnValue(
    table.authorityRef,
    value,
  );

  _is.ColumnValue<String, String> originRouteRef(String value) =>
      _is.ColumnValue(
        table.originRouteRef,
        value,
      );

  _is.ColumnValue<String, String> correlationRef(String value) =>
      _is.ColumnValue(
        table.correlationRef,
        value,
      );

  _is.ColumnValue<String, String> payload(String value) => _is.ColumnValue(
    table.payload,
    value,
  );

  _is.ColumnValue<String, String> payloadDigest(String value) =>
      _is.ColumnValue(
        table.payloadDigest,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> stamp(DateTime value) => _is.ColumnValue(
    table.stamp,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> receivedAt(DateTime value) =>
      _is.ColumnValue(
        table.receivedAt,
        value,
      );
}

class CalendarAttendeeCounterDeclineRecordTable
    extends _is.Table<_is.UuidValue?> {
  CalendarAttendeeCounterDeclineRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_attendee_counter_decline') {
    updateTable = CalendarAttendeeCounterDeclineRecordUpdateTable(this);
    proposalId = _is.ColumnUuid(
      'proposalId',
      this,
    );
    scopeKey = _is.ColumnString(
      'scopeKey',
      this,
    );
    recipientKey = _is.ColumnString(
      'recipientKey',
      this,
    );
    ingressKey = _is.ColumnString(
      'ingressKey',
      this,
    );
    authorityRef = _is.ColumnString(
      'authorityRef',
      this,
    );
    originRouteRef = _is.ColumnString(
      'originRouteRef',
      this,
    );
    correlationRef = _is.ColumnString(
      'correlationRef',
      this,
    );
    payload = _is.ColumnString(
      'payload',
      this,
    );
    payloadDigest = _is.ColumnString(
      'payloadDigest',
      this,
    );
    stamp = _is.ColumnDateTime(
      'stamp',
      this,
    );
    receivedAt = _is.ColumnDateTime(
      'receivedAt',
      this,
    );
  }

  late final CalendarAttendeeCounterDeclineRecordUpdateTable updateTable;

  late final _is.ColumnUuid proposalId;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnString recipientKey;

  late final _is.ColumnString ingressKey;

  late final _is.ColumnString authorityRef;

  late final _is.ColumnString originRouteRef;

  late final _is.ColumnString correlationRef;

  late final _is.ColumnString payload;

  late final _is.ColumnString payloadDigest;

  late final _is.ColumnDateTime stamp;

  late final _is.ColumnDateTime receivedAt;

  @override
  List<_is.Column> get columns => [
    id,
    proposalId,
    scopeKey,
    recipientKey,
    ingressKey,
    authorityRef,
    originRouteRef,
    correlationRef,
    payload,
    payloadDigest,
    stamp,
    receivedAt,
  ];
}

class CalendarAttendeeCounterDeclineRecordInclude extends _is.IncludeObject {
  CalendarAttendeeCounterDeclineRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarAttendeeCounterDeclineRecord.t;
}

class CalendarAttendeeCounterDeclineRecordIncludeList extends _is.IncludeList {
  CalendarAttendeeCounterDeclineRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarAttendeeCounterDeclineRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarAttendeeCounterDeclineRecord.t;
}

class CalendarAttendeeCounterDeclineRecordRepository {
  const CalendarAttendeeCounterDeclineRecordRepository._();

  /// Returns a list of [CalendarAttendeeCounterDeclineRecord]s matching the given query parameters.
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
  Future<List<CalendarAttendeeCounterDeclineRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarAttendeeCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarAttendeeCounterDeclineRecord>(
      where: where?.call(CalendarAttendeeCounterDeclineRecord.t),
      orderBy: orderBy?.call(CalendarAttendeeCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterDeclineRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarAttendeeCounterDeclineRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarAttendeeCounterDeclineRecord.t`.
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
  _ida.Stream<List<CalendarAttendeeCounterDeclineRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarAttendeeCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarAttendeeCounterDeclineRecord>(
      where: where?.call(CalendarAttendeeCounterDeclineRecord.t),
      orderBy: orderBy?.call(CalendarAttendeeCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterDeclineRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarAttendeeCounterDeclineRecord] matching the given query parameters.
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
  Future<CalendarAttendeeCounterDeclineRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    where,
    int? offset,
    _is.OrderByBuilder<CalendarAttendeeCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarAttendeeCounterDeclineRecord>(
      where: where?.call(CalendarAttendeeCounterDeclineRecord.t),
      orderBy: orderBy?.call(CalendarAttendeeCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterDeclineRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarAttendeeCounterDeclineRecord] by its [id] or null if no such row exists.
  Future<CalendarAttendeeCounterDeclineRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarAttendeeCounterDeclineRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarAttendeeCounterDeclineRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarAttendeeCounterDeclineRecord]s will have their `id` fields set.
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
  Future<List<CalendarAttendeeCounterDeclineRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarAttendeeCounterDeclineRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarAttendeeCounterDeclineRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarAttendeeCounterDeclineRecord] and returns the inserted row.
  ///
  /// The returned [CalendarAttendeeCounterDeclineRecord] will have its `id` field set.
  Future<CalendarAttendeeCounterDeclineRecord> insertRow(
    _is.DatabaseSession session,
    CalendarAttendeeCounterDeclineRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarAttendeeCounterDeclineRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarAttendeeCounterDeclineRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarAttendeeCounterDeclineRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarAttendeeCounterDeclineRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarAttendeeCounterDeclineRecord> rows, {
    required _is.ColumnSelections<CalendarAttendeeCounterDeclineRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarAttendeeCounterDeclineRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarAttendeeCounterDeclineRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarAttendeeCounterDeclineRecord.t),
      updateColumns: updateColumns?.call(
        CalendarAttendeeCounterDeclineRecord.t,
      ),
      updateWhere: updateWhere?.call(CalendarAttendeeCounterDeclineRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarAttendeeCounterDeclineRecord] and returns the resulting row.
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
  /// The returned [CalendarAttendeeCounterDeclineRecord] will have its `id` field set.
  Future<CalendarAttendeeCounterDeclineRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarAttendeeCounterDeclineRecord row, {
    required _is.ColumnSelections<CalendarAttendeeCounterDeclineRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarAttendeeCounterDeclineRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarAttendeeCounterDeclineRecord>(
      row,
      conflictColumns: conflictColumns(CalendarAttendeeCounterDeclineRecord.t),
      updateColumns: updateColumns?.call(
        CalendarAttendeeCounterDeclineRecord.t,
      ),
      updateWhere: updateWhere?.call(CalendarAttendeeCounterDeclineRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarAttendeeCounterDeclineRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarAttendeeCounterDeclineRecord>> update(
    _is.DatabaseSession session,
    List<CalendarAttendeeCounterDeclineRecord> rows, {
    _is.ColumnSelections<CalendarAttendeeCounterDeclineRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarAttendeeCounterDeclineRecord>(
      rows,
      columns: columns?.call(CalendarAttendeeCounterDeclineRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarAttendeeCounterDeclineRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarAttendeeCounterDeclineRecord> updateRow(
    _is.DatabaseSession session,
    CalendarAttendeeCounterDeclineRecord row, {
    _is.ColumnSelections<CalendarAttendeeCounterDeclineRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarAttendeeCounterDeclineRecord>(
      row,
      columns: columns?.call(CalendarAttendeeCounterDeclineRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarAttendeeCounterDeclineRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarAttendeeCounterDeclineRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<
      CalendarAttendeeCounterDeclineRecordUpdateTable
    >
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarAttendeeCounterDeclineRecord>(
      id,
      columnValues: columnValues(
        CalendarAttendeeCounterDeclineRecord.t.updateTable,
      ),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarAttendeeCounterDeclineRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarAttendeeCounterDeclineRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<
      CalendarAttendeeCounterDeclineRecordUpdateTable
    >
    columnValues,
    required _is.WhereExpressionBuilder<
      CalendarAttendeeCounterDeclineRecordTable
    >
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarAttendeeCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarAttendeeCounterDeclineRecord>(
      columnValues: columnValues(
        CalendarAttendeeCounterDeclineRecord.t.updateTable,
      ),
      where: where(CalendarAttendeeCounterDeclineRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarAttendeeCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterDeclineRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarAttendeeCounterDeclineRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarAttendeeCounterDeclineRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarAttendeeCounterDeclineRecord> rows, {
    _is.OrderByBuilder<CalendarAttendeeCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarAttendeeCounterDeclineRecord>(
      rows,
      orderBy: orderBy?.call(CalendarAttendeeCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterDeclineRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarAttendeeCounterDeclineRecord].
  Future<CalendarAttendeeCounterDeclineRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarAttendeeCounterDeclineRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarAttendeeCounterDeclineRecord>(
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
  Future<List<CalendarAttendeeCounterDeclineRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<
      CalendarAttendeeCounterDeclineRecordTable
    >
    where,
    _is.OrderByBuilder<CalendarAttendeeCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarAttendeeCounterDeclineRecord>(
      where: where(CalendarAttendeeCounterDeclineRecord.t),
      orderBy: orderBy?.call(CalendarAttendeeCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarAttendeeCounterDeclineRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarAttendeeCounterDeclineRecordTable>?
    where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarAttendeeCounterDeclineRecord>(
      where: where?.call(CalendarAttendeeCounterDeclineRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarAttendeeCounterDeclineRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<
      CalendarAttendeeCounterDeclineRecordTable
    >
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarAttendeeCounterDeclineRecord>(
      where: where(CalendarAttendeeCounterDeclineRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

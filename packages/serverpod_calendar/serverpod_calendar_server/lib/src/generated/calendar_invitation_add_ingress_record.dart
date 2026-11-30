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

abstract class CalendarInvitationAddIngressRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarInvitationAddIngressRecord._({
    this.id,
    required this.scopeKey,
    required this.recipientKey,
    required this.keyDigest,
    required this.originDigest,
    required this.noticeId,
    required this.linkId,
    required this.receivedAt,
  });

  factory CalendarInvitationAddIngressRecord({
    _is.UuidValue? id,
    required String scopeKey,
    required String recipientKey,
    required String keyDigest,
    required String originDigest,
    required _is.UuidValue noticeId,
    required _is.UuidValue linkId,
    required DateTime receivedAt,
  }) = _CalendarInvitationAddIngressRecordImpl;

  factory CalendarInvitationAddIngressRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationAddIngressRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scopeKey: jsonSerialization['scopeKey'] as String,
      recipientKey: jsonSerialization['recipientKey'] as String,
      keyDigest: jsonSerialization['keyDigest'] as String,
      originDigest: jsonSerialization['originDigest'] as String,
      noticeId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['noticeId'],
      ),
      linkId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['linkId']),
      receivedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
    );
  }

  static final t = CalendarInvitationAddIngressRecordTable();

  static const db = CalendarInvitationAddIngressRecordRepository._();

  @override
  _is.UuidValue? id;

  String scopeKey;

  String recipientKey;

  String keyDigest;

  String originDigest;

  _is.UuidValue noticeId;

  _is.UuidValue linkId;

  DateTime receivedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarInvitationAddIngressRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarInvitationAddIngressRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    String? recipientKey,
    String? keyDigest,
    String? originDigest,
    _is.UuidValue? noticeId,
    _is.UuidValue? linkId,
    DateTime? receivedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarInvitationAddIngressRecord',
      if (id != null) 'id': id?.toJson(),
      'scopeKey': scopeKey,
      'recipientKey': recipientKey,
      'keyDigest': keyDigest,
      'originDigest': originDigest,
      'noticeId': noticeId.toJson(),
      'linkId': linkId.toJson(),
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarInvitationAddIngressRecordInclude include() {
    return CalendarInvitationAddIngressRecordInclude._();
  }

  static CalendarInvitationAddIngressRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddIngressRecordTable>?
    orderByList,
    CalendarInvitationAddIngressRecordInclude? include,
  }) {
    return CalendarInvitationAddIngressRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarInvitationAddIngressRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddIngressRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarInvitationAddIngressRecordImpl
    extends CalendarInvitationAddIngressRecord {
  _CalendarInvitationAddIngressRecordImpl({
    _is.UuidValue? id,
    required String scopeKey,
    required String recipientKey,
    required String keyDigest,
    required String originDigest,
    required _is.UuidValue noticeId,
    required _is.UuidValue linkId,
    required DateTime receivedAt,
  }) : super._(
         id: id,
         scopeKey: scopeKey,
         recipientKey: recipientKey,
         keyDigest: keyDigest,
         originDigest: originDigest,
         noticeId: noticeId,
         linkId: linkId,
         receivedAt: receivedAt,
       );

  /// Returns a shallow copy of this [CalendarInvitationAddIngressRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarInvitationAddIngressRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    String? recipientKey,
    String? keyDigest,
    String? originDigest,
    _is.UuidValue? noticeId,
    _is.UuidValue? linkId,
    DateTime? receivedAt,
  }) {
    return CalendarInvitationAddIngressRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      scopeKey: scopeKey ?? this.scopeKey,
      recipientKey: recipientKey ?? this.recipientKey,
      keyDigest: keyDigest ?? this.keyDigest,
      originDigest: originDigest ?? this.originDigest,
      noticeId: noticeId ?? this.noticeId,
      linkId: linkId ?? this.linkId,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }
}

class CalendarInvitationAddIngressRecordUpdateTable
    extends _is.UpdateTable<CalendarInvitationAddIngressRecordTable> {
  CalendarInvitationAddIngressRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> scopeKey(String value) => _is.ColumnValue(
    table.scopeKey,
    value,
  );

  _is.ColumnValue<String, String> recipientKey(String value) => _is.ColumnValue(
    table.recipientKey,
    value,
  );

  _is.ColumnValue<String, String> keyDigest(String value) => _is.ColumnValue(
    table.keyDigest,
    value,
  );

  _is.ColumnValue<String, String> originDigest(String value) => _is.ColumnValue(
    table.originDigest,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> noticeId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.noticeId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> linkId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.linkId,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> receivedAt(DateTime value) =>
      _is.ColumnValue(
        table.receivedAt,
        value,
      );
}

class CalendarInvitationAddIngressRecordTable
    extends _is.Table<_is.UuidValue?> {
  CalendarInvitationAddIngressRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_invitation_add_ingress') {
    updateTable = CalendarInvitationAddIngressRecordUpdateTable(this);
    scopeKey = _is.ColumnString(
      'scopeKey',
      this,
    );
    recipientKey = _is.ColumnString(
      'recipientKey',
      this,
    );
    keyDigest = _is.ColumnString(
      'keyDigest',
      this,
    );
    originDigest = _is.ColumnString(
      'originDigest',
      this,
    );
    noticeId = _is.ColumnUuid(
      'noticeId',
      this,
    );
    linkId = _is.ColumnUuid(
      'linkId',
      this,
    );
    receivedAt = _is.ColumnDateTime(
      'receivedAt',
      this,
    );
  }

  late final CalendarInvitationAddIngressRecordUpdateTable updateTable;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnString recipientKey;

  late final _is.ColumnString keyDigest;

  late final _is.ColumnString originDigest;

  late final _is.ColumnUuid noticeId;

  late final _is.ColumnUuid linkId;

  late final _is.ColumnDateTime receivedAt;

  @override
  List<_is.Column> get columns => [
    id,
    scopeKey,
    recipientKey,
    keyDigest,
    originDigest,
    noticeId,
    linkId,
    receivedAt,
  ];
}

class CalendarInvitationAddIngressRecordInclude extends _is.IncludeObject {
  CalendarInvitationAddIngressRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarInvitationAddIngressRecord.t;
}

class CalendarInvitationAddIngressRecordIncludeList extends _is.IncludeList {
  CalendarInvitationAddIngressRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarInvitationAddIngressRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarInvitationAddIngressRecord.t;
}

class CalendarInvitationAddIngressRecordRepository {
  const CalendarInvitationAddIngressRecordRepository._();

  /// Returns a list of [CalendarInvitationAddIngressRecord]s matching the given query parameters.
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
  Future<List<CalendarInvitationAddIngressRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddIngressRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarInvitationAddIngressRecord>(
      where: where?.call(CalendarInvitationAddIngressRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddIngressRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddIngressRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarInvitationAddIngressRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarInvitationAddIngressRecord.t`.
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
  _ida.Stream<List<CalendarInvitationAddIngressRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddIngressRecordTable>?
    orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarInvitationAddIngressRecord>(
      where: where?.call(CalendarInvitationAddIngressRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddIngressRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddIngressRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarInvitationAddIngressRecord] matching the given query parameters.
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
  Future<CalendarInvitationAddIngressRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddIngressRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarInvitationAddIngressRecord>(
      where: where?.call(CalendarInvitationAddIngressRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddIngressRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddIngressRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarInvitationAddIngressRecord] by its [id] or null if no such row exists.
  Future<CalendarInvitationAddIngressRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarInvitationAddIngressRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarInvitationAddIngressRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarInvitationAddIngressRecord]s will have their `id` fields set.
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
  Future<List<CalendarInvitationAddIngressRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarInvitationAddIngressRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarInvitationAddIngressRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarInvitationAddIngressRecord] and returns the inserted row.
  ///
  /// The returned [CalendarInvitationAddIngressRecord] will have its `id` field set.
  Future<CalendarInvitationAddIngressRecord> insertRow(
    _is.DatabaseSession session,
    CalendarInvitationAddIngressRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarInvitationAddIngressRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarInvitationAddIngressRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarInvitationAddIngressRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationAddIngressRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarInvitationAddIngressRecord> rows, {
    required _is.ColumnSelections<CalendarInvitationAddIngressRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarInvitationAddIngressRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarInvitationAddIngressRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarInvitationAddIngressRecord.t),
      updateColumns: updateColumns?.call(CalendarInvitationAddIngressRecord.t),
      updateWhere: updateWhere?.call(CalendarInvitationAddIngressRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarInvitationAddIngressRecord] and returns the resulting row.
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
  /// The returned [CalendarInvitationAddIngressRecord] will have its `id` field set.
  Future<CalendarInvitationAddIngressRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarInvitationAddIngressRecord row, {
    required _is.ColumnSelections<CalendarInvitationAddIngressRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarInvitationAddIngressRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarInvitationAddIngressRecord>(
      row,
      conflictColumns: conflictColumns(CalendarInvitationAddIngressRecord.t),
      updateColumns: updateColumns?.call(CalendarInvitationAddIngressRecord.t),
      updateWhere: updateWhere?.call(CalendarInvitationAddIngressRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarInvitationAddIngressRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationAddIngressRecord>> update(
    _is.DatabaseSession session,
    List<CalendarInvitationAddIngressRecord> rows, {
    _is.ColumnSelections<CalendarInvitationAddIngressRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarInvitationAddIngressRecord>(
      rows,
      columns: columns?.call(CalendarInvitationAddIngressRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarInvitationAddIngressRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarInvitationAddIngressRecord> updateRow(
    _is.DatabaseSession session,
    CalendarInvitationAddIngressRecord row, {
    _is.ColumnSelections<CalendarInvitationAddIngressRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarInvitationAddIngressRecord>(
      row,
      columns: columns?.call(CalendarInvitationAddIngressRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarInvitationAddIngressRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarInvitationAddIngressRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<
      CalendarInvitationAddIngressRecordUpdateTable
    >
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarInvitationAddIngressRecord>(
      id,
      columnValues: columnValues(
        CalendarInvitationAddIngressRecord.t.updateTable,
      ),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarInvitationAddIngressRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationAddIngressRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<
      CalendarInvitationAddIngressRecordUpdateTable
    >
    columnValues,
    required _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddIngressRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarInvitationAddIngressRecord>(
      columnValues: columnValues(
        CalendarInvitationAddIngressRecord.t.updateTable,
      ),
      where: where(CalendarInvitationAddIngressRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarInvitationAddIngressRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddIngressRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarInvitationAddIngressRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarInvitationAddIngressRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarInvitationAddIngressRecord> rows, {
    _is.OrderByBuilder<CalendarInvitationAddIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddIngressRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarInvitationAddIngressRecord>(
      rows,
      orderBy: orderBy?.call(CalendarInvitationAddIngressRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddIngressRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarInvitationAddIngressRecord].
  Future<CalendarInvitationAddIngressRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarInvitationAddIngressRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarInvitationAddIngressRecord>(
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
  Future<List<CalendarInvitationAddIngressRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>
    where,
    _is.OrderByBuilder<CalendarInvitationAddIngressRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddIngressRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarInvitationAddIngressRecord>(
      where: where(CalendarInvitationAddIngressRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddIngressRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddIngressRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarInvitationAddIngressRecord>(
      where: where?.call(CalendarInvitationAddIngressRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarInvitationAddIngressRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarInvitationAddIngressRecordTable>
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarInvitationAddIngressRecord>(
      where: where(CalendarInvitationAddIngressRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

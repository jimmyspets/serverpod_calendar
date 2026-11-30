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

abstract class CalendarSchedulingReplyBatchRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarSchedulingReplyBatchRecord._({
    this.id,
    required this.scopeKey,
    required this.meetingId,
    required this.publicationId,
    required this.publicationDigest,
    required this.ingressDigest,
    required this.wireDigest,
    required this.originDigest,
    required this.sourceDigest,
    required this.normalizedSource,
    required this.attendeeAddress,
    required this.receivedAt,
    required this.decisionVector,
    required this.decisionDigest,
  });

  factory CalendarSchedulingReplyBatchRecord({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue meetingId,
    required _is.UuidValue publicationId,
    required String publicationDigest,
    required String ingressDigest,
    required String wireDigest,
    required String originDigest,
    required String sourceDigest,
    required String normalizedSource,
    required String attendeeAddress,
    required DateTime receivedAt,
    required String decisionVector,
    required String decisionDigest,
  }) = _CalendarSchedulingReplyBatchRecordImpl;

  factory CalendarSchedulingReplyBatchRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarSchedulingReplyBatchRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scopeKey: jsonSerialization['scopeKey'] as String,
      meetingId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['meetingId'],
      ),
      publicationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['publicationId'],
      ),
      publicationDigest: jsonSerialization['publicationDigest'] as String,
      ingressDigest: jsonSerialization['ingressDigest'] as String,
      wireDigest: jsonSerialization['wireDigest'] as String,
      originDigest: jsonSerialization['originDigest'] as String,
      sourceDigest: jsonSerialization['sourceDigest'] as String,
      normalizedSource: jsonSerialization['normalizedSource'] as String,
      attendeeAddress: jsonSerialization['attendeeAddress'] as String,
      receivedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
      decisionVector: jsonSerialization['decisionVector'] as String,
      decisionDigest: jsonSerialization['decisionDigest'] as String,
    );
  }

  static final t = CalendarSchedulingReplyBatchRecordTable();

  static const db = CalendarSchedulingReplyBatchRecordRepository._();

  @override
  _is.UuidValue? id;

  String scopeKey;

  _is.UuidValue meetingId;

  _is.UuidValue publicationId;

  String publicationDigest;

  String ingressDigest;

  String wireDigest;

  String originDigest;

  String sourceDigest;

  String normalizedSource;

  String attendeeAddress;

  DateTime receivedAt;

  String decisionVector;

  String decisionDigest;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarSchedulingReplyBatchRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarSchedulingReplyBatchRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? meetingId,
    _is.UuidValue? publicationId,
    String? publicationDigest,
    String? ingressDigest,
    String? wireDigest,
    String? originDigest,
    String? sourceDigest,
    String? normalizedSource,
    String? attendeeAddress,
    DateTime? receivedAt,
    String? decisionVector,
    String? decisionDigest,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarSchedulingReplyBatchRecord',
      if (id != null) 'id': id?.toJson(),
      'scopeKey': scopeKey,
      'meetingId': meetingId.toJson(),
      'publicationId': publicationId.toJson(),
      'publicationDigest': publicationDigest,
      'ingressDigest': ingressDigest,
      'wireDigest': wireDigest,
      'originDigest': originDigest,
      'sourceDigest': sourceDigest,
      'normalizedSource': normalizedSource,
      'attendeeAddress': attendeeAddress,
      'receivedAt': receivedAt.toJson(),
      'decisionVector': decisionVector,
      'decisionDigest': decisionDigest,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarSchedulingReplyBatchRecordInclude include() {
    return CalendarSchedulingReplyBatchRecordInclude._();
  }

  static CalendarSchedulingReplyBatchRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarSchedulingReplyBatchRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarSchedulingReplyBatchRecordTable>?
    orderByList,
    CalendarSchedulingReplyBatchRecordInclude? include,
  }) {
    return CalendarSchedulingReplyBatchRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarSchedulingReplyBatchRecord.t),
      orderByList: orderByList?.call(CalendarSchedulingReplyBatchRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarSchedulingReplyBatchRecordImpl
    extends CalendarSchedulingReplyBatchRecord {
  _CalendarSchedulingReplyBatchRecordImpl({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue meetingId,
    required _is.UuidValue publicationId,
    required String publicationDigest,
    required String ingressDigest,
    required String wireDigest,
    required String originDigest,
    required String sourceDigest,
    required String normalizedSource,
    required String attendeeAddress,
    required DateTime receivedAt,
    required String decisionVector,
    required String decisionDigest,
  }) : super._(
         id: id,
         scopeKey: scopeKey,
         meetingId: meetingId,
         publicationId: publicationId,
         publicationDigest: publicationDigest,
         ingressDigest: ingressDigest,
         wireDigest: wireDigest,
         originDigest: originDigest,
         sourceDigest: sourceDigest,
         normalizedSource: normalizedSource,
         attendeeAddress: attendeeAddress,
         receivedAt: receivedAt,
         decisionVector: decisionVector,
         decisionDigest: decisionDigest,
       );

  /// Returns a shallow copy of this [CalendarSchedulingReplyBatchRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarSchedulingReplyBatchRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? meetingId,
    _is.UuidValue? publicationId,
    String? publicationDigest,
    String? ingressDigest,
    String? wireDigest,
    String? originDigest,
    String? sourceDigest,
    String? normalizedSource,
    String? attendeeAddress,
    DateTime? receivedAt,
    String? decisionVector,
    String? decisionDigest,
  }) {
    return CalendarSchedulingReplyBatchRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      scopeKey: scopeKey ?? this.scopeKey,
      meetingId: meetingId ?? this.meetingId,
      publicationId: publicationId ?? this.publicationId,
      publicationDigest: publicationDigest ?? this.publicationDigest,
      ingressDigest: ingressDigest ?? this.ingressDigest,
      wireDigest: wireDigest ?? this.wireDigest,
      originDigest: originDigest ?? this.originDigest,
      sourceDigest: sourceDigest ?? this.sourceDigest,
      normalizedSource: normalizedSource ?? this.normalizedSource,
      attendeeAddress: attendeeAddress ?? this.attendeeAddress,
      receivedAt: receivedAt ?? this.receivedAt,
      decisionVector: decisionVector ?? this.decisionVector,
      decisionDigest: decisionDigest ?? this.decisionDigest,
    );
  }
}

class CalendarSchedulingReplyBatchRecordUpdateTable
    extends _is.UpdateTable<CalendarSchedulingReplyBatchRecordTable> {
  CalendarSchedulingReplyBatchRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> scopeKey(String value) => _is.ColumnValue(
    table.scopeKey,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> meetingId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.meetingId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> publicationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.publicationId,
    value,
  );

  _is.ColumnValue<String, String> publicationDigest(String value) =>
      _is.ColumnValue(
        table.publicationDigest,
        value,
      );

  _is.ColumnValue<String, String> ingressDigest(String value) =>
      _is.ColumnValue(
        table.ingressDigest,
        value,
      );

  _is.ColumnValue<String, String> wireDigest(String value) => _is.ColumnValue(
    table.wireDigest,
    value,
  );

  _is.ColumnValue<String, String> originDigest(String value) => _is.ColumnValue(
    table.originDigest,
    value,
  );

  _is.ColumnValue<String, String> sourceDigest(String value) => _is.ColumnValue(
    table.sourceDigest,
    value,
  );

  _is.ColumnValue<String, String> normalizedSource(String value) =>
      _is.ColumnValue(
        table.normalizedSource,
        value,
      );

  _is.ColumnValue<String, String> attendeeAddress(String value) =>
      _is.ColumnValue(
        table.attendeeAddress,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> receivedAt(DateTime value) =>
      _is.ColumnValue(
        table.receivedAt,
        value,
      );

  _is.ColumnValue<String, String> decisionVector(String value) =>
      _is.ColumnValue(
        table.decisionVector,
        value,
      );

  _is.ColumnValue<String, String> decisionDigest(String value) =>
      _is.ColumnValue(
        table.decisionDigest,
        value,
      );
}

class CalendarSchedulingReplyBatchRecordTable
    extends _is.Table<_is.UuidValue?> {
  CalendarSchedulingReplyBatchRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_scheduling_reply_batch') {
    updateTable = CalendarSchedulingReplyBatchRecordUpdateTable(this);
    scopeKey = _is.ColumnString(
      'scopeKey',
      this,
    );
    meetingId = _is.ColumnUuid(
      'meetingId',
      this,
    );
    publicationId = _is.ColumnUuid(
      'publicationId',
      this,
    );
    publicationDigest = _is.ColumnString(
      'publicationDigest',
      this,
    );
    ingressDigest = _is.ColumnString(
      'ingressDigest',
      this,
    );
    wireDigest = _is.ColumnString(
      'wireDigest',
      this,
    );
    originDigest = _is.ColumnString(
      'originDigest',
      this,
    );
    sourceDigest = _is.ColumnString(
      'sourceDigest',
      this,
    );
    normalizedSource = _is.ColumnString(
      'normalizedSource',
      this,
    );
    attendeeAddress = _is.ColumnString(
      'attendeeAddress',
      this,
    );
    receivedAt = _is.ColumnDateTime(
      'receivedAt',
      this,
    );
    decisionVector = _is.ColumnString(
      'decisionVector',
      this,
    );
    decisionDigest = _is.ColumnString(
      'decisionDigest',
      this,
    );
  }

  late final CalendarSchedulingReplyBatchRecordUpdateTable updateTable;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnUuid meetingId;

  late final _is.ColumnUuid publicationId;

  late final _is.ColumnString publicationDigest;

  late final _is.ColumnString ingressDigest;

  late final _is.ColumnString wireDigest;

  late final _is.ColumnString originDigest;

  late final _is.ColumnString sourceDigest;

  late final _is.ColumnString normalizedSource;

  late final _is.ColumnString attendeeAddress;

  late final _is.ColumnDateTime receivedAt;

  late final _is.ColumnString decisionVector;

  late final _is.ColumnString decisionDigest;

  @override
  List<_is.Column> get columns => [
    id,
    scopeKey,
    meetingId,
    publicationId,
    publicationDigest,
    ingressDigest,
    wireDigest,
    originDigest,
    sourceDigest,
    normalizedSource,
    attendeeAddress,
    receivedAt,
    decisionVector,
    decisionDigest,
  ];
}

class CalendarSchedulingReplyBatchRecordInclude extends _is.IncludeObject {
  CalendarSchedulingReplyBatchRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarSchedulingReplyBatchRecord.t;
}

class CalendarSchedulingReplyBatchRecordIncludeList extends _is.IncludeList {
  CalendarSchedulingReplyBatchRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarSchedulingReplyBatchRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarSchedulingReplyBatchRecord.t;
}

class CalendarSchedulingReplyBatchRecordRepository {
  const CalendarSchedulingReplyBatchRecordRepository._();

  /// Returns a list of [CalendarSchedulingReplyBatchRecord]s matching the given query parameters.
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
  Future<List<CalendarSchedulingReplyBatchRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarSchedulingReplyBatchRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarSchedulingReplyBatchRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarSchedulingReplyBatchRecord>(
      where: where?.call(CalendarSchedulingReplyBatchRecord.t),
      orderBy: orderBy?.call(CalendarSchedulingReplyBatchRecord.t),
      orderByList: orderByList?.call(CalendarSchedulingReplyBatchRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarSchedulingReplyBatchRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarSchedulingReplyBatchRecord.t`.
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
  _ida.Stream<List<CalendarSchedulingReplyBatchRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarSchedulingReplyBatchRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarSchedulingReplyBatchRecordTable>?
    orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarSchedulingReplyBatchRecord>(
      where: where?.call(CalendarSchedulingReplyBatchRecord.t),
      orderBy: orderBy?.call(CalendarSchedulingReplyBatchRecord.t),
      orderByList: orderByList?.call(CalendarSchedulingReplyBatchRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarSchedulingReplyBatchRecord] matching the given query parameters.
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
  Future<CalendarSchedulingReplyBatchRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarSchedulingReplyBatchRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarSchedulingReplyBatchRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarSchedulingReplyBatchRecord>(
      where: where?.call(CalendarSchedulingReplyBatchRecord.t),
      orderBy: orderBy?.call(CalendarSchedulingReplyBatchRecord.t),
      orderByList: orderByList?.call(CalendarSchedulingReplyBatchRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarSchedulingReplyBatchRecord] by its [id] or null if no such row exists.
  Future<CalendarSchedulingReplyBatchRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarSchedulingReplyBatchRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarSchedulingReplyBatchRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarSchedulingReplyBatchRecord]s will have their `id` fields set.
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
  Future<List<CalendarSchedulingReplyBatchRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarSchedulingReplyBatchRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarSchedulingReplyBatchRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarSchedulingReplyBatchRecord] and returns the inserted row.
  ///
  /// The returned [CalendarSchedulingReplyBatchRecord] will have its `id` field set.
  Future<CalendarSchedulingReplyBatchRecord> insertRow(
    _is.DatabaseSession session,
    CalendarSchedulingReplyBatchRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarSchedulingReplyBatchRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarSchedulingReplyBatchRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarSchedulingReplyBatchRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarSchedulingReplyBatchRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarSchedulingReplyBatchRecord> rows, {
    required _is.ColumnSelections<CalendarSchedulingReplyBatchRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarSchedulingReplyBatchRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarSchedulingReplyBatchRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarSchedulingReplyBatchRecord.t),
      updateColumns: updateColumns?.call(CalendarSchedulingReplyBatchRecord.t),
      updateWhere: updateWhere?.call(CalendarSchedulingReplyBatchRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarSchedulingReplyBatchRecord] and returns the resulting row.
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
  /// The returned [CalendarSchedulingReplyBatchRecord] will have its `id` field set.
  Future<CalendarSchedulingReplyBatchRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarSchedulingReplyBatchRecord row, {
    required _is.ColumnSelections<CalendarSchedulingReplyBatchRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarSchedulingReplyBatchRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarSchedulingReplyBatchRecord>(
      row,
      conflictColumns: conflictColumns(CalendarSchedulingReplyBatchRecord.t),
      updateColumns: updateColumns?.call(CalendarSchedulingReplyBatchRecord.t),
      updateWhere: updateWhere?.call(CalendarSchedulingReplyBatchRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarSchedulingReplyBatchRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarSchedulingReplyBatchRecord>> update(
    _is.DatabaseSession session,
    List<CalendarSchedulingReplyBatchRecord> rows, {
    _is.ColumnSelections<CalendarSchedulingReplyBatchRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarSchedulingReplyBatchRecord>(
      rows,
      columns: columns?.call(CalendarSchedulingReplyBatchRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarSchedulingReplyBatchRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarSchedulingReplyBatchRecord> updateRow(
    _is.DatabaseSession session,
    CalendarSchedulingReplyBatchRecord row, {
    _is.ColumnSelections<CalendarSchedulingReplyBatchRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarSchedulingReplyBatchRecord>(
      row,
      columns: columns?.call(CalendarSchedulingReplyBatchRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarSchedulingReplyBatchRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarSchedulingReplyBatchRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<
      CalendarSchedulingReplyBatchRecordUpdateTable
    >
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarSchedulingReplyBatchRecord>(
      id,
      columnValues: columnValues(
        CalendarSchedulingReplyBatchRecord.t.updateTable,
      ),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarSchedulingReplyBatchRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarSchedulingReplyBatchRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<
      CalendarSchedulingReplyBatchRecordUpdateTable
    >
    columnValues,
    required _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarSchedulingReplyBatchRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarSchedulingReplyBatchRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarSchedulingReplyBatchRecord>(
      columnValues: columnValues(
        CalendarSchedulingReplyBatchRecord.t.updateTable,
      ),
      where: where(CalendarSchedulingReplyBatchRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarSchedulingReplyBatchRecord.t),
      orderByList: orderByList?.call(CalendarSchedulingReplyBatchRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarSchedulingReplyBatchRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarSchedulingReplyBatchRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarSchedulingReplyBatchRecord> rows, {
    _is.OrderByBuilder<CalendarSchedulingReplyBatchRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarSchedulingReplyBatchRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarSchedulingReplyBatchRecord>(
      rows,
      orderBy: orderBy?.call(CalendarSchedulingReplyBatchRecord.t),
      orderByList: orderByList?.call(CalendarSchedulingReplyBatchRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarSchedulingReplyBatchRecord].
  Future<CalendarSchedulingReplyBatchRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarSchedulingReplyBatchRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarSchedulingReplyBatchRecord>(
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
  Future<List<CalendarSchedulingReplyBatchRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>
    where,
    _is.OrderByBuilder<CalendarSchedulingReplyBatchRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarSchedulingReplyBatchRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarSchedulingReplyBatchRecord>(
      where: where(CalendarSchedulingReplyBatchRecord.t),
      orderBy: orderBy?.call(CalendarSchedulingReplyBatchRecord.t),
      orderByList: orderByList?.call(CalendarSchedulingReplyBatchRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarSchedulingReplyBatchRecord>(
      where: where?.call(CalendarSchedulingReplyBatchRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarSchedulingReplyBatchRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarSchedulingReplyBatchRecordTable>
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarSchedulingReplyBatchRecord>(
      where: where(CalendarSchedulingReplyBatchRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

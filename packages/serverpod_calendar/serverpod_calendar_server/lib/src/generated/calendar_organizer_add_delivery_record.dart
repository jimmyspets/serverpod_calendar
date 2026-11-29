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

import 'calendar_scheduling_delivery_state.dart' as _it5jr5tm;

abstract class CalendarOrganizerAddDeliveryRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarOrganizerAddDeliveryRecord._({
    this.id,
    required this.scopeKey,
    required this.additionId,
    required this.recipientAddress,
    required this.routeRef,
    _it5jr5tm.CalendarSchedulingDeliveryState? state,
    int? attemptCount,
    required this.nextAttemptAt,
    required this.expiresAt,
    this.leaseToken,
    this.leaseUntil,
    this.terminalAt,
    this.resultCode,
  }) : state = state ?? _it5jr5tm.CalendarSchedulingDeliveryState.pending,
       attemptCount = attemptCount ?? 0;

  factory CalendarOrganizerAddDeliveryRecord({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue additionId,
    required String recipientAddress,
    required String routeRef,
    _it5jr5tm.CalendarSchedulingDeliveryState? state,
    int? attemptCount,
    required DateTime nextAttemptAt,
    required DateTime expiresAt,
    _is.UuidValue? leaseToken,
    DateTime? leaseUntil,
    DateTime? terminalAt,
    String? resultCode,
  }) = _CalendarOrganizerAddDeliveryRecordImpl;

  factory CalendarOrganizerAddDeliveryRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarOrganizerAddDeliveryRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scopeKey: jsonSerialization['scopeKey'] as String,
      additionId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['additionId'],
      ),
      recipientAddress: jsonSerialization['recipientAddress'] as String,
      routeRef: jsonSerialization['routeRef'] as String,
      state: jsonSerialization['state'] == null
          ? null
          : _it5jr5tm.CalendarSchedulingDeliveryState.fromJson(
              (jsonSerialization['state'] as String),
            ),
      attemptCount: jsonSerialization['attemptCount'] as int?,
      nextAttemptAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['nextAttemptAt'],
      ),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      leaseToken: jsonSerialization['leaseToken'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['leaseToken'],
            ),
      leaseUntil: jsonSerialization['leaseUntil'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['leaseUntil']),
      terminalAt: jsonSerialization['terminalAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['terminalAt']),
      resultCode: jsonSerialization['resultCode'] as String?,
    );
  }

  static final t = CalendarOrganizerAddDeliveryRecordTable();

  static const db = CalendarOrganizerAddDeliveryRecordRepository._();

  @override
  _is.UuidValue? id;

  String scopeKey;

  _is.UuidValue additionId;

  String recipientAddress;

  String routeRef;

  _it5jr5tm.CalendarSchedulingDeliveryState state;

  int attemptCount;

  DateTime nextAttemptAt;

  DateTime expiresAt;

  _is.UuidValue? leaseToken;

  DateTime? leaseUntil;

  DateTime? terminalAt;

  String? resultCode;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarOrganizerAddDeliveryRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarOrganizerAddDeliveryRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? additionId,
    String? recipientAddress,
    String? routeRef,
    _it5jr5tm.CalendarSchedulingDeliveryState? state,
    int? attemptCount,
    DateTime? nextAttemptAt,
    DateTime? expiresAt,
    _is.UuidValue? leaseToken = const _is.$UndefinedUuidValue(),
    DateTime? leaseUntil = const _is.$UndefinedDateTime(),
    DateTime? terminalAt = const _is.$UndefinedDateTime(),
    String? resultCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarOrganizerAddDeliveryRecord',
      if (id != null) 'id': id?.toJson(),
      'scopeKey': scopeKey,
      'additionId': additionId.toJson(),
      'recipientAddress': recipientAddress,
      'routeRef': routeRef,
      'state': state.toJson(),
      'attemptCount': attemptCount,
      'nextAttemptAt': nextAttemptAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (leaseToken != null) 'leaseToken': leaseToken?.toJson(),
      if (leaseUntil != null) 'leaseUntil': leaseUntil?.toJson(),
      if (terminalAt != null) 'terminalAt': terminalAt?.toJson(),
      if (resultCode != null) 'resultCode': resultCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarOrganizerAddDeliveryRecordInclude include() {
    return CalendarOrganizerAddDeliveryRecordInclude._();
  }

  static CalendarOrganizerAddDeliveryRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarOrganizerAddDeliveryRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddDeliveryRecordTable>?
    orderByList,
    CalendarOrganizerAddDeliveryRecordInclude? include,
  }) {
    return CalendarOrganizerAddDeliveryRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarOrganizerAddDeliveryRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddDeliveryRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarOrganizerAddDeliveryRecordImpl
    extends CalendarOrganizerAddDeliveryRecord {
  _CalendarOrganizerAddDeliveryRecordImpl({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue additionId,
    required String recipientAddress,
    required String routeRef,
    _it5jr5tm.CalendarSchedulingDeliveryState? state,
    int? attemptCount,
    required DateTime nextAttemptAt,
    required DateTime expiresAt,
    _is.UuidValue? leaseToken,
    DateTime? leaseUntil,
    DateTime? terminalAt,
    String? resultCode,
  }) : super._(
         id: id,
         scopeKey: scopeKey,
         additionId: additionId,
         recipientAddress: recipientAddress,
         routeRef: routeRef,
         state: state,
         attemptCount: attemptCount,
         nextAttemptAt: nextAttemptAt,
         expiresAt: expiresAt,
         leaseToken: leaseToken,
         leaseUntil: leaseUntil,
         terminalAt: terminalAt,
         resultCode: resultCode,
       );

  /// Returns a shallow copy of this [CalendarOrganizerAddDeliveryRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarOrganizerAddDeliveryRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? additionId,
    String? recipientAddress,
    String? routeRef,
    _it5jr5tm.CalendarSchedulingDeliveryState? state,
    int? attemptCount,
    DateTime? nextAttemptAt,
    DateTime? expiresAt,
    _is.UuidValue? leaseToken = const _is.$UndefinedUuidValue(),
    DateTime? leaseUntil = const _is.$UndefinedDateTime(),
    DateTime? terminalAt = const _is.$UndefinedDateTime(),
    Object? resultCode = _Undefined,
  }) {
    return CalendarOrganizerAddDeliveryRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      scopeKey: scopeKey ?? this.scopeKey,
      additionId: additionId ?? this.additionId,
      recipientAddress: recipientAddress ?? this.recipientAddress,
      routeRef: routeRef ?? this.routeRef,
      state: state ?? this.state,
      attemptCount: attemptCount ?? this.attemptCount,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      expiresAt: expiresAt ?? this.expiresAt,
      leaseToken: leaseToken is _is.UndefinedSentinel
          ? this.leaseToken
          : leaseToken,
      leaseUntil: leaseUntil is _is.UndefinedSentinel
          ? this.leaseUntil
          : leaseUntil,
      terminalAt: terminalAt is _is.UndefinedSentinel
          ? this.terminalAt
          : terminalAt,
      resultCode: resultCode is String? ? resultCode : this.resultCode,
    );
  }
}

class CalendarOrganizerAddDeliveryRecordUpdateTable
    extends _is.UpdateTable<CalendarOrganizerAddDeliveryRecordTable> {
  CalendarOrganizerAddDeliveryRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> scopeKey(String value) => _is.ColumnValue(
    table.scopeKey,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> additionId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.additionId,
    value,
  );

  _is.ColumnValue<String, String> recipientAddress(String value) =>
      _is.ColumnValue(
        table.recipientAddress,
        value,
      );

  _is.ColumnValue<String, String> routeRef(String value) => _is.ColumnValue(
    table.routeRef,
    value,
  );

  _is.ColumnValue<
    _it5jr5tm.CalendarSchedulingDeliveryState,
    _it5jr5tm.CalendarSchedulingDeliveryState
  >
  state(_it5jr5tm.CalendarSchedulingDeliveryState value) => _is.ColumnValue(
    table.state,
    value,
  );

  _is.ColumnValue<int, int> attemptCount(int value) => _is.ColumnValue(
    table.attemptCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> nextAttemptAt(DateTime value) =>
      _is.ColumnValue(
        table.nextAttemptAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> leaseToken(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.leaseToken,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> leaseUntil(DateTime? value) =>
      _is.ColumnValue(
        table.leaseUntil,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> terminalAt(DateTime? value) =>
      _is.ColumnValue(
        table.terminalAt,
        value,
      );

  _is.ColumnValue<String, String> resultCode(String? value) => _is.ColumnValue(
    table.resultCode,
    value,
  );
}

class CalendarOrganizerAddDeliveryRecordTable
    extends _is.Table<_is.UuidValue?> {
  CalendarOrganizerAddDeliveryRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_organizer_add_delivery') {
    updateTable = CalendarOrganizerAddDeliveryRecordUpdateTable(this);
    scopeKey = _is.ColumnString(
      'scopeKey',
      this,
    );
    additionId = _is.ColumnUuid(
      'additionId',
      this,
    );
    recipientAddress = _is.ColumnString(
      'recipientAddress',
      this,
    );
    routeRef = _is.ColumnString(
      'routeRef',
      this,
    );
    state = _is.ColumnEnum(
      'state',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    attemptCount = _is.ColumnInt(
      'attemptCount',
      this,
      hasDefault: true,
    );
    nextAttemptAt = _is.ColumnDateTime(
      'nextAttemptAt',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    leaseToken = _is.ColumnUuid(
      'leaseToken',
      this,
    );
    leaseUntil = _is.ColumnDateTime(
      'leaseUntil',
      this,
    );
    terminalAt = _is.ColumnDateTime(
      'terminalAt',
      this,
    );
    resultCode = _is.ColumnString(
      'resultCode',
      this,
    );
  }

  late final CalendarOrganizerAddDeliveryRecordUpdateTable updateTable;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnUuid additionId;

  late final _is.ColumnString recipientAddress;

  late final _is.ColumnString routeRef;

  late final _is.ColumnEnum<_it5jr5tm.CalendarSchedulingDeliveryState> state;

  late final _is.ColumnInt attemptCount;

  late final _is.ColumnDateTime nextAttemptAt;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnUuid leaseToken;

  late final _is.ColumnDateTime leaseUntil;

  late final _is.ColumnDateTime terminalAt;

  late final _is.ColumnString resultCode;

  @override
  List<_is.Column> get columns => [
    id,
    scopeKey,
    additionId,
    recipientAddress,
    routeRef,
    state,
    attemptCount,
    nextAttemptAt,
    expiresAt,
    leaseToken,
    leaseUntil,
    terminalAt,
    resultCode,
  ];
}

class CalendarOrganizerAddDeliveryRecordInclude extends _is.IncludeObject {
  CalendarOrganizerAddDeliveryRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarOrganizerAddDeliveryRecord.t;
}

class CalendarOrganizerAddDeliveryRecordIncludeList extends _is.IncludeList {
  CalendarOrganizerAddDeliveryRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarOrganizerAddDeliveryRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarOrganizerAddDeliveryRecord.t;
}

class CalendarOrganizerAddDeliveryRecordRepository {
  const CalendarOrganizerAddDeliveryRecordRepository._();

  /// Returns a list of [CalendarOrganizerAddDeliveryRecord]s matching the given query parameters.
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
  Future<List<CalendarOrganizerAddDeliveryRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarOrganizerAddDeliveryRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddDeliveryRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarOrganizerAddDeliveryRecord>(
      where: where?.call(CalendarOrganizerAddDeliveryRecord.t),
      orderBy: orderBy?.call(CalendarOrganizerAddDeliveryRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddDeliveryRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarOrganizerAddDeliveryRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarOrganizerAddDeliveryRecord.t`.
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
  _ida.Stream<List<CalendarOrganizerAddDeliveryRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarOrganizerAddDeliveryRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddDeliveryRecordTable>?
    orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarOrganizerAddDeliveryRecord>(
      where: where?.call(CalendarOrganizerAddDeliveryRecord.t),
      orderBy: orderBy?.call(CalendarOrganizerAddDeliveryRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddDeliveryRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarOrganizerAddDeliveryRecord] matching the given query parameters.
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
  Future<CalendarOrganizerAddDeliveryRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarOrganizerAddDeliveryRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddDeliveryRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarOrganizerAddDeliveryRecord>(
      where: where?.call(CalendarOrganizerAddDeliveryRecord.t),
      orderBy: orderBy?.call(CalendarOrganizerAddDeliveryRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddDeliveryRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarOrganizerAddDeliveryRecord] by its [id] or null if no such row exists.
  Future<CalendarOrganizerAddDeliveryRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarOrganizerAddDeliveryRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarOrganizerAddDeliveryRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarOrganizerAddDeliveryRecord]s will have their `id` fields set.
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
  Future<List<CalendarOrganizerAddDeliveryRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarOrganizerAddDeliveryRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarOrganizerAddDeliveryRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarOrganizerAddDeliveryRecord] and returns the inserted row.
  ///
  /// The returned [CalendarOrganizerAddDeliveryRecord] will have its `id` field set.
  Future<CalendarOrganizerAddDeliveryRecord> insertRow(
    _is.DatabaseSession session,
    CalendarOrganizerAddDeliveryRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarOrganizerAddDeliveryRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarOrganizerAddDeliveryRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarOrganizerAddDeliveryRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarOrganizerAddDeliveryRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarOrganizerAddDeliveryRecord> rows, {
    required _is.ColumnSelections<CalendarOrganizerAddDeliveryRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarOrganizerAddDeliveryRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarOrganizerAddDeliveryRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarOrganizerAddDeliveryRecord.t),
      updateColumns: updateColumns?.call(CalendarOrganizerAddDeliveryRecord.t),
      updateWhere: updateWhere?.call(CalendarOrganizerAddDeliveryRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarOrganizerAddDeliveryRecord] and returns the resulting row.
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
  /// The returned [CalendarOrganizerAddDeliveryRecord] will have its `id` field set.
  Future<CalendarOrganizerAddDeliveryRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarOrganizerAddDeliveryRecord row, {
    required _is.ColumnSelections<CalendarOrganizerAddDeliveryRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarOrganizerAddDeliveryRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarOrganizerAddDeliveryRecord>(
      row,
      conflictColumns: conflictColumns(CalendarOrganizerAddDeliveryRecord.t),
      updateColumns: updateColumns?.call(CalendarOrganizerAddDeliveryRecord.t),
      updateWhere: updateWhere?.call(CalendarOrganizerAddDeliveryRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarOrganizerAddDeliveryRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarOrganizerAddDeliveryRecord>> update(
    _is.DatabaseSession session,
    List<CalendarOrganizerAddDeliveryRecord> rows, {
    _is.ColumnSelections<CalendarOrganizerAddDeliveryRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarOrganizerAddDeliveryRecord>(
      rows,
      columns: columns?.call(CalendarOrganizerAddDeliveryRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarOrganizerAddDeliveryRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarOrganizerAddDeliveryRecord> updateRow(
    _is.DatabaseSession session,
    CalendarOrganizerAddDeliveryRecord row, {
    _is.ColumnSelections<CalendarOrganizerAddDeliveryRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarOrganizerAddDeliveryRecord>(
      row,
      columns: columns?.call(CalendarOrganizerAddDeliveryRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarOrganizerAddDeliveryRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarOrganizerAddDeliveryRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<
      CalendarOrganizerAddDeliveryRecordUpdateTable
    >
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarOrganizerAddDeliveryRecord>(
      id,
      columnValues: columnValues(
        CalendarOrganizerAddDeliveryRecord.t.updateTable,
      ),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarOrganizerAddDeliveryRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarOrganizerAddDeliveryRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<
      CalendarOrganizerAddDeliveryRecordUpdateTable
    >
    columnValues,
    required _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarOrganizerAddDeliveryRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddDeliveryRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarOrganizerAddDeliveryRecord>(
      columnValues: columnValues(
        CalendarOrganizerAddDeliveryRecord.t.updateTable,
      ),
      where: where(CalendarOrganizerAddDeliveryRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarOrganizerAddDeliveryRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddDeliveryRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarOrganizerAddDeliveryRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarOrganizerAddDeliveryRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarOrganizerAddDeliveryRecord> rows, {
    _is.OrderByBuilder<CalendarOrganizerAddDeliveryRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddDeliveryRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarOrganizerAddDeliveryRecord>(
      rows,
      orderBy: orderBy?.call(CalendarOrganizerAddDeliveryRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddDeliveryRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarOrganizerAddDeliveryRecord].
  Future<CalendarOrganizerAddDeliveryRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarOrganizerAddDeliveryRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarOrganizerAddDeliveryRecord>(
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
  Future<List<CalendarOrganizerAddDeliveryRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>
    where,
    _is.OrderByBuilder<CalendarOrganizerAddDeliveryRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddDeliveryRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarOrganizerAddDeliveryRecord>(
      where: where(CalendarOrganizerAddDeliveryRecord.t),
      orderBy: orderBy?.call(CalendarOrganizerAddDeliveryRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddDeliveryRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarOrganizerAddDeliveryRecord>(
      where: where?.call(CalendarOrganizerAddDeliveryRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarOrganizerAddDeliveryRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarOrganizerAddDeliveryRecordTable>
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarOrganizerAddDeliveryRecord>(
      where: where(CalendarOrganizerAddDeliveryRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

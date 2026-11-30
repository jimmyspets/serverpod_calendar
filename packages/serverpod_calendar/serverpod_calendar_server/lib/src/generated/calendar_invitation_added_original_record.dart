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

abstract class CalendarInvitationAddedOriginalRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarInvitationAddedOriginalRecord._({
    this.id,
    required this.scopeKey,
    required this.recipientKey,
    required this.linkId,
    required this.noticeId,
    required this.commandId,
    required this.actorId,
    required this.criteriaDigest,
    required this.effectiveDigest,
    required this.eventRevision,
    required this.appliedAt,
    this.absorbedAt,
  });

  factory CalendarInvitationAddedOriginalRecord({
    _is.UuidValue? id,
    required String scopeKey,
    required String recipientKey,
    required _is.UuidValue linkId,
    required _is.UuidValue noticeId,
    required _is.UuidValue commandId,
    required String actorId,
    required String criteriaDigest,
    required String effectiveDigest,
    required int eventRevision,
    required DateTime appliedAt,
    DateTime? absorbedAt,
  }) = _CalendarInvitationAddedOriginalRecordImpl;

  factory CalendarInvitationAddedOriginalRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationAddedOriginalRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scopeKey: jsonSerialization['scopeKey'] as String,
      recipientKey: jsonSerialization['recipientKey'] as String,
      linkId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['linkId']),
      noticeId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['noticeId'],
      ),
      commandId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['commandId'],
      ),
      actorId: jsonSerialization['actorId'] as String,
      criteriaDigest: jsonSerialization['criteriaDigest'] as String,
      effectiveDigest: jsonSerialization['effectiveDigest'] as String,
      eventRevision: jsonSerialization['eventRevision'] as int,
      appliedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['appliedAt'],
      ),
      absorbedAt: jsonSerialization['absorbedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['absorbedAt']),
    );
  }

  static final t = CalendarInvitationAddedOriginalRecordTable();

  static const db = CalendarInvitationAddedOriginalRecordRepository._();

  @override
  _is.UuidValue? id;

  String scopeKey;

  String recipientKey;

  _is.UuidValue linkId;

  _is.UuidValue noticeId;

  _is.UuidValue commandId;

  String actorId;

  String criteriaDigest;

  String effectiveDigest;

  int eventRevision;

  DateTime appliedAt;

  DateTime? absorbedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarInvitationAddedOriginalRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarInvitationAddedOriginalRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    String? recipientKey,
    _is.UuidValue? linkId,
    _is.UuidValue? noticeId,
    _is.UuidValue? commandId,
    String? actorId,
    String? criteriaDigest,
    String? effectiveDigest,
    int? eventRevision,
    DateTime? appliedAt,
    DateTime? absorbedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__':
          'serverpod_calendar.CalendarInvitationAddedOriginalRecord',
      if (id != null) 'id': id?.toJson(),
      'scopeKey': scopeKey,
      'recipientKey': recipientKey,
      'linkId': linkId.toJson(),
      'noticeId': noticeId.toJson(),
      'commandId': commandId.toJson(),
      'actorId': actorId,
      'criteriaDigest': criteriaDigest,
      'effectiveDigest': effectiveDigest,
      'eventRevision': eventRevision,
      'appliedAt': appliedAt.toJson(),
      if (absorbedAt != null) 'absorbedAt': absorbedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarInvitationAddedOriginalRecordInclude include() {
    return CalendarInvitationAddedOriginalRecordInclude._();
  }

  static CalendarInvitationAddedOriginalRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarInvitationAddedOriginalRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddedOriginalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddedOriginalRecordTable>?
    orderByList,
    CalendarInvitationAddedOriginalRecordInclude? include,
  }) {
    return CalendarInvitationAddedOriginalRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarInvitationAddedOriginalRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddedOriginalRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarInvitationAddedOriginalRecordImpl
    extends CalendarInvitationAddedOriginalRecord {
  _CalendarInvitationAddedOriginalRecordImpl({
    _is.UuidValue? id,
    required String scopeKey,
    required String recipientKey,
    required _is.UuidValue linkId,
    required _is.UuidValue noticeId,
    required _is.UuidValue commandId,
    required String actorId,
    required String criteriaDigest,
    required String effectiveDigest,
    required int eventRevision,
    required DateTime appliedAt,
    DateTime? absorbedAt,
  }) : super._(
         id: id,
         scopeKey: scopeKey,
         recipientKey: recipientKey,
         linkId: linkId,
         noticeId: noticeId,
         commandId: commandId,
         actorId: actorId,
         criteriaDigest: criteriaDigest,
         effectiveDigest: effectiveDigest,
         eventRevision: eventRevision,
         appliedAt: appliedAt,
         absorbedAt: absorbedAt,
       );

  /// Returns a shallow copy of this [CalendarInvitationAddedOriginalRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarInvitationAddedOriginalRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    String? recipientKey,
    _is.UuidValue? linkId,
    _is.UuidValue? noticeId,
    _is.UuidValue? commandId,
    String? actorId,
    String? criteriaDigest,
    String? effectiveDigest,
    int? eventRevision,
    DateTime? appliedAt,
    DateTime? absorbedAt = const _is.$UndefinedDateTime(),
  }) {
    return CalendarInvitationAddedOriginalRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      scopeKey: scopeKey ?? this.scopeKey,
      recipientKey: recipientKey ?? this.recipientKey,
      linkId: linkId ?? this.linkId,
      noticeId: noticeId ?? this.noticeId,
      commandId: commandId ?? this.commandId,
      actorId: actorId ?? this.actorId,
      criteriaDigest: criteriaDigest ?? this.criteriaDigest,
      effectiveDigest: effectiveDigest ?? this.effectiveDigest,
      eventRevision: eventRevision ?? this.eventRevision,
      appliedAt: appliedAt ?? this.appliedAt,
      absorbedAt: absorbedAt is _is.UndefinedSentinel
          ? this.absorbedAt
          : absorbedAt,
    );
  }
}

class CalendarInvitationAddedOriginalRecordUpdateTable
    extends _is.UpdateTable<CalendarInvitationAddedOriginalRecordTable> {
  CalendarInvitationAddedOriginalRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> scopeKey(String value) => _is.ColumnValue(
    table.scopeKey,
    value,
  );

  _is.ColumnValue<String, String> recipientKey(String value) => _is.ColumnValue(
    table.recipientKey,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> linkId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.linkId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> noticeId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.noticeId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> commandId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.commandId,
    value,
  );

  _is.ColumnValue<String, String> actorId(String value) => _is.ColumnValue(
    table.actorId,
    value,
  );

  _is.ColumnValue<String, String> criteriaDigest(String value) =>
      _is.ColumnValue(
        table.criteriaDigest,
        value,
      );

  _is.ColumnValue<String, String> effectiveDigest(String value) =>
      _is.ColumnValue(
        table.effectiveDigest,
        value,
      );

  _is.ColumnValue<int, int> eventRevision(int value) => _is.ColumnValue(
    table.eventRevision,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> appliedAt(DateTime value) =>
      _is.ColumnValue(
        table.appliedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> absorbedAt(DateTime? value) =>
      _is.ColumnValue(
        table.absorbedAt,
        value,
      );
}

class CalendarInvitationAddedOriginalRecordTable
    extends _is.Table<_is.UuidValue?> {
  CalendarInvitationAddedOriginalRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_invitation_added_original') {
    updateTable = CalendarInvitationAddedOriginalRecordUpdateTable(this);
    scopeKey = _is.ColumnString(
      'scopeKey',
      this,
    );
    recipientKey = _is.ColumnString(
      'recipientKey',
      this,
    );
    linkId = _is.ColumnUuid(
      'linkId',
      this,
    );
    noticeId = _is.ColumnUuid(
      'noticeId',
      this,
    );
    commandId = _is.ColumnUuid(
      'commandId',
      this,
    );
    actorId = _is.ColumnString(
      'actorId',
      this,
    );
    criteriaDigest = _is.ColumnString(
      'criteriaDigest',
      this,
    );
    effectiveDigest = _is.ColumnString(
      'effectiveDigest',
      this,
    );
    eventRevision = _is.ColumnInt(
      'eventRevision',
      this,
    );
    appliedAt = _is.ColumnDateTime(
      'appliedAt',
      this,
    );
    absorbedAt = _is.ColumnDateTime(
      'absorbedAt',
      this,
    );
  }

  late final CalendarInvitationAddedOriginalRecordUpdateTable updateTable;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnString recipientKey;

  late final _is.ColumnUuid linkId;

  late final _is.ColumnUuid noticeId;

  late final _is.ColumnUuid commandId;

  late final _is.ColumnString actorId;

  late final _is.ColumnString criteriaDigest;

  late final _is.ColumnString effectiveDigest;

  late final _is.ColumnInt eventRevision;

  late final _is.ColumnDateTime appliedAt;

  late final _is.ColumnDateTime absorbedAt;

  @override
  List<_is.Column> get columns => [
    id,
    scopeKey,
    recipientKey,
    linkId,
    noticeId,
    commandId,
    actorId,
    criteriaDigest,
    effectiveDigest,
    eventRevision,
    appliedAt,
    absorbedAt,
  ];
}

class CalendarInvitationAddedOriginalRecordInclude extends _is.IncludeObject {
  CalendarInvitationAddedOriginalRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table =>
      CalendarInvitationAddedOriginalRecord.t;
}

class CalendarInvitationAddedOriginalRecordIncludeList extends _is.IncludeList {
  CalendarInvitationAddedOriginalRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarInvitationAddedOriginalRecordTable>?
    where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarInvitationAddedOriginalRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table =>
      CalendarInvitationAddedOriginalRecord.t;
}

class CalendarInvitationAddedOriginalRecordRepository {
  const CalendarInvitationAddedOriginalRecordRepository._();

  /// Returns a list of [CalendarInvitationAddedOriginalRecord]s matching the given query parameters.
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
  Future<List<CalendarInvitationAddedOriginalRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddedOriginalRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddedOriginalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddedOriginalRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarInvitationAddedOriginalRecord>(
      where: where?.call(CalendarInvitationAddedOriginalRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddedOriginalRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddedOriginalRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarInvitationAddedOriginalRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarInvitationAddedOriginalRecord.t`.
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
  _ida.Stream<List<CalendarInvitationAddedOriginalRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddedOriginalRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddedOriginalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddedOriginalRecordTable>?
    orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarInvitationAddedOriginalRecord>(
      where: where?.call(CalendarInvitationAddedOriginalRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddedOriginalRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddedOriginalRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarInvitationAddedOriginalRecord] matching the given query parameters.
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
  Future<CalendarInvitationAddedOriginalRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddedOriginalRecordTable>?
    where,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddedOriginalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddedOriginalRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarInvitationAddedOriginalRecord>(
      where: where?.call(CalendarInvitationAddedOriginalRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddedOriginalRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddedOriginalRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarInvitationAddedOriginalRecord] by its [id] or null if no such row exists.
  Future<CalendarInvitationAddedOriginalRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarInvitationAddedOriginalRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarInvitationAddedOriginalRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarInvitationAddedOriginalRecord]s will have their `id` fields set.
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
  Future<List<CalendarInvitationAddedOriginalRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarInvitationAddedOriginalRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarInvitationAddedOriginalRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarInvitationAddedOriginalRecord] and returns the inserted row.
  ///
  /// The returned [CalendarInvitationAddedOriginalRecord] will have its `id` field set.
  Future<CalendarInvitationAddedOriginalRecord> insertRow(
    _is.DatabaseSession session,
    CalendarInvitationAddedOriginalRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarInvitationAddedOriginalRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarInvitationAddedOriginalRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarInvitationAddedOriginalRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationAddedOriginalRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarInvitationAddedOriginalRecord> rows, {
    required _is.ColumnSelections<CalendarInvitationAddedOriginalRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarInvitationAddedOriginalRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarInvitationAddedOriginalRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarInvitationAddedOriginalRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarInvitationAddedOriginalRecord.t),
      updateColumns: updateColumns?.call(
        CalendarInvitationAddedOriginalRecord.t,
      ),
      updateWhere: updateWhere?.call(CalendarInvitationAddedOriginalRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarInvitationAddedOriginalRecord] and returns the resulting row.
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
  /// The returned [CalendarInvitationAddedOriginalRecord] will have its `id` field set.
  Future<CalendarInvitationAddedOriginalRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarInvitationAddedOriginalRecord row, {
    required _is.ColumnSelections<CalendarInvitationAddedOriginalRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarInvitationAddedOriginalRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarInvitationAddedOriginalRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarInvitationAddedOriginalRecord>(
      row,
      conflictColumns: conflictColumns(CalendarInvitationAddedOriginalRecord.t),
      updateColumns: updateColumns?.call(
        CalendarInvitationAddedOriginalRecord.t,
      ),
      updateWhere: updateWhere?.call(CalendarInvitationAddedOriginalRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarInvitationAddedOriginalRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationAddedOriginalRecord>> update(
    _is.DatabaseSession session,
    List<CalendarInvitationAddedOriginalRecord> rows, {
    _is.ColumnSelections<CalendarInvitationAddedOriginalRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarInvitationAddedOriginalRecord>(
      rows,
      columns: columns?.call(CalendarInvitationAddedOriginalRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarInvitationAddedOriginalRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarInvitationAddedOriginalRecord> updateRow(
    _is.DatabaseSession session,
    CalendarInvitationAddedOriginalRecord row, {
    _is.ColumnSelections<CalendarInvitationAddedOriginalRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarInvitationAddedOriginalRecord>(
      row,
      columns: columns?.call(CalendarInvitationAddedOriginalRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarInvitationAddedOriginalRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarInvitationAddedOriginalRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<
      CalendarInvitationAddedOriginalRecordUpdateTable
    >
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarInvitationAddedOriginalRecord>(
      id,
      columnValues: columnValues(
        CalendarInvitationAddedOriginalRecord.t.updateTable,
      ),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarInvitationAddedOriginalRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationAddedOriginalRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<
      CalendarInvitationAddedOriginalRecordUpdateTable
    >
    columnValues,
    required _is.WhereExpressionBuilder<
      CalendarInvitationAddedOriginalRecordTable
    >
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddedOriginalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddedOriginalRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarInvitationAddedOriginalRecord>(
      columnValues: columnValues(
        CalendarInvitationAddedOriginalRecord.t.updateTable,
      ),
      where: where(CalendarInvitationAddedOriginalRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarInvitationAddedOriginalRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddedOriginalRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarInvitationAddedOriginalRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarInvitationAddedOriginalRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarInvitationAddedOriginalRecord> rows, {
    _is.OrderByBuilder<CalendarInvitationAddedOriginalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddedOriginalRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarInvitationAddedOriginalRecord>(
      rows,
      orderBy: orderBy?.call(CalendarInvitationAddedOriginalRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddedOriginalRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarInvitationAddedOriginalRecord].
  Future<CalendarInvitationAddedOriginalRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarInvitationAddedOriginalRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarInvitationAddedOriginalRecord>(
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
  Future<List<CalendarInvitationAddedOriginalRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<
      CalendarInvitationAddedOriginalRecordTable
    >
    where,
    _is.OrderByBuilder<CalendarInvitationAddedOriginalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddedOriginalRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarInvitationAddedOriginalRecord>(
      where: where(CalendarInvitationAddedOriginalRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddedOriginalRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddedOriginalRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddedOriginalRecordTable>?
    where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarInvitationAddedOriginalRecord>(
      where: where?.call(CalendarInvitationAddedOriginalRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarInvitationAddedOriginalRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<
      CalendarInvitationAddedOriginalRecordTable
    >
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarInvitationAddedOriginalRecord>(
      where: where(CalendarInvitationAddedOriginalRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

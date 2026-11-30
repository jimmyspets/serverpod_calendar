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

abstract class CalendarInvitationAddRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarInvitationAddRecord._({
    this.id,
    required this.scopeKey,
    required this.recipientKey,
    required this.linkId,
    required this.invitationId,
    required this.basisSourceId,
    required this.basisApplicationRevision,
    required this.source,
    required this.digest,
    required this.originReference,
    required this.original,
    required this.sequence,
    required this.stamp,
    required this.receivedAt,
    this.resolvedAt,
  });

  factory CalendarInvitationAddRecord({
    _is.UuidValue? id,
    required String scopeKey,
    required String recipientKey,
    required _is.UuidValue linkId,
    required _is.UuidValue invitationId,
    required _is.UuidValue basisSourceId,
    required int basisApplicationRevision,
    required String source,
    required String digest,
    required String originReference,
    required _ieswiaty.CalendarEventTiming original,
    required int sequence,
    required DateTime stamp,
    required DateTime receivedAt,
    DateTime? resolvedAt,
  }) = _CalendarInvitationAddRecordImpl;

  factory CalendarInvitationAddRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationAddRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scopeKey: jsonSerialization['scopeKey'] as String,
      recipientKey: jsonSerialization['recipientKey'] as String,
      linkId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['linkId']),
      invitationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['invitationId'],
      ),
      basisSourceId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['basisSourceId'],
      ),
      basisApplicationRevision:
          jsonSerialization['basisApplicationRevision'] as int,
      source: jsonSerialization['source'] as String,
      digest: jsonSerialization['digest'] as String,
      originReference: jsonSerialization['originReference'] as String,
      original: _ix00hwbf.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
        jsonSerialization['original'],
      ),
      sequence: jsonSerialization['sequence'] as int,
      stamp: _is.DateTimeJsonExtension.fromJson(jsonSerialization['stamp']),
      receivedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
    );
  }

  static final t = CalendarInvitationAddRecordTable();

  static const db = CalendarInvitationAddRecordRepository._();

  @override
  _is.UuidValue? id;

  String scopeKey;

  String recipientKey;

  _is.UuidValue linkId;

  _is.UuidValue invitationId;

  _is.UuidValue basisSourceId;

  int basisApplicationRevision;

  String source;

  String digest;

  String originReference;

  _ieswiaty.CalendarEventTiming original;

  int sequence;

  DateTime stamp;

  DateTime receivedAt;

  DateTime? resolvedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarInvitationAddRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarInvitationAddRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    String? recipientKey,
    _is.UuidValue? linkId,
    _is.UuidValue? invitationId,
    _is.UuidValue? basisSourceId,
    int? basisApplicationRevision,
    String? source,
    String? digest,
    String? originReference,
    _ieswiaty.CalendarEventTiming? original,
    int? sequence,
    DateTime? stamp,
    DateTime? receivedAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarInvitationAddRecord',
      if (id != null) 'id': id?.toJson(),
      'scopeKey': scopeKey,
      'recipientKey': recipientKey,
      'linkId': linkId.toJson(),
      'invitationId': invitationId.toJson(),
      'basisSourceId': basisSourceId.toJson(),
      'basisApplicationRevision': basisApplicationRevision,
      'source': source,
      'digest': digest,
      'originReference': originReference,
      'original': original.toJson(),
      'sequence': sequence,
      'stamp': stamp.toJson(),
      'receivedAt': receivedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarInvitationAddRecordInclude include() {
    return CalendarInvitationAddRecordInclude._();
  }

  static CalendarInvitationAddRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddRecordTable>? orderByList,
    CalendarInvitationAddRecordInclude? include,
  }) {
    return CalendarInvitationAddRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarInvitationAddRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarInvitationAddRecordImpl extends CalendarInvitationAddRecord {
  _CalendarInvitationAddRecordImpl({
    _is.UuidValue? id,
    required String scopeKey,
    required String recipientKey,
    required _is.UuidValue linkId,
    required _is.UuidValue invitationId,
    required _is.UuidValue basisSourceId,
    required int basisApplicationRevision,
    required String source,
    required String digest,
    required String originReference,
    required _ieswiaty.CalendarEventTiming original,
    required int sequence,
    required DateTime stamp,
    required DateTime receivedAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         scopeKey: scopeKey,
         recipientKey: recipientKey,
         linkId: linkId,
         invitationId: invitationId,
         basisSourceId: basisSourceId,
         basisApplicationRevision: basisApplicationRevision,
         source: source,
         digest: digest,
         originReference: originReference,
         original: original,
         sequence: sequence,
         stamp: stamp,
         receivedAt: receivedAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [CalendarInvitationAddRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarInvitationAddRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    String? recipientKey,
    _is.UuidValue? linkId,
    _is.UuidValue? invitationId,
    _is.UuidValue? basisSourceId,
    int? basisApplicationRevision,
    String? source,
    String? digest,
    String? originReference,
    _ieswiaty.CalendarEventTiming? original,
    int? sequence,
    DateTime? stamp,
    DateTime? receivedAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  }) {
    return CalendarInvitationAddRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      scopeKey: scopeKey ?? this.scopeKey,
      recipientKey: recipientKey ?? this.recipientKey,
      linkId: linkId ?? this.linkId,
      invitationId: invitationId ?? this.invitationId,
      basisSourceId: basisSourceId ?? this.basisSourceId,
      basisApplicationRevision:
          basisApplicationRevision ?? this.basisApplicationRevision,
      source: source ?? this.source,
      digest: digest ?? this.digest,
      originReference: originReference ?? this.originReference,
      original: original ?? this.original.copyWith(),
      sequence: sequence ?? this.sequence,
      stamp: stamp ?? this.stamp,
      receivedAt: receivedAt ?? this.receivedAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}

class CalendarInvitationAddRecordUpdateTable
    extends _is.UpdateTable<CalendarInvitationAddRecordTable> {
  CalendarInvitationAddRecordUpdateTable(super.table);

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

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> invitationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.invitationId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> basisSourceId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.basisSourceId,
    value,
  );

  _is.ColumnValue<int, int> basisApplicationRevision(int value) =>
      _is.ColumnValue(
        table.basisApplicationRevision,
        value,
      );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<String, String> digest(String value) => _is.ColumnValue(
    table.digest,
    value,
  );

  _is.ColumnValue<String, String> originReference(String value) =>
      _is.ColumnValue(
        table.originReference,
        value,
      );

  _is.ColumnValue<_ieswiaty.CalendarEventTiming, _ieswiaty.CalendarEventTiming>
  original(_ieswiaty.CalendarEventTiming value) => _is.ColumnValue(
    table.original,
    value,
  );

  _is.ColumnValue<int, int> sequence(int value) => _is.ColumnValue(
    table.sequence,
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

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );
}

class CalendarInvitationAddRecordTable extends _is.Table<_is.UuidValue?> {
  CalendarInvitationAddRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_invitation_add') {
    updateTable = CalendarInvitationAddRecordUpdateTable(this);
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
    invitationId = _is.ColumnUuid(
      'invitationId',
      this,
    );
    basisSourceId = _is.ColumnUuid(
      'basisSourceId',
      this,
    );
    basisApplicationRevision = _is.ColumnInt(
      'basisApplicationRevision',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
    digest = _is.ColumnString(
      'digest',
      this,
    );
    originReference = _is.ColumnString(
      'originReference',
      this,
    );
    original = _is.ColumnSerializable<_ieswiaty.CalendarEventTiming>(
      'original',
      this,
    );
    sequence = _is.ColumnInt(
      'sequence',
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
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
  }

  late final CalendarInvitationAddRecordUpdateTable updateTable;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnString recipientKey;

  late final _is.ColumnUuid linkId;

  late final _is.ColumnUuid invitationId;

  late final _is.ColumnUuid basisSourceId;

  late final _is.ColumnInt basisApplicationRevision;

  late final _is.ColumnString source;

  late final _is.ColumnString digest;

  late final _is.ColumnString originReference;

  late final _is.ColumnSerializable<_ieswiaty.CalendarEventTiming> original;

  late final _is.ColumnInt sequence;

  late final _is.ColumnDateTime stamp;

  late final _is.ColumnDateTime receivedAt;

  late final _is.ColumnDateTime resolvedAt;

  @override
  List<_is.Column> get columns => [
    id,
    scopeKey,
    recipientKey,
    linkId,
    invitationId,
    basisSourceId,
    basisApplicationRevision,
    source,
    digest,
    originReference,
    original,
    sequence,
    stamp,
    receivedAt,
    resolvedAt,
  ];
}

class CalendarInvitationAddRecordInclude extends _is.IncludeObject {
  CalendarInvitationAddRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarInvitationAddRecord.t;
}

class CalendarInvitationAddRecordIncludeList extends _is.IncludeList {
  CalendarInvitationAddRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarInvitationAddRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarInvitationAddRecord.t;
}

class CalendarInvitationAddRecordRepository {
  const CalendarInvitationAddRecordRepository._();

  /// Returns a list of [CalendarInvitationAddRecord]s matching the given query parameters.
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
  Future<List<CalendarInvitationAddRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarInvitationAddRecord>(
      where: where?.call(CalendarInvitationAddRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarInvitationAddRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarInvitationAddRecord.t`.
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
  _ida.Stream<List<CalendarInvitationAddRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarInvitationAddRecord>(
      where: where?.call(CalendarInvitationAddRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarInvitationAddRecord] matching the given query parameters.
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
  Future<CalendarInvitationAddRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarInvitationAddRecord>(
      where: where?.call(CalendarInvitationAddRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarInvitationAddRecord] by its [id] or null if no such row exists.
  Future<CalendarInvitationAddRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarInvitationAddRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarInvitationAddRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarInvitationAddRecord]s will have their `id` fields set.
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
  Future<List<CalendarInvitationAddRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarInvitationAddRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarInvitationAddRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarInvitationAddRecord] and returns the inserted row.
  ///
  /// The returned [CalendarInvitationAddRecord] will have its `id` field set.
  Future<CalendarInvitationAddRecord> insertRow(
    _is.DatabaseSession session,
    CalendarInvitationAddRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarInvitationAddRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarInvitationAddRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarInvitationAddRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationAddRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarInvitationAddRecord> rows, {
    required _is.ColumnSelections<CalendarInvitationAddRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarInvitationAddRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarInvitationAddRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarInvitationAddRecord.t),
      updateColumns: updateColumns?.call(CalendarInvitationAddRecord.t),
      updateWhere: updateWhere?.call(CalendarInvitationAddRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarInvitationAddRecord] and returns the resulting row.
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
  /// The returned [CalendarInvitationAddRecord] will have its `id` field set.
  Future<CalendarInvitationAddRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarInvitationAddRecord row, {
    required _is.ColumnSelections<CalendarInvitationAddRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarInvitationAddRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarInvitationAddRecord>(
      row,
      conflictColumns: conflictColumns(CalendarInvitationAddRecord.t),
      updateColumns: updateColumns?.call(CalendarInvitationAddRecord.t),
      updateWhere: updateWhere?.call(CalendarInvitationAddRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarInvitationAddRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationAddRecord>> update(
    _is.DatabaseSession session,
    List<CalendarInvitationAddRecord> rows, {
    _is.ColumnSelections<CalendarInvitationAddRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarInvitationAddRecord>(
      rows,
      columns: columns?.call(CalendarInvitationAddRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarInvitationAddRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarInvitationAddRecord> updateRow(
    _is.DatabaseSession session,
    CalendarInvitationAddRecord row, {
    _is.ColumnSelections<CalendarInvitationAddRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarInvitationAddRecord>(
      row,
      columns: columns?.call(CalendarInvitationAddRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarInvitationAddRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarInvitationAddRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<CalendarInvitationAddRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarInvitationAddRecord>(
      id,
      columnValues: columnValues(CalendarInvitationAddRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarInvitationAddRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationAddRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CalendarInvitationAddRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarInvitationAddRecord>(
      columnValues: columnValues(CalendarInvitationAddRecord.t.updateTable),
      where: where(CalendarInvitationAddRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarInvitationAddRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarInvitationAddRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarInvitationAddRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarInvitationAddRecord> rows, {
    _is.OrderByBuilder<CalendarInvitationAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarInvitationAddRecord>(
      rows,
      orderBy: orderBy?.call(CalendarInvitationAddRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarInvitationAddRecord].
  Future<CalendarInvitationAddRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarInvitationAddRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarInvitationAddRecord>(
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
  Future<List<CalendarInvitationAddRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable> where,
    _is.OrderByBuilder<CalendarInvitationAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationAddRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarInvitationAddRecord>(
      where: where(CalendarInvitationAddRecord.t),
      orderBy: orderBy?.call(CalendarInvitationAddRecord.t),
      orderByList: orderByList?.call(CalendarInvitationAddRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarInvitationAddRecord>(
      where: where?.call(CalendarInvitationAddRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarInvitationAddRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarInvitationAddRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarInvitationAddRecord>(
      where: where(CalendarInvitationAddRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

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

abstract class CalendarTimezoneActivationRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CalendarTimezoneActivationRecord._({
    this.id,
    required this.activeIanaRelease,
    required this.activeArtifactDigest,
    required this.activeCalculationProfile,
    required this.generation,
    required this.mode,
    this.pendingUpgradeId,
    this.candidateIanaRelease,
    this.candidateArtifactDigest,
    this.candidateCalculationProfile,
    required this.updatedAt,
  });

  factory CalendarTimezoneActivationRecord({
    int? id,
    required String activeIanaRelease,
    required String activeArtifactDigest,
    required int activeCalculationProfile,
    required int generation,
    required String mode,
    _is.UuidValue? pendingUpgradeId,
    String? candidateIanaRelease,
    String? candidateArtifactDigest,
    int? candidateCalculationProfile,
    required DateTime updatedAt,
  }) = _CalendarTimezoneActivationRecordImpl;

  factory CalendarTimezoneActivationRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarTimezoneActivationRecord(
      id: jsonSerialization['id'] as int?,
      activeIanaRelease: jsonSerialization['activeIanaRelease'] as String,
      activeArtifactDigest: jsonSerialization['activeArtifactDigest'] as String,
      activeCalculationProfile:
          jsonSerialization['activeCalculationProfile'] as int,
      generation: jsonSerialization['generation'] as int,
      mode: jsonSerialization['mode'] as String,
      pendingUpgradeId: jsonSerialization['pendingUpgradeId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['pendingUpgradeId'],
            ),
      candidateIanaRelease:
          jsonSerialization['candidateIanaRelease'] as String?,
      candidateArtifactDigest:
          jsonSerialization['candidateArtifactDigest'] as String?,
      candidateCalculationProfile:
          jsonSerialization['candidateCalculationProfile'] as int?,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = CalendarTimezoneActivationRecordTable();

  static const db = CalendarTimezoneActivationRecordRepository._();

  @override
  int? id;

  String activeIanaRelease;

  String activeArtifactDigest;

  int activeCalculationProfile;

  int generation;

  String mode;

  _is.UuidValue? pendingUpgradeId;

  String? candidateIanaRelease;

  String? candidateArtifactDigest;

  int? candidateCalculationProfile;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CalendarTimezoneActivationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarTimezoneActivationRecord copyWith({
    int? id,
    String? activeIanaRelease,
    String? activeArtifactDigest,
    int? activeCalculationProfile,
    int? generation,
    String? mode,
    _is.UuidValue? pendingUpgradeId = const _is.$UndefinedUuidValue(),
    String? candidateIanaRelease,
    String? candidateArtifactDigest,
    int? candidateCalculationProfile,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarTimezoneActivationRecord',
      if (id != null) 'id': id,
      'activeIanaRelease': activeIanaRelease,
      'activeArtifactDigest': activeArtifactDigest,
      'activeCalculationProfile': activeCalculationProfile,
      'generation': generation,
      'mode': mode,
      if (pendingUpgradeId != null)
        'pendingUpgradeId': pendingUpgradeId?.toJson(),
      if (candidateIanaRelease != null)
        'candidateIanaRelease': candidateIanaRelease,
      if (candidateArtifactDigest != null)
        'candidateArtifactDigest': candidateArtifactDigest,
      if (candidateCalculationProfile != null)
        'candidateCalculationProfile': candidateCalculationProfile,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarTimezoneActivationRecordInclude include() {
    return CalendarTimezoneActivationRecordInclude._();
  }

  static CalendarTimezoneActivationRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarTimezoneActivationRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTimezoneActivationRecordTable>? orderByList,
    CalendarTimezoneActivationRecordInclude? include,
  }) {
    return CalendarTimezoneActivationRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarTimezoneActivationRecord.t),
      orderByList: orderByList?.call(CalendarTimezoneActivationRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarTimezoneActivationRecordImpl
    extends CalendarTimezoneActivationRecord {
  _CalendarTimezoneActivationRecordImpl({
    int? id,
    required String activeIanaRelease,
    required String activeArtifactDigest,
    required int activeCalculationProfile,
    required int generation,
    required String mode,
    _is.UuidValue? pendingUpgradeId,
    String? candidateIanaRelease,
    String? candidateArtifactDigest,
    int? candidateCalculationProfile,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         activeIanaRelease: activeIanaRelease,
         activeArtifactDigest: activeArtifactDigest,
         activeCalculationProfile: activeCalculationProfile,
         generation: generation,
         mode: mode,
         pendingUpgradeId: pendingUpgradeId,
         candidateIanaRelease: candidateIanaRelease,
         candidateArtifactDigest: candidateArtifactDigest,
         candidateCalculationProfile: candidateCalculationProfile,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CalendarTimezoneActivationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarTimezoneActivationRecord copyWith({
    Object? id = _Undefined,
    String? activeIanaRelease,
    String? activeArtifactDigest,
    int? activeCalculationProfile,
    int? generation,
    String? mode,
    _is.UuidValue? pendingUpgradeId = const _is.$UndefinedUuidValue(),
    Object? candidateIanaRelease = _Undefined,
    Object? candidateArtifactDigest = _Undefined,
    Object? candidateCalculationProfile = _Undefined,
    DateTime? updatedAt,
  }) {
    return CalendarTimezoneActivationRecord(
      id: id is int? ? id : this.id,
      activeIanaRelease: activeIanaRelease ?? this.activeIanaRelease,
      activeArtifactDigest: activeArtifactDigest ?? this.activeArtifactDigest,
      activeCalculationProfile:
          activeCalculationProfile ?? this.activeCalculationProfile,
      generation: generation ?? this.generation,
      mode: mode ?? this.mode,
      pendingUpgradeId: pendingUpgradeId is _is.UndefinedSentinel
          ? this.pendingUpgradeId
          : pendingUpgradeId,
      candidateIanaRelease: candidateIanaRelease is String?
          ? candidateIanaRelease
          : this.candidateIanaRelease,
      candidateArtifactDigest: candidateArtifactDigest is String?
          ? candidateArtifactDigest
          : this.candidateArtifactDigest,
      candidateCalculationProfile: candidateCalculationProfile is int?
          ? candidateCalculationProfile
          : this.candidateCalculationProfile,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CalendarTimezoneActivationRecordUpdateTable
    extends _is.UpdateTable<CalendarTimezoneActivationRecordTable> {
  CalendarTimezoneActivationRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> activeIanaRelease(String value) =>
      _is.ColumnValue(
        table.activeIanaRelease,
        value,
      );

  _is.ColumnValue<String, String> activeArtifactDigest(String value) =>
      _is.ColumnValue(
        table.activeArtifactDigest,
        value,
      );

  _is.ColumnValue<int, int> activeCalculationProfile(int value) =>
      _is.ColumnValue(
        table.activeCalculationProfile,
        value,
      );

  _is.ColumnValue<int, int> generation(int value) => _is.ColumnValue(
    table.generation,
    value,
  );

  _is.ColumnValue<String, String> mode(String value) => _is.ColumnValue(
    table.mode,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> pendingUpgradeId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.pendingUpgradeId,
    value,
  );

  _is.ColumnValue<String, String> candidateIanaRelease(String? value) =>
      _is.ColumnValue(
        table.candidateIanaRelease,
        value,
      );

  _is.ColumnValue<String, String> candidateArtifactDigest(String? value) =>
      _is.ColumnValue(
        table.candidateArtifactDigest,
        value,
      );

  _is.ColumnValue<int, int> candidateCalculationProfile(int? value) =>
      _is.ColumnValue(
        table.candidateCalculationProfile,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class CalendarTimezoneActivationRecordTable extends _is.Table<int?> {
  CalendarTimezoneActivationRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_timezone_activation') {
    updateTable = CalendarTimezoneActivationRecordUpdateTable(this);
    activeIanaRelease = _is.ColumnString(
      'activeIanaRelease',
      this,
    );
    activeArtifactDigest = _is.ColumnString(
      'activeArtifactDigest',
      this,
    );
    activeCalculationProfile = _is.ColumnInt(
      'activeCalculationProfile',
      this,
    );
    generation = _is.ColumnInt(
      'generation',
      this,
    );
    mode = _is.ColumnString(
      'mode',
      this,
    );
    pendingUpgradeId = _is.ColumnUuid(
      'pendingUpgradeId',
      this,
    );
    candidateIanaRelease = _is.ColumnString(
      'candidateIanaRelease',
      this,
    );
    candidateArtifactDigest = _is.ColumnString(
      'candidateArtifactDigest',
      this,
    );
    candidateCalculationProfile = _is.ColumnInt(
      'candidateCalculationProfile',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final CalendarTimezoneActivationRecordUpdateTable updateTable;

  late final _is.ColumnString activeIanaRelease;

  late final _is.ColumnString activeArtifactDigest;

  late final _is.ColumnInt activeCalculationProfile;

  late final _is.ColumnInt generation;

  late final _is.ColumnString mode;

  late final _is.ColumnUuid pendingUpgradeId;

  late final _is.ColumnString candidateIanaRelease;

  late final _is.ColumnString candidateArtifactDigest;

  late final _is.ColumnInt candidateCalculationProfile;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    activeIanaRelease,
    activeArtifactDigest,
    activeCalculationProfile,
    generation,
    mode,
    pendingUpgradeId,
    candidateIanaRelease,
    candidateArtifactDigest,
    candidateCalculationProfile,
    updatedAt,
  ];
}

class CalendarTimezoneActivationRecordInclude extends _is.IncludeObject {
  CalendarTimezoneActivationRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CalendarTimezoneActivationRecord.t;
}

class CalendarTimezoneActivationRecordIncludeList extends _is.IncludeList {
  CalendarTimezoneActivationRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarTimezoneActivationRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CalendarTimezoneActivationRecord.t;
}

class CalendarTimezoneActivationRecordRepository {
  const CalendarTimezoneActivationRecordRepository._();

  /// Returns a list of [CalendarTimezoneActivationRecord]s matching the given query parameters.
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
  Future<List<CalendarTimezoneActivationRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarTimezoneActivationRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTimezoneActivationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarTimezoneActivationRecord>(
      where: where?.call(CalendarTimezoneActivationRecord.t),
      orderBy: orderBy?.call(CalendarTimezoneActivationRecord.t),
      orderByList: orderByList?.call(CalendarTimezoneActivationRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarTimezoneActivationRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarTimezoneActivationRecord.t`.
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
  _ida.Stream<List<CalendarTimezoneActivationRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarTimezoneActivationRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTimezoneActivationRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarTimezoneActivationRecord>(
      where: where?.call(CalendarTimezoneActivationRecord.t),
      orderBy: orderBy?.call(CalendarTimezoneActivationRecord.t),
      orderByList: orderByList?.call(CalendarTimezoneActivationRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarTimezoneActivationRecord] matching the given query parameters.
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
  Future<CalendarTimezoneActivationRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarTimezoneActivationRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTimezoneActivationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarTimezoneActivationRecord>(
      where: where?.call(CalendarTimezoneActivationRecord.t),
      orderBy: orderBy?.call(CalendarTimezoneActivationRecord.t),
      orderByList: orderByList?.call(CalendarTimezoneActivationRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarTimezoneActivationRecord] by its [id] or null if no such row exists.
  Future<CalendarTimezoneActivationRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarTimezoneActivationRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarTimezoneActivationRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarTimezoneActivationRecord]s will have their `id` fields set.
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
  Future<List<CalendarTimezoneActivationRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarTimezoneActivationRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarTimezoneActivationRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarTimezoneActivationRecord] and returns the inserted row.
  ///
  /// The returned [CalendarTimezoneActivationRecord] will have its `id` field set.
  Future<CalendarTimezoneActivationRecord> insertRow(
    _is.DatabaseSession session,
    CalendarTimezoneActivationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarTimezoneActivationRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarTimezoneActivationRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarTimezoneActivationRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarTimezoneActivationRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarTimezoneActivationRecord> rows, {
    required _is.ColumnSelections<CalendarTimezoneActivationRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarTimezoneActivationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarTimezoneActivationRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarTimezoneActivationRecord.t),
      updateColumns: updateColumns?.call(CalendarTimezoneActivationRecord.t),
      updateWhere: updateWhere?.call(CalendarTimezoneActivationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarTimezoneActivationRecord] and returns the resulting row.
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
  /// The returned [CalendarTimezoneActivationRecord] will have its `id` field set.
  Future<CalendarTimezoneActivationRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarTimezoneActivationRecord row, {
    required _is.ColumnSelections<CalendarTimezoneActivationRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarTimezoneActivationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarTimezoneActivationRecord>(
      row,
      conflictColumns: conflictColumns(CalendarTimezoneActivationRecord.t),
      updateColumns: updateColumns?.call(CalendarTimezoneActivationRecord.t),
      updateWhere: updateWhere?.call(CalendarTimezoneActivationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarTimezoneActivationRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarTimezoneActivationRecord>> update(
    _is.DatabaseSession session,
    List<CalendarTimezoneActivationRecord> rows, {
    _is.ColumnSelections<CalendarTimezoneActivationRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarTimezoneActivationRecord>(
      rows,
      columns: columns?.call(CalendarTimezoneActivationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarTimezoneActivationRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarTimezoneActivationRecord> updateRow(
    _is.DatabaseSession session,
    CalendarTimezoneActivationRecord row, {
    _is.ColumnSelections<CalendarTimezoneActivationRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarTimezoneActivationRecord>(
      row,
      columns: columns?.call(CalendarTimezoneActivationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarTimezoneActivationRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarTimezoneActivationRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<
      CalendarTimezoneActivationRecordUpdateTable
    >
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarTimezoneActivationRecord>(
      id,
      columnValues: columnValues(
        CalendarTimezoneActivationRecord.t.updateTable,
      ),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarTimezoneActivationRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarTimezoneActivationRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<
      CalendarTimezoneActivationRecordUpdateTable
    >
    columnValues,
    required _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarTimezoneActivationRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTimezoneActivationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarTimezoneActivationRecord>(
      columnValues: columnValues(
        CalendarTimezoneActivationRecord.t.updateTable,
      ),
      where: where(CalendarTimezoneActivationRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarTimezoneActivationRecord.t),
      orderByList: orderByList?.call(CalendarTimezoneActivationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarTimezoneActivationRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarTimezoneActivationRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarTimezoneActivationRecord> rows, {
    _is.OrderByBuilder<CalendarTimezoneActivationRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTimezoneActivationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarTimezoneActivationRecord>(
      rows,
      orderBy: orderBy?.call(CalendarTimezoneActivationRecord.t),
      orderByList: orderByList?.call(CalendarTimezoneActivationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarTimezoneActivationRecord].
  Future<CalendarTimezoneActivationRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarTimezoneActivationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarTimezoneActivationRecord>(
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
  Future<List<CalendarTimezoneActivationRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>
    where,
    _is.OrderByBuilder<CalendarTimezoneActivationRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarTimezoneActivationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarTimezoneActivationRecord>(
      where: where(CalendarTimezoneActivationRecord.t),
      orderBy: orderBy?.call(CalendarTimezoneActivationRecord.t),
      orderByList: orderByList?.call(CalendarTimezoneActivationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarTimezoneActivationRecord>(
      where: where?.call(CalendarTimezoneActivationRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarTimezoneActivationRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarTimezoneActivationRecordTable>
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarTimezoneActivationRecord>(
      where: where(CalendarTimezoneActivationRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

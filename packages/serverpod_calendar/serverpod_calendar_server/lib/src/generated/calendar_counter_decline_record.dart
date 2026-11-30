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

abstract class CalendarCounterDeclineRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarCounterDeclineRecord._({
    this.id,
    required this.scopeKey,
    required this.proposalId,
    required this.publicationId,
    required this.generation,
    required this.organizerAddress,
    required this.organizerAuthorityRef,
    required this.attendeeAddress,
    required this.routeRef,
    required this.payload,
    required this.payloadDigest,
    required this.stamp,
    _it5jr5tm.CalendarSchedulingDeliveryState? state,
    required this.createdAt,
    required this.expiresAt,
    required this.nextAttemptAt,
    int? attemptCount,
    this.leaseToken,
    this.leaseUntil,
    this.terminalAt,
    this.resultCode,
  }) : state = state ?? _it5jr5tm.CalendarSchedulingDeliveryState.pending,
       attemptCount = attemptCount ?? 0;

  factory CalendarCounterDeclineRecord({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue proposalId,
    required _is.UuidValue publicationId,
    required int generation,
    required String organizerAddress,
    required String organizerAuthorityRef,
    required String attendeeAddress,
    required String routeRef,
    required String payload,
    required String payloadDigest,
    required DateTime stamp,
    _it5jr5tm.CalendarSchedulingDeliveryState? state,
    required DateTime createdAt,
    required DateTime expiresAt,
    required DateTime nextAttemptAt,
    int? attemptCount,
    _is.UuidValue? leaseToken,
    DateTime? leaseUntil,
    DateTime? terminalAt,
    String? resultCode,
  }) = _CalendarCounterDeclineRecordImpl;

  factory CalendarCounterDeclineRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarCounterDeclineRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scopeKey: jsonSerialization['scopeKey'] as String,
      proposalId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['proposalId'],
      ),
      publicationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['publicationId'],
      ),
      generation: jsonSerialization['generation'] as int,
      organizerAddress: jsonSerialization['organizerAddress'] as String,
      organizerAuthorityRef:
          jsonSerialization['organizerAuthorityRef'] as String,
      attendeeAddress: jsonSerialization['attendeeAddress'] as String,
      routeRef: jsonSerialization['routeRef'] as String,
      payload: jsonSerialization['payload'] as String,
      payloadDigest: jsonSerialization['payloadDigest'] as String,
      stamp: _is.DateTimeJsonExtension.fromJson(jsonSerialization['stamp']),
      state: jsonSerialization['state'] == null
          ? null
          : _it5jr5tm.CalendarSchedulingDeliveryState.fromJson(
              (jsonSerialization['state'] as String),
            ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      nextAttemptAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['nextAttemptAt'],
      ),
      attemptCount: jsonSerialization['attemptCount'] as int?,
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

  static final t = CalendarCounterDeclineRecordTable();

  static const db = CalendarCounterDeclineRecordRepository._();

  @override
  _is.UuidValue? id;

  String scopeKey;

  _is.UuidValue proposalId;

  _is.UuidValue publicationId;

  int generation;

  String organizerAddress;

  String organizerAuthorityRef;

  String attendeeAddress;

  String routeRef;

  String payload;

  String payloadDigest;

  DateTime stamp;

  _it5jr5tm.CalendarSchedulingDeliveryState state;

  DateTime createdAt;

  DateTime expiresAt;

  DateTime nextAttemptAt;

  int attemptCount;

  _is.UuidValue? leaseToken;

  DateTime? leaseUntil;

  DateTime? terminalAt;

  String? resultCode;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarCounterDeclineRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarCounterDeclineRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? proposalId,
    _is.UuidValue? publicationId,
    int? generation,
    String? organizerAddress,
    String? organizerAuthorityRef,
    String? attendeeAddress,
    String? routeRef,
    String? payload,
    String? payloadDigest,
    DateTime? stamp,
    _it5jr5tm.CalendarSchedulingDeliveryState? state,
    DateTime? createdAt,
    DateTime? expiresAt,
    DateTime? nextAttemptAt,
    int? attemptCount,
    _is.UuidValue? leaseToken = const _is.$UndefinedUuidValue(),
    DateTime? leaseUntil = const _is.$UndefinedDateTime(),
    DateTime? terminalAt = const _is.$UndefinedDateTime(),
    String? resultCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarCounterDeclineRecord',
      if (id != null) 'id': id?.toJson(),
      'scopeKey': scopeKey,
      'proposalId': proposalId.toJson(),
      'publicationId': publicationId.toJson(),
      'generation': generation,
      'organizerAddress': organizerAddress,
      'organizerAuthorityRef': organizerAuthorityRef,
      'attendeeAddress': attendeeAddress,
      'routeRef': routeRef,
      'payload': payload,
      'payloadDigest': payloadDigest,
      'stamp': stamp.toJson(),
      'state': state.toJson(),
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'nextAttemptAt': nextAttemptAt.toJson(),
      'attemptCount': attemptCount,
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

  static CalendarCounterDeclineRecordInclude include() {
    return CalendarCounterDeclineRecordInclude._();
  }

  static CalendarCounterDeclineRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterDeclineRecordTable>? orderByList,
    CalendarCounterDeclineRecordInclude? include,
  }) {
    return CalendarCounterDeclineRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarCounterDeclineRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarCounterDeclineRecordImpl extends CalendarCounterDeclineRecord {
  _CalendarCounterDeclineRecordImpl({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue proposalId,
    required _is.UuidValue publicationId,
    required int generation,
    required String organizerAddress,
    required String organizerAuthorityRef,
    required String attendeeAddress,
    required String routeRef,
    required String payload,
    required String payloadDigest,
    required DateTime stamp,
    _it5jr5tm.CalendarSchedulingDeliveryState? state,
    required DateTime createdAt,
    required DateTime expiresAt,
    required DateTime nextAttemptAt,
    int? attemptCount,
    _is.UuidValue? leaseToken,
    DateTime? leaseUntil,
    DateTime? terminalAt,
    String? resultCode,
  }) : super._(
         id: id,
         scopeKey: scopeKey,
         proposalId: proposalId,
         publicationId: publicationId,
         generation: generation,
         organizerAddress: organizerAddress,
         organizerAuthorityRef: organizerAuthorityRef,
         attendeeAddress: attendeeAddress,
         routeRef: routeRef,
         payload: payload,
         payloadDigest: payloadDigest,
         stamp: stamp,
         state: state,
         createdAt: createdAt,
         expiresAt: expiresAt,
         nextAttemptAt: nextAttemptAt,
         attemptCount: attemptCount,
         leaseToken: leaseToken,
         leaseUntil: leaseUntil,
         terminalAt: terminalAt,
         resultCode: resultCode,
       );

  /// Returns a shallow copy of this [CalendarCounterDeclineRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarCounterDeclineRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? proposalId,
    _is.UuidValue? publicationId,
    int? generation,
    String? organizerAddress,
    String? organizerAuthorityRef,
    String? attendeeAddress,
    String? routeRef,
    String? payload,
    String? payloadDigest,
    DateTime? stamp,
    _it5jr5tm.CalendarSchedulingDeliveryState? state,
    DateTime? createdAt,
    DateTime? expiresAt,
    DateTime? nextAttemptAt,
    int? attemptCount,
    _is.UuidValue? leaseToken = const _is.$UndefinedUuidValue(),
    DateTime? leaseUntil = const _is.$UndefinedDateTime(),
    DateTime? terminalAt = const _is.$UndefinedDateTime(),
    Object? resultCode = _Undefined,
  }) {
    return CalendarCounterDeclineRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      scopeKey: scopeKey ?? this.scopeKey,
      proposalId: proposalId ?? this.proposalId,
      publicationId: publicationId ?? this.publicationId,
      generation: generation ?? this.generation,
      organizerAddress: organizerAddress ?? this.organizerAddress,
      organizerAuthorityRef:
          organizerAuthorityRef ?? this.organizerAuthorityRef,
      attendeeAddress: attendeeAddress ?? this.attendeeAddress,
      routeRef: routeRef ?? this.routeRef,
      payload: payload ?? this.payload,
      payloadDigest: payloadDigest ?? this.payloadDigest,
      stamp: stamp ?? this.stamp,
      state: state ?? this.state,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      attemptCount: attemptCount ?? this.attemptCount,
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

class CalendarCounterDeclineRecordUpdateTable
    extends _is.UpdateTable<CalendarCounterDeclineRecordTable> {
  CalendarCounterDeclineRecordUpdateTable(super.table);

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

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> publicationId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.publicationId,
    value,
  );

  _is.ColumnValue<int, int> generation(int value) => _is.ColumnValue(
    table.generation,
    value,
  );

  _is.ColumnValue<String, String> organizerAddress(String value) =>
      _is.ColumnValue(
        table.organizerAddress,
        value,
      );

  _is.ColumnValue<String, String> organizerAuthorityRef(String value) =>
      _is.ColumnValue(
        table.organizerAuthorityRef,
        value,
      );

  _is.ColumnValue<String, String> attendeeAddress(String value) =>
      _is.ColumnValue(
        table.attendeeAddress,
        value,
      );

  _is.ColumnValue<String, String> routeRef(String value) => _is.ColumnValue(
    table.routeRef,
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

  _is.ColumnValue<
    _it5jr5tm.CalendarSchedulingDeliveryState,
    _it5jr5tm.CalendarSchedulingDeliveryState
  >
  state(_it5jr5tm.CalendarSchedulingDeliveryState value) => _is.ColumnValue(
    table.state,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> nextAttemptAt(DateTime value) =>
      _is.ColumnValue(
        table.nextAttemptAt,
        value,
      );

  _is.ColumnValue<int, int> attemptCount(int value) => _is.ColumnValue(
    table.attemptCount,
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

class CalendarCounterDeclineRecordTable extends _is.Table<_is.UuidValue?> {
  CalendarCounterDeclineRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_counter_decline') {
    updateTable = CalendarCounterDeclineRecordUpdateTable(this);
    scopeKey = _is.ColumnString(
      'scopeKey',
      this,
    );
    proposalId = _is.ColumnUuid(
      'proposalId',
      this,
    );
    publicationId = _is.ColumnUuid(
      'publicationId',
      this,
    );
    generation = _is.ColumnInt(
      'generation',
      this,
    );
    organizerAddress = _is.ColumnString(
      'organizerAddress',
      this,
    );
    organizerAuthorityRef = _is.ColumnString(
      'organizerAuthorityRef',
      this,
    );
    attendeeAddress = _is.ColumnString(
      'attendeeAddress',
      this,
    );
    routeRef = _is.ColumnString(
      'routeRef',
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
    state = _is.ColumnEnum(
      'state',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    nextAttemptAt = _is.ColumnDateTime(
      'nextAttemptAt',
      this,
    );
    attemptCount = _is.ColumnInt(
      'attemptCount',
      this,
      hasDefault: true,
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

  late final CalendarCounterDeclineRecordUpdateTable updateTable;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnUuid proposalId;

  late final _is.ColumnUuid publicationId;

  late final _is.ColumnInt generation;

  late final _is.ColumnString organizerAddress;

  late final _is.ColumnString organizerAuthorityRef;

  late final _is.ColumnString attendeeAddress;

  late final _is.ColumnString routeRef;

  late final _is.ColumnString payload;

  late final _is.ColumnString payloadDigest;

  late final _is.ColumnDateTime stamp;

  late final _is.ColumnEnum<_it5jr5tm.CalendarSchedulingDeliveryState> state;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime nextAttemptAt;

  late final _is.ColumnInt attemptCount;

  late final _is.ColumnUuid leaseToken;

  late final _is.ColumnDateTime leaseUntil;

  late final _is.ColumnDateTime terminalAt;

  late final _is.ColumnString resultCode;

  @override
  List<_is.Column> get columns => [
    id,
    scopeKey,
    proposalId,
    publicationId,
    generation,
    organizerAddress,
    organizerAuthorityRef,
    attendeeAddress,
    routeRef,
    payload,
    payloadDigest,
    stamp,
    state,
    createdAt,
    expiresAt,
    nextAttemptAt,
    attemptCount,
    leaseToken,
    leaseUntil,
    terminalAt,
    resultCode,
  ];
}

class CalendarCounterDeclineRecordInclude extends _is.IncludeObject {
  CalendarCounterDeclineRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarCounterDeclineRecord.t;
}

class CalendarCounterDeclineRecordIncludeList extends _is.IncludeList {
  CalendarCounterDeclineRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarCounterDeclineRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarCounterDeclineRecord.t;
}

class CalendarCounterDeclineRecordRepository {
  const CalendarCounterDeclineRecordRepository._();

  /// Returns a list of [CalendarCounterDeclineRecord]s matching the given query parameters.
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
  Future<List<CalendarCounterDeclineRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterDeclineRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarCounterDeclineRecord>(
      where: where?.call(CalendarCounterDeclineRecord.t),
      orderBy: orderBy?.call(CalendarCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarCounterDeclineRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarCounterDeclineRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarCounterDeclineRecord.t`.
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
  _ida.Stream<List<CalendarCounterDeclineRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterDeclineRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarCounterDeclineRecord>(
      where: where?.call(CalendarCounterDeclineRecord.t),
      orderBy: orderBy?.call(CalendarCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarCounterDeclineRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarCounterDeclineRecord] matching the given query parameters.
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
  Future<CalendarCounterDeclineRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterDeclineRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarCounterDeclineRecord>(
      where: where?.call(CalendarCounterDeclineRecord.t),
      orderBy: orderBy?.call(CalendarCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarCounterDeclineRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarCounterDeclineRecord] by its [id] or null if no such row exists.
  Future<CalendarCounterDeclineRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarCounterDeclineRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarCounterDeclineRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarCounterDeclineRecord]s will have their `id` fields set.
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
  Future<List<CalendarCounterDeclineRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarCounterDeclineRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarCounterDeclineRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarCounterDeclineRecord] and returns the inserted row.
  ///
  /// The returned [CalendarCounterDeclineRecord] will have its `id` field set.
  Future<CalendarCounterDeclineRecord> insertRow(
    _is.DatabaseSession session,
    CalendarCounterDeclineRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarCounterDeclineRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarCounterDeclineRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarCounterDeclineRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterDeclineRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarCounterDeclineRecord> rows, {
    required _is.ColumnSelections<CalendarCounterDeclineRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarCounterDeclineRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarCounterDeclineRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarCounterDeclineRecord.t),
      updateColumns: updateColumns?.call(CalendarCounterDeclineRecord.t),
      updateWhere: updateWhere?.call(CalendarCounterDeclineRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarCounterDeclineRecord] and returns the resulting row.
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
  /// The returned [CalendarCounterDeclineRecord] will have its `id` field set.
  Future<CalendarCounterDeclineRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarCounterDeclineRecord row, {
    required _is.ColumnSelections<CalendarCounterDeclineRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarCounterDeclineRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarCounterDeclineRecord>(
      row,
      conflictColumns: conflictColumns(CalendarCounterDeclineRecord.t),
      updateColumns: updateColumns?.call(CalendarCounterDeclineRecord.t),
      updateWhere: updateWhere?.call(CalendarCounterDeclineRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarCounterDeclineRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterDeclineRecord>> update(
    _is.DatabaseSession session,
    List<CalendarCounterDeclineRecord> rows, {
    _is.ColumnSelections<CalendarCounterDeclineRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarCounterDeclineRecord>(
      rows,
      columns: columns?.call(CalendarCounterDeclineRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarCounterDeclineRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarCounterDeclineRecord> updateRow(
    _is.DatabaseSession session,
    CalendarCounterDeclineRecord row, {
    _is.ColumnSelections<CalendarCounterDeclineRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarCounterDeclineRecord>(
      row,
      columns: columns?.call(CalendarCounterDeclineRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarCounterDeclineRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarCounterDeclineRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<CalendarCounterDeclineRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarCounterDeclineRecord>(
      id,
      columnValues: columnValues(CalendarCounterDeclineRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarCounterDeclineRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterDeclineRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CalendarCounterDeclineRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterDeclineRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarCounterDeclineRecord>(
      columnValues: columnValues(CalendarCounterDeclineRecord.t.updateTable),
      where: where(CalendarCounterDeclineRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarCounterDeclineRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarCounterDeclineRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarCounterDeclineRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarCounterDeclineRecord> rows, {
    _is.OrderByBuilder<CalendarCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterDeclineRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarCounterDeclineRecord>(
      rows,
      orderBy: orderBy?.call(CalendarCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarCounterDeclineRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarCounterDeclineRecord].
  Future<CalendarCounterDeclineRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarCounterDeclineRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarCounterDeclineRecord>(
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
  Future<List<CalendarCounterDeclineRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>
    where,
    _is.OrderByBuilder<CalendarCounterDeclineRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterDeclineRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarCounterDeclineRecord>(
      where: where(CalendarCounterDeclineRecord.t),
      orderBy: orderBy?.call(CalendarCounterDeclineRecord.t),
      orderByList: orderByList?.call(CalendarCounterDeclineRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarCounterDeclineRecord>(
      where: where?.call(CalendarCounterDeclineRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarCounterDeclineRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarCounterDeclineRecordTable>
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarCounterDeclineRecord>(
      where: where(CalendarCounterDeclineRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

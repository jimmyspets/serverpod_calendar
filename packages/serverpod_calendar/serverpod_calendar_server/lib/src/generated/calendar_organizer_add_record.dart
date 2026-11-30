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

abstract class CalendarOrganizerAddRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarOrganizerAddRecord._({
    this.id,
    required this.scopeKey,
    required this.meetingId,
    required this.basisId,
    this.absorbedId,
    this.absorbedAt,
    required this.generation,
    required this.commandId,
    required this.actorId,
    required this.expectedRevision,
    required this.eventRevision,
    required this.eventUpdatedAt,
    required this.original,
    required this.originalKey,
    required this.sequence,
    required this.stamp,
    required this.payload,
    required this.payloadDigest,
    required this.basisDigest,
    required this.routeDigest,
    required this.createdAt,
    required this.expiresAt,
  });

  factory CalendarOrganizerAddRecord({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue meetingId,
    required _is.UuidValue basisId,
    _is.UuidValue? absorbedId,
    DateTime? absorbedAt,
    required int generation,
    required _is.UuidValue commandId,
    required String actorId,
    required int expectedRevision,
    required int eventRevision,
    required DateTime eventUpdatedAt,
    required _ieswiaty.CalendarEventTiming original,
    required String originalKey,
    required int sequence,
    required DateTime stamp,
    required String payload,
    required String payloadDigest,
    required String basisDigest,
    required String routeDigest,
    required DateTime createdAt,
    required DateTime expiresAt,
  }) = _CalendarOrganizerAddRecordImpl;

  factory CalendarOrganizerAddRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarOrganizerAddRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scopeKey: jsonSerialization['scopeKey'] as String,
      meetingId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['meetingId'],
      ),
      basisId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['basisId'],
      ),
      absorbedId: jsonSerialization['absorbedId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['absorbedId'],
            ),
      absorbedAt: jsonSerialization['absorbedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['absorbedAt']),
      generation: jsonSerialization['generation'] as int,
      commandId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['commandId'],
      ),
      actorId: jsonSerialization['actorId'] as String,
      expectedRevision: jsonSerialization['expectedRevision'] as int,
      eventRevision: jsonSerialization['eventRevision'] as int,
      eventUpdatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['eventUpdatedAt'],
      ),
      original: _ix00hwbf.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
        jsonSerialization['original'],
      ),
      originalKey: jsonSerialization['originalKey'] as String,
      sequence: jsonSerialization['sequence'] as int,
      stamp: _is.DateTimeJsonExtension.fromJson(jsonSerialization['stamp']),
      payload: jsonSerialization['payload'] as String,
      payloadDigest: jsonSerialization['payloadDigest'] as String,
      basisDigest: jsonSerialization['basisDigest'] as String,
      routeDigest: jsonSerialization['routeDigest'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  static final t = CalendarOrganizerAddRecordTable();

  static const db = CalendarOrganizerAddRecordRepository._();

  @override
  _is.UuidValue? id;

  String scopeKey;

  _is.UuidValue meetingId;

  _is.UuidValue basisId;

  _is.UuidValue? absorbedId;

  DateTime? absorbedAt;

  int generation;

  _is.UuidValue commandId;

  String actorId;

  int expectedRevision;

  int eventRevision;

  DateTime eventUpdatedAt;

  _ieswiaty.CalendarEventTiming original;

  String originalKey;

  int sequence;

  DateTime stamp;

  String payload;

  String payloadDigest;

  String basisDigest;

  String routeDigest;

  DateTime createdAt;

  DateTime expiresAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarOrganizerAddRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarOrganizerAddRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? meetingId,
    _is.UuidValue? basisId,
    _is.UuidValue? absorbedId = const _is.$UndefinedUuidValue(),
    DateTime? absorbedAt = const _is.$UndefinedDateTime(),
    int? generation,
    _is.UuidValue? commandId,
    String? actorId,
    int? expectedRevision,
    int? eventRevision,
    DateTime? eventUpdatedAt,
    _ieswiaty.CalendarEventTiming? original,
    String? originalKey,
    int? sequence,
    DateTime? stamp,
    String? payload,
    String? payloadDigest,
    String? basisDigest,
    String? routeDigest,
    DateTime? createdAt,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarOrganizerAddRecord',
      if (id != null) 'id': id?.toJson(),
      'scopeKey': scopeKey,
      'meetingId': meetingId.toJson(),
      'basisId': basisId.toJson(),
      if (absorbedId != null) 'absorbedId': absorbedId?.toJson(),
      if (absorbedAt != null) 'absorbedAt': absorbedAt?.toJson(),
      'generation': generation,
      'commandId': commandId.toJson(),
      'actorId': actorId,
      'expectedRevision': expectedRevision,
      'eventRevision': eventRevision,
      'eventUpdatedAt': eventUpdatedAt.toJson(),
      'original': original.toJson(),
      'originalKey': originalKey,
      'sequence': sequence,
      'stamp': stamp.toJson(),
      'payload': payload,
      'payloadDigest': payloadDigest,
      'basisDigest': basisDigest,
      'routeDigest': routeDigest,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarOrganizerAddRecordInclude include() {
    return CalendarOrganizerAddRecordInclude._();
  }

  static CalendarOrganizerAddRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarOrganizerAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddRecordTable>? orderByList,
    CalendarOrganizerAddRecordInclude? include,
  }) {
    return CalendarOrganizerAddRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarOrganizerAddRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarOrganizerAddRecordImpl extends CalendarOrganizerAddRecord {
  _CalendarOrganizerAddRecordImpl({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue meetingId,
    required _is.UuidValue basisId,
    _is.UuidValue? absorbedId,
    DateTime? absorbedAt,
    required int generation,
    required _is.UuidValue commandId,
    required String actorId,
    required int expectedRevision,
    required int eventRevision,
    required DateTime eventUpdatedAt,
    required _ieswiaty.CalendarEventTiming original,
    required String originalKey,
    required int sequence,
    required DateTime stamp,
    required String payload,
    required String payloadDigest,
    required String basisDigest,
    required String routeDigest,
    required DateTime createdAt,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         scopeKey: scopeKey,
         meetingId: meetingId,
         basisId: basisId,
         absorbedId: absorbedId,
         absorbedAt: absorbedAt,
         generation: generation,
         commandId: commandId,
         actorId: actorId,
         expectedRevision: expectedRevision,
         eventRevision: eventRevision,
         eventUpdatedAt: eventUpdatedAt,
         original: original,
         originalKey: originalKey,
         sequence: sequence,
         stamp: stamp,
         payload: payload,
         payloadDigest: payloadDigest,
         basisDigest: basisDigest,
         routeDigest: routeDigest,
         createdAt: createdAt,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [CalendarOrganizerAddRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarOrganizerAddRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? meetingId,
    _is.UuidValue? basisId,
    _is.UuidValue? absorbedId = const _is.$UndefinedUuidValue(),
    DateTime? absorbedAt = const _is.$UndefinedDateTime(),
    int? generation,
    _is.UuidValue? commandId,
    String? actorId,
    int? expectedRevision,
    int? eventRevision,
    DateTime? eventUpdatedAt,
    _ieswiaty.CalendarEventTiming? original,
    String? originalKey,
    int? sequence,
    DateTime? stamp,
    String? payload,
    String? payloadDigest,
    String? basisDigest,
    String? routeDigest,
    DateTime? createdAt,
    DateTime? expiresAt,
  }) {
    return CalendarOrganizerAddRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      scopeKey: scopeKey ?? this.scopeKey,
      meetingId: meetingId ?? this.meetingId,
      basisId: basisId ?? this.basisId,
      absorbedId: absorbedId is _is.UndefinedSentinel
          ? this.absorbedId
          : absorbedId,
      absorbedAt: absorbedAt is _is.UndefinedSentinel
          ? this.absorbedAt
          : absorbedAt,
      generation: generation ?? this.generation,
      commandId: commandId ?? this.commandId,
      actorId: actorId ?? this.actorId,
      expectedRevision: expectedRevision ?? this.expectedRevision,
      eventRevision: eventRevision ?? this.eventRevision,
      eventUpdatedAt: eventUpdatedAt ?? this.eventUpdatedAt,
      original: original ?? this.original.copyWith(),
      originalKey: originalKey ?? this.originalKey,
      sequence: sequence ?? this.sequence,
      stamp: stamp ?? this.stamp,
      payload: payload ?? this.payload,
      payloadDigest: payloadDigest ?? this.payloadDigest,
      basisDigest: basisDigest ?? this.basisDigest,
      routeDigest: routeDigest ?? this.routeDigest,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}

class CalendarOrganizerAddRecordUpdateTable
    extends _is.UpdateTable<CalendarOrganizerAddRecordTable> {
  CalendarOrganizerAddRecordUpdateTable(super.table);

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

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> basisId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.basisId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> absorbedId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.absorbedId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> absorbedAt(DateTime? value) =>
      _is.ColumnValue(
        table.absorbedAt,
        value,
      );

  _is.ColumnValue<int, int> generation(int value) => _is.ColumnValue(
    table.generation,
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

  _is.ColumnValue<int, int> expectedRevision(int value) => _is.ColumnValue(
    table.expectedRevision,
    value,
  );

  _is.ColumnValue<int, int> eventRevision(int value) => _is.ColumnValue(
    table.eventRevision,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> eventUpdatedAt(DateTime value) =>
      _is.ColumnValue(
        table.eventUpdatedAt,
        value,
      );

  _is.ColumnValue<_ieswiaty.CalendarEventTiming, _ieswiaty.CalendarEventTiming>
  original(_ieswiaty.CalendarEventTiming value) => _is.ColumnValue(
    table.original,
    value,
  );

  _is.ColumnValue<String, String> originalKey(String value) => _is.ColumnValue(
    table.originalKey,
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

  _is.ColumnValue<String, String> payload(String value) => _is.ColumnValue(
    table.payload,
    value,
  );

  _is.ColumnValue<String, String> payloadDigest(String value) =>
      _is.ColumnValue(
        table.payloadDigest,
        value,
      );

  _is.ColumnValue<String, String> basisDigest(String value) => _is.ColumnValue(
    table.basisDigest,
    value,
  );

  _is.ColumnValue<String, String> routeDigest(String value) => _is.ColumnValue(
    table.routeDigest,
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
}

class CalendarOrganizerAddRecordTable extends _is.Table<_is.UuidValue?> {
  CalendarOrganizerAddRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_organizer_add') {
    updateTable = CalendarOrganizerAddRecordUpdateTable(this);
    scopeKey = _is.ColumnString(
      'scopeKey',
      this,
    );
    meetingId = _is.ColumnUuid(
      'meetingId',
      this,
    );
    basisId = _is.ColumnUuid(
      'basisId',
      this,
    );
    absorbedId = _is.ColumnUuid(
      'absorbedId',
      this,
    );
    absorbedAt = _is.ColumnDateTime(
      'absorbedAt',
      this,
    );
    generation = _is.ColumnInt(
      'generation',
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
    expectedRevision = _is.ColumnInt(
      'expectedRevision',
      this,
    );
    eventRevision = _is.ColumnInt(
      'eventRevision',
      this,
    );
    eventUpdatedAt = _is.ColumnDateTime(
      'eventUpdatedAt',
      this,
    );
    original = _is.ColumnSerializable<_ieswiaty.CalendarEventTiming>(
      'original',
      this,
    );
    originalKey = _is.ColumnString(
      'originalKey',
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
    payload = _is.ColumnString(
      'payload',
      this,
    );
    payloadDigest = _is.ColumnString(
      'payloadDigest',
      this,
    );
    basisDigest = _is.ColumnString(
      'basisDigest',
      this,
    );
    routeDigest = _is.ColumnString(
      'routeDigest',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
  }

  late final CalendarOrganizerAddRecordUpdateTable updateTable;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnUuid meetingId;

  late final _is.ColumnUuid basisId;

  late final _is.ColumnUuid absorbedId;

  late final _is.ColumnDateTime absorbedAt;

  late final _is.ColumnInt generation;

  late final _is.ColumnUuid commandId;

  late final _is.ColumnString actorId;

  late final _is.ColumnInt expectedRevision;

  late final _is.ColumnInt eventRevision;

  late final _is.ColumnDateTime eventUpdatedAt;

  late final _is.ColumnSerializable<_ieswiaty.CalendarEventTiming> original;

  late final _is.ColumnString originalKey;

  late final _is.ColumnInt sequence;

  late final _is.ColumnDateTime stamp;

  late final _is.ColumnString payload;

  late final _is.ColumnString payloadDigest;

  late final _is.ColumnString basisDigest;

  late final _is.ColumnString routeDigest;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime expiresAt;

  @override
  List<_is.Column> get columns => [
    id,
    scopeKey,
    meetingId,
    basisId,
    absorbedId,
    absorbedAt,
    generation,
    commandId,
    actorId,
    expectedRevision,
    eventRevision,
    eventUpdatedAt,
    original,
    originalKey,
    sequence,
    stamp,
    payload,
    payloadDigest,
    basisDigest,
    routeDigest,
    createdAt,
    expiresAt,
  ];
}

class CalendarOrganizerAddRecordInclude extends _is.IncludeObject {
  CalendarOrganizerAddRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarOrganizerAddRecord.t;
}

class CalendarOrganizerAddRecordIncludeList extends _is.IncludeList {
  CalendarOrganizerAddRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarOrganizerAddRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarOrganizerAddRecord.t;
}

class CalendarOrganizerAddRecordRepository {
  const CalendarOrganizerAddRecordRepository._();

  /// Returns a list of [CalendarOrganizerAddRecord]s matching the given query parameters.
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
  Future<List<CalendarOrganizerAddRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarOrganizerAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarOrganizerAddRecord>(
      where: where?.call(CalendarOrganizerAddRecord.t),
      orderBy: orderBy?.call(CalendarOrganizerAddRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarOrganizerAddRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarOrganizerAddRecord.t`.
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
  _ida.Stream<List<CalendarOrganizerAddRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarOrganizerAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarOrganizerAddRecord>(
      where: where?.call(CalendarOrganizerAddRecord.t),
      orderBy: orderBy?.call(CalendarOrganizerAddRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarOrganizerAddRecord] matching the given query parameters.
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
  Future<CalendarOrganizerAddRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarOrganizerAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarOrganizerAddRecord>(
      where: where?.call(CalendarOrganizerAddRecord.t),
      orderBy: orderBy?.call(CalendarOrganizerAddRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarOrganizerAddRecord] by its [id] or null if no such row exists.
  Future<CalendarOrganizerAddRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarOrganizerAddRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarOrganizerAddRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarOrganizerAddRecord]s will have their `id` fields set.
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
  Future<List<CalendarOrganizerAddRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarOrganizerAddRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarOrganizerAddRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarOrganizerAddRecord] and returns the inserted row.
  ///
  /// The returned [CalendarOrganizerAddRecord] will have its `id` field set.
  Future<CalendarOrganizerAddRecord> insertRow(
    _is.DatabaseSession session,
    CalendarOrganizerAddRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarOrganizerAddRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarOrganizerAddRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarOrganizerAddRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarOrganizerAddRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarOrganizerAddRecord> rows, {
    required _is.ColumnSelections<CalendarOrganizerAddRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarOrganizerAddRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarOrganizerAddRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarOrganizerAddRecord.t),
      updateColumns: updateColumns?.call(CalendarOrganizerAddRecord.t),
      updateWhere: updateWhere?.call(CalendarOrganizerAddRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarOrganizerAddRecord] and returns the resulting row.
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
  /// The returned [CalendarOrganizerAddRecord] will have its `id` field set.
  Future<CalendarOrganizerAddRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarOrganizerAddRecord row, {
    required _is.ColumnSelections<CalendarOrganizerAddRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarOrganizerAddRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarOrganizerAddRecord>(
      row,
      conflictColumns: conflictColumns(CalendarOrganizerAddRecord.t),
      updateColumns: updateColumns?.call(CalendarOrganizerAddRecord.t),
      updateWhere: updateWhere?.call(CalendarOrganizerAddRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarOrganizerAddRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarOrganizerAddRecord>> update(
    _is.DatabaseSession session,
    List<CalendarOrganizerAddRecord> rows, {
    _is.ColumnSelections<CalendarOrganizerAddRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarOrganizerAddRecord>(
      rows,
      columns: columns?.call(CalendarOrganizerAddRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarOrganizerAddRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarOrganizerAddRecord> updateRow(
    _is.DatabaseSession session,
    CalendarOrganizerAddRecord row, {
    _is.ColumnSelections<CalendarOrganizerAddRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarOrganizerAddRecord>(
      row,
      columns: columns?.call(CalendarOrganizerAddRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarOrganizerAddRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarOrganizerAddRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<CalendarOrganizerAddRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarOrganizerAddRecord>(
      id,
      columnValues: columnValues(CalendarOrganizerAddRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarOrganizerAddRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarOrganizerAddRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CalendarOrganizerAddRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarOrganizerAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarOrganizerAddRecord>(
      columnValues: columnValues(CalendarOrganizerAddRecord.t.updateTable),
      where: where(CalendarOrganizerAddRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarOrganizerAddRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarOrganizerAddRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarOrganizerAddRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarOrganizerAddRecord> rows, {
    _is.OrderByBuilder<CalendarOrganizerAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarOrganizerAddRecord>(
      rows,
      orderBy: orderBy?.call(CalendarOrganizerAddRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarOrganizerAddRecord].
  Future<CalendarOrganizerAddRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarOrganizerAddRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarOrganizerAddRecord>(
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
  Future<List<CalendarOrganizerAddRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable> where,
    _is.OrderByBuilder<CalendarOrganizerAddRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarOrganizerAddRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarOrganizerAddRecord>(
      where: where(CalendarOrganizerAddRecord.t),
      orderBy: orderBy?.call(CalendarOrganizerAddRecord.t),
      orderByList: orderByList?.call(CalendarOrganizerAddRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarOrganizerAddRecord>(
      where: where?.call(CalendarOrganizerAddRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarOrganizerAddRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarOrganizerAddRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarOrganizerAddRecord>(
      where: where(CalendarOrganizerAddRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

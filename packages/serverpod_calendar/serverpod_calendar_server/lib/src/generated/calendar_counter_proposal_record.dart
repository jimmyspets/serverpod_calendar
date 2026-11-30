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

import 'calendar_event_counter_disposition.dart' as _imuicpsh;
import 'calendar_event_timing.dart' as _ieswiaty;

abstract class CalendarCounterProposalRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarCounterProposalRecord._({
    this.id,
    required this.scopeKey,
    required this.meetingId,
    required this.publicationId,
    required this.generation,
    required this.attendeeAddress,
    required this.originReference,
    required this.source,
    required this.sourceDigest,
    this.sourceSequence,
    required this.sourceStamp,
    this.originalStart,
    required this.timing,
    required this.receivedAt,
    required this.expiresAt,
    _imuicpsh.CalendarEventCounterDisposition? disposition,
    this.resolvedAt,
    this.commandId,
    this.actorId,
    this.commandDigest,
    this.decisionId,
    this.resultEventRevision,
    this.resultPublicationId,
    this.declineId,
  }) : disposition =
           disposition ?? _imuicpsh.CalendarEventCounterDisposition.pending;

  factory CalendarCounterProposalRecord({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue meetingId,
    required _is.UuidValue publicationId,
    required int generation,
    required String attendeeAddress,
    required String originReference,
    required String source,
    required String sourceDigest,
    int? sourceSequence,
    required DateTime sourceStamp,
    _ieswiaty.CalendarEventTiming? originalStart,
    required _ieswiaty.CalendarEventTiming timing,
    required DateTime receivedAt,
    required DateTime expiresAt,
    _imuicpsh.CalendarEventCounterDisposition? disposition,
    DateTime? resolvedAt,
    _is.UuidValue? commandId,
    String? actorId,
    String? commandDigest,
    _is.UuidValue? decisionId,
    int? resultEventRevision,
    _is.UuidValue? resultPublicationId,
    _is.UuidValue? declineId,
  }) = _CalendarCounterProposalRecordImpl;

  factory CalendarCounterProposalRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarCounterProposalRecord(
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
      generation: jsonSerialization['generation'] as int,
      attendeeAddress: jsonSerialization['attendeeAddress'] as String,
      originReference: jsonSerialization['originReference'] as String,
      source: jsonSerialization['source'] as String,
      sourceDigest: jsonSerialization['sourceDigest'] as String,
      sourceSequence: jsonSerialization['sourceSequence'] as int?,
      sourceStamp: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['sourceStamp'],
      ),
      originalStart: jsonSerialization['originalStart'] == null
          ? null
          : _ix00hwbf.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
              jsonSerialization['originalStart'],
            ),
      timing: _ix00hwbf.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
        jsonSerialization['timing'],
      ),
      receivedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      disposition: jsonSerialization['disposition'] == null
          ? null
          : _imuicpsh.CalendarEventCounterDisposition.fromJson(
              (jsonSerialization['disposition'] as String),
            ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
      commandId: jsonSerialization['commandId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['commandId']),
      actorId: jsonSerialization['actorId'] as String?,
      commandDigest: jsonSerialization['commandDigest'] as String?,
      decisionId: jsonSerialization['decisionId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['decisionId'],
            ),
      resultEventRevision: jsonSerialization['resultEventRevision'] as int?,
      resultPublicationId: jsonSerialization['resultPublicationId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['resultPublicationId'],
            ),
      declineId: jsonSerialization['declineId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['declineId']),
    );
  }

  static final t = CalendarCounterProposalRecordTable();

  static const db = CalendarCounterProposalRecordRepository._();

  @override
  _is.UuidValue? id;

  String scopeKey;

  _is.UuidValue meetingId;

  _is.UuidValue publicationId;

  int generation;

  String attendeeAddress;

  String originReference;

  String source;

  String sourceDigest;

  int? sourceSequence;

  DateTime sourceStamp;

  _ieswiaty.CalendarEventTiming? originalStart;

  _ieswiaty.CalendarEventTiming timing;

  DateTime receivedAt;

  DateTime expiresAt;

  _imuicpsh.CalendarEventCounterDisposition disposition;

  DateTime? resolvedAt;

  _is.UuidValue? commandId;

  String? actorId;

  String? commandDigest;

  _is.UuidValue? decisionId;

  int? resultEventRevision;

  _is.UuidValue? resultPublicationId;

  _is.UuidValue? declineId;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarCounterProposalRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarCounterProposalRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? meetingId,
    _is.UuidValue? publicationId,
    int? generation,
    String? attendeeAddress,
    String? originReference,
    String? source,
    String? sourceDigest,
    int? sourceSequence,
    DateTime? sourceStamp,
    _ieswiaty.CalendarEventTiming? originalStart =
        const _UndefinedCalendarCounterProposalRecord$originalStart(),
    _ieswiaty.CalendarEventTiming? timing,
    DateTime? receivedAt,
    DateTime? expiresAt,
    _imuicpsh.CalendarEventCounterDisposition? disposition,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    _is.UuidValue? commandId = const _is.$UndefinedUuidValue(),
    String? actorId,
    String? commandDigest,
    _is.UuidValue? decisionId = const _is.$UndefinedUuidValue(),
    int? resultEventRevision,
    _is.UuidValue? resultPublicationId = const _is.$UndefinedUuidValue(),
    _is.UuidValue? declineId = const _is.$UndefinedUuidValue(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarCounterProposalRecord',
      if (id != null) 'id': id?.toJson(),
      'scopeKey': scopeKey,
      'meetingId': meetingId.toJson(),
      'publicationId': publicationId.toJson(),
      'generation': generation,
      'attendeeAddress': attendeeAddress,
      'originReference': originReference,
      'source': source,
      'sourceDigest': sourceDigest,
      if (sourceSequence != null) 'sourceSequence': sourceSequence,
      'sourceStamp': sourceStamp.toJson(),
      if (originalStart != null) 'originalStart': originalStart?.toJson(),
      'timing': timing.toJson(),
      'receivedAt': receivedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'disposition': disposition.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (commandId != null) 'commandId': commandId?.toJson(),
      if (actorId != null) 'actorId': actorId,
      if (commandDigest != null) 'commandDigest': commandDigest,
      if (decisionId != null) 'decisionId': decisionId?.toJson(),
      if (resultEventRevision != null)
        'resultEventRevision': resultEventRevision,
      if (resultPublicationId != null)
        'resultPublicationId': resultPublicationId?.toJson(),
      if (declineId != null) 'declineId': declineId?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarCounterProposalRecordInclude include() {
    return CalendarCounterProposalRecordInclude._();
  }

  static CalendarCounterProposalRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterProposalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterProposalRecordTable>? orderByList,
    CalendarCounterProposalRecordInclude? include,
  }) {
    return CalendarCounterProposalRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarCounterProposalRecord.t),
      orderByList: orderByList?.call(CalendarCounterProposalRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedCalendarCounterProposalRecord$originalStart
    extends _is.UndefinedSentinel
    implements _ieswiaty.CalendarEventTiming {
  const _UndefinedCalendarCounterProposalRecord$originalStart();
}

class _CalendarCounterProposalRecordImpl extends CalendarCounterProposalRecord {
  _CalendarCounterProposalRecordImpl({
    _is.UuidValue? id,
    required String scopeKey,
    required _is.UuidValue meetingId,
    required _is.UuidValue publicationId,
    required int generation,
    required String attendeeAddress,
    required String originReference,
    required String source,
    required String sourceDigest,
    int? sourceSequence,
    required DateTime sourceStamp,
    _ieswiaty.CalendarEventTiming? originalStart,
    required _ieswiaty.CalendarEventTiming timing,
    required DateTime receivedAt,
    required DateTime expiresAt,
    _imuicpsh.CalendarEventCounterDisposition? disposition,
    DateTime? resolvedAt,
    _is.UuidValue? commandId,
    String? actorId,
    String? commandDigest,
    _is.UuidValue? decisionId,
    int? resultEventRevision,
    _is.UuidValue? resultPublicationId,
    _is.UuidValue? declineId,
  }) : super._(
         id: id,
         scopeKey: scopeKey,
         meetingId: meetingId,
         publicationId: publicationId,
         generation: generation,
         attendeeAddress: attendeeAddress,
         originReference: originReference,
         source: source,
         sourceDigest: sourceDigest,
         sourceSequence: sourceSequence,
         sourceStamp: sourceStamp,
         originalStart: originalStart,
         timing: timing,
         receivedAt: receivedAt,
         expiresAt: expiresAt,
         disposition: disposition,
         resolvedAt: resolvedAt,
         commandId: commandId,
         actorId: actorId,
         commandDigest: commandDigest,
         decisionId: decisionId,
         resultEventRevision: resultEventRevision,
         resultPublicationId: resultPublicationId,
         declineId: declineId,
       );

  /// Returns a shallow copy of this [CalendarCounterProposalRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarCounterProposalRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    _is.UuidValue? meetingId,
    _is.UuidValue? publicationId,
    int? generation,
    String? attendeeAddress,
    String? originReference,
    String? source,
    String? sourceDigest,
    Object? sourceSequence = _Undefined,
    DateTime? sourceStamp,
    _ieswiaty.CalendarEventTiming? originalStart =
        const _UndefinedCalendarCounterProposalRecord$originalStart(),
    _ieswiaty.CalendarEventTiming? timing,
    DateTime? receivedAt,
    DateTime? expiresAt,
    _imuicpsh.CalendarEventCounterDisposition? disposition,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    _is.UuidValue? commandId = const _is.$UndefinedUuidValue(),
    Object? actorId = _Undefined,
    Object? commandDigest = _Undefined,
    _is.UuidValue? decisionId = const _is.$UndefinedUuidValue(),
    Object? resultEventRevision = _Undefined,
    _is.UuidValue? resultPublicationId = const _is.$UndefinedUuidValue(),
    _is.UuidValue? declineId = const _is.$UndefinedUuidValue(),
  }) {
    return CalendarCounterProposalRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      scopeKey: scopeKey ?? this.scopeKey,
      meetingId: meetingId ?? this.meetingId,
      publicationId: publicationId ?? this.publicationId,
      generation: generation ?? this.generation,
      attendeeAddress: attendeeAddress ?? this.attendeeAddress,
      originReference: originReference ?? this.originReference,
      source: source ?? this.source,
      sourceDigest: sourceDigest ?? this.sourceDigest,
      sourceSequence: sourceSequence is int?
          ? sourceSequence
          : this.sourceSequence,
      sourceStamp: sourceStamp ?? this.sourceStamp,
      originalStart: originalStart is _is.UndefinedSentinel
          ? this.originalStart?.copyWith()
          : originalStart,
      timing: timing ?? this.timing.copyWith(),
      receivedAt: receivedAt ?? this.receivedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      disposition: disposition ?? this.disposition,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      commandId: commandId is _is.UndefinedSentinel
          ? this.commandId
          : commandId,
      actorId: actorId is String? ? actorId : this.actorId,
      commandDigest: commandDigest is String?
          ? commandDigest
          : this.commandDigest,
      decisionId: decisionId is _is.UndefinedSentinel
          ? this.decisionId
          : decisionId,
      resultEventRevision: resultEventRevision is int?
          ? resultEventRevision
          : this.resultEventRevision,
      resultPublicationId: resultPublicationId is _is.UndefinedSentinel
          ? this.resultPublicationId
          : resultPublicationId,
      declineId: declineId is _is.UndefinedSentinel
          ? this.declineId
          : declineId,
    );
  }
}

class CalendarCounterProposalRecordUpdateTable
    extends _is.UpdateTable<CalendarCounterProposalRecordTable> {
  CalendarCounterProposalRecordUpdateTable(super.table);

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

  _is.ColumnValue<int, int> generation(int value) => _is.ColumnValue(
    table.generation,
    value,
  );

  _is.ColumnValue<String, String> attendeeAddress(String value) =>
      _is.ColumnValue(
        table.attendeeAddress,
        value,
      );

  _is.ColumnValue<String, String> originReference(String value) =>
      _is.ColumnValue(
        table.originReference,
        value,
      );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<String, String> sourceDigest(String value) => _is.ColumnValue(
    table.sourceDigest,
    value,
  );

  _is.ColumnValue<int, int> sourceSequence(int? value) => _is.ColumnValue(
    table.sourceSequence,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> sourceStamp(DateTime value) =>
      _is.ColumnValue(
        table.sourceStamp,
        value,
      );

  _is.ColumnValue<_ieswiaty.CalendarEventTiming, _ieswiaty.CalendarEventTiming>
  originalStart(_ieswiaty.CalendarEventTiming? value) => _is.ColumnValue(
    table.originalStart,
    value,
  );

  _is.ColumnValue<_ieswiaty.CalendarEventTiming, _ieswiaty.CalendarEventTiming>
  timing(_ieswiaty.CalendarEventTiming value) => _is.ColumnValue(
    table.timing,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> receivedAt(DateTime value) =>
      _is.ColumnValue(
        table.receivedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<
    _imuicpsh.CalendarEventCounterDisposition,
    _imuicpsh.CalendarEventCounterDisposition
  >
  disposition(_imuicpsh.CalendarEventCounterDisposition value) =>
      _is.ColumnValue(
        table.disposition,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> commandId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.commandId,
    value,
  );

  _is.ColumnValue<String, String> actorId(String? value) => _is.ColumnValue(
    table.actorId,
    value,
  );

  _is.ColumnValue<String, String> commandDigest(String? value) =>
      _is.ColumnValue(
        table.commandDigest,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> decisionId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.decisionId,
    value,
  );

  _is.ColumnValue<int, int> resultEventRevision(int? value) => _is.ColumnValue(
    table.resultEventRevision,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> resultPublicationId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.resultPublicationId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> declineId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.declineId,
    value,
  );
}

class CalendarCounterProposalRecordTable extends _is.Table<_is.UuidValue?> {
  CalendarCounterProposalRecordTable({super.tableRelation})
    : super(tableName: 'serverpod_calendar_counter_proposal') {
    updateTable = CalendarCounterProposalRecordUpdateTable(this);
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
    generation = _is.ColumnInt(
      'generation',
      this,
    );
    attendeeAddress = _is.ColumnString(
      'attendeeAddress',
      this,
    );
    originReference = _is.ColumnString(
      'originReference',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
    sourceDigest = _is.ColumnString(
      'sourceDigest',
      this,
    );
    sourceSequence = _is.ColumnInt(
      'sourceSequence',
      this,
    );
    sourceStamp = _is.ColumnDateTime(
      'sourceStamp',
      this,
    );
    originalStart = _is.ColumnSerializable<_ieswiaty.CalendarEventTiming>(
      'originalStart',
      this,
    );
    timing = _is.ColumnSerializable<_ieswiaty.CalendarEventTiming>(
      'timing',
      this,
    );
    receivedAt = _is.ColumnDateTime(
      'receivedAt',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    disposition = _is.ColumnEnum(
      'disposition',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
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
    commandDigest = _is.ColumnString(
      'commandDigest',
      this,
    );
    decisionId = _is.ColumnUuid(
      'decisionId',
      this,
    );
    resultEventRevision = _is.ColumnInt(
      'resultEventRevision',
      this,
    );
    resultPublicationId = _is.ColumnUuid(
      'resultPublicationId',
      this,
    );
    declineId = _is.ColumnUuid(
      'declineId',
      this,
    );
  }

  late final CalendarCounterProposalRecordUpdateTable updateTable;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnUuid meetingId;

  late final _is.ColumnUuid publicationId;

  late final _is.ColumnInt generation;

  late final _is.ColumnString attendeeAddress;

  late final _is.ColumnString originReference;

  late final _is.ColumnString source;

  late final _is.ColumnString sourceDigest;

  late final _is.ColumnInt sourceSequence;

  late final _is.ColumnDateTime sourceStamp;

  late final _is.ColumnSerializable<_ieswiaty.CalendarEventTiming>
  originalStart;

  late final _is.ColumnSerializable<_ieswiaty.CalendarEventTiming> timing;

  late final _is.ColumnDateTime receivedAt;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnEnum<_imuicpsh.CalendarEventCounterDisposition>
  disposition;

  late final _is.ColumnDateTime resolvedAt;

  late final _is.ColumnUuid commandId;

  late final _is.ColumnString actorId;

  late final _is.ColumnString commandDigest;

  late final _is.ColumnUuid decisionId;

  late final _is.ColumnInt resultEventRevision;

  late final _is.ColumnUuid resultPublicationId;

  late final _is.ColumnUuid declineId;

  @override
  List<_is.Column> get columns => [
    id,
    scopeKey,
    meetingId,
    publicationId,
    generation,
    attendeeAddress,
    originReference,
    source,
    sourceDigest,
    sourceSequence,
    sourceStamp,
    originalStart,
    timing,
    receivedAt,
    expiresAt,
    disposition,
    resolvedAt,
    commandId,
    actorId,
    commandDigest,
    decisionId,
    resultEventRevision,
    resultPublicationId,
    declineId,
  ];
}

class CalendarCounterProposalRecordInclude extends _is.IncludeObject {
  CalendarCounterProposalRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarCounterProposalRecord.t;
}

class CalendarCounterProposalRecordIncludeList extends _is.IncludeList {
  CalendarCounterProposalRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarCounterProposalRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CalendarCounterProposalRecord.t;
}

class CalendarCounterProposalRecordRepository {
  const CalendarCounterProposalRecordRepository._();

  /// Returns a list of [CalendarCounterProposalRecord]s matching the given query parameters.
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
  Future<List<CalendarCounterProposalRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterProposalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterProposalRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarCounterProposalRecord>(
      where: where?.call(CalendarCounterProposalRecord.t),
      orderBy: orderBy?.call(CalendarCounterProposalRecord.t),
      orderByList: orderByList?.call(CalendarCounterProposalRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarCounterProposalRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarCounterProposalRecord.t`.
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
  _ida.Stream<List<CalendarCounterProposalRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterProposalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterProposalRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarCounterProposalRecord>(
      where: where?.call(CalendarCounterProposalRecord.t),
      orderBy: orderBy?.call(CalendarCounterProposalRecord.t),
      orderByList: orderByList?.call(CalendarCounterProposalRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarCounterProposalRecord] matching the given query parameters.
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
  Future<CalendarCounterProposalRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CalendarCounterProposalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterProposalRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarCounterProposalRecord>(
      where: where?.call(CalendarCounterProposalRecord.t),
      orderBy: orderBy?.call(CalendarCounterProposalRecord.t),
      orderByList: orderByList?.call(CalendarCounterProposalRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarCounterProposalRecord] by its [id] or null if no such row exists.
  Future<CalendarCounterProposalRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarCounterProposalRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarCounterProposalRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarCounterProposalRecord]s will have their `id` fields set.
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
  Future<List<CalendarCounterProposalRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarCounterProposalRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarCounterProposalRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarCounterProposalRecord] and returns the inserted row.
  ///
  /// The returned [CalendarCounterProposalRecord] will have its `id` field set.
  Future<CalendarCounterProposalRecord> insertRow(
    _is.DatabaseSession session,
    CalendarCounterProposalRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarCounterProposalRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarCounterProposalRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarCounterProposalRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterProposalRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarCounterProposalRecord> rows, {
    required _is.ColumnSelections<CalendarCounterProposalRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarCounterProposalRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarCounterProposalRecord>(
      rows,
      conflictColumns: conflictColumns(CalendarCounterProposalRecord.t),
      updateColumns: updateColumns?.call(CalendarCounterProposalRecord.t),
      updateWhere: updateWhere?.call(CalendarCounterProposalRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarCounterProposalRecord] and returns the resulting row.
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
  /// The returned [CalendarCounterProposalRecord] will have its `id` field set.
  Future<CalendarCounterProposalRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarCounterProposalRecord row, {
    required _is.ColumnSelections<CalendarCounterProposalRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarCounterProposalRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarCounterProposalRecord>(
      row,
      conflictColumns: conflictColumns(CalendarCounterProposalRecord.t),
      updateColumns: updateColumns?.call(CalendarCounterProposalRecord.t),
      updateWhere: updateWhere?.call(CalendarCounterProposalRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarCounterProposalRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterProposalRecord>> update(
    _is.DatabaseSession session,
    List<CalendarCounterProposalRecord> rows, {
    _is.ColumnSelections<CalendarCounterProposalRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarCounterProposalRecord>(
      rows,
      columns: columns?.call(CalendarCounterProposalRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarCounterProposalRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarCounterProposalRecord> updateRow(
    _is.DatabaseSession session,
    CalendarCounterProposalRecord row, {
    _is.ColumnSelections<CalendarCounterProposalRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarCounterProposalRecord>(
      row,
      columns: columns?.call(CalendarCounterProposalRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarCounterProposalRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarCounterProposalRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<
      CalendarCounterProposalRecordUpdateTable
    >
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarCounterProposalRecord>(
      id,
      columnValues: columnValues(CalendarCounterProposalRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarCounterProposalRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarCounterProposalRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<
      CalendarCounterProposalRecordUpdateTable
    >
    columnValues,
    required _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarCounterProposalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterProposalRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarCounterProposalRecord>(
      columnValues: columnValues(CalendarCounterProposalRecord.t.updateTable),
      where: where(CalendarCounterProposalRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarCounterProposalRecord.t),
      orderByList: orderByList?.call(CalendarCounterProposalRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarCounterProposalRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarCounterProposalRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarCounterProposalRecord> rows, {
    _is.OrderByBuilder<CalendarCounterProposalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterProposalRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarCounterProposalRecord>(
      rows,
      orderBy: orderBy?.call(CalendarCounterProposalRecord.t),
      orderByList: orderByList?.call(CalendarCounterProposalRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarCounterProposalRecord].
  Future<CalendarCounterProposalRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarCounterProposalRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarCounterProposalRecord>(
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
  Future<List<CalendarCounterProposalRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>
    where,
    _is.OrderByBuilder<CalendarCounterProposalRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarCounterProposalRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarCounterProposalRecord>(
      where: where(CalendarCounterProposalRecord.t),
      orderBy: orderBy?.call(CalendarCounterProposalRecord.t),
      orderByList: orderByList?.call(CalendarCounterProposalRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarCounterProposalRecord>(
      where: where?.call(CalendarCounterProposalRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarCounterProposalRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CalendarCounterProposalRecordTable>
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarCounterProposalRecord>(
      where: where(CalendarCounterProposalRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

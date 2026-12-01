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

import 'calendar_invitation_response_delivery_state.dart' as _iw51ozry;
import 'calendar_invitation_suffix_response_receipt.dart' as _ie21cgh4;
import 'calendar_invitation_suffix_response_request.dart' as _ihpz9x52;

abstract class CalendarInvitationSuffixResponseRecord
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CalendarInvitationSuffixResponseRecord._({
    this.id,
    required this.scopeKey,
    required this.recipientKey,
    required this.entryId,
    required this.sourceId,
    this.evidenceId,
    required this.commandId,
    required this.criteriaDigest,
    required this.request,
    required this.receipt,
    required this.recipientAddress,
    required this.organizerAddress,
    required this.authorityRef,
    required this.routeRef,
    required this.payload,
    required this.payloadDigest,
    required this.byteCount,
    _iw51ozry.CalendarInvitationResponseDeliveryState? state,
    int? attemptCount,
    required this.expiresAt,
    required this.nextAttemptAt,
    this.leaseOwner,
    this.leaseToken,
    int? leaseFence,
    this.leaseUntil,
    this.terminalAt,
    this.resultCode,
  }) : state =
           state ?? _iw51ozry.CalendarInvitationResponseDeliveryState.queued,
       attemptCount = attemptCount ?? 0,
       leaseFence = leaseFence ?? 0;

  factory CalendarInvitationSuffixResponseRecord({
    _is.UuidValue? id,
    required String scopeKey,
    required String recipientKey,
    required _is.UuidValue entryId,
    required _is.UuidValue sourceId,
    _is.UuidValue? evidenceId,
    required _is.UuidValue commandId,
    required String criteriaDigest,
    required _ihpz9x52.CalendarInvitationSuffixResponseRequest request,
    required _ie21cgh4.CalendarInvitationSuffixResponseReceipt receipt,
    required String recipientAddress,
    required String organizerAddress,
    required String authorityRef,
    required String routeRef,
    required String payload,
    required String payloadDigest,
    required int byteCount,
    _iw51ozry.CalendarInvitationResponseDeliveryState? state,
    int? attemptCount,
    required DateTime expiresAt,
    required DateTime nextAttemptAt,
    _is.UuidValue? leaseOwner,
    _is.UuidValue? leaseToken,
    int? leaseFence,
    DateTime? leaseUntil,
    DateTime? terminalAt,
    String? resultCode,
  }) = _CalendarInvitationSuffixResponseRecordImpl;

  factory CalendarInvitationSuffixResponseRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationSuffixResponseRecord(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scopeKey: jsonSerialization['scopeKey'] as String,
      recipientKey: jsonSerialization['recipientKey'] as String,
      entryId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['entryId'],
      ),
      sourceId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['sourceId'],
      ),
      evidenceId: jsonSerialization['evidenceId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['evidenceId'],
            ),
      commandId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['commandId'],
      ),
      criteriaDigest: jsonSerialization['criteriaDigest'] as String,
      request: _ix00hwbf.Protocol()
          .deserialize<_ihpz9x52.CalendarInvitationSuffixResponseRequest>(
            jsonSerialization['request'],
          ),
      receipt: _ix00hwbf.Protocol()
          .deserialize<_ie21cgh4.CalendarInvitationSuffixResponseReceipt>(
            jsonSerialization['receipt'],
          ),
      recipientAddress: jsonSerialization['recipientAddress'] as String,
      organizerAddress: jsonSerialization['organizerAddress'] as String,
      authorityRef: jsonSerialization['authorityRef'] as String,
      routeRef: jsonSerialization['routeRef'] as String,
      payload: jsonSerialization['payload'] as String,
      payloadDigest: jsonSerialization['payloadDigest'] as String,
      byteCount: jsonSerialization['byteCount'] as int,
      state: jsonSerialization['state'] == null
          ? null
          : _iw51ozry.CalendarInvitationResponseDeliveryState.fromJson(
              (jsonSerialization['state'] as String),
            ),
      attemptCount: jsonSerialization['attemptCount'] as int?,
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      nextAttemptAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['nextAttemptAt'],
      ),
      leaseOwner: jsonSerialization['leaseOwner'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['leaseOwner'],
            ),
      leaseToken: jsonSerialization['leaseToken'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['leaseToken'],
            ),
      leaseFence: jsonSerialization['leaseFence'] as int?,
      leaseUntil: jsonSerialization['leaseUntil'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['leaseUntil']),
      terminalAt: jsonSerialization['terminalAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['terminalAt']),
      resultCode: jsonSerialization['resultCode'] as String?,
    );
  }

  static final t = CalendarInvitationSuffixResponseRecordTable();

  static const db = CalendarInvitationSuffixResponseRecordRepository._();

  @override
  _is.UuidValue? id;

  String scopeKey;

  String recipientKey;

  _is.UuidValue entryId;

  _is.UuidValue sourceId;

  _is.UuidValue? evidenceId;

  _is.UuidValue commandId;

  String criteriaDigest;

  _ihpz9x52.CalendarInvitationSuffixResponseRequest request;

  _ie21cgh4.CalendarInvitationSuffixResponseReceipt receipt;

  String recipientAddress;

  String organizerAddress;

  String authorityRef;

  String routeRef;

  String payload;

  String payloadDigest;

  int byteCount;

  _iw51ozry.CalendarInvitationResponseDeliveryState state;

  int attemptCount;

  DateTime expiresAt;

  DateTime nextAttemptAt;

  _is.UuidValue? leaseOwner;

  _is.UuidValue? leaseToken;

  int leaseFence;

  DateTime? leaseUntil;

  DateTime? terminalAt;

  String? resultCode;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponseRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarInvitationSuffixResponseRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    String? recipientKey,
    _is.UuidValue? entryId,
    _is.UuidValue? sourceId,
    _is.UuidValue? evidenceId = const _is.$UndefinedUuidValue(),
    _is.UuidValue? commandId,
    String? criteriaDigest,
    _ihpz9x52.CalendarInvitationSuffixResponseRequest? request,
    _ie21cgh4.CalendarInvitationSuffixResponseReceipt? receipt,
    String? recipientAddress,
    String? organizerAddress,
    String? authorityRef,
    String? routeRef,
    String? payload,
    String? payloadDigest,
    int? byteCount,
    _iw51ozry.CalendarInvitationResponseDeliveryState? state,
    int? attemptCount,
    DateTime? expiresAt,
    DateTime? nextAttemptAt,
    _is.UuidValue? leaseOwner = const _is.$UndefinedUuidValue(),
    _is.UuidValue? leaseToken = const _is.$UndefinedUuidValue(),
    int? leaseFence,
    DateTime? leaseUntil = const _is.$UndefinedDateTime(),
    DateTime? terminalAt = const _is.$UndefinedDateTime(),
    String? resultCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__':
          'serverpod_calendar.CalendarInvitationSuffixResponseRecord',
      if (id != null) 'id': id?.toJson(),
      'scopeKey': scopeKey,
      'recipientKey': recipientKey,
      'entryId': entryId.toJson(),
      'sourceId': sourceId.toJson(),
      if (evidenceId != null) 'evidenceId': evidenceId?.toJson(),
      'commandId': commandId.toJson(),
      'criteriaDigest': criteriaDigest,
      'request': request.toJson(),
      'receipt': receipt.toJson(),
      'recipientAddress': recipientAddress,
      'organizerAddress': organizerAddress,
      'authorityRef': authorityRef,
      'routeRef': routeRef,
      'payload': payload,
      'payloadDigest': payloadDigest,
      'byteCount': byteCount,
      'state': state.toJson(),
      'attemptCount': attemptCount,
      'expiresAt': expiresAt.toJson(),
      'nextAttemptAt': nextAttemptAt.toJson(),
      if (leaseOwner != null) 'leaseOwner': leaseOwner?.toJson(),
      if (leaseToken != null) 'leaseToken': leaseToken?.toJson(),
      'leaseFence': leaseFence,
      if (leaseUntil != null) 'leaseUntil': leaseUntil?.toJson(),
      if (terminalAt != null) 'terminalAt': terminalAt?.toJson(),
      if (resultCode != null) 'resultCode': resultCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CalendarInvitationSuffixResponseRecordInclude include() {
    return CalendarInvitationSuffixResponseRecordInclude._();
  }

  static CalendarInvitationSuffixResponseRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CalendarInvitationSuffixResponseRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationSuffixResponseRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationSuffixResponseRecordTable>?
    orderByList,
    CalendarInvitationSuffixResponseRecordInclude? include,
  }) {
    return CalendarInvitationSuffixResponseRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarInvitationSuffixResponseRecord.t),
      orderByList: orderByList?.call(CalendarInvitationSuffixResponseRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarInvitationSuffixResponseRecordImpl
    extends CalendarInvitationSuffixResponseRecord {
  _CalendarInvitationSuffixResponseRecordImpl({
    _is.UuidValue? id,
    required String scopeKey,
    required String recipientKey,
    required _is.UuidValue entryId,
    required _is.UuidValue sourceId,
    _is.UuidValue? evidenceId,
    required _is.UuidValue commandId,
    required String criteriaDigest,
    required _ihpz9x52.CalendarInvitationSuffixResponseRequest request,
    required _ie21cgh4.CalendarInvitationSuffixResponseReceipt receipt,
    required String recipientAddress,
    required String organizerAddress,
    required String authorityRef,
    required String routeRef,
    required String payload,
    required String payloadDigest,
    required int byteCount,
    _iw51ozry.CalendarInvitationResponseDeliveryState? state,
    int? attemptCount,
    required DateTime expiresAt,
    required DateTime nextAttemptAt,
    _is.UuidValue? leaseOwner,
    _is.UuidValue? leaseToken,
    int? leaseFence,
    DateTime? leaseUntil,
    DateTime? terminalAt,
    String? resultCode,
  }) : super._(
         id: id,
         scopeKey: scopeKey,
         recipientKey: recipientKey,
         entryId: entryId,
         sourceId: sourceId,
         evidenceId: evidenceId,
         commandId: commandId,
         criteriaDigest: criteriaDigest,
         request: request,
         receipt: receipt,
         recipientAddress: recipientAddress,
         organizerAddress: organizerAddress,
         authorityRef: authorityRef,
         routeRef: routeRef,
         payload: payload,
         payloadDigest: payloadDigest,
         byteCount: byteCount,
         state: state,
         attemptCount: attemptCount,
         expiresAt: expiresAt,
         nextAttemptAt: nextAttemptAt,
         leaseOwner: leaseOwner,
         leaseToken: leaseToken,
         leaseFence: leaseFence,
         leaseUntil: leaseUntil,
         terminalAt: terminalAt,
         resultCode: resultCode,
       );

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponseRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarInvitationSuffixResponseRecord copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? scopeKey,
    String? recipientKey,
    _is.UuidValue? entryId,
    _is.UuidValue? sourceId,
    _is.UuidValue? evidenceId = const _is.$UndefinedUuidValue(),
    _is.UuidValue? commandId,
    String? criteriaDigest,
    _ihpz9x52.CalendarInvitationSuffixResponseRequest? request,
    _ie21cgh4.CalendarInvitationSuffixResponseReceipt? receipt,
    String? recipientAddress,
    String? organizerAddress,
    String? authorityRef,
    String? routeRef,
    String? payload,
    String? payloadDigest,
    int? byteCount,
    _iw51ozry.CalendarInvitationResponseDeliveryState? state,
    int? attemptCount,
    DateTime? expiresAt,
    DateTime? nextAttemptAt,
    _is.UuidValue? leaseOwner = const _is.$UndefinedUuidValue(),
    _is.UuidValue? leaseToken = const _is.$UndefinedUuidValue(),
    int? leaseFence,
    DateTime? leaseUntil = const _is.$UndefinedDateTime(),
    DateTime? terminalAt = const _is.$UndefinedDateTime(),
    Object? resultCode = _Undefined,
  }) {
    return CalendarInvitationSuffixResponseRecord(
      id: id is _is.UndefinedSentinel ? this.id : id,
      scopeKey: scopeKey ?? this.scopeKey,
      recipientKey: recipientKey ?? this.recipientKey,
      entryId: entryId ?? this.entryId,
      sourceId: sourceId ?? this.sourceId,
      evidenceId: evidenceId is _is.UndefinedSentinel
          ? this.evidenceId
          : evidenceId,
      commandId: commandId ?? this.commandId,
      criteriaDigest: criteriaDigest ?? this.criteriaDigest,
      request: request ?? this.request.copyWith(),
      receipt: receipt ?? this.receipt.copyWith(),
      recipientAddress: recipientAddress ?? this.recipientAddress,
      organizerAddress: organizerAddress ?? this.organizerAddress,
      authorityRef: authorityRef ?? this.authorityRef,
      routeRef: routeRef ?? this.routeRef,
      payload: payload ?? this.payload,
      payloadDigest: payloadDigest ?? this.payloadDigest,
      byteCount: byteCount ?? this.byteCount,
      state: state ?? this.state,
      attemptCount: attemptCount ?? this.attemptCount,
      expiresAt: expiresAt ?? this.expiresAt,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      leaseOwner: leaseOwner is _is.UndefinedSentinel
          ? this.leaseOwner
          : leaseOwner,
      leaseToken: leaseToken is _is.UndefinedSentinel
          ? this.leaseToken
          : leaseToken,
      leaseFence: leaseFence ?? this.leaseFence,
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

class CalendarInvitationSuffixResponseRecordUpdateTable
    extends _is.UpdateTable<CalendarInvitationSuffixResponseRecordTable> {
  CalendarInvitationSuffixResponseRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> scopeKey(String value) => _is.ColumnValue(
    table.scopeKey,
    value,
  );

  _is.ColumnValue<String, String> recipientKey(String value) => _is.ColumnValue(
    table.recipientKey,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> entryId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.entryId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> sourceId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.sourceId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> evidenceId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.evidenceId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> commandId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.commandId,
    value,
  );

  _is.ColumnValue<String, String> criteriaDigest(String value) =>
      _is.ColumnValue(
        table.criteriaDigest,
        value,
      );

  _is.ColumnValue<
    _ihpz9x52.CalendarInvitationSuffixResponseRequest,
    _ihpz9x52.CalendarInvitationSuffixResponseRequest
  >
  request(_ihpz9x52.CalendarInvitationSuffixResponseRequest value) =>
      _is.ColumnValue(
        table.request,
        value,
      );

  _is.ColumnValue<
    _ie21cgh4.CalendarInvitationSuffixResponseReceipt,
    _ie21cgh4.CalendarInvitationSuffixResponseReceipt
  >
  receipt(_ie21cgh4.CalendarInvitationSuffixResponseReceipt value) =>
      _is.ColumnValue(
        table.receipt,
        value,
      );

  _is.ColumnValue<String, String> recipientAddress(String value) =>
      _is.ColumnValue(
        table.recipientAddress,
        value,
      );

  _is.ColumnValue<String, String> organizerAddress(String value) =>
      _is.ColumnValue(
        table.organizerAddress,
        value,
      );

  _is.ColumnValue<String, String> authorityRef(String value) => _is.ColumnValue(
    table.authorityRef,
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

  _is.ColumnValue<int, int> byteCount(int value) => _is.ColumnValue(
    table.byteCount,
    value,
  );

  _is.ColumnValue<
    _iw51ozry.CalendarInvitationResponseDeliveryState,
    _iw51ozry.CalendarInvitationResponseDeliveryState
  >
  state(_iw51ozry.CalendarInvitationResponseDeliveryState value) =>
      _is.ColumnValue(
        table.state,
        value,
      );

  _is.ColumnValue<int, int> attemptCount(int value) => _is.ColumnValue(
    table.attemptCount,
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

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> leaseOwner(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.leaseOwner,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> leaseToken(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.leaseToken,
    value,
  );

  _is.ColumnValue<int, int> leaseFence(int value) => _is.ColumnValue(
    table.leaseFence,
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

class CalendarInvitationSuffixResponseRecordTable
    extends _is.Table<_is.UuidValue?> {
  CalendarInvitationSuffixResponseRecordTable({super.tableRelation})
    : super(tableName: 'calendar_inv_suffix_response') {
    updateTable = CalendarInvitationSuffixResponseRecordUpdateTable(this);
    scopeKey = _is.ColumnString(
      'scopeKey',
      this,
    );
    recipientKey = _is.ColumnString(
      'recipientKey',
      this,
    );
    entryId = _is.ColumnUuid(
      'entryId',
      this,
    );
    sourceId = _is.ColumnUuid(
      'sourceId',
      this,
    );
    evidenceId = _is.ColumnUuid(
      'evidenceId',
      this,
    );
    commandId = _is.ColumnUuid(
      'commandId',
      this,
    );
    criteriaDigest = _is.ColumnString(
      'criteriaDigest',
      this,
    );
    request =
        _is.ColumnSerializable<
          _ihpz9x52.CalendarInvitationSuffixResponseRequest
        >(
          'request',
          this,
        );
    receipt =
        _is.ColumnSerializable<
          _ie21cgh4.CalendarInvitationSuffixResponseReceipt
        >(
          'receipt',
          this,
        );
    recipientAddress = _is.ColumnString(
      'recipientAddress',
      this,
    );
    organizerAddress = _is.ColumnString(
      'organizerAddress',
      this,
    );
    authorityRef = _is.ColumnString(
      'authorityRef',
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
    byteCount = _is.ColumnInt(
      'byteCount',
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
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    nextAttemptAt = _is.ColumnDateTime(
      'nextAttemptAt',
      this,
    );
    leaseOwner = _is.ColumnUuid(
      'leaseOwner',
      this,
    );
    leaseToken = _is.ColumnUuid(
      'leaseToken',
      this,
    );
    leaseFence = _is.ColumnInt(
      'leaseFence',
      this,
      hasDefault: true,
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

  late final CalendarInvitationSuffixResponseRecordUpdateTable updateTable;

  late final _is.ColumnString scopeKey;

  late final _is.ColumnString recipientKey;

  late final _is.ColumnUuid entryId;

  late final _is.ColumnUuid sourceId;

  late final _is.ColumnUuid evidenceId;

  late final _is.ColumnUuid commandId;

  late final _is.ColumnString criteriaDigest;

  late final _is.ColumnSerializable<
    _ihpz9x52.CalendarInvitationSuffixResponseRequest
  >
  request;

  late final _is.ColumnSerializable<
    _ie21cgh4.CalendarInvitationSuffixResponseReceipt
  >
  receipt;

  late final _is.ColumnString recipientAddress;

  late final _is.ColumnString organizerAddress;

  late final _is.ColumnString authorityRef;

  late final _is.ColumnString routeRef;

  late final _is.ColumnString payload;

  late final _is.ColumnString payloadDigest;

  late final _is.ColumnInt byteCount;

  late final _is.ColumnEnum<_iw51ozry.CalendarInvitationResponseDeliveryState>
  state;

  late final _is.ColumnInt attemptCount;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime nextAttemptAt;

  late final _is.ColumnUuid leaseOwner;

  late final _is.ColumnUuid leaseToken;

  late final _is.ColumnInt leaseFence;

  late final _is.ColumnDateTime leaseUntil;

  late final _is.ColumnDateTime terminalAt;

  late final _is.ColumnString resultCode;

  @override
  List<_is.Column> get columns => [
    id,
    scopeKey,
    recipientKey,
    entryId,
    sourceId,
    evidenceId,
    commandId,
    criteriaDigest,
    request,
    receipt,
    recipientAddress,
    organizerAddress,
    authorityRef,
    routeRef,
    payload,
    payloadDigest,
    byteCount,
    state,
    attemptCount,
    expiresAt,
    nextAttemptAt,
    leaseOwner,
    leaseToken,
    leaseFence,
    leaseUntil,
    terminalAt,
    resultCode,
  ];
}

class CalendarInvitationSuffixResponseRecordInclude extends _is.IncludeObject {
  CalendarInvitationSuffixResponseRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table =>
      CalendarInvitationSuffixResponseRecord.t;
}

class CalendarInvitationSuffixResponseRecordIncludeList
    extends _is.IncludeList {
  CalendarInvitationSuffixResponseRecordIncludeList._({
    _is.WhereExpressionBuilder<CalendarInvitationSuffixResponseRecordTable>?
    where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CalendarInvitationSuffixResponseRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table =>
      CalendarInvitationSuffixResponseRecord.t;
}

class CalendarInvitationSuffixResponseRecordRepository {
  const CalendarInvitationSuffixResponseRecordRepository._();

  /// Returns a list of [CalendarInvitationSuffixResponseRecord]s matching the given query parameters.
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
  Future<List<CalendarInvitationSuffixResponseRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationSuffixResponseRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationSuffixResponseRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationSuffixResponseRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CalendarInvitationSuffixResponseRecord>(
      where: where?.call(CalendarInvitationSuffixResponseRecord.t),
      orderBy: orderBy?.call(CalendarInvitationSuffixResponseRecord.t),
      orderByList: orderByList?.call(CalendarInvitationSuffixResponseRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CalendarInvitationSuffixResponseRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CalendarInvitationSuffixResponseRecord.t`.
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
  _ida.Stream<List<CalendarInvitationSuffixResponseRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationSuffixResponseRecordTable>?
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationSuffixResponseRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationSuffixResponseRecordTable>?
    orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CalendarInvitationSuffixResponseRecord>(
      where: where?.call(CalendarInvitationSuffixResponseRecord.t),
      orderBy: orderBy?.call(CalendarInvitationSuffixResponseRecord.t),
      orderByList: orderByList?.call(CalendarInvitationSuffixResponseRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CalendarInvitationSuffixResponseRecord] matching the given query parameters.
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
  Future<CalendarInvitationSuffixResponseRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationSuffixResponseRecordTable>?
    where,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationSuffixResponseRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationSuffixResponseRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CalendarInvitationSuffixResponseRecord>(
      where: where?.call(CalendarInvitationSuffixResponseRecord.t),
      orderBy: orderBy?.call(CalendarInvitationSuffixResponseRecord.t),
      orderByList: orderByList?.call(CalendarInvitationSuffixResponseRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CalendarInvitationSuffixResponseRecord] by its [id] or null if no such row exists.
  Future<CalendarInvitationSuffixResponseRecord?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CalendarInvitationSuffixResponseRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CalendarInvitationSuffixResponseRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CalendarInvitationSuffixResponseRecord]s will have their `id` fields set.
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
  Future<List<CalendarInvitationSuffixResponseRecord>> insert(
    _is.DatabaseSession session,
    List<CalendarInvitationSuffixResponseRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CalendarInvitationSuffixResponseRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CalendarInvitationSuffixResponseRecord] and returns the inserted row.
  ///
  /// The returned [CalendarInvitationSuffixResponseRecord] will have its `id` field set.
  Future<CalendarInvitationSuffixResponseRecord> insertRow(
    _is.DatabaseSession session,
    CalendarInvitationSuffixResponseRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CalendarInvitationSuffixResponseRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CalendarInvitationSuffixResponseRecord]s in the list and returns the resulting rows.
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
  /// The returned [CalendarInvitationSuffixResponseRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationSuffixResponseRecord>> upsert(
    _is.DatabaseSession session,
    List<CalendarInvitationSuffixResponseRecord> rows, {
    required _is.ColumnSelections<CalendarInvitationSuffixResponseRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarInvitationSuffixResponseRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarInvitationSuffixResponseRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CalendarInvitationSuffixResponseRecord>(
      rows,
      conflictColumns: conflictColumns(
        CalendarInvitationSuffixResponseRecord.t,
      ),
      updateColumns: updateColumns?.call(
        CalendarInvitationSuffixResponseRecord.t,
      ),
      updateWhere: updateWhere?.call(CalendarInvitationSuffixResponseRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CalendarInvitationSuffixResponseRecord] and returns the resulting row.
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
  /// The returned [CalendarInvitationSuffixResponseRecord] will have its `id` field set.
  Future<CalendarInvitationSuffixResponseRecord?> upsertRow(
    _is.DatabaseSession session,
    CalendarInvitationSuffixResponseRecord row, {
    required _is.ColumnSelections<CalendarInvitationSuffixResponseRecordTable>
    conflictColumns,
    _is.ColumnSelections<CalendarInvitationSuffixResponseRecordTable>?
    updateColumns,
    _is.WhereExpressionBuilder<CalendarInvitationSuffixResponseRecordTable>?
    updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CalendarInvitationSuffixResponseRecord>(
      row,
      conflictColumns: conflictColumns(
        CalendarInvitationSuffixResponseRecord.t,
      ),
      updateColumns: updateColumns?.call(
        CalendarInvitationSuffixResponseRecord.t,
      ),
      updateWhere: updateWhere?.call(CalendarInvitationSuffixResponseRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarInvitationSuffixResponseRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationSuffixResponseRecord>> update(
    _is.DatabaseSession session,
    List<CalendarInvitationSuffixResponseRecord> rows, {
    _is.ColumnSelections<CalendarInvitationSuffixResponseRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CalendarInvitationSuffixResponseRecord>(
      rows,
      columns: columns?.call(CalendarInvitationSuffixResponseRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CalendarInvitationSuffixResponseRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CalendarInvitationSuffixResponseRecord> updateRow(
    _is.DatabaseSession session,
    CalendarInvitationSuffixResponseRecord row, {
    _is.ColumnSelections<CalendarInvitationSuffixResponseRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CalendarInvitationSuffixResponseRecord>(
      row,
      columns: columns?.call(CalendarInvitationSuffixResponseRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CalendarInvitationSuffixResponseRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CalendarInvitationSuffixResponseRecord?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<
      CalendarInvitationSuffixResponseRecordUpdateTable
    >
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CalendarInvitationSuffixResponseRecord>(
      id,
      columnValues: columnValues(
        CalendarInvitationSuffixResponseRecord.t.updateTable,
      ),
      transaction: transaction,
    );
  }

  /// Updates all [CalendarInvitationSuffixResponseRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CalendarInvitationSuffixResponseRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<
      CalendarInvitationSuffixResponseRecordUpdateTable
    >
    columnValues,
    required _is.WhereExpressionBuilder<
      CalendarInvitationSuffixResponseRecordTable
    >
    where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CalendarInvitationSuffixResponseRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationSuffixResponseRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CalendarInvitationSuffixResponseRecord>(
      columnValues: columnValues(
        CalendarInvitationSuffixResponseRecord.t.updateTable,
      ),
      where: where(CalendarInvitationSuffixResponseRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CalendarInvitationSuffixResponseRecord.t),
      orderByList: orderByList?.call(CalendarInvitationSuffixResponseRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CalendarInvitationSuffixResponseRecord]s in the list and returns the deleted rows.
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
  Future<List<CalendarInvitationSuffixResponseRecord>> delete(
    _is.DatabaseSession session,
    List<CalendarInvitationSuffixResponseRecord> rows, {
    _is.OrderByBuilder<CalendarInvitationSuffixResponseRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationSuffixResponseRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CalendarInvitationSuffixResponseRecord>(
      rows,
      orderBy: orderBy?.call(CalendarInvitationSuffixResponseRecord.t),
      orderByList: orderByList?.call(CalendarInvitationSuffixResponseRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CalendarInvitationSuffixResponseRecord].
  Future<CalendarInvitationSuffixResponseRecord> deleteRow(
    _is.DatabaseSession session,
    CalendarInvitationSuffixResponseRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CalendarInvitationSuffixResponseRecord>(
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
  Future<List<CalendarInvitationSuffixResponseRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<
      CalendarInvitationSuffixResponseRecordTable
    >
    where,
    _is.OrderByBuilder<CalendarInvitationSuffixResponseRecordTable>? orderBy,
    _is.OrderByListBuilder<CalendarInvitationSuffixResponseRecordTable>?
    orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CalendarInvitationSuffixResponseRecord>(
      where: where(CalendarInvitationSuffixResponseRecord.t),
      orderBy: orderBy?.call(CalendarInvitationSuffixResponseRecord.t),
      orderByList: orderByList?.call(CalendarInvitationSuffixResponseRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CalendarInvitationSuffixResponseRecordTable>?
    where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CalendarInvitationSuffixResponseRecord>(
      where: where?.call(CalendarInvitationSuffixResponseRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CalendarInvitationSuffixResponseRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<
      CalendarInvitationSuffixResponseRecordTable
    >
    where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CalendarInvitationSuffixResponseRecord>(
      where: where(CalendarInvitationSuffixResponseRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

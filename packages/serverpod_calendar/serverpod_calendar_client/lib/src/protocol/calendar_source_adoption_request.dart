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
import 'dart:typed_data' as _idt;

import 'package:serverpod_client/serverpod_client.dart' as _isc;

@_isc.immutable
abstract class CalendarSourceAdoptionRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarSourceAdoptionRequest._({
    required this.calendarId,
    required this.expectedCalendarRevision,
    required this.itemId,
    required this.expectedItemRevision,
    required this.bytes,
  });

  const factory CalendarSourceAdoptionRequest({
    required _isc.UuidValue calendarId,
    required int expectedCalendarRevision,
    required _isc.UuidValue itemId,
    required int expectedItemRevision,
    required _idt.ByteData bytes,
  }) = _CalendarSourceAdoptionRequestImpl;

  factory CalendarSourceAdoptionRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarSourceAdoptionRequest(
      calendarId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['calendarId'],
      ),
      expectedCalendarRevision:
          jsonSerialization['expectedCalendarRevision'] as int,
      itemId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      expectedItemRevision: jsonSerialization['expectedItemRevision'] as int,
      bytes: _isc.ByteDataJsonExtension.fromJson(jsonSerialization['bytes']),
    );
  }

  final _isc.UuidValue calendarId;

  final int expectedCalendarRevision;

  final _isc.UuidValue itemId;

  final int expectedItemRevision;

  final _idt.ByteData bytes;

  /// Returns a shallow copy of this [CalendarSourceAdoptionRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarSourceAdoptionRequest copyWith({
    _isc.UuidValue? calendarId,
    int? expectedCalendarRevision,
    _isc.UuidValue? itemId,
    int? expectedItemRevision,
    _idt.ByteData? bytes,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarSourceAdoptionRequest &&
            (identical(
                  other.calendarId,
                  calendarId,
                ) ||
                other.calendarId == calendarId) &&
            (identical(
                  other.expectedCalendarRevision,
                  expectedCalendarRevision,
                ) ||
                other.expectedCalendarRevision == expectedCalendarRevision) &&
            (identical(
                  other.itemId,
                  itemId,
                ) ||
                other.itemId == itemId) &&
            (identical(
                  other.expectedItemRevision,
                  expectedItemRevision,
                ) ||
                other.expectedItemRevision == expectedItemRevision) &&
            (identical(
                  other.bytes,
                  bytes,
                ) ||
                other.bytes == bytes);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      calendarId,
      expectedCalendarRevision,
      itemId,
      expectedItemRevision,
      bytes,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarSourceAdoptionRequest',
      'calendarId': calendarId.toJson(),
      'expectedCalendarRevision': expectedCalendarRevision,
      'itemId': itemId.toJson(),
      'expectedItemRevision': expectedItemRevision,
      'bytes': bytes.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarSourceAdoptionRequest',
      'calendarId': calendarId.toJson(),
      'expectedCalendarRevision': expectedCalendarRevision,
      'itemId': itemId.toJson(),
      'expectedItemRevision': expectedItemRevision,
      'bytes': bytes.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarSourceAdoptionRequestImpl extends CalendarSourceAdoptionRequest {
  const _CalendarSourceAdoptionRequestImpl({
    required _isc.UuidValue calendarId,
    required int expectedCalendarRevision,
    required _isc.UuidValue itemId,
    required int expectedItemRevision,
    required _idt.ByteData bytes,
  }) : super._(
         calendarId: calendarId,
         expectedCalendarRevision: expectedCalendarRevision,
         itemId: itemId,
         expectedItemRevision: expectedItemRevision,
         bytes: bytes,
       );

  /// Returns a shallow copy of this [CalendarSourceAdoptionRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarSourceAdoptionRequest copyWith({
    _isc.UuidValue? calendarId,
    int? expectedCalendarRevision,
    _isc.UuidValue? itemId,
    int? expectedItemRevision,
    _idt.ByteData? bytes,
  }) {
    return CalendarSourceAdoptionRequest(
      calendarId: calendarId ?? this.calendarId,
      expectedCalendarRevision:
          expectedCalendarRevision ?? this.expectedCalendarRevision,
      itemId: itemId ?? this.itemId,
      expectedItemRevision: expectedItemRevision ?? this.expectedItemRevision,
      bytes: bytes ?? this.bytes.clone(),
    );
  }
}

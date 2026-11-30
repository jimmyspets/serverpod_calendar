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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_calendar_server/src/generated/protocol.dart'
    as _ix00hwbf;

import 'calendar_event_timing.dart' as _ieswiaty;

@_is.immutable
abstract class CalendarOrganizerAddCommand
    implements _is.SerializableModel, _is.ProtocolSerialization {
  const CalendarOrganizerAddCommand._({
    required this.eventId,
    required this.expectedRevision,
    required this.basisId,
    required this.generation,
    required this.commandId,
    required this.original,
  });

  const factory CalendarOrganizerAddCommand({
    required _is.UuidValue eventId,
    required int expectedRevision,
    required _is.UuidValue basisId,
    required int generation,
    required _is.UuidValue commandId,
    required _ieswiaty.CalendarEventTiming original,
  }) = _CalendarOrganizerAddCommandImpl;

  factory CalendarOrganizerAddCommand.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarOrganizerAddCommand(
      eventId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      expectedRevision: jsonSerialization['expectedRevision'] as int,
      basisId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['basisId'],
      ),
      generation: jsonSerialization['generation'] as int,
      commandId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['commandId'],
      ),
      original: _ix00hwbf.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
        jsonSerialization['original'],
      ),
    );
  }

  final _is.UuidValue eventId;

  final int expectedRevision;

  final _is.UuidValue basisId;

  final int generation;

  final _is.UuidValue commandId;

  final _ieswiaty.CalendarEventTiming original;

  /// Returns a shallow copy of this [CalendarOrganizerAddCommand]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarOrganizerAddCommand copyWith({
    _is.UuidValue? eventId,
    int? expectedRevision,
    _is.UuidValue? basisId,
    int? generation,
    _is.UuidValue? commandId,
    _ieswiaty.CalendarEventTiming? original,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarOrganizerAddCommand &&
            (identical(
                  other.eventId,
                  eventId,
                ) ||
                other.eventId == eventId) &&
            (identical(
                  other.expectedRevision,
                  expectedRevision,
                ) ||
                other.expectedRevision == expectedRevision) &&
            (identical(
                  other.basisId,
                  basisId,
                ) ||
                other.basisId == basisId) &&
            (identical(
                  other.generation,
                  generation,
                ) ||
                other.generation == generation) &&
            (identical(
                  other.commandId,
                  commandId,
                ) ||
                other.commandId == commandId) &&
            (identical(
                  other.original,
                  original,
                ) ||
                other.original == original);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      eventId,
      expectedRevision,
      basisId,
      generation,
      commandId,
      original,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarOrganizerAddCommand',
      'eventId': eventId.toJson(),
      'expectedRevision': expectedRevision,
      'basisId': basisId.toJson(),
      'generation': generation,
      'commandId': commandId.toJson(),
      'original': original.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarOrganizerAddCommand',
      'eventId': eventId.toJson(),
      'expectedRevision': expectedRevision,
      'basisId': basisId.toJson(),
      'generation': generation,
      'commandId': commandId.toJson(),
      'original': original.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarOrganizerAddCommandImpl extends CalendarOrganizerAddCommand {
  const _CalendarOrganizerAddCommandImpl({
    required _is.UuidValue eventId,
    required int expectedRevision,
    required _is.UuidValue basisId,
    required int generation,
    required _is.UuidValue commandId,
    required _ieswiaty.CalendarEventTiming original,
  }) : super._(
         eventId: eventId,
         expectedRevision: expectedRevision,
         basisId: basisId,
         generation: generation,
         commandId: commandId,
         original: original,
       );

  /// Returns a shallow copy of this [CalendarOrganizerAddCommand]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarOrganizerAddCommand copyWith({
    _is.UuidValue? eventId,
    int? expectedRevision,
    _is.UuidValue? basisId,
    int? generation,
    _is.UuidValue? commandId,
    _ieswiaty.CalendarEventTiming? original,
  }) {
    return CalendarOrganizerAddCommand(
      eventId: eventId ?? this.eventId,
      expectedRevision: expectedRevision ?? this.expectedRevision,
      basisId: basisId ?? this.basisId,
      generation: generation ?? this.generation,
      commandId: commandId ?? this.commandId,
      original: original ?? this.original.copyWith(),
    );
  }
}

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
import 'package:serverpod_calendar_client/src/protocol/protocol.dart'
    as _ie4a1wrz;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'calendar_event_timing.dart' as _ieswiaty;
import 'calendar_scheduling_delivery_view.dart' as _i63ky642;

abstract class CalendarOrganizerAddStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CalendarOrganizerAddStatus._({
    required this.basisId,
    required this.generation,
    required this.eventRevision,
    required this.canAdd,
    this.activeOriginal,
    required this.deliveries,
  });

  factory CalendarOrganizerAddStatus({
    required _isc.UuidValue basisId,
    required int generation,
    required int eventRevision,
    required bool canAdd,
    _ieswiaty.CalendarEventTiming? activeOriginal,
    required List<_i63ky642.CalendarSchedulingDeliveryView> deliveries,
  }) = _CalendarOrganizerAddStatusImpl;

  factory CalendarOrganizerAddStatus.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarOrganizerAddStatus(
      basisId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['basisId'],
      ),
      generation: jsonSerialization['generation'] as int,
      eventRevision: jsonSerialization['eventRevision'] as int,
      canAdd: _isc.BoolJsonExtension.fromJson(jsonSerialization['canAdd']),
      activeOriginal: jsonSerialization['activeOriginal'] == null
          ? null
          : _ie4a1wrz.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
              jsonSerialization['activeOriginal'],
            ),
      deliveries: _ie4a1wrz.Protocol()
          .deserialize<List<_i63ky642.CalendarSchedulingDeliveryView>>(
            jsonSerialization['deliveries'],
          ),
    );
  }

  _isc.UuidValue basisId;

  int generation;

  int eventRevision;

  bool canAdd;

  _ieswiaty.CalendarEventTiming? activeOriginal;

  List<_i63ky642.CalendarSchedulingDeliveryView> deliveries;

  /// Returns a shallow copy of this [CalendarOrganizerAddStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarOrganizerAddStatus copyWith({
    _isc.UuidValue? basisId,
    int? generation,
    int? eventRevision,
    bool? canAdd,
    _ieswiaty.CalendarEventTiming? activeOriginal =
        const _UndefinedCalendarOrganizerAddStatus$activeOriginal(),
    List<_i63ky642.CalendarSchedulingDeliveryView>? deliveries,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarOrganizerAddStatus',
      'basisId': basisId.toJson(),
      'generation': generation,
      'eventRevision': eventRevision,
      'canAdd': canAdd,
      if (activeOriginal != null) 'activeOriginal': activeOriginal?.toJson(),
      'deliveries': deliveries.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarOrganizerAddStatus',
      'basisId': basisId.toJson(),
      'generation': generation,
      'eventRevision': eventRevision,
      'canAdd': canAdd,
      if (activeOriginal != null)
        'activeOriginal': activeOriginal?.toJsonForProtocol(),
      'deliveries': deliveries.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedCalendarOrganizerAddStatus$activeOriginal
    extends _isc.UndefinedSentinel
    implements _ieswiaty.CalendarEventTiming {
  const _UndefinedCalendarOrganizerAddStatus$activeOriginal();
}

class _CalendarOrganizerAddStatusImpl extends CalendarOrganizerAddStatus {
  _CalendarOrganizerAddStatusImpl({
    required _isc.UuidValue basisId,
    required int generation,
    required int eventRevision,
    required bool canAdd,
    _ieswiaty.CalendarEventTiming? activeOriginal,
    required List<_i63ky642.CalendarSchedulingDeliveryView> deliveries,
  }) : super._(
         basisId: basisId,
         generation: generation,
         eventRevision: eventRevision,
         canAdd: canAdd,
         activeOriginal: activeOriginal,
         deliveries: deliveries,
       );

  /// Returns a shallow copy of this [CalendarOrganizerAddStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarOrganizerAddStatus copyWith({
    _isc.UuidValue? basisId,
    int? generation,
    int? eventRevision,
    bool? canAdd,
    _ieswiaty.CalendarEventTiming? activeOriginal =
        const _UndefinedCalendarOrganizerAddStatus$activeOriginal(),
    List<_i63ky642.CalendarSchedulingDeliveryView>? deliveries,
  }) {
    return CalendarOrganizerAddStatus(
      basisId: basisId ?? this.basisId,
      generation: generation ?? this.generation,
      eventRevision: eventRevision ?? this.eventRevision,
      canAdd: canAdd ?? this.canAdd,
      activeOriginal: activeOriginal is _isc.UndefinedSentinel
          ? this.activeOriginal?.copyWith()
          : activeOriginal,
      deliveries:
          deliveries ?? this.deliveries.map((e0) => e0.copyWith()).toList(),
    );
  }
}

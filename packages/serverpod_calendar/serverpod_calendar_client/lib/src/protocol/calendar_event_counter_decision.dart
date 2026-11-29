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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

@_isc.immutable
abstract class CalendarEventCounterDecision
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarEventCounterDecision._({
    required this.eventId,
    required this.proposalId,
    required this.publicationId,
    required this.generation,
    required this.expectedEventRevision,
    required this.sourceDigest,
    required this.commandId,
    required this.accept,
  });

  const factory CalendarEventCounterDecision({
    required _isc.UuidValue eventId,
    required _isc.UuidValue proposalId,
    required _isc.UuidValue publicationId,
    required int generation,
    required int expectedEventRevision,
    required String sourceDigest,
    required _isc.UuidValue commandId,
    required bool accept,
  }) = _CalendarEventCounterDecisionImpl;

  factory CalendarEventCounterDecision.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarEventCounterDecision(
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      proposalId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['proposalId'],
      ),
      publicationId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['publicationId'],
      ),
      generation: jsonSerialization['generation'] as int,
      expectedEventRevision: jsonSerialization['expectedEventRevision'] as int,
      sourceDigest: jsonSerialization['sourceDigest'] as String,
      commandId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['commandId'],
      ),
      accept: _isc.BoolJsonExtension.fromJson(jsonSerialization['accept']),
    );
  }

  final _isc.UuidValue eventId;

  final _isc.UuidValue proposalId;

  final _isc.UuidValue publicationId;

  final int generation;

  final int expectedEventRevision;

  final String sourceDigest;

  final _isc.UuidValue commandId;

  final bool accept;

  /// Returns a shallow copy of this [CalendarEventCounterDecision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarEventCounterDecision copyWith({
    _isc.UuidValue? eventId,
    _isc.UuidValue? proposalId,
    _isc.UuidValue? publicationId,
    int? generation,
    int? expectedEventRevision,
    String? sourceDigest,
    _isc.UuidValue? commandId,
    bool? accept,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarEventCounterDecision &&
            (identical(
                  other.eventId,
                  eventId,
                ) ||
                other.eventId == eventId) &&
            (identical(
                  other.proposalId,
                  proposalId,
                ) ||
                other.proposalId == proposalId) &&
            (identical(
                  other.publicationId,
                  publicationId,
                ) ||
                other.publicationId == publicationId) &&
            (identical(
                  other.generation,
                  generation,
                ) ||
                other.generation == generation) &&
            (identical(
                  other.expectedEventRevision,
                  expectedEventRevision,
                ) ||
                other.expectedEventRevision == expectedEventRevision) &&
            (identical(
                  other.sourceDigest,
                  sourceDigest,
                ) ||
                other.sourceDigest == sourceDigest) &&
            (identical(
                  other.commandId,
                  commandId,
                ) ||
                other.commandId == commandId) &&
            (identical(
                  other.accept,
                  accept,
                ) ||
                other.accept == accept);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      eventId,
      proposalId,
      publicationId,
      generation,
      expectedEventRevision,
      sourceDigest,
      commandId,
      accept,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventCounterDecision',
      'eventId': eventId.toJson(),
      'proposalId': proposalId.toJson(),
      'publicationId': publicationId.toJson(),
      'generation': generation,
      'expectedEventRevision': expectedEventRevision,
      'sourceDigest': sourceDigest,
      'commandId': commandId.toJson(),
      'accept': accept,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventCounterDecision',
      'eventId': eventId.toJson(),
      'proposalId': proposalId.toJson(),
      'publicationId': publicationId.toJson(),
      'generation': generation,
      'expectedEventRevision': expectedEventRevision,
      'sourceDigest': sourceDigest,
      'commandId': commandId.toJson(),
      'accept': accept,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarEventCounterDecisionImpl extends CalendarEventCounterDecision {
  const _CalendarEventCounterDecisionImpl({
    required _isc.UuidValue eventId,
    required _isc.UuidValue proposalId,
    required _isc.UuidValue publicationId,
    required int generation,
    required int expectedEventRevision,
    required String sourceDigest,
    required _isc.UuidValue commandId,
    required bool accept,
  }) : super._(
         eventId: eventId,
         proposalId: proposalId,
         publicationId: publicationId,
         generation: generation,
         expectedEventRevision: expectedEventRevision,
         sourceDigest: sourceDigest,
         commandId: commandId,
         accept: accept,
       );

  /// Returns a shallow copy of this [CalendarEventCounterDecision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarEventCounterDecision copyWith({
    _isc.UuidValue? eventId,
    _isc.UuidValue? proposalId,
    _isc.UuidValue? publicationId,
    int? generation,
    int? expectedEventRevision,
    String? sourceDigest,
    _isc.UuidValue? commandId,
    bool? accept,
  }) {
    return CalendarEventCounterDecision(
      eventId: eventId ?? this.eventId,
      proposalId: proposalId ?? this.proposalId,
      publicationId: publicationId ?? this.publicationId,
      generation: generation ?? this.generation,
      expectedEventRevision:
          expectedEventRevision ?? this.expectedEventRevision,
      sourceDigest: sourceDigest ?? this.sourceDigest,
      commandId: commandId ?? this.commandId,
      accept: accept ?? this.accept,
    );
  }
}

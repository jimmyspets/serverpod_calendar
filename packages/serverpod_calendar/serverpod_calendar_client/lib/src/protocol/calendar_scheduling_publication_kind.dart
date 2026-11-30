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

enum CalendarSchedulingPublicationKind implements _isc.SerializableModel {
  request,
  seriesCancel,
  occurrenceCancel,
  occurrenceRestore,
  seriesReopen,
  occurrenceRestoreWithMaster,
  rangeCancel,
  rangeRestore,
  informationPublish,
  informationCancel,
  informationReopen,
  occurrenceAdd,
  occurrenceTimingUpdate;

  static CalendarSchedulingPublicationKind fromJson(String name) {
    switch (name) {
      case 'request':
        return CalendarSchedulingPublicationKind.request;
      case 'seriesCancel':
        return CalendarSchedulingPublicationKind.seriesCancel;
      case 'occurrenceCancel':
        return CalendarSchedulingPublicationKind.occurrenceCancel;
      case 'occurrenceRestore':
        return CalendarSchedulingPublicationKind.occurrenceRestore;
      case 'seriesReopen':
        return CalendarSchedulingPublicationKind.seriesReopen;
      case 'occurrenceRestoreWithMaster':
        return CalendarSchedulingPublicationKind.occurrenceRestoreWithMaster;
      case 'rangeCancel':
        return CalendarSchedulingPublicationKind.rangeCancel;
      case 'rangeRestore':
        return CalendarSchedulingPublicationKind.rangeRestore;
      case 'informationPublish':
        return CalendarSchedulingPublicationKind.informationPublish;
      case 'informationCancel':
        return CalendarSchedulingPublicationKind.informationCancel;
      case 'informationReopen':
        return CalendarSchedulingPublicationKind.informationReopen;
      case 'occurrenceAdd':
        return CalendarSchedulingPublicationKind.occurrenceAdd;
      case 'occurrenceTimingUpdate':
        return CalendarSchedulingPublicationKind.occurrenceTimingUpdate;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "CalendarSchedulingPublicationKind"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}

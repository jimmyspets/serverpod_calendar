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
import 'dart:typed_data' as _idt;

import 'package:serverpod_calendar_client/src/protocol/calendar_alarm_action_request.dart'
    as _i5rmqzvd;
import 'package:serverpod_calendar_client/src/protocol/calendar_alarm_action_view.dart'
    as _ibm8o8wt;
import 'package:serverpod_calendar_client/src/protocol/calendar_alarm_activity_kind.dart'
    as _iyt94y9o;
import 'package:serverpod_calendar_client/src/protocol/calendar_alarm_activity_page.dart'
    as _iyhgcf6b;
import 'package:serverpod_calendar_client/src/protocol/calendar_alarm_create_request.dart'
    as _i5ky5yg6;
import 'package:serverpod_calendar_client/src/protocol/calendar_alarm_parent.dart'
    as _ihgvrd5l;
import 'package:serverpod_calendar_client/src/protocol/calendar_alarm_source_timings.dart'
    as _ify5cri5;
import 'package:serverpod_calendar_client/src/protocol/calendar_alarm_update_request.dart'
    as _iqdswnia;
import 'package:serverpod_calendar_client/src/protocol/calendar_alarm_view.dart'
    as _i39h9w7l;
import 'package:serverpod_calendar_client/src/protocol/calendar_attendee_counter_command.dart'
    as _i1owwn97;
import 'package:serverpod_calendar_client/src/protocol/calendar_attendee_counter_review.dart'
    as _ixcmd8iu;
import 'package:serverpod_calendar_client/src/protocol/calendar_attendee_counter_source.dart'
    as _i7fssh3m;
import 'package:serverpod_calendar_client/src/protocol/calendar_attendee_counter_view.dart'
    as _iplqmgi0;
import 'package:serverpod_calendar_client/src/protocol/calendar_attendee_refresh_command.dart'
    as _iisx3do1;
import 'package:serverpod_calendar_client/src/protocol/calendar_attendee_refresh_view.dart'
    as _in6v90vb;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_create_request.dart'
    as _i2zcamh9;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_export_request.dart'
    as _izvtbziu;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_import_request.dart'
    as _ilq73ar1;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_import_result.dart'
    as _iraz2mny;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_occurrence_change.dart'
    as _izaew8o2;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_occurrence_preview.dart'
    as _iv2k157u;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_occurrence_query.dart'
    as _iafnzhwk;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_receipt.dart'
    as _izuu9p5h;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_replace_request.dart'
    as _iw2usnc9;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_replace_result.dart'
    as _ihsoxc70;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_search_query.dart'
    as _inwpo91l;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_search_view.dart'
    as _ieqmn71v;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_update_request.dart'
    as _ifcp60op;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_view.dart'
    as _imwdhk62;
import 'package:serverpod_calendar_client/src/protocol/calendar_category_filter.dart'
    as _in004d9w;
import 'package:serverpod_calendar_client/src/protocol/calendar_create_request.dart'
    as _i3j5a5bv;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_counter_decision.dart'
    as _i3bnutvs;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_counter_receipt.dart'
    as _ishi0y41;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_counter_view.dart'
    as _iun1f108;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_create_request.dart'
    as _iwlxheag;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_descriptive_request.dart'
    as _icyzf4uz;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_export_request.dart'
    as _ietvbrxp;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_field_group.dart'
    as _icxx5h8a;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_future_content_request.dart'
    as _ifaqomq9;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_import_request.dart'
    as _i0or7p8q;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_import_result.dart'
    as _ilwtfn8h;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_occurrence_change.dart'
    as _ir37u2ww;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_occurrence_content_request.dart'
    as _ifjtl7wd;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_occurrence_list_query.dart'
    as _i8mlm4xn;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_occurrence_page.dart'
    as _ilw191qa;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_occurrence_preview.dart'
    as _iz6iah5n;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_occurrence_query.dart'
    as _iejw8qh7;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_page.dart'
    as _i8kstbs4;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_receipt.dart'
    as _ieh64e0q;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_replace_request.dart'
    as _imamfnav;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_replace_result.dart'
    as _ijp3g32l;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_status_request.dart'
    as _ignysrxk;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_text_metadata_request.dart'
    as _iqxo05uf;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_timing.dart'
    as _i71qtqle;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_update_request.dart'
    as _itsbll8l;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_view.dart'
    as _ixldy3zv;
import 'package:serverpod_calendar_client/src/protocol/calendar_field_group.dart'
    as _ioi1smgh;
import 'package:serverpod_calendar_client/src/protocol/calendar_free_busy_command_receipt.dart'
    as _i5urnrae;
import 'package:serverpod_calendar_client/src/protocol/calendar_free_busy_delivery_page.dart'
    as _i3831nbq;
import 'package:serverpod_calendar_client/src/protocol/calendar_free_busy_message_page.dart'
    as _i7tyc73i;
import 'package:serverpod_calendar_client/src/protocol/calendar_free_busy_message_view.dart'
    as _iwvzq2rw;
import 'package:serverpod_calendar_client/src/protocol/calendar_free_busy_outgoing_page.dart'
    as _ik1w91ry;
import 'package:serverpod_calendar_client/src/protocol/calendar_free_busy_publish_request.dart'
    as _ivwr2ua1;
import 'package:serverpod_calendar_client/src/protocol/calendar_free_busy_query.dart'
    as _isyn5yvo;
import 'package:serverpod_calendar_client/src/protocol/calendar_free_busy_reply_request.dart'
    as _i2y9zp7r;
import 'package:serverpod_calendar_client/src/protocol/calendar_free_busy_view.dart'
    as _i2cb1v6y;
import 'package:serverpod_calendar_client/src/protocol/calendar_incoming_publication_add_request.dart'
    as _i6090d5l;
import 'package:serverpod_calendar_client/src/protocol/calendar_incoming_publication_apply_request.dart'
    as _iwdp86to;
import 'package:serverpod_calendar_client/src/protocol/calendar_incoming_publication_bundle_link_view.dart'
    as _ipz50luq;
import 'package:serverpod_calendar_client/src/protocol/calendar_incoming_publication_bundle_source_view.dart'
    as _ig5frq8q;
import 'package:serverpod_calendar_client/src/protocol/calendar_incoming_publication_command_receipt.dart'
    as _iao2j8b3;
import 'package:serverpod_calendar_client/src/protocol/calendar_incoming_publication_link_view.dart'
    as _iyp9y5af;
import 'package:serverpod_calendar_client/src/protocol/calendar_incoming_publication_page.dart'
    as _ig0tohdy;
import 'package:serverpod_calendar_client/src/protocol/calendar_incoming_publication_query.dart'
    as _ie8xbo5m;
import 'package:serverpod_calendar_client/src/protocol/calendar_incoming_publication_source_view.dart'
    as _iu5fywjl;
import 'package:serverpod_calendar_client/src/protocol/calendar_incoming_publication_view.dart'
    as _ie8ofih3;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_add_apply_receipt.dart'
    as _iwio19zp;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_add_command.dart'
    as _i7dfx3i6;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_add_view.dart'
    as _i1z0rztl;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_adoption_receipt.dart'
    as _il1wwrqd;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_adoption_request.dart'
    as _iclj8t3x;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_application_view.dart'
    as _iy8rht57;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_apply_receipt.dart'
    as _iephig57;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_apply_request.dart'
    as _ilrmykvj;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_bundle_application_view.dart'
    as _i6v5qd2v;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_bundle_occurrence_response_request.dart'
    as _i54ocklt;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_bundle_occurrence_response_view.dart'
    as _is8q3tgm;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_document.dart'
    as _ig6t0ro8;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_occurrence_application_view.dart'
    as _iot0h05u;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_occurrence_apply_receipt.dart'
    as _irwikun7;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_occurrence_apply_request.dart'
    as _idv4uqrm;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_recurring_occurrence_response_request.dart'
    as _i89hvuve;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_recurring_occurrence_response_view.dart'
    as _iwll92kz;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_response_activity_view.dart'
    as _ihlye3x3;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_response_receipt.dart'
    as _iepygmya;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_response_request.dart'
    as _ifakw2kz;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_response_view.dart'
    as _ikd0esaz;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_source_view.dart'
    as _i7zq6sue;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_suffix_response_preview.dart'
    as _ii8hij7y;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_suffix_response_receipt.dart'
    as _igt6qall;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_suffix_response_request.dart'
    as _iebkvwb8;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_view.dart'
    as _igeeqe4z;
import 'package:serverpod_calendar_client/src/protocol/calendar_metadata_update_request.dart'
    as _imfz6psz;
import 'package:serverpod_calendar_client/src/protocol/calendar_mutation_receipt.dart'
    as _ibyc2v98;
import 'package:serverpod_calendar_client/src/protocol/calendar_organizer_add_command.dart'
    as _it0j86wh;
import 'package:serverpod_calendar_client/src/protocol/calendar_organizer_add_receipt.dart'
    as _iqgmwo07;
import 'package:serverpod_calendar_client/src/protocol/calendar_organizer_add_status.dart'
    as _i9whhpci;
import 'package:serverpod_calendar_client/src/protocol/calendar_page.dart'
    as _iq8vfd61;
import 'package:serverpod_calendar_client/src/protocol/calendar_presentation_update_request.dart'
    as _iju8myao;
import 'package:serverpod_calendar_client/src/protocol/calendar_protocol_metadata_update_request.dart'
    as _i3063onq;
import 'package:serverpod_calendar_client/src/protocol/calendar_refresh_page.dart'
    as _i8xezs8e;
import 'package:serverpod_calendar_client/src/protocol/calendar_refresh_resend_command.dart'
    as _i60ynkvv;
import 'package:serverpod_calendar_client/src/protocol/calendar_refresh_resend_receipt.dart'
    as _ixb7doaw;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_cancel_request.dart'
    as _i9pzc99x;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_future_cancel_request.dart'
    as _i2ajb9mf;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_future_restore_request.dart'
    as _ii7uxgkk;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_instance_responses_view.dart'
    as _io5teeym;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_occurrence_cancel_request.dart'
    as _ilzksl2h;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_occurrence_restore_request.dart'
    as _iau6rmnq;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_receipt.dart'
    as _ip6y7si3;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_reopen_request.dart'
    as _ir74ejlb;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_reply_document.dart'
    as _i9qkji17;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_reply_source_view.dart'
    as _ibmpwk5c;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_responses_view.dart'
    as _ikx44dyb;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_save_request.dart'
    as _ihl5k6te;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_view.dart'
    as _i6q8if2a;
import 'package:serverpod_calendar_client/src/protocol/calendar_settings_update_request.dart'
    as _ixxutfio;
import 'package:serverpod_calendar_client/src/protocol/calendar_source_adoption_request.dart'
    as _iyv6jaju;
import 'package:serverpod_calendar_client/src/protocol/calendar_subject_change_request.dart'
    as _i4hdn2j8;
import 'package:serverpod_calendar_client/src/protocol/calendar_subject_free_busy_export_request.dart'
    as _iiay4obb;
import 'package:serverpod_calendar_client/src/protocol/calendar_subject_free_busy_publish_request.dart'
    as _ik0sl3lg;
import 'package:serverpod_calendar_client/src/protocol/calendar_subject_view.dart'
    as _iad1u4rm;
import 'package:serverpod_calendar_client/src/protocol/calendar_supplemental_metadata_update_request.dart'
    as _i18zqkab;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_assignments_request.dart'
    as _i5f9hv45;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_create_request.dart'
    as _iy2jl335;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_export_request.dart'
    as _i3mct00g;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_field_group.dart'
    as _i6s1er1y;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_future_content_request.dart'
    as _ihm5d3db;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_history_page.dart'
    as _ih2z634b;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_history_query.dart'
    as _itbfo3vh;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_import_request.dart'
    as _iiqxekdw;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_import_result.dart'
    as _i0rbroow;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_occurrence_content_request.dart'
    as _i3yuxhmq;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_occurrence_cutoff_request.dart'
    as _i1gz8f3n;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_occurrence_preview.dart'
    as _i9hybq8z;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_occurrence_progress_request.dart'
    as _ibp8yihf;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_occurrence_query.dart'
    as _iu7ssbk5;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_occurrence_timing_request.dart'
    as _iini2o17;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_page.dart'
    as _il0k8fyg;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_progress_request.dart'
    as _ic7kx71o;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_receipt.dart'
    as _igkgk3pi;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_replace_request.dart'
    as _iuoot210;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_replace_result.dart'
    as _ifqle8yh;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_text_metadata_request.dart'
    as _iv697v9l;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_update_request.dart'
    as _i3qqxpb2;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_view.dart'
    as _iaetqlvx;
import 'package:serverpod_calendar_client/src/protocol/calendar_view.dart'
    as _i6qyw4e7;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// {@category Endpoint}
class EndpointCalendarAlarm extends _isc.EndpointRef {
  EndpointCalendarAlarm(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'serverpod_calendar.calendarAlarm';

  _ida.Future<List<_i39h9w7l.CalendarAlarmView>> list(
    _ihgvrd5l.CalendarAlarmParent parent,
  ) => caller.callServerEndpoint<List<_i39h9w7l.CalendarAlarmView>>(
    'serverpod_calendar.calendarAlarm',
    'list',
    {'parent': parent},
  );

  _ida.Future<_i39h9w7l.CalendarAlarmView?> create(
    _i5ky5yg6.CalendarAlarmCreateRequest request,
  ) => caller.callServerEndpoint<_i39h9w7l.CalendarAlarmView?>(
    'serverpod_calendar.calendarAlarm',
    'create',
    {'request': request},
  );

  _ida.Future<_ify5cri5.CalendarAlarmSourceTimings> sourceTimings(
    _ihgvrd5l.CalendarAlarmParent parent,
    String? dateZoneId,
  ) => caller.callServerEndpoint<_ify5cri5.CalendarAlarmSourceTimings>(
    'serverpod_calendar.calendarAlarm',
    'sourceTimings',
    {
      'parent': parent,
      'dateZoneId': dateZoneId,
    },
  );

  _ida.Future<_i39h9w7l.CalendarAlarmView?> adopt(
    _ihgvrd5l.CalendarAlarmParent parent,
    int expectedParentRevision,
    int sourceIndex,
    String? dateZoneId,
  ) => caller.callServerEndpoint<_i39h9w7l.CalendarAlarmView?>(
    'serverpod_calendar.calendarAlarm',
    'adopt',
    {
      'parent': parent,
      'expectedParentRevision': expectedParentRevision,
      'sourceIndex': sourceIndex,
      'dateZoneId': dateZoneId,
    },
  );

  _ida.Future<_i39h9w7l.CalendarAlarmView?> update(
    _iqdswnia.CalendarAlarmUpdateRequest request,
  ) => caller.callServerEndpoint<_i39h9w7l.CalendarAlarmView?>(
    'serverpod_calendar.calendarAlarm',
    'update',
    {'request': request},
  );

  _ida.Future<_i39h9w7l.CalendarAlarmView?> setArmed(
    _ihgvrd5l.CalendarAlarmParent parent,
    _isc.UuidValue alarmId,
    int expectedRevision,
    bool armed,
  ) => caller.callServerEndpoint<_i39h9w7l.CalendarAlarmView?>(
    'serverpod_calendar.calendarAlarm',
    'setArmed',
    {
      'parent': parent,
      'alarmId': alarmId,
      'expectedRevision': expectedRevision,
      'armed': armed,
    },
  );

  _ida.Future<void> delete(
    _ihgvrd5l.CalendarAlarmParent parent,
    _isc.UuidValue alarmId,
    int expectedRevision,
  ) => caller.callServerEndpoint<void>(
    'serverpod_calendar.calendarAlarm',
    'delete',
    {
      'parent': parent,
      'alarmId': alarmId,
      'expectedRevision': expectedRevision,
    },
  );

  _ida.Future<_ibm8o8wt.CalendarAlarmActionView?> act(
    _i5rmqzvd.CalendarAlarmActionRequest request,
  ) => caller.callServerEndpoint<_ibm8o8wt.CalendarAlarmActionView?>(
    'serverpod_calendar.calendarAlarm',
    'act',
    {'request': request},
  );

  _ida.Future<_iyhgcf6b.CalendarAlarmActivityPage> activity(
    _ihgvrd5l.CalendarAlarmParent parent,
    _isc.UuidValue alarmId,
    _iyt94y9o.CalendarAlarmActivityKind kind,
    int pageSize,
    String? cursor,
  ) => caller.callServerEndpoint<_iyhgcf6b.CalendarAlarmActivityPage>(
    'serverpod_calendar.calendarAlarm',
    'activity',
    {
      'parent': parent,
      'alarmId': alarmId,
      'kind': kind,
      'pageSize': pageSize,
      'cursor': cursor,
    },
  );
}

/// {@category Endpoint}
class EndpointCalendarAvailability extends _isc.EndpointRef {
  EndpointCalendarAvailability(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'serverpod_calendar.calendarAvailability';

  _ida.Future<_izuu9p5h.CalendarAvailabilityReceipt?> adoptSource(
    _iyv6jaju.CalendarSourceAdoptionRequest request,
  ) => caller.callServerEndpoint<_izuu9p5h.CalendarAvailabilityReceipt?>(
    'serverpod_calendar.calendarAvailability',
    'adoptSource',
    {'request': request},
  );

  _ida.Future<_ihsoxc70.CalendarAvailabilityReplaceResult> replaceFromImport(
    _iw2usnc9.CalendarAvailabilityReplaceRequest request,
  ) => caller.callServerEndpoint<_ihsoxc70.CalendarAvailabilityReplaceResult>(
    'serverpod_calendar.calendarAvailability',
    'replaceFromImport',
    {'request': request},
  );

  _ida.Future<_idt.ByteData> exportCalendar(
    _izvtbziu.CalendarAvailabilityExportRequest request,
  ) => caller.callServerEndpoint<_idt.ByteData>(
    'serverpod_calendar.calendarAvailability',
    'exportCalendar',
    {'request': request},
  );

  _ida.Future<_iraz2mny.CalendarAvailabilityImportResult> importCalendar(
    _ilq73ar1.CalendarAvailabilityImportRequest request,
  ) => caller.callServerEndpoint<_iraz2mny.CalendarAvailabilityImportResult>(
    'serverpod_calendar.calendarAvailability',
    'importCalendar',
    {'request': request},
  );

  _ida.Future<_izuu9p5h.CalendarAvailabilityReceipt?> create(
    _i2zcamh9.CalendarAvailabilityCreateRequest request,
  ) => caller.callServerEndpoint<_izuu9p5h.CalendarAvailabilityReceipt?>(
    'serverpod_calendar.calendarAvailability',
    'create',
    {'request': request},
  );

  _ida.Future<_imwdhk62.CalendarAvailabilityView> getRule(
    _isc.UuidValue availabilityId,
  ) => caller.callServerEndpoint<_imwdhk62.CalendarAvailabilityView>(
    'serverpod_calendar.calendarAvailability',
    'getRule',
    {'availabilityId': availabilityId},
  );

  _ida.Future<List<_imwdhk62.CalendarAvailabilityView>> list(
    _isc.UuidValue calendarId, {
    String? category,
  }) => caller.callServerEndpoint<List<_imwdhk62.CalendarAvailabilityView>>(
    'serverpod_calendar.calendarAvailability',
    'list',
    {
      'calendarId': calendarId,
      'category': category,
    },
  );

  _ida.Future<_izuu9p5h.CalendarAvailabilityReceipt?> update(
    _ifcp60op.CalendarAvailabilityUpdateRequest request,
  ) => caller.callServerEndpoint<_izuu9p5h.CalendarAvailabilityReceipt?>(
    'serverpod_calendar.calendarAvailability',
    'update',
    {'request': request},
  );

  _ida.Future<_izuu9p5h.CalendarAvailabilityReceipt?> updateMetadata(
    _ifcp60op.CalendarAvailabilityUpdateRequest request,
  ) => caller.callServerEndpoint<_izuu9p5h.CalendarAvailabilityReceipt?>(
    'serverpod_calendar.calendarAvailability',
    'updateMetadata',
    {'request': request},
  );

  _ida.Future<_izuu9p5h.CalendarAvailabilityReceipt?> changeOccurrence(
    _izaew8o2.CalendarAvailabilityOccurrenceChange request,
  ) => caller.callServerEndpoint<_izuu9p5h.CalendarAvailabilityReceipt?>(
    'serverpod_calendar.calendarAvailability',
    'changeOccurrence',
    {'request': request},
  );

  _ida.Future<_iv2k157u.CalendarAvailabilityOccurrencePreview> preview(
    _iafnzhwk.CalendarAvailabilityOccurrenceQuery query,
  ) => caller
      .callServerEndpoint<_iv2k157u.CalendarAvailabilityOccurrencePreview>(
        'serverpod_calendar.calendarAvailability',
        'preview',
        {'query': query},
      );

  _ida.Future<_izuu9p5h.CalendarAvailabilityReceipt?> deleteRule(
    _isc.UuidValue availabilityId,
    int expectedRevision,
  ) => caller.callServerEndpoint<_izuu9p5h.CalendarAvailabilityReceipt?>(
    'serverpod_calendar.calendarAvailability',
    'deleteRule',
    {
      'availabilityId': availabilityId,
      'expectedRevision': expectedRevision,
    },
  );
}

/// {@category Endpoint}
class EndpointCalendarAvailabilitySearch extends _isc.EndpointRef {
  EndpointCalendarAvailabilitySearch(_isc.EndpointCaller caller)
    : super(caller);

  @override
  String get name => 'serverpod_calendar.calendarAvailabilitySearch';

  _ida.Future<_idt.ByteData> exportSubjectFreeBusy(
    _iiay4obb.CalendarSubjectFreeBusyExportRequest request,
  ) => caller.callServerEndpoint<_idt.ByteData>(
    'serverpod_calendar.calendarAvailabilitySearch',
    'exportSubjectFreeBusy',
    {'request': request},
  );

  _ida.Future<_ieqmn71v.CalendarAvailabilitySearchView> search(
    _inwpo91l.CalendarAvailabilitySearchQuery query,
  ) => caller.callServerEndpoint<_ieqmn71v.CalendarAvailabilitySearchView>(
    'serverpod_calendar.calendarAvailabilitySearch',
    'search',
    {'query': query},
  );
}

/// Authenticated module wiring check; no calendar/notification domain behavior.
/// {@category Endpoint}
class EndpointCalendarDiagnostics extends _isc.EndpointRef {
  EndpointCalendarDiagnostics(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'serverpod_calendar.calendarDiagnostics';

  _ida.Future<String> check() => caller.callServerEndpoint<String>(
    'serverpod_calendar.calendarDiagnostics',
    'check',
    {},
  );
}

/// Native calendar operations. Authorization also lives in the service layer.
/// {@category Endpoint}
class EndpointCalendar extends _isc.EndpointRef {
  EndpointCalendar(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'serverpod_calendar.calendar';

  _ida.Future<_idt.ByteData> exportFreeBusy(
    _isyn5yvo.CalendarFreeBusyQuery query,
  ) => caller.callServerEndpoint<_idt.ByteData>(
    'serverpod_calendar.calendar',
    'exportFreeBusy',
    {'query': query},
  );

  _ida.Future<_i2cb1v6y.CalendarFreeBusyView> freeBusy(
    _isyn5yvo.CalendarFreeBusyQuery query,
  ) => caller.callServerEndpoint<_i2cb1v6y.CalendarFreeBusyView>(
    'serverpod_calendar.calendar',
    'freeBusy',
    {'query': query},
  );

  _ida.Future<_ibyc2v98.CalendarMutationReceipt?> create(
    _i3j5a5bv.CalendarCreateRequest request,
  ) => caller.callServerEndpoint<_ibyc2v98.CalendarMutationReceipt?>(
    'serverpod_calendar.calendar',
    'create',
    {'request': request},
  );

  _ida.Future<_i6qyw4e7.CalendarView> getCalendar(
    _isc.UuidValue calendarId,
    List<_ioi1smgh.CalendarFieldGroup> fieldGroups,
  ) => caller.callServerEndpoint<_i6qyw4e7.CalendarView>(
    'serverpod_calendar.calendar',
    'getCalendar',
    {
      'calendarId': calendarId,
      'fieldGroups': fieldGroups,
    },
  );

  _ida.Future<_iq8vfd61.CalendarPage> list({
    required int pageSize,
    required List<_ioi1smgh.CalendarFieldGroup> fieldGroups,
    String? cursor,
    _in004d9w.CalendarCategoryFilter? categoryFilter,
  }) => caller.callServerEndpoint<_iq8vfd61.CalendarPage>(
    'serverpod_calendar.calendar',
    'list',
    {
      'pageSize': pageSize,
      'fieldGroups': fieldGroups,
      'cursor': cursor,
      'categoryFilter': categoryFilter,
    },
  );

  _ida.Future<_ibyc2v98.CalendarMutationReceipt?> updateMetadata(
    _imfz6psz.CalendarMetadataUpdateRequest request,
  ) => caller.callServerEndpoint<_ibyc2v98.CalendarMutationReceipt?>(
    'serverpod_calendar.calendar',
    'updateMetadata',
    {'request': request},
  );

  _ida.Future<_ibyc2v98.CalendarMutationReceipt?> updatePresentation(
    _iju8myao.CalendarPresentationUpdateRequest request,
  ) => caller.callServerEndpoint<_ibyc2v98.CalendarMutationReceipt?>(
    'serverpod_calendar.calendar',
    'updatePresentation',
    {'request': request},
  );

  _ida.Future<_ibyc2v98.CalendarMutationReceipt?> updateProtocolMetadata(
    _i3063onq.CalendarProtocolMetadataUpdateRequest request,
  ) => caller.callServerEndpoint<_ibyc2v98.CalendarMutationReceipt?>(
    'serverpod_calendar.calendar',
    'updateProtocolMetadata',
    {'request': request},
  );

  _ida.Future<_ibyc2v98.CalendarMutationReceipt?> updateSupplementalMetadata(
    _i18zqkab.CalendarSupplementalMetadataUpdateRequest request,
  ) => caller.callServerEndpoint<_ibyc2v98.CalendarMutationReceipt?>(
    'serverpod_calendar.calendar',
    'updateSupplementalMetadata',
    {'request': request},
  );

  _ida.Future<_ibyc2v98.CalendarMutationReceipt?> updateSettings(
    _ixxutfio.CalendarSettingsUpdateRequest request,
  ) => caller.callServerEndpoint<_ibyc2v98.CalendarMutationReceipt?>(
    'serverpod_calendar.calendar',
    'updateSettings',
    {'request': request},
  );

  _ida.Future<List<_iad1u4rm.CalendarSubjectView>> subjects(
    _isc.UuidValue calendarId,
  ) => caller.callServerEndpoint<List<_iad1u4rm.CalendarSubjectView>>(
    'serverpod_calendar.calendar',
    'subjects',
    {'calendarId': calendarId},
  );

  _ida.Future<_ibyc2v98.CalendarMutationReceipt?> changeSubject(
    _i4hdn2j8.CalendarSubjectChangeRequest request,
  ) => caller.callServerEndpoint<_ibyc2v98.CalendarMutationReceipt?>(
    'serverpod_calendar.calendar',
    'changeSubject',
    {'request': request},
  );

  _ida.Future<_ibyc2v98.CalendarMutationReceipt?> delete(
    _isc.UuidValue calendarId,
    int expectedRevision,
  ) => caller.callServerEndpoint<_ibyc2v98.CalendarMutationReceipt?>(
    'serverpod_calendar.calendar',
    'delete',
    {
      'calendarId': calendarId,
      'expectedRevision': expectedRevision,
    },
  );
}

/// {@category Endpoint}
class EndpointCalendarEvent extends _isc.EndpointRef {
  EndpointCalendarEvent(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'serverpod_calendar.calendarEvent';

  _ida.Future<_i9whhpci.CalendarOrganizerAddStatus> organizerAddStatus(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<_i9whhpci.CalendarOrganizerAddStatus>(
    'serverpod_calendar.calendarEvent',
    'organizerAddStatus',
    {'eventId': eventId},
  );

  _ida.Future<_iqgmwo07.CalendarOrganizerAddReceipt> addOccurrenceAndNotify(
    _it0j86wh.CalendarOrganizerAddCommand command,
  ) => caller.callServerEndpoint<_iqgmwo07.CalendarOrganizerAddReceipt>(
    'serverpod_calendar.calendarEvent',
    'addOccurrenceAndNotify',
    {'command': command},
  );

  _ida.Future<_i8xezs8e.CalendarRefreshPage> listEventRefresh(
    _isc.UuidValue eventId,
    int pageSize,
    String? cursor,
  ) => caller.callServerEndpoint<_i8xezs8e.CalendarRefreshPage>(
    'serverpod_calendar.calendarEvent',
    'listEventRefresh',
    {
      'eventId': eventId,
      'pageSize': pageSize,
      'cursor': cursor,
    },
  );

  _ida.Future<void> dismissEventRefresh(
    _isc.UuidValue eventId,
    _isc.UuidValue requestId,
  ) => caller.callServerEndpoint<void>(
    'serverpod_calendar.calendarEvent',
    'dismissEventRefresh',
    {
      'eventId': eventId,
      'requestId': requestId,
    },
  );

  _ida.Future<_ixb7doaw.CalendarRefreshResendReceipt> resendEventRefresh(
    _i60ynkvv.CalendarRefreshResendCommand command,
  ) => caller.callServerEndpoint<_ixb7doaw.CalendarRefreshResendReceipt>(
    'serverpod_calendar.calendarEvent',
    'resendEventRefresh',
    {'command': command},
  );

  _ida.Future<_ilw191qa.CalendarEventOccurrencePage> listOccurrences(
    _i8mlm4xn.CalendarEventOccurrenceListQuery query,
  ) => caller.callServerEndpoint<_ilw191qa.CalendarEventOccurrencePage>(
    'serverpod_calendar.calendarEvent',
    'listOccurrences',
    {'query': query},
  );

  _ida.Future<_ieh64e0q.CalendarEventReceipt?> updateTextMetadata(
    _iqxo05uf.CalendarEventTextMetadataRequest request,
  ) => caller.callServerEndpoint<_ieh64e0q.CalendarEventReceipt?>(
    'serverpod_calendar.calendarEvent',
    'updateTextMetadata',
    {'request': request},
  );

  _ida.Future<_ieh64e0q.CalendarEventReceipt?> updateDescriptiveMetadata(
    _icyzf4uz.CalendarEventDescriptiveRequest request,
  ) => caller.callServerEndpoint<_ieh64e0q.CalendarEventReceipt?>(
    'serverpod_calendar.calendarEvent',
    'updateDescriptiveMetadata',
    {'request': request},
  );

  _ida.Future<_io5teeym.CalendarSchedulingInstanceResponsesView>
  schedulingInstanceResponses(
    _isc.UuidValue eventId,
    _i71qtqle.CalendarEventTiming originalStart,
  ) => caller
      .callServerEndpoint<_io5teeym.CalendarSchedulingInstanceResponsesView>(
        'serverpod_calendar.calendarEvent',
        'schedulingInstanceResponses',
        {
          'eventId': eventId,
          'originalStart': originalStart,
        },
      );

  _ida.Future<_ikx44dyb.CalendarSchedulingResponsesView> schedulingResponses(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<_ikx44dyb.CalendarSchedulingResponsesView>(
    'serverpod_calendar.calendarEvent',
    'schedulingResponses',
    {'eventId': eventId},
  );

  _ida.Future<List<_ibmpwk5c.CalendarSchedulingReplySourceView>>
  schedulingReplySources(_isc.UuidValue eventId) => caller
      .callServerEndpoint<List<_ibmpwk5c.CalendarSchedulingReplySourceView>>(
        'serverpod_calendar.calendarEvent',
        'schedulingReplySources',
        {'eventId': eventId},
      );

  _ida.Future<_i9qkji17.CalendarSchedulingReplyDocument> schedulingReplySource(
    _isc.UuidValue eventId,
    _isc.UuidValue sourceId,
  ) => caller.callServerEndpoint<_i9qkji17.CalendarSchedulingReplyDocument>(
    'serverpod_calendar.calendarEvent',
    'schedulingReplySource',
    {
      'eventId': eventId,
      'sourceId': sourceId,
    },
  );

  _ida.Future<_ip6y7si3.CalendarSchedulingReceipt> reopenPublishedAndNotify(
    _ir74ejlb.CalendarSchedulingReopenRequest request,
  ) => caller.callServerEndpoint<_ip6y7si3.CalendarSchedulingReceipt>(
    'serverpod_calendar.calendarEvent',
    'reopenPublishedAndNotify',
    {'request': request},
  );

  _ida.Future<_ip6y7si3.CalendarSchedulingReceipt> restoreOccurrenceAndNotify(
    _iau6rmnq.CalendarSchedulingOccurrenceRestoreRequest request,
  ) => caller.callServerEndpoint<_ip6y7si3.CalendarSchedulingReceipt>(
    'serverpod_calendar.calendarEvent',
    'restoreOccurrenceAndNotify',
    {'request': request},
  );

  _ida.Future<_ip6y7si3.CalendarSchedulingReceipt> cancelOccurrenceAndNotify(
    _ilzksl2h.CalendarSchedulingOccurrenceCancelRequest request,
  ) => caller.callServerEndpoint<_ip6y7si3.CalendarSchedulingReceipt>(
    'serverpod_calendar.calendarEvent',
    'cancelOccurrenceAndNotify',
    {'request': request},
  );

  _ida.Future<_ip6y7si3.CalendarSchedulingReceipt> cancelFutureAndNotify(
    _i2ajb9mf.CalendarSchedulingFutureCancelRequest request,
  ) => caller.callServerEndpoint<_ip6y7si3.CalendarSchedulingReceipt>(
    'serverpod_calendar.calendarEvent',
    'cancelFutureAndNotify',
    {'request': request},
  );

  _ida.Future<_ip6y7si3.CalendarSchedulingReceipt> restoreFutureAndNotify(
    _ii7uxgkk.CalendarSchedulingFutureRestoreRequest request,
  ) => caller.callServerEndpoint<_ip6y7si3.CalendarSchedulingReceipt>(
    'serverpod_calendar.calendarEvent',
    'restoreFutureAndNotify',
    {'request': request},
  );

  _ida.Future<List<_iun1f108.CalendarEventCounterView>> listEventCounters(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<List<_iun1f108.CalendarEventCounterView>>(
    'serverpod_calendar.calendarEvent',
    'listEventCounters',
    {'eventId': eventId},
  );

  _ida.Future<void> dismissEventCounter(
    _isc.UuidValue eventId,
    _isc.UuidValue proposalId,
  ) => caller.callServerEndpoint<void>(
    'serverpod_calendar.calendarEvent',
    'dismissEventCounter',
    {
      'eventId': eventId,
      'proposalId': proposalId,
    },
  );

  _ida.Future<String> eventCounterSource(
    _isc.UuidValue eventId,
    _isc.UuidValue proposalId,
  ) => caller.callServerEndpoint<String>(
    'serverpod_calendar.calendarEvent',
    'eventCounterSource',
    {
      'eventId': eventId,
      'proposalId': proposalId,
    },
  );

  _ida.Future<_ishi0y41.CalendarEventCounterReceipt> decideEventCounter(
    _i3bnutvs.CalendarEventCounterDecision decision,
  ) => caller.callServerEndpoint<_ishi0y41.CalendarEventCounterReceipt>(
    'serverpod_calendar.calendarEvent',
    'decideEventCounter',
    {'decision': decision},
  );

  _ida.Future<_ip6y7si3.CalendarSchedulingReceipt> saveAndPublishInformation(
    _ihl5k6te.CalendarSchedulingSaveRequest request,
  ) => caller.callServerEndpoint<_ip6y7si3.CalendarSchedulingReceipt>(
    'serverpod_calendar.calendarEvent',
    'saveAndPublishInformation',
    {'request': request},
  );

  _ida.Future<_ip6y7si3.CalendarSchedulingReceipt> cancelPublishedInformation(
    _i9pzc99x.CalendarSchedulingCancelRequest request,
  ) => caller.callServerEndpoint<_ip6y7si3.CalendarSchedulingReceipt>(
    'serverpod_calendar.calendarEvent',
    'cancelPublishedInformation',
    {'request': request},
  );

  _ida.Future<_ip6y7si3.CalendarSchedulingReceipt> reopenPublishedInformation(
    _ir74ejlb.CalendarSchedulingReopenRequest request,
  ) => caller.callServerEndpoint<_ip6y7si3.CalendarSchedulingReceipt>(
    'serverpod_calendar.calendarEvent',
    'reopenPublishedInformation',
    {'request': request},
  );

  _ida.Future<_i6q8if2a.CalendarSchedulingView> informationPublicationStatus(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<_i6q8if2a.CalendarSchedulingView>(
    'serverpod_calendar.calendarEvent',
    'informationPublicationStatus',
    {'eventId': eventId},
  );

  _ida.Future<_ip6y7si3.CalendarSchedulingReceipt> saveAndNotify(
    _ihl5k6te.CalendarSchedulingSaveRequest request,
  ) => caller.callServerEndpoint<_ip6y7si3.CalendarSchedulingReceipt>(
    'serverpod_calendar.calendarEvent',
    'saveAndNotify',
    {'request': request},
  );

  _ida.Future<_ip6y7si3.CalendarSchedulingReceipt> cancelAndNotify(
    _i9pzc99x.CalendarSchedulingCancelRequest request,
  ) => caller.callServerEndpoint<_ip6y7si3.CalendarSchedulingReceipt>(
    'serverpod_calendar.calendarEvent',
    'cancelAndNotify',
    {'request': request},
  );

  _ida.Future<_i6q8if2a.CalendarSchedulingView> schedulingStatus(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<_i6q8if2a.CalendarSchedulingView>(
    'serverpod_calendar.calendarEvent',
    'schedulingStatus',
    {'eventId': eventId},
  );

  _ida.Future<_ijp3g32l.CalendarEventReplaceResult> replaceFromImport(
    _imamfnav.CalendarEventReplaceRequest request,
  ) => caller.callServerEndpoint<_ijp3g32l.CalendarEventReplaceResult>(
    'serverpod_calendar.calendarEvent',
    'replaceFromImport',
    {'request': request},
  );

  _ida.Future<_idt.ByteData> exportEvents(
    _ietvbrxp.CalendarEventExportRequest request,
  ) => caller.callServerEndpoint<_idt.ByteData>(
    'serverpod_calendar.calendarEvent',
    'exportEvents',
    {'request': request},
  );

  _ida.Future<_ilwtfn8h.CalendarEventImportResult> importEvents(
    _i0or7p8q.CalendarEventImportRequest request,
  ) => caller.callServerEndpoint<_ilwtfn8h.CalendarEventImportResult>(
    'serverpod_calendar.calendarEvent',
    'importEvents',
    {'request': request},
  );

  _ida.Future<_ieh64e0q.CalendarEventReceipt?> create(
    _iwlxheag.CalendarEventCreateRequest request,
  ) => caller.callServerEndpoint<_ieh64e0q.CalendarEventReceipt?>(
    'serverpod_calendar.calendarEvent',
    'create',
    {'request': request},
  );

  _ida.Future<_ixldy3zv.CalendarEventView> getEvent(
    _isc.UuidValue eventId,
    List<_icxx5h8a.CalendarEventFieldGroup> groups,
  ) => caller.callServerEndpoint<_ixldy3zv.CalendarEventView>(
    'serverpod_calendar.calendarEvent',
    'getEvent',
    {
      'eventId': eventId,
      'groups': groups,
    },
  );

  _ida.Future<_i8kstbs4.CalendarEventPage> list(
    _isc.UuidValue calendarId, {
    required int pageSize,
    required List<_icxx5h8a.CalendarEventFieldGroup> fieldGroups,
    String? cursor,
    _in004d9w.CalendarCategoryFilter? categoryFilter,
  }) => caller.callServerEndpoint<_i8kstbs4.CalendarEventPage>(
    'serverpod_calendar.calendarEvent',
    'list',
    {
      'calendarId': calendarId,
      'pageSize': pageSize,
      'fieldGroups': fieldGroups,
      'cursor': cursor,
      'categoryFilter': categoryFilter,
    },
  );

  _ida.Future<_iz6iah5n.CalendarEventOccurrencePreview> preview(
    _iejw8qh7.CalendarEventOccurrenceQuery query,
  ) => caller.callServerEndpoint<_iz6iah5n.CalendarEventOccurrencePreview>(
    'serverpod_calendar.calendarEvent',
    'preview',
    {'query': query},
  );

  _ida.Future<_ieh64e0q.CalendarEventReceipt?> update(
    _itsbll8l.CalendarEventUpdateRequest request,
  ) => caller.callServerEndpoint<_ieh64e0q.CalendarEventReceipt?>(
    'serverpod_calendar.calendarEvent',
    'update',
    {'request': request},
  );

  _ida.Future<_ieh64e0q.CalendarEventReceipt?> changeStatus(
    _ignysrxk.CalendarEventStatusRequest request,
  ) => caller.callServerEndpoint<_ieh64e0q.CalendarEventReceipt?>(
    'serverpod_calendar.calendarEvent',
    'changeStatus',
    {'request': request},
  );

  _ida.Future<_ieh64e0q.CalendarEventReceipt?> changeOccurrence(
    _ir37u2ww.CalendarEventOccurrenceChange request,
  ) => caller.callServerEndpoint<_ieh64e0q.CalendarEventReceipt?>(
    'serverpod_calendar.calendarEvent',
    'changeOccurrence',
    {'request': request},
  );

  _ida.Future<_ieh64e0q.CalendarEventReceipt?> changeOccurrenceContent(
    _ifjtl7wd.CalendarEventOccurrenceContentRequest request,
  ) => caller.callServerEndpoint<_ieh64e0q.CalendarEventReceipt?>(
    'serverpod_calendar.calendarEvent',
    'changeOccurrenceContent',
    {'request': request},
  );

  _ida.Future<_ieh64e0q.CalendarEventReceipt?> changeFutureContent(
    _ifaqomq9.CalendarEventFutureContentRequest request,
  ) => caller.callServerEndpoint<_ieh64e0q.CalendarEventReceipt?>(
    'serverpod_calendar.calendarEvent',
    'changeFutureContent',
    {'request': request},
  );

  _ida.Future<_ieh64e0q.CalendarEventReceipt?> deleteEvent(
    _isc.UuidValue eventId,
    int expectedRevision,
  ) => caller.callServerEndpoint<_ieh64e0q.CalendarEventReceipt?>(
    'serverpod_calendar.calendarEvent',
    'deleteEvent',
    {
      'eventId': eventId,
      'expectedRevision': expectedRevision,
    },
  );
}

/// Private, explicit scheduling exchange. Raw trusted ingress is host-only.
/// {@category Endpoint}
class EndpointCalendarFreeBusyExchange extends _isc.EndpointRef {
  EndpointCalendarFreeBusyExchange(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'serverpod_calendar.calendarFreeBusyExchange';

  _ida.Future<_i7tyc73i.CalendarFreeBusyMessagePage> listFreeBusyInbox({
    required int pageSize,
    String? cursor,
  }) => caller.callServerEndpoint<_i7tyc73i.CalendarFreeBusyMessagePage>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'listFreeBusyInbox',
    {
      'pageSize': pageSize,
      'cursor': cursor,
    },
  );

  _ida.Future<_iwvzq2rw.CalendarFreeBusyMessageView> getFreeBusyMessage(
    _isc.UuidValue sourceId,
  ) => caller.callServerEndpoint<_iwvzq2rw.CalendarFreeBusyMessageView>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'getFreeBusyMessage',
    {'sourceId': sourceId},
  );

  _ida.Future<_idt.ByteData> getFreeBusySource(_isc.UuidValue sourceId) =>
      caller.callServerEndpoint<_idt.ByteData>(
        'serverpod_calendar.calendarFreeBusyExchange',
        'getFreeBusySource',
        {'sourceId': sourceId},
      );

  _ida.Future<_iwvzq2rw.CalendarFreeBusyMessageView> dismissFreeBusyMessage(
    _isc.UuidValue sourceId,
  ) => caller.callServerEndpoint<_iwvzq2rw.CalendarFreeBusyMessageView>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'dismissFreeBusyMessage',
    {'sourceId': sourceId},
  );

  _ida.Future<_ik1w91ry.CalendarFreeBusyOutgoingPage> listFreeBusyOutgoing({
    required int pageSize,
    String? cursor,
  }) => caller.callServerEndpoint<_ik1w91ry.CalendarFreeBusyOutgoingPage>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'listFreeBusyOutgoing',
    {
      'pageSize': pageSize,
      'cursor': cursor,
    },
  );

  _ida.Future<_i3831nbq.CalendarFreeBusyDeliveryPage> freeBusyDeliveryActivity(
    _isc.UuidValue commandId, {
    required int pageSize,
    String? cursor,
  }) => caller.callServerEndpoint<_i3831nbq.CalendarFreeBusyDeliveryPage>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'freeBusyDeliveryActivity',
    {
      'commandId': commandId,
      'pageSize': pageSize,
      'cursor': cursor,
    },
  );

  _ida.Future<_i5urnrae.CalendarFreeBusyCommandReceipt> publishFreeBusy(
    _ivwr2ua1.CalendarFreeBusyPublishRequest request,
  ) => caller.callServerEndpoint<_i5urnrae.CalendarFreeBusyCommandReceipt>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'publishFreeBusy',
    {'request': request},
  );

  _ida.Future<_i5urnrae.CalendarFreeBusyCommandReceipt> requestFreeBusy(
    _ivwr2ua1.CalendarFreeBusyPublishRequest request,
  ) => caller.callServerEndpoint<_i5urnrae.CalendarFreeBusyCommandReceipt>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'requestFreeBusy',
    {'request': request},
  );

  _ida.Future<_i5urnrae.CalendarFreeBusyCommandReceipt> publishSubjectFreeBusy(
    _ik0sl3lg.CalendarSubjectFreeBusyPublishRequest request,
  ) => caller.callServerEndpoint<_i5urnrae.CalendarFreeBusyCommandReceipt>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'publishSubjectFreeBusy',
    {'request': request},
  );

  _ida.Future<_i5urnrae.CalendarFreeBusyCommandReceipt> replyFreeBusy(
    _i2y9zp7r.CalendarFreeBusyReplyRequest request,
  ) => caller.callServerEndpoint<_i5urnrae.CalendarFreeBusyCommandReceipt>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'replyFreeBusy',
    {'request': request},
  );

  _ida.Future<_i5urnrae.CalendarFreeBusyCommandReceipt> refuseFreeBusy(
    _i2y9zp7r.CalendarFreeBusyReplyRequest request,
  ) => caller.callServerEndpoint<_i5urnrae.CalendarFreeBusyCommandReceipt>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'refuseFreeBusy',
    {'request': request},
  );

  _ida.Future<_i5urnrae.CalendarFreeBusyCommandReceipt> withdrawFreeBusyCommand(
    _isc.UuidValue commandId,
  ) => caller.callServerEndpoint<_i5urnrae.CalendarFreeBusyCommandReceipt>(
    'serverpod_calendar.calendarFreeBusyExchange',
    'withdrawFreeBusyCommand',
    {'commandId': commandId},
  );
}

/// {@category Endpoint}
class EndpointCalendarIncomingPublication extends _isc.EndpointRef {
  EndpointCalendarIncomingPublication(_isc.EndpointCaller caller)
    : super(caller);

  @override
  String get name => 'serverpod_calendar.calendarIncomingPublication';

  _ida.Future<_ig0tohdy.CalendarIncomingPublicationPage> list(
    _ie8xbo5m.CalendarIncomingPublicationQuery query,
  ) => caller.callServerEndpoint<_ig0tohdy.CalendarIncomingPublicationPage>(
    'serverpod_calendar.calendarIncomingPublication',
    'list',
    {'query': query},
  );

  _ida.Future<_ie8ofih3.CalendarIncomingPublicationView> getEntry(
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<_ie8ofih3.CalendarIncomingPublicationView>(
    'serverpod_calendar.calendarIncomingPublication',
    'getEntry',
    {'id': id},
  );

  _ida.Future<_iu5fywjl.CalendarIncomingPublicationSourceView> getSource(
    _isc.UuidValue id,
    _isc.UuidValue sourceId,
  ) => caller
      .callServerEndpoint<_iu5fywjl.CalendarIncomingPublicationSourceView>(
        'serverpod_calendar.calendarIncomingPublication',
        'getSource',
        {
          'id': id,
          'sourceId': sourceId,
        },
      );

  _ida.Future<void> dismiss(
    _isc.UuidValue id,
    int expectedRevision,
  ) => caller.callServerEndpoint<void>(
    'serverpod_calendar.calendarIncomingPublication',
    'dismiss',
    {
      'id': id,
      'expectedRevision': expectedRevision,
    },
  );

  _ida.Future<_iyp9y5af.CalendarIncomingPublicationLinkView?> getLink(
    _isc.UuidValue id,
  ) =>
      caller.callServerEndpoint<_iyp9y5af.CalendarIncomingPublicationLinkView?>(
        'serverpod_calendar.calendarIncomingPublication',
        'getLink',
        {'id': id},
      );

  _ida.Future<_iao2j8b3.CalendarIncomingPublicationCommandReceipt>
  addToCalendar(_i6090d5l.CalendarIncomingPublicationAddRequest input) => caller
      .callServerEndpoint<_iao2j8b3.CalendarIncomingPublicationCommandReceipt>(
        'serverpod_calendar.calendarIncomingPublication',
        'addToCalendar',
        {'input': input},
      );

  _ida.Future<_iao2j8b3.CalendarIncomingPublicationCommandReceipt> applySource(
    _iwdp86to.CalendarIncomingPublicationApplyRequest input,
  ) => caller
      .callServerEndpoint<_iao2j8b3.CalendarIncomingPublicationCommandReceipt>(
        'serverpod_calendar.calendarIncomingPublication',
        'applySource',
        {'input': input},
      );

  _ida.Future<_ig5frq8q.CalendarIncomingPublicationBundleSourceView>
  getBundleSource(
    _isc.UuidValue id,
    _isc.UuidValue sourceId,
  ) =>
      caller.callServerEndpoint<
        _ig5frq8q.CalendarIncomingPublicationBundleSourceView
      >(
        'serverpod_calendar.calendarIncomingPublication',
        'getBundleSource',
        {
          'id': id,
          'sourceId': sourceId,
        },
      );

  _ida.Future<_ipz50luq.CalendarIncomingPublicationBundleLinkView?>
  getBundleLink(_isc.UuidValue id) => caller
      .callServerEndpoint<_ipz50luq.CalendarIncomingPublicationBundleLinkView?>(
        'serverpod_calendar.calendarIncomingPublication',
        'getBundleLink',
        {'id': id},
      );

  _ida.Future<_iao2j8b3.CalendarIncomingPublicationCommandReceipt>
  addBundleToCalendar(
    _i6090d5l.CalendarIncomingPublicationAddRequest input,
  ) => caller
      .callServerEndpoint<_iao2j8b3.CalendarIncomingPublicationCommandReceipt>(
        'serverpod_calendar.calendarIncomingPublication',
        'addBundleToCalendar',
        {'input': input},
      );

  _ida.Future<_iao2j8b3.CalendarIncomingPublicationCommandReceipt>
  applyBundleSource(
    _iwdp86to.CalendarIncomingPublicationApplyRequest input,
  ) => caller
      .callServerEndpoint<_iao2j8b3.CalendarIncomingPublicationCommandReceipt>(
        'serverpod_calendar.calendarIncomingPublication',
        'applyBundleSource',
        {'input': input},
      );
}

/// {@category Endpoint}
class EndpointCalendarInvitation extends _isc.EndpointRef {
  EndpointCalendarInvitation(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'serverpod_calendar.calendarInvitation';

  _ida.Future<_ixcmd8iu.CalendarAttendeeCounterReview> attendeeCounters(
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<_ixcmd8iu.CalendarAttendeeCounterReview>(
    'serverpod_calendar.calendarInvitation',
    'attendeeCounters',
    {'id': id},
  );

  _ida.Future<_iplqmgi0.CalendarAttendeeCounterView> proposeAttendeeCounter(
    _i1owwn97.CalendarAttendeeCounterCommand command,
  ) => caller.callServerEndpoint<_iplqmgi0.CalendarAttendeeCounterView>(
    'serverpod_calendar.calendarInvitation',
    'proposeAttendeeCounter',
    {'command': command},
  );

  _ida.Future<_i7fssh3m.CalendarAttendeeCounterSource> attendeeCounterSource(
    _isc.UuidValue id,
    _isc.UuidValue proposalId,
  ) => caller.callServerEndpoint<_i7fssh3m.CalendarAttendeeCounterSource>(
    'serverpod_calendar.calendarInvitation',
    'attendeeCounterSource',
    {
      'id': id,
      'proposalId': proposalId,
    },
  );

  _ida.Future<List<_i1z0rztl.CalendarInvitationAddView>> additions(
    _isc.UuidValue? id,
  ) => caller.callServerEndpoint<List<_i1z0rztl.CalendarInvitationAddView>>(
    'serverpod_calendar.calendarInvitation',
    'additions',
    {'id': id},
  );

  _ida.Future<void> dismissAddition(_isc.UuidValue noticeId) =>
      caller.callServerEndpoint<void>(
        'serverpod_calendar.calendarInvitation',
        'dismissAddition',
        {'noticeId': noticeId},
      );

  _ida.Future<_iwio19zp.CalendarInvitationAddApplyReceipt> applyAddition(
    _i7dfx3i6.CalendarInvitationAddCommand command,
  ) => caller.callServerEndpoint<_iwio19zp.CalendarInvitationAddApplyReceipt>(
    'serverpod_calendar.calendarInvitation',
    'applyAddition',
    {'command': command},
  );

  _ida.Future<_in6v90vb.CalendarAttendeeRefreshView> attendeeRefresh(
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<_in6v90vb.CalendarAttendeeRefreshView>(
    'serverpod_calendar.calendarInvitation',
    'attendeeRefresh',
    {'id': id},
  );

  _ida.Future<_in6v90vb.CalendarAttendeeRefreshView> requestAttendeeRefresh(
    _iisx3do1.CalendarAttendeeRefreshCommand command,
  ) => caller.callServerEndpoint<_in6v90vb.CalendarAttendeeRefreshView>(
    'serverpod_calendar.calendarInvitation',
    'requestAttendeeRefresh',
    {'command': command},
  );

  _ida.Future<List<_igeeqe4z.CalendarInvitationView>> list() =>
      caller.callServerEndpoint<List<_igeeqe4z.CalendarInvitationView>>(
        'serverpod_calendar.calendarInvitation',
        'list',
        {},
      );

  _ida.Future<_igeeqe4z.CalendarInvitationView> getInvitation(
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<_igeeqe4z.CalendarInvitationView>(
    'serverpod_calendar.calendarInvitation',
    'getInvitation',
    {'id': id},
  );

  _ida.Future<List<_i7zq6sue.CalendarInvitationSourceView>> sources(
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<List<_i7zq6sue.CalendarInvitationSourceView>>(
    'serverpod_calendar.calendarInvitation',
    'sources',
    {'id': id},
  );

  _ida.Future<_ig6t0ro8.CalendarInvitationDocument> source(
    _isc.UuidValue id,
    _isc.UuidValue sourceId,
  ) => caller.callServerEndpoint<_ig6t0ro8.CalendarInvitationDocument>(
    'serverpod_calendar.calendarInvitation',
    'source',
    {
      'id': id,
      'sourceId': sourceId,
    },
  );

  _ida.Future<void> dismiss(
    _isc.UuidValue id,
    int expectedRevision,
  ) => caller.callServerEndpoint<void>(
    'serverpod_calendar.calendarInvitation',
    'dismiss',
    {
      'id': id,
      'expectedRevision': expectedRevision,
    },
  );

  _ida.Future<_il1wwrqd.CalendarInvitationAdoptionReceipt?> link(
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<_il1wwrqd.CalendarInvitationAdoptionReceipt?>(
    'serverpod_calendar.calendarInvitation',
    'link',
    {'id': id},
  );

  _ida.Future<_il1wwrqd.CalendarInvitationAdoptionReceipt> adopt(
    _iclj8t3x.CalendarInvitationAdoptionRequest request,
  ) => caller.callServerEndpoint<_il1wwrqd.CalendarInvitationAdoptionReceipt>(
    'serverpod_calendar.calendarInvitation',
    'adopt',
    {'request': request},
  );

  _ida.Future<_iy8rht57.CalendarInvitationApplicationView> application(
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<_iy8rht57.CalendarInvitationApplicationView>(
    'serverpod_calendar.calendarInvitation',
    'application',
    {'id': id},
  );

  _ida.Future<_i6v5qd2v.CalendarInvitationBundleApplicationView>
  bundleApplication(_isc.UuidValue id) => caller
      .callServerEndpoint<_i6v5qd2v.CalendarInvitationBundleApplicationView>(
        'serverpod_calendar.calendarInvitation',
        'bundleApplication',
        {'id': id},
      );

  _ida.Future<_i6v5qd2v.CalendarInvitationBundleApplicationView>
  detachedBundleApplication(_isc.UuidValue id) => caller
      .callServerEndpoint<_i6v5qd2v.CalendarInvitationBundleApplicationView>(
        'serverpod_calendar.calendarInvitation',
        'detachedBundleApplication',
        {'id': id},
      );

  _ida.Future<_iephig57.CalendarInvitationApplyReceipt>
  applyDetachedBundleUpdate(
    _ilrmykvj.CalendarInvitationApplyRequest request,
    _i71qtqle.CalendarEventTiming original,
  ) => caller.callServerEndpoint<_iephig57.CalendarInvitationApplyReceipt>(
    'serverpod_calendar.calendarInvitation',
    'applyDetachedBundleUpdate',
    {
      'request': request,
      'original': original,
    },
  );

  _ida.Future<_iephig57.CalendarInvitationApplyReceipt> applyBundleUpdate(
    _ilrmykvj.CalendarInvitationApplyRequest request,
  ) => caller.callServerEndpoint<_iephig57.CalendarInvitationApplyReceipt>(
    'serverpod_calendar.calendarInvitation',
    'applyBundleUpdate',
    {'request': request},
  );

  _ida.Future<_iephig57.CalendarInvitationApplyReceipt> applyUpdate(
    _ilrmykvj.CalendarInvitationApplyRequest request,
  ) => caller.callServerEndpoint<_iephig57.CalendarInvitationApplyReceipt>(
    'serverpod_calendar.calendarInvitation',
    'applyUpdate',
    {'request': request},
  );

  _ida.Future<_iephig57.CalendarInvitationApplyReceipt> applyCancellation(
    _ilrmykvj.CalendarInvitationApplyRequest request,
  ) => caller.callServerEndpoint<_iephig57.CalendarInvitationApplyReceipt>(
    'serverpod_calendar.calendarInvitation',
    'applyCancellation',
    {'request': request},
  );

  _ida.Future<_iot0h05u.CalendarInvitationOccurrenceApplicationView>
  occurrenceApplication(_isc.UuidValue id) =>
      caller.callServerEndpoint<
        _iot0h05u.CalendarInvitationOccurrenceApplicationView
      >(
        'serverpod_calendar.calendarInvitation',
        'occurrenceApplication',
        {'id': id},
      );

  _ida.Future<_iot0h05u.CalendarInvitationOccurrenceApplicationView>
  rangeApplication(_isc.UuidValue id) =>
      caller.callServerEndpoint<
        _iot0h05u.CalendarInvitationOccurrenceApplicationView
      >(
        'serverpod_calendar.calendarInvitation',
        'rangeApplication',
        {'id': id},
      );

  _ida.Future<_iot0h05u.CalendarInvitationOccurrenceApplicationView>
  rangeRestorationApplication(_isc.UuidValue id) =>
      caller.callServerEndpoint<
        _iot0h05u.CalendarInvitationOccurrenceApplicationView
      >(
        'serverpod_calendar.calendarInvitation',
        'rangeRestorationApplication',
        {'id': id},
      );

  _ida.Future<_irwikun7.CalendarInvitationOccurrenceApplyReceipt>
  applyRangeRestoration(
    _idv4uqrm.CalendarInvitationOccurrenceApplyRequest request,
  ) => caller
      .callServerEndpoint<_irwikun7.CalendarInvitationOccurrenceApplyReceipt>(
        'serverpod_calendar.calendarInvitation',
        'applyRangeRestoration',
        {'request': request},
      );

  _ida.Future<_irwikun7.CalendarInvitationOccurrenceApplyReceipt>
  applyRangeUpdate(
    _idv4uqrm.CalendarInvitationOccurrenceApplyRequest request,
  ) => caller
      .callServerEndpoint<_irwikun7.CalendarInvitationOccurrenceApplyReceipt>(
        'serverpod_calendar.calendarInvitation',
        'applyRangeUpdate',
        {'request': request},
      );

  _ida.Future<_irwikun7.CalendarInvitationOccurrenceApplyReceipt>
  applyRangeCancellation(
    _idv4uqrm.CalendarInvitationOccurrenceApplyRequest request,
  ) => caller
      .callServerEndpoint<_irwikun7.CalendarInvitationOccurrenceApplyReceipt>(
        'serverpod_calendar.calendarInvitation',
        'applyRangeCancellation',
        {'request': request},
      );

  _ida.Future<_irwikun7.CalendarInvitationOccurrenceApplyReceipt>
  applyOccurrenceUpdate(
    _idv4uqrm.CalendarInvitationOccurrenceApplyRequest request,
  ) => caller
      .callServerEndpoint<_irwikun7.CalendarInvitationOccurrenceApplyReceipt>(
        'serverpod_calendar.calendarInvitation',
        'applyOccurrenceUpdate',
        {'request': request},
      );

  _ida.Future<_irwikun7.CalendarInvitationOccurrenceApplyReceipt>
  applyOccurrenceCancellation(
    _idv4uqrm.CalendarInvitationOccurrenceApplyRequest request,
  ) => caller
      .callServerEndpoint<_irwikun7.CalendarInvitationOccurrenceApplyReceipt>(
        'serverpod_calendar.calendarInvitation',
        'applyOccurrenceCancellation',
        {'request': request},
      );

  _ida.Future<_iephig57.CalendarInvitationApplyReceipt> applyBundleCancellation(
    _ilrmykvj.CalendarInvitationApplyRequest request,
  ) => caller.callServerEndpoint<_iephig57.CalendarInvitationApplyReceipt>(
    'serverpod_calendar.calendarInvitation',
    'applyBundleCancellation',
    {'request': request},
  );

  _ida.Future<_iephig57.CalendarInvitationApplyReceipt> applyBundleReopening(
    _ilrmykvj.CalendarInvitationApplyRequest request,
  ) => caller.callServerEndpoint<_iephig57.CalendarInvitationApplyReceipt>(
    'serverpod_calendar.calendarInvitation',
    'applyBundleReopening',
    {'request': request},
  );

  _ida.Future<_ikd0esaz.CalendarInvitationResponseView> response(
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<_ikd0esaz.CalendarInvitationResponseView>(
    'serverpod_calendar.calendarInvitation',
    'response',
    {'id': id},
  );

  _ida.Future<List<_ihlye3x3.CalendarInvitationResponseActivityView>>
  responseActivity(_isc.UuidValue id) =>
      caller.callServerEndpoint<
        List<_ihlye3x3.CalendarInvitationResponseActivityView>
      >(
        'serverpod_calendar.calendarInvitation',
        'responseActivity',
        {'id': id},
      );

  _ida.Future<_iepygmya.CalendarInvitationResponseReceipt> sendResponse(
    _ifakw2kz.CalendarInvitationResponseRequest request,
  ) => caller.callServerEndpoint<_iepygmya.CalendarInvitationResponseReceipt>(
    'serverpod_calendar.calendarInvitation',
    'sendResponse',
    {'request': request},
  );

  _ida.Future<_ikd0esaz.CalendarInvitationResponseView> bundleResponse(
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<_ikd0esaz.CalendarInvitationResponseView>(
    'serverpod_calendar.calendarInvitation',
    'bundleResponse',
    {'id': id},
  );

  _ida.Future<List<_ihlye3x3.CalendarInvitationResponseActivityView>>
  bundleResponseActivity(_isc.UuidValue id) =>
      caller.callServerEndpoint<
        List<_ihlye3x3.CalendarInvitationResponseActivityView>
      >(
        'serverpod_calendar.calendarInvitation',
        'bundleResponseActivity',
        {'id': id},
      );

  _ida.Future<_iepygmya.CalendarInvitationResponseReceipt> sendBundleResponse(
    _ifakw2kz.CalendarInvitationResponseRequest request,
  ) => caller.callServerEndpoint<_iepygmya.CalendarInvitationResponseReceipt>(
    'serverpod_calendar.calendarInvitation',
    'sendBundleResponse',
    {'request': request},
  );

  _ida.Future<_is8q3tgm.CalendarInvitationBundleOccurrenceResponseView>
  bundleOccurrenceResponse(
    _isc.UuidValue id,
    _i71qtqle.CalendarEventTiming originalStart,
  ) =>
      caller.callServerEndpoint<
        _is8q3tgm.CalendarInvitationBundleOccurrenceResponseView
      >(
        'serverpod_calendar.calendarInvitation',
        'bundleOccurrenceResponse',
        {
          'id': id,
          'originalStart': originalStart,
        },
      );

  _ida.Future<List<_ihlye3x3.CalendarInvitationResponseActivityView>>
  bundleOccurrenceResponseActivity(
    _isc.UuidValue id,
    _i71qtqle.CalendarEventTiming originalStart,
  ) =>
      caller.callServerEndpoint<
        List<_ihlye3x3.CalendarInvitationResponseActivityView>
      >(
        'serverpod_calendar.calendarInvitation',
        'bundleOccurrenceResponseActivity',
        {
          'id': id,
          'originalStart': originalStart,
        },
      );

  _ida.Future<_iepygmya.CalendarInvitationResponseReceipt>
  sendBundleOccurrenceResponse(
    _i54ocklt.CalendarInvitationBundleOccurrenceResponseRequest request,
  ) => caller.callServerEndpoint<_iepygmya.CalendarInvitationResponseReceipt>(
    'serverpod_calendar.calendarInvitation',
    'sendBundleOccurrenceResponse',
    {'request': request},
  );

  _ida.Future<_iwll92kz.CalendarInvitationRecurringOccurrenceResponseView>
  recurringOccurrenceResponse(
    _isc.UuidValue id,
    _i71qtqle.CalendarEventTiming originalStart,
  ) =>
      caller.callServerEndpoint<
        _iwll92kz.CalendarInvitationRecurringOccurrenceResponseView
      >(
        'serverpod_calendar.calendarInvitation',
        'recurringOccurrenceResponse',
        {
          'id': id,
          'originalStart': originalStart,
        },
      );

  _ida.Future<List<_ihlye3x3.CalendarInvitationResponseActivityView>>
  recurringOccurrenceResponseActivity(
    _isc.UuidValue id,
    _i71qtqle.CalendarEventTiming originalStart,
  ) =>
      caller.callServerEndpoint<
        List<_ihlye3x3.CalendarInvitationResponseActivityView>
      >(
        'serverpod_calendar.calendarInvitation',
        'recurringOccurrenceResponseActivity',
        {
          'id': id,
          'originalStart': originalStart,
        },
      );

  _ida.Future<_iepygmya.CalendarInvitationResponseReceipt>
  sendRecurringOccurrenceResponse(
    _i89hvuve.CalendarInvitationRecurringOccurrenceResponseRequest request,
  ) => caller.callServerEndpoint<_iepygmya.CalendarInvitationResponseReceipt>(
    'serverpod_calendar.calendarInvitation',
    'sendRecurringOccurrenceResponse',
    {'request': request},
  );

  _ida.Future<_ii8hij7y.CalendarInvitationSuffixResponsePreview>
  occurrenceSuffixResponse(
    _isc.UuidValue id,
    _i71qtqle.CalendarEventTiming firstOriginal,
    _i71qtqle.CalendarEventTiming lastOriginal,
  ) => caller
      .callServerEndpoint<_ii8hij7y.CalendarInvitationSuffixResponsePreview>(
        'serverpod_calendar.calendarInvitation',
        'occurrenceSuffixResponse',
        {
          'id': id,
          'firstOriginal': firstOriginal,
          'lastOriginal': lastOriginal,
        },
      );

  _ida.Future<_igt6qall.CalendarInvitationSuffixResponseReceipt>
  sendOccurrenceSuffixResponse(
    _iebkvwb8.CalendarInvitationSuffixResponseRequest request,
  ) => caller
      .callServerEndpoint<_igt6qall.CalendarInvitationSuffixResponseReceipt>(
        'serverpod_calendar.calendarInvitation',
        'sendOccurrenceSuffixResponse',
        {'request': request},
      );
}

/// {@category Endpoint}
class EndpointCalendarTask extends _isc.EndpointRef {
  EndpointCalendarTask(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'serverpod_calendar.calendarTask';

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> cancelFuture(
    _i1gz8f3n.CalendarTaskOccurrenceCutoffRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'cancelFuture',
    {'request': request},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> restoreFuture(
    _i1gz8f3n.CalendarTaskOccurrenceCutoffRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'restoreFuture',
    {'request': request},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> updateTextMetadata(
    _iv697v9l.CalendarTaskTextMetadataRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'updateTextMetadata',
    {'request': request},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> adoptSource(
    _iyv6jaju.CalendarSourceAdoptionRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'adoptSource',
    {'request': request},
  );

  _ida.Future<_ifqle8yh.CalendarTaskReplaceResult> replaceFromImport(
    _iuoot210.CalendarTaskReplaceRequest request,
  ) => caller.callServerEndpoint<_ifqle8yh.CalendarTaskReplaceResult>(
    'serverpod_calendar.calendarTask',
    'replaceFromImport',
    {'request': request},
  );

  _ida.Future<_idt.ByteData> exportTasks(
    _i3mct00g.CalendarTaskExportRequest request,
  ) => caller.callServerEndpoint<_idt.ByteData>(
    'serverpod_calendar.calendarTask',
    'exportTasks',
    {'request': request},
  );

  _ida.Future<_i0rbroow.CalendarTaskImportResult> importTasks(
    _iiqxekdw.CalendarTaskImportRequest request,
  ) => caller.callServerEndpoint<_i0rbroow.CalendarTaskImportResult>(
    'serverpod_calendar.calendarTask',
    'importTasks',
    {'request': request},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> create(
    _iy2jl335.CalendarTaskCreateRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'create',
    {'request': request},
  );

  _ida.Future<_iaetqlvx.CalendarTaskView> getTask(
    _isc.UuidValue taskId,
    List<_i6s1er1y.CalendarTaskFieldGroup> groups,
  ) => caller.callServerEndpoint<_iaetqlvx.CalendarTaskView>(
    'serverpod_calendar.calendarTask',
    'getTask',
    {
      'taskId': taskId,
      'groups': groups,
    },
  );

  _ida.Future<_il0k8fyg.CalendarTaskPage> list(
    _isc.UuidValue calendarId, {
    required int pageSize,
    required List<_i6s1er1y.CalendarTaskFieldGroup> fieldGroups,
    String? cursor,
    _in004d9w.CalendarCategoryFilter? categoryFilter,
  }) => caller.callServerEndpoint<_il0k8fyg.CalendarTaskPage>(
    'serverpod_calendar.calendarTask',
    'list',
    {
      'calendarId': calendarId,
      'pageSize': pageSize,
      'fieldGroups': fieldGroups,
      'cursor': cursor,
      'categoryFilter': categoryFilter,
    },
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> update(
    _i3qqxpb2.CalendarTaskUpdateRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'update',
    {'request': request},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> changeProgress(
    _ic7kx71o.CalendarTaskProgressRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'changeProgress',
    {'request': request},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> changeAssignments(
    _i5f9hv45.CalendarTaskAssignmentsRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'changeAssignments',
    {'request': request},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> deleteTask(
    _isc.UuidValue taskId,
    int expectedRevision,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'deleteTask',
    {
      'taskId': taskId,
      'expectedRevision': expectedRevision,
    },
  );

  _ida.Future<_i9hybq8z.CalendarTaskOccurrencePreview> previewOccurrences(
    _iu7ssbk5.CalendarTaskOccurrenceQuery query,
  ) => caller.callServerEndpoint<_i9hybq8z.CalendarTaskOccurrencePreview>(
    'serverpod_calendar.calendarTask',
    'previewOccurrences',
    {'query': query},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> changeOccurrenceTiming(
    _iini2o17.CalendarTaskOccurrenceTimingRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'changeOccurrenceTiming',
    {'request': request},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> changeOccurrenceProgress(
    _ibp8yihf.CalendarTaskOccurrenceProgressRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'changeOccurrenceProgress',
    {'request': request},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> changeOccurrenceContent(
    _i3yuxhmq.CalendarTaskOccurrenceContentRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'changeOccurrenceContent',
    {'request': request},
  );

  _ida.Future<_igkgk3pi.CalendarTaskReceipt?> changeFutureContent(
    _ihm5d3db.CalendarTaskFutureContentRequest request,
  ) => caller.callServerEndpoint<_igkgk3pi.CalendarTaskReceipt?>(
    'serverpod_calendar.calendarTask',
    'changeFutureContent',
    {'request': request},
  );

  _ida.Future<_ih2z634b.CalendarTaskHistoryPage> occurrenceHistory(
    _itbfo3vh.CalendarTaskHistoryQuery query,
  ) => caller.callServerEndpoint<_ih2z634b.CalendarTaskHistoryPage>(
    'serverpod_calendar.calendarTask',
    'occurrenceHistory',
    {'query': query},
  );
}

class Caller extends _isc.ModuleEndpointCaller {
  Caller(_isc.ServerpodClientShared client) : super(client);

  late final EndpointCalendarAlarm calendarAlarm = EndpointCalendarAlarm(this);

  late final EndpointCalendarAvailability calendarAvailability =
      EndpointCalendarAvailability(this);

  late final EndpointCalendarAvailabilitySearch calendarAvailabilitySearch =
      EndpointCalendarAvailabilitySearch(this);

  late final EndpointCalendarDiagnostics calendarDiagnostics =
      EndpointCalendarDiagnostics(this);

  late final EndpointCalendar calendar = EndpointCalendar(this);

  late final EndpointCalendarEvent calendarEvent = EndpointCalendarEvent(this);

  late final EndpointCalendarFreeBusyExchange calendarFreeBusyExchange =
      EndpointCalendarFreeBusyExchange(this);

  late final EndpointCalendarIncomingPublication calendarIncomingPublication =
      EndpointCalendarIncomingPublication(this);

  late final EndpointCalendarInvitation calendarInvitation =
      EndpointCalendarInvitation(this);

  late final EndpointCalendarTask calendarTask = EndpointCalendarTask(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'serverpod_calendar.calendarAlarm': calendarAlarm,
    'serverpod_calendar.calendarAvailability': calendarAvailability,
    'serverpod_calendar.calendarAvailabilitySearch': calendarAvailabilitySearch,
    'serverpod_calendar.calendarDiagnostics': calendarDiagnostics,
    'serverpod_calendar.calendar': calendar,
    'serverpod_calendar.calendarEvent': calendarEvent,
    'serverpod_calendar.calendarFreeBusyExchange': calendarFreeBusyExchange,
    'serverpod_calendar.calendarIncomingPublication':
        calendarIncomingPublication,
    'serverpod_calendar.calendarInvitation': calendarInvitation,
    'serverpod_calendar.calendarTask': calendarTask,
  };
}

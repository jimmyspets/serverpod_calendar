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
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_action_request.dart'
    as _i4jzmye1;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_activity_kind.dart'
    as _iry1yxo8;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_create_request.dart'
    as _i8n3ncsd;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_parent.dart'
    as _i3f0y8iu;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_update_request.dart'
    as _ihgcomoc;
import 'package:serverpod_calendar_server/src/generated/calendar_attendee_counter_command.dart'
    as _it8cgguc;
import 'package:serverpod_calendar_server/src/generated/calendar_attendee_refresh_command.dart'
    as _ivkavtfp;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_create_request.dart'
    as _iys46g3v;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_export_request.dart'
    as _imnneju4;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_import_request.dart'
    as _itxm78f7;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_occurrence_change.dart'
    as _ihzf1dkn;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_occurrence_query.dart'
    as _idgpm5rc;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_replace_request.dart'
    as _iu4nsjvo;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_search_query.dart'
    as _iirwhdxv;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_update_request.dart'
    as _i2zdh4d8;
import 'package:serverpod_calendar_server/src/generated/calendar_category_filter.dart'
    as _ith8xeb5;
import 'package:serverpod_calendar_server/src/generated/calendar_create_request.dart'
    as _i287wpc6;
import 'package:serverpod_calendar_server/src/generated/calendar_event_counter_decision.dart'
    as _ilru1419;
import 'package:serverpod_calendar_server/src/generated/calendar_event_create_request.dart'
    as _ixcfd9h0;
import 'package:serverpod_calendar_server/src/generated/calendar_event_descriptive_request.dart'
    as _irn5q4mc;
import 'package:serverpod_calendar_server/src/generated/calendar_event_export_request.dart'
    as _i6dxskz2;
import 'package:serverpod_calendar_server/src/generated/calendar_event_field_group.dart'
    as _il5gdr09;
import 'package:serverpod_calendar_server/src/generated/calendar_event_future_content_request.dart'
    as _iq9kxxbr;
import 'package:serverpod_calendar_server/src/generated/calendar_event_import_request.dart'
    as _iqjmvy9m;
import 'package:serverpod_calendar_server/src/generated/calendar_event_occurrence_change.dart'
    as _ixyxs14v;
import 'package:serverpod_calendar_server/src/generated/calendar_event_occurrence_content_request.dart'
    as _is52sdtb;
import 'package:serverpod_calendar_server/src/generated/calendar_event_occurrence_list_query.dart'
    as _i4otvlq0;
import 'package:serverpod_calendar_server/src/generated/calendar_event_occurrence_query.dart'
    as _i7o3kzld;
import 'package:serverpod_calendar_server/src/generated/calendar_event_replace_request.dart'
    as _i6eqxu43;
import 'package:serverpod_calendar_server/src/generated/calendar_event_status_request.dart'
    as _ib916yyf;
import 'package:serverpod_calendar_server/src/generated/calendar_event_text_metadata_request.dart'
    as _iowqejyn;
import 'package:serverpod_calendar_server/src/generated/calendar_event_timing.dart'
    as _i3rsvgvx;
import 'package:serverpod_calendar_server/src/generated/calendar_event_update_request.dart'
    as _iabs06xo;
import 'package:serverpod_calendar_server/src/generated/calendar_field_group.dart'
    as _i3d02yxy;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_publish_request.dart'
    as _izrclvdh;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_query.dart'
    as _imwtl5fr;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_reply_request.dart'
    as _i62tyvsw;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_add_request.dart'
    as _ixdjc3o1;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_apply_request.dart'
    as _inbibr77;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_query.dart'
    as _ixepoeah;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_add_command.dart'
    as _ijuemlkq;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_adoption_request.dart'
    as _ia1wppub;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_apply_request.dart'
    as _i3h34hei;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_bundle_occurrence_response_request.dart'
    as _i21ov7xc;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_occurrence_apply_request.dart'
    as _ituh8bkh;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_recurring_occurrence_response_request.dart'
    as _ia9u0mnt;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_response_request.dart'
    as _iemmwj8c;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_suffix_response_request.dart'
    as _imz0p8ii;
import 'package:serverpod_calendar_server/src/generated/calendar_metadata_update_request.dart'
    as _io29vhgw;
import 'package:serverpod_calendar_server/src/generated/calendar_organizer_add_command.dart'
    as _ih2pnkxw;
import 'package:serverpod_calendar_server/src/generated/calendar_presentation_update_request.dart'
    as _i1sjay6c;
import 'package:serverpod_calendar_server/src/generated/calendar_protocol_metadata_update_request.dart'
    as _i53ouodu;
import 'package:serverpod_calendar_server/src/generated/calendar_refresh_resend_command.dart'
    as _idrwihi2;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_cancel_request.dart'
    as _ih6si8n9;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_future_cancel_request.dart'
    as _i94uqkmt;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_future_restore_request.dart'
    as _ik03rg78;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_occurrence_cancel_request.dart'
    as _ihunri6y;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_occurrence_restore_request.dart'
    as _ij9idrbi;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_reopen_request.dart'
    as _idfk8xbx;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_save_request.dart'
    as _igziosqt;
import 'package:serverpod_calendar_server/src/generated/calendar_settings_update_request.dart'
    as _i3f5mgyk;
import 'package:serverpod_calendar_server/src/generated/calendar_source_adoption_request.dart'
    as _ihtgmve1;
import 'package:serverpod_calendar_server/src/generated/calendar_subject_change_request.dart'
    as _ib1wmljm;
import 'package:serverpod_calendar_server/src/generated/calendar_subject_free_busy_export_request.dart'
    as _iluepsko;
import 'package:serverpod_calendar_server/src/generated/calendar_subject_free_busy_publish_request.dart'
    as _i4v47y46;
import 'package:serverpod_calendar_server/src/generated/calendar_supplemental_metadata_update_request.dart'
    as _ito4h8gf;
import 'package:serverpod_calendar_server/src/generated/calendar_task_assignments_request.dart'
    as _iuliypfa;
import 'package:serverpod_calendar_server/src/generated/calendar_task_create_request.dart'
    as _i9cxsmu8;
import 'package:serverpod_calendar_server/src/generated/calendar_task_export_request.dart'
    as _iqudlnxz;
import 'package:serverpod_calendar_server/src/generated/calendar_task_field_group.dart'
    as _ik0gz7r1;
import 'package:serverpod_calendar_server/src/generated/calendar_task_future_content_request.dart'
    as _ijwyy9b8;
import 'package:serverpod_calendar_server/src/generated/calendar_task_history_query.dart'
    as _issl6zlo;
import 'package:serverpod_calendar_server/src/generated/calendar_task_import_request.dart'
    as _in2ug0m6;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_content_request.dart'
    as _ien69b9c;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_cutoff_request.dart'
    as _i6ovmism;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_progress_request.dart'
    as _ingyryea;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_query.dart'
    as _i3q14sij;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_timing_request.dart'
    as _i4pulpcp;
import 'package:serverpod_calendar_server/src/generated/calendar_task_progress_request.dart'
    as _ilb9fjz5;
import 'package:serverpod_calendar_server/src/generated/calendar_task_replace_request.dart'
    as _ibprdq7s;
import 'package:serverpod_calendar_server/src/generated/calendar_task_text_metadata_request.dart'
    as _i2kaqe7j;
import 'package:serverpod_calendar_server/src/generated/calendar_task_update_request.dart'
    as _ifljty0a;
import 'package:serverpod_notifications_server/serverpod_notifications_server.dart'
    as _ik9lwgjh;

import '../endpoints/calendar_alarm_endpoint.dart' as _ifkkyj2z;
import '../endpoints/calendar_availability_endpoint.dart' as _imcvujmp;
import '../endpoints/calendar_availability_search_endpoint.dart' as _icfitiep;
import '../endpoints/calendar_diagnostics_endpoint.dart' as _icr8drn5;
import '../endpoints/calendar_endpoint.dart' as _inx4l1vp;
import '../endpoints/calendar_event_endpoint.dart' as _ibwv0suj;
import '../endpoints/calendar_free_busy_exchange_endpoint.dart' as _ihk21zy9;
import '../endpoints/calendar_incoming_publication_endpoint.dart' as _i5ugt0hi;
import '../endpoints/calendar_invitation_endpoint.dart' as _iolttv0d;
import '../endpoints/calendar_task_endpoint.dart' as _i4tukef9;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_notifications'] = _ik9lwgjh.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'calendarAlarm': _ifkkyj2z.CalendarAlarmEndpoint()
        ..initialize(
          server,
          'calendarAlarm',
          'serverpod_calendar',
        ),
      'calendarAvailability': _imcvujmp.CalendarAvailabilityEndpoint()
        ..initialize(
          server,
          'calendarAvailability',
          'serverpod_calendar',
        ),
      'calendarAvailabilitySearch':
          _icfitiep.CalendarAvailabilitySearchEndpoint()..initialize(
            server,
            'calendarAvailabilitySearch',
            'serverpod_calendar',
          ),
      'calendarDiagnostics': _icr8drn5.CalendarDiagnosticsEndpoint()
        ..initialize(
          server,
          'calendarDiagnostics',
          'serverpod_calendar',
        ),
      'calendar': _inx4l1vp.CalendarEndpoint()
        ..initialize(
          server,
          'calendar',
          'serverpod_calendar',
        ),
      'calendarEvent': _ibwv0suj.CalendarEventEndpoint()
        ..initialize(
          server,
          'calendarEvent',
          'serverpod_calendar',
        ),
      'calendarFreeBusyExchange': _ihk21zy9.CalendarFreeBusyExchangeEndpoint()
        ..initialize(
          server,
          'calendarFreeBusyExchange',
          'serverpod_calendar',
        ),
      'calendarIncomingPublication':
          _i5ugt0hi.CalendarIncomingPublicationEndpoint()..initialize(
            server,
            'calendarIncomingPublication',
            'serverpod_calendar',
          ),
      'calendarInvitation': _iolttv0d.CalendarInvitationEndpoint()
        ..initialize(
          server,
          'calendarInvitation',
          'serverpod_calendar',
        ),
      'calendarTask': _i4tukef9.CalendarTaskEndpoint()
        ..initialize(
          server,
          'calendarTask',
          'serverpod_calendar',
        ),
    };
    connectors['calendarAlarm'] = _is.EndpointConnector(
      name: 'calendarAlarm',
      endpoint: endpoints['calendarAlarm']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'parent': _is.ParameterDescription(
              name: 'parent',
              type: _is.getType<_i3f0y8iu.CalendarAlarmParent>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAlarm']
                          as _ifkkyj2z.CalendarAlarmEndpoint)
                      .list(
                        session,
                        params['parent'],
                      ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i8n3ncsd.CalendarAlarmCreateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAlarm']
                          as _ifkkyj2z.CalendarAlarmEndpoint)
                      .create(
                        session,
                        params['request'],
                      ),
        ),
        'sourceTimings': _is.MethodConnector(
          name: 'sourceTimings',
          params: {
            'parent': _is.ParameterDescription(
              name: 'parent',
              type: _is.getType<_i3f0y8iu.CalendarAlarmParent>(),
              nullable: false,
            ),
            'dateZoneId': _is.ParameterDescription(
              name: 'dateZoneId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAlarm']
                          as _ifkkyj2z.CalendarAlarmEndpoint)
                      .sourceTimings(
                        session,
                        params['parent'],
                        params['dateZoneId'],
                      ),
        ),
        'adopt': _is.MethodConnector(
          name: 'adopt',
          params: {
            'parent': _is.ParameterDescription(
              name: 'parent',
              type: _is.getType<_i3f0y8iu.CalendarAlarmParent>(),
              nullable: false,
            ),
            'expectedParentRevision': _is.ParameterDescription(
              name: 'expectedParentRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sourceIndex': _is.ParameterDescription(
              name: 'sourceIndex',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'dateZoneId': _is.ParameterDescription(
              name: 'dateZoneId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAlarm']
                          as _ifkkyj2z.CalendarAlarmEndpoint)
                      .adopt(
                        session,
                        params['parent'],
                        params['expectedParentRevision'],
                        params['sourceIndex'],
                        params['dateZoneId'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ihgcomoc.CalendarAlarmUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAlarm']
                          as _ifkkyj2z.CalendarAlarmEndpoint)
                      .update(
                        session,
                        params['request'],
                      ),
        ),
        'setArmed': _is.MethodConnector(
          name: 'setArmed',
          params: {
            'parent': _is.ParameterDescription(
              name: 'parent',
              type: _is.getType<_i3f0y8iu.CalendarAlarmParent>(),
              nullable: false,
            ),
            'alarmId': _is.ParameterDescription(
              name: 'alarmId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'expectedRevision': _is.ParameterDescription(
              name: 'expectedRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'armed': _is.ParameterDescription(
              name: 'armed',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAlarm']
                          as _ifkkyj2z.CalendarAlarmEndpoint)
                      .setArmed(
                        session,
                        params['parent'],
                        params['alarmId'],
                        params['expectedRevision'],
                        params['armed'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'parent': _is.ParameterDescription(
              name: 'parent',
              type: _is.getType<_i3f0y8iu.CalendarAlarmParent>(),
              nullable: false,
            ),
            'alarmId': _is.ParameterDescription(
              name: 'alarmId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'expectedRevision': _is.ParameterDescription(
              name: 'expectedRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAlarm']
                          as _ifkkyj2z.CalendarAlarmEndpoint)
                      .delete(
                        session,
                        params['parent'],
                        params['alarmId'],
                        params['expectedRevision'],
                      ),
        ),
        'act': _is.MethodConnector(
          name: 'act',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i4jzmye1.CalendarAlarmActionRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAlarm']
                          as _ifkkyj2z.CalendarAlarmEndpoint)
                      .act(
                        session,
                        params['request'],
                      ),
        ),
        'activity': _is.MethodConnector(
          name: 'activity',
          params: {
            'parent': _is.ParameterDescription(
              name: 'parent',
              type: _is.getType<_i3f0y8iu.CalendarAlarmParent>(),
              nullable: false,
            ),
            'alarmId': _is.ParameterDescription(
              name: 'alarmId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<_iry1yxo8.CalendarAlarmActivityKind>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cursor': _is.ParameterDescription(
              name: 'cursor',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAlarm']
                          as _ifkkyj2z.CalendarAlarmEndpoint)
                      .activity(
                        session,
                        params['parent'],
                        params['alarmId'],
                        params['kind'],
                        params['pageSize'],
                        params['cursor'],
                      ),
        ),
      },
    );
    connectors['calendarAvailability'] = _is.EndpointConnector(
      name: 'calendarAvailability',
      endpoint: endpoints['calendarAvailability']!,
      methodConnectors: {
        'adoptSource': _is.MethodConnector(
          name: 'adoptSource',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ihtgmve1.CalendarSourceAdoptionRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .adoptSource(
                        session,
                        params['request'],
                      ),
        ),
        'replaceFromImport': _is.MethodConnector(
          name: 'replaceFromImport',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iu4nsjvo.CalendarAvailabilityReplaceRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .replaceFromImport(
                        session,
                        params['request'],
                      ),
        ),
        'exportCalendar': _is.MethodConnector(
          name: 'exportCalendar',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_imnneju4.CalendarAvailabilityExportRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .exportCalendar(
                        session,
                        params['request'],
                      ),
        ),
        'importCalendar': _is.MethodConnector(
          name: 'importCalendar',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_itxm78f7.CalendarAvailabilityImportRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .importCalendar(
                        session,
                        params['request'],
                      ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iys46g3v.CalendarAvailabilityCreateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .create(
                        session,
                        params['request'],
                      ),
        ),
        'getRule': _is.MethodConnector(
          name: 'getRule',
          params: {
            'availabilityId': _is.ParameterDescription(
              name: 'availabilityId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .getRule(
                        session,
                        params['availabilityId'],
                      ),
        ),
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'calendarId': _is.ParameterDescription(
              name: 'calendarId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .list(
                        session,
                        params['calendarId'],
                        category: params['category'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i2zdh4d8.CalendarAvailabilityUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .update(
                        session,
                        params['request'],
                      ),
        ),
        'updateMetadata': _is.MethodConnector(
          name: 'updateMetadata',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i2zdh4d8.CalendarAvailabilityUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .updateMetadata(
                        session,
                        params['request'],
                      ),
        ),
        'changeOccurrence': _is.MethodConnector(
          name: 'changeOccurrence',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_ihzf1dkn.CalendarAvailabilityOccurrenceChange>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .changeOccurrence(
                        session,
                        params['request'],
                      ),
        ),
        'preview': _is.MethodConnector(
          name: 'preview',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is
                  .getType<_idgpm5rc.CalendarAvailabilityOccurrenceQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .preview(
                        session,
                        params['query'],
                      ),
        ),
        'deleteRule': _is.MethodConnector(
          name: 'deleteRule',
          params: {
            'availabilityId': _is.ParameterDescription(
              name: 'availabilityId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'expectedRevision': _is.ParameterDescription(
              name: 'expectedRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailability']
                          as _imcvujmp.CalendarAvailabilityEndpoint)
                      .deleteRule(
                        session,
                        params['availabilityId'],
                        params['expectedRevision'],
                      ),
        ),
      },
    );
    connectors['calendarAvailabilitySearch'] = _is.EndpointConnector(
      name: 'calendarAvailabilitySearch',
      endpoint: endpoints['calendarAvailabilitySearch']!,
      methodConnectors: {
        'exportSubjectFreeBusy': _is.MethodConnector(
          name: 'exportSubjectFreeBusy',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_iluepsko.CalendarSubjectFreeBusyExportRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailabilitySearch']
                          as _icfitiep.CalendarAvailabilitySearchEndpoint)
                      .exportSubjectFreeBusy(
                        session,
                        params['request'],
                      ),
        ),
        'search': _is.MethodConnector(
          name: 'search',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<_iirwhdxv.CalendarAvailabilitySearchQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarAvailabilitySearch']
                          as _icfitiep.CalendarAvailabilitySearchEndpoint)
                      .search(
                        session,
                        params['query'],
                      ),
        ),
      },
    );
    connectors['calendarDiagnostics'] = _is.EndpointConnector(
      name: 'calendarDiagnostics',
      endpoint: endpoints['calendarDiagnostics']!,
      methodConnectors: {
        'check': _is.MethodConnector(
          name: 'check',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarDiagnostics']
                          as _icr8drn5.CalendarDiagnosticsEndpoint)
                      .check(session),
        ),
      },
    );
    connectors['calendar'] = _is.EndpointConnector(
      name: 'calendar',
      endpoint: endpoints['calendar']!,
      methodConnectors: {
        'exportFreeBusy': _is.MethodConnector(
          name: 'exportFreeBusy',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<_imwtl5fr.CalendarFreeBusyQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint)
                  .exportFreeBusy(
                    session,
                    params['query'],
                  ),
        ),
        'freeBusy': _is.MethodConnector(
          name: 'freeBusy',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<_imwtl5fr.CalendarFreeBusyQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint)
                  .freeBusy(
                    session,
                    params['query'],
                  ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i287wpc6.CalendarCreateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint).create(
                    session,
                    params['request'],
                  ),
        ),
        'getCalendar': _is.MethodConnector(
          name: 'getCalendar',
          params: {
            'calendarId': _is.ParameterDescription(
              name: 'calendarId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'fieldGroups': _is.ParameterDescription(
              name: 'fieldGroups',
              type: _is.getType<List<_i3d02yxy.CalendarFieldGroup>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint)
                  .getCalendar(
                    session,
                    params['calendarId'],
                    params['fieldGroups'],
                  ),
        ),
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fieldGroups': _is.ParameterDescription(
              name: 'fieldGroups',
              type: _is.getType<List<_i3d02yxy.CalendarFieldGroup>>(),
              nullable: false,
            ),
            'cursor': _is.ParameterDescription(
              name: 'cursor',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'categoryFilter': _is.ParameterDescription(
              name: 'categoryFilter',
              type: _is.getType<_ith8xeb5.CalendarCategoryFilter?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint).list(
                    session,
                    pageSize: params['pageSize'],
                    fieldGroups: params['fieldGroups'],
                    cursor: params['cursor'],
                    categoryFilter: params['categoryFilter'],
                  ),
        ),
        'updateMetadata': _is.MethodConnector(
          name: 'updateMetadata',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_io29vhgw.CalendarMetadataUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint)
                  .updateMetadata(
                    session,
                    params['request'],
                  ),
        ),
        'updatePresentation': _is.MethodConnector(
          name: 'updatePresentation',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i1sjay6c.CalendarPresentationUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint)
                  .updatePresentation(
                    session,
                    params['request'],
                  ),
        ),
        'updateProtocolMetadata': _is.MethodConnector(
          name: 'updateProtocolMetadata',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_i53ouodu.CalendarProtocolMetadataUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint)
                  .updateProtocolMetadata(
                    session,
                    params['request'],
                  ),
        ),
        'updateSupplementalMetadata': _is.MethodConnector(
          name: 'updateSupplementalMetadata',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<
                    _ito4h8gf.CalendarSupplementalMetadataUpdateRequest
                  >(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint)
                  .updateSupplementalMetadata(
                    session,
                    params['request'],
                  ),
        ),
        'updateSettings': _is.MethodConnector(
          name: 'updateSettings',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i3f5mgyk.CalendarSettingsUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint)
                  .updateSettings(
                    session,
                    params['request'],
                  ),
        ),
        'subjects': _is.MethodConnector(
          name: 'subjects',
          params: {
            'calendarId': _is.ParameterDescription(
              name: 'calendarId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint)
                  .subjects(
                    session,
                    params['calendarId'],
                  ),
        ),
        'changeSubject': _is.MethodConnector(
          name: 'changeSubject',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ib1wmljm.CalendarSubjectChangeRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint)
                  .changeSubject(
                    session,
                    params['request'],
                  ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'calendarId': _is.ParameterDescription(
              name: 'calendarId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'expectedRevision': _is.ParameterDescription(
              name: 'expectedRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendar'] as _inx4l1vp.CalendarEndpoint).delete(
                    session,
                    params['calendarId'],
                    params['expectedRevision'],
                  ),
        ),
      },
    );
    connectors['calendarEvent'] = _is.EndpointConnector(
      name: 'calendarEvent',
      endpoint: endpoints['calendarEvent']!,
      methodConnectors: {
        'organizerAddStatus': _is.MethodConnector(
          name: 'organizerAddStatus',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .organizerAddStatus(
                        session,
                        params['eventId'],
                      ),
        ),
        'addOccurrenceAndNotify': _is.MethodConnector(
          name: 'addOccurrenceAndNotify',
          params: {
            'command': _is.ParameterDescription(
              name: 'command',
              type: _is.getType<_ih2pnkxw.CalendarOrganizerAddCommand>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .addOccurrenceAndNotify(
                        session,
                        params['command'],
                      ),
        ),
        'listEventRefresh': _is.MethodConnector(
          name: 'listEventRefresh',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cursor': _is.ParameterDescription(
              name: 'cursor',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .listEventRefresh(
                        session,
                        params['eventId'],
                        params['pageSize'],
                        params['cursor'],
                      ),
        ),
        'dismissEventRefresh': _is.MethodConnector(
          name: 'dismissEventRefresh',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .dismissEventRefresh(
                        session,
                        params['eventId'],
                        params['requestId'],
                      ),
        ),
        'resendEventRefresh': _is.MethodConnector(
          name: 'resendEventRefresh',
          params: {
            'command': _is.ParameterDescription(
              name: 'command',
              type: _is.getType<_idrwihi2.CalendarRefreshResendCommand>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .resendEventRefresh(
                        session,
                        params['command'],
                      ),
        ),
        'listOccurrences': _is.MethodConnector(
          name: 'listOccurrences',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<_i4otvlq0.CalendarEventOccurrenceListQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .listOccurrences(
                        session,
                        params['query'],
                      ),
        ),
        'updateTextMetadata': _is.MethodConnector(
          name: 'updateTextMetadata',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iowqejyn.CalendarEventTextMetadataRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .updateTextMetadata(
                        session,
                        params['request'],
                      ),
        ),
        'updateDescriptiveMetadata': _is.MethodConnector(
          name: 'updateDescriptiveMetadata',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_irn5q4mc.CalendarEventDescriptiveRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .updateDescriptiveMetadata(
                        session,
                        params['request'],
                      ),
        ),
        'schedulingInstanceResponses': _is.MethodConnector(
          name: 'schedulingInstanceResponses',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'originalStart': _is.ParameterDescription(
              name: 'originalStart',
              type: _is.getType<_i3rsvgvx.CalendarEventTiming>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .schedulingInstanceResponses(
                        session,
                        params['eventId'],
                        params['originalStart'],
                      ),
        ),
        'schedulingResponses': _is.MethodConnector(
          name: 'schedulingResponses',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .schedulingResponses(
                        session,
                        params['eventId'],
                      ),
        ),
        'schedulingReplySources': _is.MethodConnector(
          name: 'schedulingReplySources',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .schedulingReplySources(
                        session,
                        params['eventId'],
                      ),
        ),
        'schedulingReplySource': _is.MethodConnector(
          name: 'schedulingReplySource',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sourceId': _is.ParameterDescription(
              name: 'sourceId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .schedulingReplySource(
                        session,
                        params['eventId'],
                        params['sourceId'],
                      ),
        ),
        'reopenPublishedAndNotify': _is.MethodConnector(
          name: 'reopenPublishedAndNotify',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_idfk8xbx.CalendarSchedulingReopenRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .reopenPublishedAndNotify(
                        session,
                        params['request'],
                      ),
        ),
        'restoreOccurrenceAndNotify': _is.MethodConnector(
          name: 'restoreOccurrenceAndNotify',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<
                    _ij9idrbi.CalendarSchedulingOccurrenceRestoreRequest
                  >(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .restoreOccurrenceAndNotify(
                        session,
                        params['request'],
                      ),
        ),
        'cancelOccurrenceAndNotify': _is.MethodConnector(
          name: 'cancelOccurrenceAndNotify',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<
                    _ihunri6y.CalendarSchedulingOccurrenceCancelRequest
                  >(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .cancelOccurrenceAndNotify(
                        session,
                        params['request'],
                      ),
        ),
        'cancelFutureAndNotify': _is.MethodConnector(
          name: 'cancelFutureAndNotify',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_i94uqkmt.CalendarSchedulingFutureCancelRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .cancelFutureAndNotify(
                        session,
                        params['request'],
                      ),
        ),
        'restoreFutureAndNotify': _is.MethodConnector(
          name: 'restoreFutureAndNotify',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_ik03rg78.CalendarSchedulingFutureRestoreRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .restoreFutureAndNotify(
                        session,
                        params['request'],
                      ),
        ),
        'listEventCounters': _is.MethodConnector(
          name: 'listEventCounters',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .listEventCounters(
                        session,
                        params['eventId'],
                      ),
        ),
        'dismissEventCounter': _is.MethodConnector(
          name: 'dismissEventCounter',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'proposalId': _is.ParameterDescription(
              name: 'proposalId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .dismissEventCounter(
                        session,
                        params['eventId'],
                        params['proposalId'],
                      ),
        ),
        'eventCounterSource': _is.MethodConnector(
          name: 'eventCounterSource',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'proposalId': _is.ParameterDescription(
              name: 'proposalId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .eventCounterSource(
                        session,
                        params['eventId'],
                        params['proposalId'],
                      ),
        ),
        'decideEventCounter': _is.MethodConnector(
          name: 'decideEventCounter',
          params: {
            'decision': _is.ParameterDescription(
              name: 'decision',
              type: _is.getType<_ilru1419.CalendarEventCounterDecision>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .decideEventCounter(
                        session,
                        params['decision'],
                      ),
        ),
        'saveAndPublishInformation': _is.MethodConnector(
          name: 'saveAndPublishInformation',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_igziosqt.CalendarSchedulingSaveRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .saveAndPublishInformation(
                        session,
                        params['request'],
                      ),
        ),
        'cancelPublishedInformation': _is.MethodConnector(
          name: 'cancelPublishedInformation',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ih6si8n9.CalendarSchedulingCancelRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .cancelPublishedInformation(
                        session,
                        params['request'],
                      ),
        ),
        'reopenPublishedInformation': _is.MethodConnector(
          name: 'reopenPublishedInformation',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_idfk8xbx.CalendarSchedulingReopenRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .reopenPublishedInformation(
                        session,
                        params['request'],
                      ),
        ),
        'informationPublicationStatus': _is.MethodConnector(
          name: 'informationPublicationStatus',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .informationPublicationStatus(
                        session,
                        params['eventId'],
                      ),
        ),
        'saveAndNotify': _is.MethodConnector(
          name: 'saveAndNotify',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_igziosqt.CalendarSchedulingSaveRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .saveAndNotify(
                        session,
                        params['request'],
                      ),
        ),
        'cancelAndNotify': _is.MethodConnector(
          name: 'cancelAndNotify',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ih6si8n9.CalendarSchedulingCancelRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .cancelAndNotify(
                        session,
                        params['request'],
                      ),
        ),
        'schedulingStatus': _is.MethodConnector(
          name: 'schedulingStatus',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .schedulingStatus(
                        session,
                        params['eventId'],
                      ),
        ),
        'replaceFromImport': _is.MethodConnector(
          name: 'replaceFromImport',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i6eqxu43.CalendarEventReplaceRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .replaceFromImport(
                        session,
                        params['request'],
                      ),
        ),
        'exportEvents': _is.MethodConnector(
          name: 'exportEvents',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i6dxskz2.CalendarEventExportRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .exportEvents(
                        session,
                        params['request'],
                      ),
        ),
        'importEvents': _is.MethodConnector(
          name: 'importEvents',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iqjmvy9m.CalendarEventImportRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .importEvents(
                        session,
                        params['request'],
                      ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ixcfd9h0.CalendarEventCreateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .create(
                        session,
                        params['request'],
                      ),
        ),
        'getEvent': _is.MethodConnector(
          name: 'getEvent',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'groups': _is.ParameterDescription(
              name: 'groups',
              type: _is.getType<List<_il5gdr09.CalendarEventFieldGroup>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .getEvent(
                        session,
                        params['eventId'],
                        params['groups'],
                      ),
        ),
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'calendarId': _is.ParameterDescription(
              name: 'calendarId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fieldGroups': _is.ParameterDescription(
              name: 'fieldGroups',
              type: _is.getType<List<_il5gdr09.CalendarEventFieldGroup>>(),
              nullable: false,
            ),
            'cursor': _is.ParameterDescription(
              name: 'cursor',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'categoryFilter': _is.ParameterDescription(
              name: 'categoryFilter',
              type: _is.getType<_ith8xeb5.CalendarCategoryFilter?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .list(
                        session,
                        params['calendarId'],
                        pageSize: params['pageSize'],
                        fieldGroups: params['fieldGroups'],
                        cursor: params['cursor'],
                        categoryFilter: params['categoryFilter'],
                      ),
        ),
        'preview': _is.MethodConnector(
          name: 'preview',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<_i7o3kzld.CalendarEventOccurrenceQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .preview(
                        session,
                        params['query'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iabs06xo.CalendarEventUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .update(
                        session,
                        params['request'],
                      ),
        ),
        'changeStatus': _is.MethodConnector(
          name: 'changeStatus',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ib916yyf.CalendarEventStatusRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .changeStatus(
                        session,
                        params['request'],
                      ),
        ),
        'changeOccurrence': _is.MethodConnector(
          name: 'changeOccurrence',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ixyxs14v.CalendarEventOccurrenceChange>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .changeOccurrence(
                        session,
                        params['request'],
                      ),
        ),
        'changeOccurrenceContent': _is.MethodConnector(
          name: 'changeOccurrenceContent',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_is52sdtb.CalendarEventOccurrenceContentRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .changeOccurrenceContent(
                        session,
                        params['request'],
                      ),
        ),
        'changeFutureContent': _is.MethodConnector(
          name: 'changeFutureContent',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iq9kxxbr.CalendarEventFutureContentRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .changeFutureContent(
                        session,
                        params['request'],
                      ),
        ),
        'deleteEvent': _is.MethodConnector(
          name: 'deleteEvent',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'expectedRevision': _is.ParameterDescription(
              name: 'expectedRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarEvent']
                          as _ibwv0suj.CalendarEventEndpoint)
                      .deleteEvent(
                        session,
                        params['eventId'],
                        params['expectedRevision'],
                      ),
        ),
      },
    );
    connectors['calendarFreeBusyExchange'] = _is.EndpointConnector(
      name: 'calendarFreeBusyExchange',
      endpoint: endpoints['calendarFreeBusyExchange']!,
      methodConnectors: {
        'listFreeBusyInbox': _is.MethodConnector(
          name: 'listFreeBusyInbox',
          params: {
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cursor': _is.ParameterDescription(
              name: 'cursor',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .listFreeBusyInbox(
                        session,
                        pageSize: params['pageSize'],
                        cursor: params['cursor'],
                      ),
        ),
        'getFreeBusyMessage': _is.MethodConnector(
          name: 'getFreeBusyMessage',
          params: {
            'sourceId': _is.ParameterDescription(
              name: 'sourceId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .getFreeBusyMessage(
                        session,
                        params['sourceId'],
                      ),
        ),
        'getFreeBusySource': _is.MethodConnector(
          name: 'getFreeBusySource',
          params: {
            'sourceId': _is.ParameterDescription(
              name: 'sourceId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .getFreeBusySource(
                        session,
                        params['sourceId'],
                      ),
        ),
        'dismissFreeBusyMessage': _is.MethodConnector(
          name: 'dismissFreeBusyMessage',
          params: {
            'sourceId': _is.ParameterDescription(
              name: 'sourceId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .dismissFreeBusyMessage(
                        session,
                        params['sourceId'],
                      ),
        ),
        'listFreeBusyOutgoing': _is.MethodConnector(
          name: 'listFreeBusyOutgoing',
          params: {
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cursor': _is.ParameterDescription(
              name: 'cursor',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .listFreeBusyOutgoing(
                        session,
                        pageSize: params['pageSize'],
                        cursor: params['cursor'],
                      ),
        ),
        'freeBusyDeliveryActivity': _is.MethodConnector(
          name: 'freeBusyDeliveryActivity',
          params: {
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cursor': _is.ParameterDescription(
              name: 'cursor',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .freeBusyDeliveryActivity(
                        session,
                        params['commandId'],
                        pageSize: params['pageSize'],
                        cursor: params['cursor'],
                      ),
        ),
        'publishFreeBusy': _is.MethodConnector(
          name: 'publishFreeBusy',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_izrclvdh.CalendarFreeBusyPublishRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .publishFreeBusy(
                        session,
                        params['request'],
                      ),
        ),
        'requestFreeBusy': _is.MethodConnector(
          name: 'requestFreeBusy',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_izrclvdh.CalendarFreeBusyPublishRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .requestFreeBusy(
                        session,
                        params['request'],
                      ),
        ),
        'publishSubjectFreeBusy': _is.MethodConnector(
          name: 'publishSubjectFreeBusy',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_i4v47y46.CalendarSubjectFreeBusyPublishRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .publishSubjectFreeBusy(
                        session,
                        params['request'],
                      ),
        ),
        'replyFreeBusy': _is.MethodConnector(
          name: 'replyFreeBusy',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i62tyvsw.CalendarFreeBusyReplyRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .replyFreeBusy(
                        session,
                        params['request'],
                      ),
        ),
        'refuseFreeBusy': _is.MethodConnector(
          name: 'refuseFreeBusy',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i62tyvsw.CalendarFreeBusyReplyRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .refuseFreeBusy(
                        session,
                        params['request'],
                      ),
        ),
        'withdrawFreeBusyCommand': _is.MethodConnector(
          name: 'withdrawFreeBusyCommand',
          params: {
            'commandId': _is.ParameterDescription(
              name: 'commandId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarFreeBusyExchange']
                          as _ihk21zy9.CalendarFreeBusyExchangeEndpoint)
                      .withdrawFreeBusyCommand(
                        session,
                        params['commandId'],
                      ),
        ),
      },
    );
    connectors['calendarIncomingPublication'] = _is.EndpointConnector(
      name: 'calendarIncomingPublication',
      endpoint: endpoints['calendarIncomingPublication']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<_ixepoeah.CalendarIncomingPublicationQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .list(
                        session,
                        params['query'],
                      ),
        ),
        'getEntry': _is.MethodConnector(
          name: 'getEntry',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .getEntry(
                        session,
                        params['id'],
                      ),
        ),
        'getSource': _is.MethodConnector(
          name: 'getSource',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sourceId': _is.ParameterDescription(
              name: 'sourceId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .getSource(
                        session,
                        params['id'],
                        params['sourceId'],
                      ),
        ),
        'dismiss': _is.MethodConnector(
          name: 'dismiss',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'expectedRevision': _is.ParameterDescription(
              name: 'expectedRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .dismiss(
                        session,
                        params['id'],
                        params['expectedRevision'],
                      ),
        ),
        'getLink': _is.MethodConnector(
          name: 'getLink',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .getLink(
                        session,
                        params['id'],
                      ),
        ),
        'addToCalendar': _is.MethodConnector(
          name: 'addToCalendar',
          params: {
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is
                  .getType<_ixdjc3o1.CalendarIncomingPublicationAddRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .addToCalendar(
                        session,
                        params['input'],
                      ),
        ),
        'applySource': _is.MethodConnector(
          name: 'applySource',
          params: {
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is
                  .getType<_inbibr77.CalendarIncomingPublicationApplyRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .applySource(
                        session,
                        params['input'],
                      ),
        ),
        'getBundleSource': _is.MethodConnector(
          name: 'getBundleSource',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sourceId': _is.ParameterDescription(
              name: 'sourceId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .getBundleSource(
                        session,
                        params['id'],
                        params['sourceId'],
                      ),
        ),
        'getBundleLink': _is.MethodConnector(
          name: 'getBundleLink',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .getBundleLink(
                        session,
                        params['id'],
                      ),
        ),
        'addBundleToCalendar': _is.MethodConnector(
          name: 'addBundleToCalendar',
          params: {
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is
                  .getType<_ixdjc3o1.CalendarIncomingPublicationAddRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .addBundleToCalendar(
                        session,
                        params['input'],
                      ),
        ),
        'applyBundleSource': _is.MethodConnector(
          name: 'applyBundleSource',
          params: {
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is
                  .getType<_inbibr77.CalendarIncomingPublicationApplyRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarIncomingPublication']
                          as _i5ugt0hi.CalendarIncomingPublicationEndpoint)
                      .applyBundleSource(
                        session,
                        params['input'],
                      ),
        ),
      },
    );
    connectors['calendarInvitation'] = _is.EndpointConnector(
      name: 'calendarInvitation',
      endpoint: endpoints['calendarInvitation']!,
      methodConnectors: {
        'attendeeCounters': _is.MethodConnector(
          name: 'attendeeCounters',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .attendeeCounters(
                        session,
                        params['id'],
                      ),
        ),
        'proposeAttendeeCounter': _is.MethodConnector(
          name: 'proposeAttendeeCounter',
          params: {
            'command': _is.ParameterDescription(
              name: 'command',
              type: _is.getType<_it8cgguc.CalendarAttendeeCounterCommand>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .proposeAttendeeCounter(
                        session,
                        params['command'],
                      ),
        ),
        'attendeeCounterSource': _is.MethodConnector(
          name: 'attendeeCounterSource',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'proposalId': _is.ParameterDescription(
              name: 'proposalId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .attendeeCounterSource(
                        session,
                        params['id'],
                        params['proposalId'],
                      ),
        ),
        'additions': _is.MethodConnector(
          name: 'additions',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .additions(
                        session,
                        params['id'],
                      ),
        ),
        'dismissAddition': _is.MethodConnector(
          name: 'dismissAddition',
          params: {
            'noticeId': _is.ParameterDescription(
              name: 'noticeId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .dismissAddition(
                        session,
                        params['noticeId'],
                      ),
        ),
        'applyAddition': _is.MethodConnector(
          name: 'applyAddition',
          params: {
            'command': _is.ParameterDescription(
              name: 'command',
              type: _is.getType<_ijuemlkq.CalendarInvitationAddCommand>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyAddition(
                        session,
                        params['command'],
                      ),
        ),
        'attendeeRefresh': _is.MethodConnector(
          name: 'attendeeRefresh',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .attendeeRefresh(
                        session,
                        params['id'],
                      ),
        ),
        'requestAttendeeRefresh': _is.MethodConnector(
          name: 'requestAttendeeRefresh',
          params: {
            'command': _is.ParameterDescription(
              name: 'command',
              type: _is.getType<_ivkavtfp.CalendarAttendeeRefreshCommand>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .requestAttendeeRefresh(
                        session,
                        params['command'],
                      ),
        ),
        'list': _is.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .list(session),
        ),
        'getInvitation': _is.MethodConnector(
          name: 'getInvitation',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .getInvitation(
                        session,
                        params['id'],
                      ),
        ),
        'sources': _is.MethodConnector(
          name: 'sources',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .sources(
                        session,
                        params['id'],
                      ),
        ),
        'source': _is.MethodConnector(
          name: 'source',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sourceId': _is.ParameterDescription(
              name: 'sourceId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .source(
                        session,
                        params['id'],
                        params['sourceId'],
                      ),
        ),
        'dismiss': _is.MethodConnector(
          name: 'dismiss',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'expectedRevision': _is.ParameterDescription(
              name: 'expectedRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .dismiss(
                        session,
                        params['id'],
                        params['expectedRevision'],
                      ),
        ),
        'link': _is.MethodConnector(
          name: 'link',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .link(
                        session,
                        params['id'],
                      ),
        ),
        'adopt': _is.MethodConnector(
          name: 'adopt',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ia1wppub.CalendarInvitationAdoptionRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .adopt(
                        session,
                        params['request'],
                      ),
        ),
        'application': _is.MethodConnector(
          name: 'application',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .application(
                        session,
                        params['id'],
                      ),
        ),
        'bundleApplication': _is.MethodConnector(
          name: 'bundleApplication',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .bundleApplication(
                        session,
                        params['id'],
                      ),
        ),
        'detachedBundleApplication': _is.MethodConnector(
          name: 'detachedBundleApplication',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .detachedBundleApplication(
                        session,
                        params['id'],
                      ),
        ),
        'applyDetachedBundleUpdate': _is.MethodConnector(
          name: 'applyDetachedBundleUpdate',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i3h34hei.CalendarInvitationApplyRequest>(),
              nullable: false,
            ),
            'original': _is.ParameterDescription(
              name: 'original',
              type: _is.getType<_i3rsvgvx.CalendarEventTiming>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyDetachedBundleUpdate(
                        session,
                        params['request'],
                        params['original'],
                      ),
        ),
        'applyBundleUpdate': _is.MethodConnector(
          name: 'applyBundleUpdate',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i3h34hei.CalendarInvitationApplyRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyBundleUpdate(
                        session,
                        params['request'],
                      ),
        ),
        'applyUpdate': _is.MethodConnector(
          name: 'applyUpdate',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i3h34hei.CalendarInvitationApplyRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyUpdate(
                        session,
                        params['request'],
                      ),
        ),
        'applyCancellation': _is.MethodConnector(
          name: 'applyCancellation',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i3h34hei.CalendarInvitationApplyRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyCancellation(
                        session,
                        params['request'],
                      ),
        ),
        'occurrenceApplication': _is.MethodConnector(
          name: 'occurrenceApplication',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .occurrenceApplication(
                        session,
                        params['id'],
                      ),
        ),
        'rangeApplication': _is.MethodConnector(
          name: 'rangeApplication',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .rangeApplication(
                        session,
                        params['id'],
                      ),
        ),
        'rangeRestorationApplication': _is.MethodConnector(
          name: 'rangeRestorationApplication',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .rangeRestorationApplication(
                        session,
                        params['id'],
                      ),
        ),
        'applyRangeRestoration': _is.MethodConnector(
          name: 'applyRangeRestoration',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<
                    _ituh8bkh.CalendarInvitationOccurrenceApplyRequest
                  >(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyRangeRestoration(
                        session,
                        params['request'],
                      ),
        ),
        'applyRangeUpdate': _is.MethodConnector(
          name: 'applyRangeUpdate',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<
                    _ituh8bkh.CalendarInvitationOccurrenceApplyRequest
                  >(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyRangeUpdate(
                        session,
                        params['request'],
                      ),
        ),
        'applyRangeCancellation': _is.MethodConnector(
          name: 'applyRangeCancellation',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<
                    _ituh8bkh.CalendarInvitationOccurrenceApplyRequest
                  >(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyRangeCancellation(
                        session,
                        params['request'],
                      ),
        ),
        'applyOccurrenceUpdate': _is.MethodConnector(
          name: 'applyOccurrenceUpdate',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<
                    _ituh8bkh.CalendarInvitationOccurrenceApplyRequest
                  >(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyOccurrenceUpdate(
                        session,
                        params['request'],
                      ),
        ),
        'applyOccurrenceCancellation': _is.MethodConnector(
          name: 'applyOccurrenceCancellation',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<
                    _ituh8bkh.CalendarInvitationOccurrenceApplyRequest
                  >(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyOccurrenceCancellation(
                        session,
                        params['request'],
                      ),
        ),
        'applyBundleCancellation': _is.MethodConnector(
          name: 'applyBundleCancellation',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i3h34hei.CalendarInvitationApplyRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyBundleCancellation(
                        session,
                        params['request'],
                      ),
        ),
        'applyBundleReopening': _is.MethodConnector(
          name: 'applyBundleReopening',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i3h34hei.CalendarInvitationApplyRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .applyBundleReopening(
                        session,
                        params['request'],
                      ),
        ),
        'response': _is.MethodConnector(
          name: 'response',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .response(
                        session,
                        params['id'],
                      ),
        ),
        'responseActivity': _is.MethodConnector(
          name: 'responseActivity',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .responseActivity(
                        session,
                        params['id'],
                      ),
        ),
        'sendResponse': _is.MethodConnector(
          name: 'sendResponse',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iemmwj8c.CalendarInvitationResponseRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .sendResponse(
                        session,
                        params['request'],
                      ),
        ),
        'bundleResponse': _is.MethodConnector(
          name: 'bundleResponse',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .bundleResponse(
                        session,
                        params['id'],
                      ),
        ),
        'bundleResponseActivity': _is.MethodConnector(
          name: 'bundleResponseActivity',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .bundleResponseActivity(
                        session,
                        params['id'],
                      ),
        ),
        'sendBundleResponse': _is.MethodConnector(
          name: 'sendBundleResponse',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iemmwj8c.CalendarInvitationResponseRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .sendBundleResponse(
                        session,
                        params['request'],
                      ),
        ),
        'bundleOccurrenceResponse': _is.MethodConnector(
          name: 'bundleOccurrenceResponse',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'originalStart': _is.ParameterDescription(
              name: 'originalStart',
              type: _is.getType<_i3rsvgvx.CalendarEventTiming>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .bundleOccurrenceResponse(
                        session,
                        params['id'],
                        params['originalStart'],
                      ),
        ),
        'bundleOccurrenceResponseActivity': _is.MethodConnector(
          name: 'bundleOccurrenceResponseActivity',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'originalStart': _is.ParameterDescription(
              name: 'originalStart',
              type: _is.getType<_i3rsvgvx.CalendarEventTiming>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .bundleOccurrenceResponseActivity(
                        session,
                        params['id'],
                        params['originalStart'],
                      ),
        ),
        'sendBundleOccurrenceResponse': _is.MethodConnector(
          name: 'sendBundleOccurrenceResponse',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<
                    _i21ov7xc.CalendarInvitationBundleOccurrenceResponseRequest
                  >(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .sendBundleOccurrenceResponse(
                        session,
                        params['request'],
                      ),
        ),
        'recurringOccurrenceResponse': _is.MethodConnector(
          name: 'recurringOccurrenceResponse',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'originalStart': _is.ParameterDescription(
              name: 'originalStart',
              type: _is.getType<_i3rsvgvx.CalendarEventTiming>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .recurringOccurrenceResponse(
                        session,
                        params['id'],
                        params['originalStart'],
                      ),
        ),
        'recurringOccurrenceResponseActivity': _is.MethodConnector(
          name: 'recurringOccurrenceResponseActivity',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'originalStart': _is.ParameterDescription(
              name: 'originalStart',
              type: _is.getType<_i3rsvgvx.CalendarEventTiming>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .recurringOccurrenceResponseActivity(
                        session,
                        params['id'],
                        params['originalStart'],
                      ),
        ),
        'sendRecurringOccurrenceResponse': _is.MethodConnector(
          name: 'sendRecurringOccurrenceResponse',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<
                    _ia9u0mnt.CalendarInvitationRecurringOccurrenceResponseRequest
                  >(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .sendRecurringOccurrenceResponse(
                        session,
                        params['request'],
                      ),
        ),
        'occurrenceSuffixResponse': _is.MethodConnector(
          name: 'occurrenceSuffixResponse',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'firstOriginal': _is.ParameterDescription(
              name: 'firstOriginal',
              type: _is.getType<_i3rsvgvx.CalendarEventTiming>(),
              nullable: false,
            ),
            'lastOriginal': _is.ParameterDescription(
              name: 'lastOriginal',
              type: _is.getType<_i3rsvgvx.CalendarEventTiming>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .occurrenceSuffixResponse(
                        session,
                        params['id'],
                        params['firstOriginal'],
                        params['lastOriginal'],
                      ),
        ),
        'sendOccurrenceSuffixResponse': _is.MethodConnector(
          name: 'sendOccurrenceSuffixResponse',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_imz0p8ii.CalendarInvitationSuffixResponseRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarInvitation']
                          as _iolttv0d.CalendarInvitationEndpoint)
                      .sendOccurrenceSuffixResponse(
                        session,
                        params['request'],
                      ),
        ),
      },
    );
    connectors['calendarTask'] = _is.EndpointConnector(
      name: 'calendarTask',
      endpoint: endpoints['calendarTask']!,
      methodConnectors: {
        'cancelFuture': _is.MethodConnector(
          name: 'cancelFuture',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_i6ovmism.CalendarTaskOccurrenceCutoffRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .cancelFuture(
                        session,
                        params['request'],
                      ),
        ),
        'restoreFuture': _is.MethodConnector(
          name: 'restoreFuture',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_i6ovmism.CalendarTaskOccurrenceCutoffRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .restoreFuture(
                        session,
                        params['request'],
                      ),
        ),
        'updateTextMetadata': _is.MethodConnector(
          name: 'updateTextMetadata',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i2kaqe7j.CalendarTaskTextMetadataRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .updateTextMetadata(
                        session,
                        params['request'],
                      ),
        ),
        'adoptSource': _is.MethodConnector(
          name: 'adoptSource',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ihtgmve1.CalendarSourceAdoptionRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .adoptSource(
                        session,
                        params['request'],
                      ),
        ),
        'replaceFromImport': _is.MethodConnector(
          name: 'replaceFromImport',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ibprdq7s.CalendarTaskReplaceRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .replaceFromImport(
                        session,
                        params['request'],
                      ),
        ),
        'exportTasks': _is.MethodConnector(
          name: 'exportTasks',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iqudlnxz.CalendarTaskExportRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .exportTasks(
                        session,
                        params['request'],
                      ),
        ),
        'importTasks': _is.MethodConnector(
          name: 'importTasks',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_in2ug0m6.CalendarTaskImportRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .importTasks(
                        session,
                        params['request'],
                      ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i9cxsmu8.CalendarTaskCreateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .create(
                        session,
                        params['request'],
                      ),
        ),
        'getTask': _is.MethodConnector(
          name: 'getTask',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'groups': _is.ParameterDescription(
              name: 'groups',
              type: _is.getType<List<_ik0gz7r1.CalendarTaskFieldGroup>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .getTask(
                        session,
                        params['taskId'],
                        params['groups'],
                      ),
        ),
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'calendarId': _is.ParameterDescription(
              name: 'calendarId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fieldGroups': _is.ParameterDescription(
              name: 'fieldGroups',
              type: _is.getType<List<_ik0gz7r1.CalendarTaskFieldGroup>>(),
              nullable: false,
            ),
            'cursor': _is.ParameterDescription(
              name: 'cursor',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'categoryFilter': _is.ParameterDescription(
              name: 'categoryFilter',
              type: _is.getType<_ith8xeb5.CalendarCategoryFilter?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .list(
                        session,
                        params['calendarId'],
                        pageSize: params['pageSize'],
                        fieldGroups: params['fieldGroups'],
                        cursor: params['cursor'],
                        categoryFilter: params['categoryFilter'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ifljty0a.CalendarTaskUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .update(
                        session,
                        params['request'],
                      ),
        ),
        'changeProgress': _is.MethodConnector(
          name: 'changeProgress',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ilb9fjz5.CalendarTaskProgressRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .changeProgress(
                        session,
                        params['request'],
                      ),
        ),
        'changeAssignments': _is.MethodConnector(
          name: 'changeAssignments',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iuliypfa.CalendarTaskAssignmentsRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .changeAssignments(
                        session,
                        params['request'],
                      ),
        ),
        'deleteTask': _is.MethodConnector(
          name: 'deleteTask',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'expectedRevision': _is.ParameterDescription(
              name: 'expectedRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .deleteTask(
                        session,
                        params['taskId'],
                        params['expectedRevision'],
                      ),
        ),
        'previewOccurrences': _is.MethodConnector(
          name: 'previewOccurrences',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<_i3q14sij.CalendarTaskOccurrenceQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .previewOccurrences(
                        session,
                        params['query'],
                      ),
        ),
        'changeOccurrenceTiming': _is.MethodConnector(
          name: 'changeOccurrenceTiming',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_i4pulpcp.CalendarTaskOccurrenceTimingRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .changeOccurrenceTiming(
                        session,
                        params['request'],
                      ),
        ),
        'changeOccurrenceProgress': _is.MethodConnector(
          name: 'changeOccurrenceProgress',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_ingyryea.CalendarTaskOccurrenceProgressRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .changeOccurrenceProgress(
                        session,
                        params['request'],
                      ),
        ),
        'changeOccurrenceContent': _is.MethodConnector(
          name: 'changeOccurrenceContent',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is
                  .getType<_ien69b9c.CalendarTaskOccurrenceContentRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .changeOccurrenceContent(
                        session,
                        params['request'],
                      ),
        ),
        'changeFutureContent': _is.MethodConnector(
          name: 'changeFutureContent',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ijwyy9b8.CalendarTaskFutureContentRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .changeFutureContent(
                        session,
                        params['request'],
                      ),
        ),
        'occurrenceHistory': _is.MethodConnector(
          name: 'occurrenceHistory',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<_issl6zlo.CalendarTaskHistoryQuery>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['calendarTask'] as _i4tukef9.CalendarTaskEndpoint)
                      .occurrenceHistory(
                        session,
                        params['query'],
                      ),
        ),
      },
    );
  }
}

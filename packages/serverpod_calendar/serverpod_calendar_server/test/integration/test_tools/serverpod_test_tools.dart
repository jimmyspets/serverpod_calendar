/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: no_leading_underscores_for_local_identifiers

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:io' as _idi;
import 'dart:typed_data' as _idt;

import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_action_request.dart'
    as _i4jzmye1;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_action_view.dart'
    as _i1d2lmbf;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_activity_kind.dart'
    as _iry1yxo8;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_activity_page.dart'
    as _iufzu7ub;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_create_request.dart'
    as _i8n3ncsd;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_parent.dart'
    as _i3f0y8iu;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_source_timings.dart'
    as _i2tqagc3;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_update_request.dart'
    as _ihgcomoc;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_view.dart'
    as _izvxtiv8;
import 'package:serverpod_calendar_server/src/generated/calendar_attendee_counter_command.dart'
    as _it8cgguc;
import 'package:serverpod_calendar_server/src/generated/calendar_attendee_counter_review.dart'
    as _i22hzt6n;
import 'package:serverpod_calendar_server/src/generated/calendar_attendee_counter_source.dart'
    as _istz2iqz;
import 'package:serverpod_calendar_server/src/generated/calendar_attendee_counter_view.dart'
    as _io92jppn;
import 'package:serverpod_calendar_server/src/generated/calendar_attendee_refresh_command.dart'
    as _ivkavtfp;
import 'package:serverpod_calendar_server/src/generated/calendar_attendee_refresh_view.dart'
    as _i3fh5jln;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_create_request.dart'
    as _iys46g3v;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_export_request.dart'
    as _imnneju4;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_import_request.dart'
    as _itxm78f7;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_import_result.dart'
    as _imwaqqth;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_occurrence_change.dart'
    as _ihzf1dkn;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_occurrence_preview.dart'
    as _i2fqfjcg;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_occurrence_query.dart'
    as _idgpm5rc;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_receipt.dart'
    as _i6vowhmw;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_replace_request.dart'
    as _iu4nsjvo;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_replace_result.dart'
    as _ibom5eka;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_search_query.dart'
    as _iirwhdxv;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_search_view.dart'
    as _i5d3khya;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_update_request.dart'
    as _i2zdh4d8;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_view.dart'
    as _i6fuga80;
import 'package:serverpod_calendar_server/src/generated/calendar_category_filter.dart'
    as _ith8xeb5;
import 'package:serverpod_calendar_server/src/generated/calendar_create_request.dart'
    as _i287wpc6;
import 'package:serverpod_calendar_server/src/generated/calendar_event_counter_decision.dart'
    as _ilru1419;
import 'package:serverpod_calendar_server/src/generated/calendar_event_counter_receipt.dart'
    as _ii2a4e3p;
import 'package:serverpod_calendar_server/src/generated/calendar_event_counter_view.dart'
    as _in85ti94;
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
import 'package:serverpod_calendar_server/src/generated/calendar_event_import_result.dart'
    as _iaw5gnbe;
import 'package:serverpod_calendar_server/src/generated/calendar_event_occurrence_change.dart'
    as _ixyxs14v;
import 'package:serverpod_calendar_server/src/generated/calendar_event_occurrence_content_request.dart'
    as _is52sdtb;
import 'package:serverpod_calendar_server/src/generated/calendar_event_occurrence_list_query.dart'
    as _i4otvlq0;
import 'package:serverpod_calendar_server/src/generated/calendar_event_occurrence_page.dart'
    as _ifhgp6vp;
import 'package:serverpod_calendar_server/src/generated/calendar_event_occurrence_preview.dart'
    as _i2qqvmw2;
import 'package:serverpod_calendar_server/src/generated/calendar_event_occurrence_query.dart'
    as _i7o3kzld;
import 'package:serverpod_calendar_server/src/generated/calendar_event_page.dart'
    as _i092pg3q;
import 'package:serverpod_calendar_server/src/generated/calendar_event_receipt.dart'
    as _irjxy316;
import 'package:serverpod_calendar_server/src/generated/calendar_event_replace_request.dart'
    as _i6eqxu43;
import 'package:serverpod_calendar_server/src/generated/calendar_event_replace_result.dart'
    as _ihod1iqv;
import 'package:serverpod_calendar_server/src/generated/calendar_event_status_request.dart'
    as _ib916yyf;
import 'package:serverpod_calendar_server/src/generated/calendar_event_text_metadata_request.dart'
    as _iowqejyn;
import 'package:serverpod_calendar_server/src/generated/calendar_event_timing.dart'
    as _i3rsvgvx;
import 'package:serverpod_calendar_server/src/generated/calendar_event_update_request.dart'
    as _iabs06xo;
import 'package:serverpod_calendar_server/src/generated/calendar_event_view.dart'
    as _i6zsydj7;
import 'package:serverpod_calendar_server/src/generated/calendar_field_group.dart'
    as _i3d02yxy;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_command_receipt.dart'
    as _ike0m53m;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_delivery_page.dart'
    as _i11y1qo0;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_message_page.dart'
    as _id23kppo;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_message_view.dart'
    as _i1mp8x1h;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_outgoing_page.dart'
    as _iqgc1pi8;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_publish_request.dart'
    as _izrclvdh;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_query.dart'
    as _imwtl5fr;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_reply_request.dart'
    as _i62tyvsw;
import 'package:serverpod_calendar_server/src/generated/calendar_free_busy_view.dart'
    as _i3y4q8eh;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_add_request.dart'
    as _ixdjc3o1;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_apply_request.dart'
    as _inbibr77;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_bundle_link_view.dart'
    as _ivnaptop;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_bundle_source_view.dart'
    as _ilsi57yd;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_command_receipt.dart'
    as _ifo8g0lk;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_link_view.dart'
    as _i9vymzn5;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_page.dart'
    as _i7gex12j;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_query.dart'
    as _ixepoeah;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_source_view.dart'
    as _i0xpi5q7;
import 'package:serverpod_calendar_server/src/generated/calendar_incoming_publication_view.dart'
    as _izhvn025;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_add_apply_receipt.dart'
    as _idhrzycx;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_add_command.dart'
    as _ijuemlkq;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_add_view.dart'
    as _ib6n0eqd;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_adoption_receipt.dart'
    as _iunzc6nn;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_adoption_request.dart'
    as _ia1wppub;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_application_view.dart'
    as _it55tvb3;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_apply_receipt.dart'
    as _imp6ds4w;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_apply_request.dart'
    as _i3h34hei;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_bundle_application_view.dart'
    as _ixqfzads;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_bundle_occurrence_response_request.dart'
    as _i21ov7xc;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_bundle_occurrence_response_view.dart'
    as _i8fx5upg;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_document.dart'
    as _i0si9ea3;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_occurrence_application_view.dart'
    as _ib1sbzev;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_occurrence_apply_receipt.dart'
    as _ihn04pvw;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_occurrence_apply_request.dart'
    as _ituh8bkh;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_recurring_occurrence_response_request.dart'
    as _ia9u0mnt;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_recurring_occurrence_response_view.dart'
    as _i99iocew;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_response_activity_view.dart'
    as _icy7qc8h;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_response_receipt.dart'
    as _i4le44qp;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_response_request.dart'
    as _iemmwj8c;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_response_view.dart'
    as _i98knljr;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_source_view.dart'
    as _ifi5u0vl;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_suffix_response_preview.dart'
    as _ix24wi6l;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_suffix_response_receipt.dart'
    as _i46j9u7b;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_suffix_response_request.dart'
    as _imz0p8ii;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_view.dart'
    as _ienzv1fd;
import 'package:serverpod_calendar_server/src/generated/calendar_metadata_update_request.dart'
    as _io29vhgw;
import 'package:serverpod_calendar_server/src/generated/calendar_mutation_receipt.dart'
    as _ied1lssg;
import 'package:serverpod_calendar_server/src/generated/calendar_organizer_add_command.dart'
    as _ih2pnkxw;
import 'package:serverpod_calendar_server/src/generated/calendar_organizer_add_receipt.dart'
    as _iinttnye;
import 'package:serverpod_calendar_server/src/generated/calendar_organizer_add_status.dart'
    as _indjw715;
import 'package:serverpod_calendar_server/src/generated/calendar_page.dart'
    as _ibhixnze;
import 'package:serverpod_calendar_server/src/generated/calendar_presentation_update_request.dart'
    as _i1sjay6c;
import 'package:serverpod_calendar_server/src/generated/calendar_protocol_metadata_update_request.dart'
    as _i53ouodu;
import 'package:serverpod_calendar_server/src/generated/calendar_refresh_page.dart'
    as _i7wgmb3l;
import 'package:serverpod_calendar_server/src/generated/calendar_refresh_resend_command.dart'
    as _idrwihi2;
import 'package:serverpod_calendar_server/src/generated/calendar_refresh_resend_receipt.dart'
    as _iydoprrg;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_cancel_request.dart'
    as _ih6si8n9;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_future_cancel_request.dart'
    as _i94uqkmt;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_future_restore_request.dart'
    as _ik03rg78;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_instance_responses_view.dart'
    as _isrkk9n1;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_occurrence_cancel_request.dart'
    as _ihunri6y;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_occurrence_restore_request.dart'
    as _ij9idrbi;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_receipt.dart'
    as _igqgquq7;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_reopen_request.dart'
    as _idfk8xbx;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_reply_document.dart'
    as _iafjnu1c;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_reply_source_view.dart'
    as _ivnk0jd2;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_responses_view.dart'
    as _iorx7nwv;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_save_request.dart'
    as _igziosqt;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_view.dart'
    as _ia2bd5e3;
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
import 'package:serverpod_calendar_server/src/generated/calendar_subject_view.dart'
    as _iwx7nyid;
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
import 'package:serverpod_calendar_server/src/generated/calendar_task_history_page.dart'
    as _iqgurf9e;
import 'package:serverpod_calendar_server/src/generated/calendar_task_history_query.dart'
    as _issl6zlo;
import 'package:serverpod_calendar_server/src/generated/calendar_task_import_request.dart'
    as _in2ug0m6;
import 'package:serverpod_calendar_server/src/generated/calendar_task_import_result.dart'
    as _imwandrw;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_content_request.dart'
    as _ien69b9c;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_cutoff_request.dart'
    as _i6ovmism;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_preview.dart'
    as _i8v6r7o6;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_progress_request.dart'
    as _ingyryea;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_query.dart'
    as _i3q14sij;
import 'package:serverpod_calendar_server/src/generated/calendar_task_occurrence_timing_request.dart'
    as _i4pulpcp;
import 'package:serverpod_calendar_server/src/generated/calendar_task_page.dart'
    as _ig64r97r;
import 'package:serverpod_calendar_server/src/generated/calendar_task_progress_request.dart'
    as _ilb9fjz5;
import 'package:serverpod_calendar_server/src/generated/calendar_task_receipt.dart'
    as _ix5y5076;
import 'package:serverpod_calendar_server/src/generated/calendar_task_replace_request.dart'
    as _ibprdq7s;
import 'package:serverpod_calendar_server/src/generated/calendar_task_replace_result.dart'
    as _igldhn4m;
import 'package:serverpod_calendar_server/src/generated/calendar_task_text_metadata_request.dart'
    as _i2kaqe7j;
import 'package:serverpod_calendar_server/src/generated/calendar_task_update_request.dart'
    as _ifljty0a;
import 'package:serverpod_calendar_server/src/generated/calendar_task_view.dart'
    as _iz0gxasm;
import 'package:serverpod_calendar_server/src/generated/calendar_view.dart'
    as _id91u9he;
import 'package:serverpod_test/serverpod_test.dart' as _ist;
import 'package:serverpod_calendar_server/src/generated/protocol.dart';
import 'package:serverpod_calendar_server/src/generated/endpoints.dart';
export 'package:serverpod_test/serverpod_test_public_exports.dart';

/// Creates a new test group that takes a callback that can be used to write tests.
/// The callback has two parameters: `sessionBuilder` and `endpoints`.
/// `sessionBuilder` is used to build a `Session` object that represents the server state during an endpoint call and is used to set up scenarios.
/// `endpoints` contains all your Serverpod endpoints and lets you call them:
/// ```dart
/// withServerpod('Given Example endpoint', (sessionBuilder, endpoints) {
///   test('when calling `hello` then should return greeting', () async {
///     final greeting = await endpoints.example.hello(sessionBuilder, 'Michael');
///     expect(greeting, 'Hello Michael');
///   });
/// });
/// ```
///
/// **Configuration options**
///
/// [applyMigrations] Whether pending migrations should be applied when starting Serverpod. Defaults to `true`
///
/// [enableSessionLogging] Whether session logging should be enabled. Defaults to `false`
///
/// [ephemeralDatabase] Whether this group gets its own empty database, created when the group starts and dropped when it finishes. Defaults to `true`.
/// Set this to `false` to use the database configured for [runMode], including a previously seeded database. [configOverride] can still replace that database. The configured database is not created or dropped, so groups that share it cannot run in parallel. [rollbackDatabase] still controls whether writes inside the group are rolled back.
///
/// [rollbackDatabase] Options for when to rollback the database during the test lifecycle.
/// By default `withServerpod` does all database operations inside a transaction that is rolled back after each `test` case.
/// Just like the following enum describes, the behavior of the automatic rollbacks can be configured:
/// ```dart
/// /// Options for when to rollback the database during the test lifecycle.
/// enum RollbackDatabase {
///   /// After each test. This is the default.
///   afterEach,
///
///   /// After all tests.
///   afterAll,
///
///   /// Disable rolling back the database.
///   disabled,
/// }
/// ```
///
/// [runMode] The run mode that Serverpod should be running in. Defaults to `test`.
///
/// [serverpodLoggingMode] The logging mode used when creating Serverpod. Defaults to `ServerpodLoggingMode.normal`
///
/// [serverpodStartTimeout] The timeout to use when starting Serverpod, which connects to the database among other things. Defaults to `Duration(seconds: 120)`.
///
/// [testServerOutputMode] Options for controlling test server output during test execution. Defaults to `TestServerOutputMode.normal`.
/// ```dart
/// /// Options for controlling test server output during test execution.
/// enum TestServerOutputMode {
///   /// Default mode - only stderr is printed (stdout suppressed).
///   /// This hides normal startup/shutdown logs while preserving error messages.
///   normal,
///
///   /// All logging - both stdout and stderr are printed.
///   /// Useful for debugging when you need to see all server output.
///   verbose,
///
///   /// No logging - both stdout and stderr are suppressed.
///   /// Completely silent mode, useful when you don't want any server output.
///   silent,
/// }
/// ```
///
/// [configOverride] A function to override the server configuration. This function is called with
/// the default server configuration after it is loaded from the config/ directory
/// and before it is used to start the server. Use this to override particular
/// settings in the server configuration.
///
/// [databaseInterceptor] Optional interceptor that replaces the default database for each session.
/// See [Serverpod.databaseInterceptor] for more information.
///
/// [testGroupTagsOverride] By default Serverpod test tools tags the `withServerpod` test group with `"integration"`.
/// This is to provide a simple way to only run unit or integration tests.
/// This property allows this tag to be overridden to something else. Defaults to `['integration']`.
///
/// [experimentalFeatures] Optionally specify experimental features. See [Serverpod] for more information.
///
/// [serverDirectory] The server package directory `config/<runMode>.yaml`, `config/passwords.yaml`,
/// and `migrations/<module>/...` are resolved against. Defaults to
/// [Directory.current] at the time the test boots. Pass this when the test
/// isolate's cwd is not the server package root (e.g. running tests from a
/// workspace parent directory) so config and migrations are still loaded
/// from the right place.
@_ist.isTestGroup
void withServerpod(
  String testGroupName,
  _ist.TestClosure<TestEndpoints> testClosure, {
  bool? applyMigrations,
  _is.ServerpodConfig Function(_is.ServerpodConfig)? configOverride,
  _is.DatabaseInterceptor? databaseInterceptor,
  bool? enableSessionLogging,
  bool? ephemeralDatabase,
  _is.ExperimentalFeatures? experimentalFeatures,
  _ist.RollbackDatabase? rollbackDatabase,
  String? runMode,
  _is.RuntimeParametersListBuilder? runtimeParametersBuilder,
  _idi.Directory? serverDirectory,
  _is.ServerpodLoggingMode? serverpodLoggingMode,
  Duration? serverpodStartTimeout,
  List<String>? testGroupTagsOverride,
  _ist.TestServerOutputMode? testServerOutputMode,
}) {
  _ist.buildWithServerpod<_InternalTestEndpoints>(
    testGroupName,
    _ist.TestServerpod(
      testEndpoints: _InternalTestEndpoints(),
      endpoints: Endpoints(),
      serializationManager: Protocol(),
      runMode: runMode,
      applyMigrations: applyMigrations,
      ephemeralDatabase: ephemeralDatabase,
      isDatabaseEnabled: true,
      serverpodLoggingMode: serverpodLoggingMode,
      testServerOutputMode: testServerOutputMode,
      serverDirectory: serverDirectory,
      experimentalFeatures: experimentalFeatures,
      configOverride: configOverride,
      runtimeParametersBuilder: runtimeParametersBuilder,
      databaseInterceptor: databaseInterceptor,
    ),
    maybeRollbackDatabase: rollbackDatabase,
    maybeEnableSessionLogging: enableSessionLogging,
    maybeTestGroupTagsOverride: testGroupTagsOverride,
    maybeServerpodStartTimeout: serverpodStartTimeout,
    maybeTestServerOutputMode: testServerOutputMode,
  )(testClosure);
}

class TestEndpoints {
  late final _CalendarAlarmEndpoint calendarAlarm;

  late final _CalendarAvailabilityEndpoint calendarAvailability;

  late final _CalendarAvailabilitySearchEndpoint calendarAvailabilitySearch;

  late final _CalendarDiagnosticsEndpoint calendarDiagnostics;

  late final _CalendarEndpoint calendar;

  late final _CalendarEventEndpoint calendarEvent;

  late final _CalendarFreeBusyExchangeEndpoint calendarFreeBusyExchange;

  late final _CalendarIncomingPublicationEndpoint calendarIncomingPublication;

  late final _CalendarInvitationEndpoint calendarInvitation;

  late final _CalendarTaskEndpoint calendarTask;
}

class _InternalTestEndpoints extends TestEndpoints
    implements _ist.InternalTestEndpoints {
  @override
  void initialize(
    _is.SerializationManager serializationManager,
    _is.EndpointDispatch endpoints,
  ) {
    calendarAlarm = _CalendarAlarmEndpoint(
      endpoints,
      serializationManager,
    );
    calendarAvailability = _CalendarAvailabilityEndpoint(
      endpoints,
      serializationManager,
    );
    calendarAvailabilitySearch = _CalendarAvailabilitySearchEndpoint(
      endpoints,
      serializationManager,
    );
    calendarDiagnostics = _CalendarDiagnosticsEndpoint(
      endpoints,
      serializationManager,
    );
    calendar = _CalendarEndpoint(
      endpoints,
      serializationManager,
    );
    calendarEvent = _CalendarEventEndpoint(
      endpoints,
      serializationManager,
    );
    calendarFreeBusyExchange = _CalendarFreeBusyExchangeEndpoint(
      endpoints,
      serializationManager,
    );
    calendarIncomingPublication = _CalendarIncomingPublicationEndpoint(
      endpoints,
      serializationManager,
    );
    calendarInvitation = _CalendarInvitationEndpoint(
      endpoints,
      serializationManager,
    );
    calendarTask = _CalendarTaskEndpoint(
      endpoints,
      serializationManager,
    );
  }
}

class _CalendarAlarmEndpoint {
  _CalendarAlarmEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<List<_izvxtiv8.CalendarAlarmView>> list(
    _ist.TestSessionBuilder sessionBuilder,
    _i3f0y8iu.CalendarAlarmParent parent,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAlarm',
            method: 'list',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAlarm',
          methodName: 'list',
          parameters: _ist.testObjectToJson({'parent': parent}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<List<_izvxtiv8.CalendarAlarmView>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_izvxtiv8.CalendarAlarmView?> create(
    _ist.TestSessionBuilder sessionBuilder,
    _i8n3ncsd.CalendarAlarmCreateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAlarm',
            method: 'create',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAlarm',
          methodName: 'create',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_izvxtiv8.CalendarAlarmView?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i2tqagc3.CalendarAlarmSourceTimings> sourceTimings(
    _ist.TestSessionBuilder sessionBuilder,
    _i3f0y8iu.CalendarAlarmParent parent,
    String? dateZoneId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAlarm',
            method: 'sourceTimings',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAlarm',
          methodName: 'sourceTimings',
          parameters: _ist.testObjectToJson({
            'parent': parent,
            'dateZoneId': dateZoneId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i2tqagc3.CalendarAlarmSourceTimings>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_izvxtiv8.CalendarAlarmView?> adopt(
    _ist.TestSessionBuilder sessionBuilder,
    _i3f0y8iu.CalendarAlarmParent parent,
    int expectedParentRevision,
    int sourceIndex,
    String? dateZoneId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAlarm',
            method: 'adopt',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAlarm',
          methodName: 'adopt',
          parameters: _ist.testObjectToJson({
            'parent': parent,
            'expectedParentRevision': expectedParentRevision,
            'sourceIndex': sourceIndex,
            'dateZoneId': dateZoneId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_izvxtiv8.CalendarAlarmView?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_izvxtiv8.CalendarAlarmView?> update(
    _ist.TestSessionBuilder sessionBuilder,
    _ihgcomoc.CalendarAlarmUpdateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAlarm',
            method: 'update',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAlarm',
          methodName: 'update',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_izvxtiv8.CalendarAlarmView?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_izvxtiv8.CalendarAlarmView?> setArmed(
    _ist.TestSessionBuilder sessionBuilder,
    _i3f0y8iu.CalendarAlarmParent parent,
    _is.UuidValue alarmId,
    int expectedRevision,
    bool armed,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAlarm',
            method: 'setArmed',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAlarm',
          methodName: 'setArmed',
          parameters: _ist.testObjectToJson({
            'parent': parent,
            'alarmId': alarmId,
            'expectedRevision': expectedRevision,
            'armed': armed,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_izvxtiv8.CalendarAlarmView?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<void> delete(
    _ist.TestSessionBuilder sessionBuilder,
    _i3f0y8iu.CalendarAlarmParent parent,
    _is.UuidValue alarmId,
    int expectedRevision,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAlarm',
            method: 'delete',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAlarm',
          methodName: 'delete',
          parameters: _ist.testObjectToJson({
            'parent': parent,
            'alarmId': alarmId,
            'expectedRevision': expectedRevision,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<void>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i1d2lmbf.CalendarAlarmActionView?> act(
    _ist.TestSessionBuilder sessionBuilder,
    _i4jzmye1.CalendarAlarmActionRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAlarm',
            method: 'act',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAlarm',
          methodName: 'act',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i1d2lmbf.CalendarAlarmActionView?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iufzu7ub.CalendarAlarmActivityPage> activity(
    _ist.TestSessionBuilder sessionBuilder,
    _i3f0y8iu.CalendarAlarmParent parent,
    _is.UuidValue alarmId,
    _iry1yxo8.CalendarAlarmActivityKind kind,
    int pageSize,
    String? cursor,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAlarm',
            method: 'activity',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAlarm',
          methodName: 'activity',
          parameters: _ist.testObjectToJson({
            'parent': parent,
            'alarmId': alarmId,
            'kind': kind,
            'pageSize': pageSize,
            'cursor': cursor,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iufzu7ub.CalendarAlarmActivityPage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _CalendarAvailabilityEndpoint {
  _CalendarAvailabilityEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?> adoptSource(
    _ist.TestSessionBuilder sessionBuilder,
    _ihtgmve1.CalendarSourceAdoptionRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'adoptSource',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'adoptSource',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ibom5eka.CalendarAvailabilityReplaceResult> replaceFromImport(
    _ist.TestSessionBuilder sessionBuilder,
    _iu4nsjvo.CalendarAvailabilityReplaceRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'replaceFromImport',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'replaceFromImport',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ibom5eka.CalendarAvailabilityReplaceResult>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_idt.ByteData> exportCalendar(
    _ist.TestSessionBuilder sessionBuilder,
    _imnneju4.CalendarAvailabilityExportRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'exportCalendar',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'exportCalendar',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_idt.ByteData>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imwaqqth.CalendarAvailabilityImportResult> importCalendar(
    _ist.TestSessionBuilder sessionBuilder,
    _itxm78f7.CalendarAvailabilityImportRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'importCalendar',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'importCalendar',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_imwaqqth.CalendarAvailabilityImportResult>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?> create(
    _ist.TestSessionBuilder sessionBuilder,
    _iys46g3v.CalendarAvailabilityCreateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'create',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'create',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6fuga80.CalendarAvailabilityView> getRule(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue availabilityId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'getRule',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'getRule',
          parameters: _ist.testObjectToJson({'availabilityId': availabilityId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i6fuga80.CalendarAvailabilityView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_i6fuga80.CalendarAvailabilityView>> list(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue calendarId, {
    String? category,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'list',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'list',
          parameters: _ist.testObjectToJson({
            'calendarId': calendarId,
            'category': category,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<List<_i6fuga80.CalendarAvailabilityView>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?> update(
    _ist.TestSessionBuilder sessionBuilder,
    _i2zdh4d8.CalendarAvailabilityUpdateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'update',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'update',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?> updateMetadata(
    _ist.TestSessionBuilder sessionBuilder,
    _i2zdh4d8.CalendarAvailabilityUpdateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'updateMetadata',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'updateMetadata',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?> changeOccurrence(
    _ist.TestSessionBuilder sessionBuilder,
    _ihzf1dkn.CalendarAvailabilityOccurrenceChange request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'changeOccurrence',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'changeOccurrence',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i2fqfjcg.CalendarAvailabilityOccurrencePreview> preview(
    _ist.TestSessionBuilder sessionBuilder,
    _idgpm5rc.CalendarAvailabilityOccurrenceQuery query,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'preview',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'preview',
          parameters: _ist.testObjectToJson({'query': query}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i2fqfjcg.CalendarAvailabilityOccurrencePreview>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?> deleteRule(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue availabilityId,
    int expectedRevision,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailability',
            method: 'deleteRule',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailability',
          methodName: 'deleteRule',
          parameters: _ist.testObjectToJson({
            'availabilityId': availabilityId,
            'expectedRevision': expectedRevision,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i6vowhmw.CalendarAvailabilityReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _CalendarAvailabilitySearchEndpoint {
  _CalendarAvailabilitySearchEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_idt.ByteData> exportSubjectFreeBusy(
    _ist.TestSessionBuilder sessionBuilder,
    _iluepsko.CalendarSubjectFreeBusyExportRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailabilitySearch',
            method: 'exportSubjectFreeBusy',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailabilitySearch',
          methodName: 'exportSubjectFreeBusy',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_idt.ByteData>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i5d3khya.CalendarAvailabilitySearchView> search(
    _ist.TestSessionBuilder sessionBuilder,
    _iirwhdxv.CalendarAvailabilitySearchQuery query,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarAvailabilitySearch',
            method: 'search',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarAvailabilitySearch',
          methodName: 'search',
          parameters: _ist.testObjectToJson({'query': query}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i5d3khya.CalendarAvailabilitySearchView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _CalendarDiagnosticsEndpoint {
  _CalendarDiagnosticsEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<String> check(_ist.TestSessionBuilder sessionBuilder) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarDiagnostics',
            method: 'check',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarDiagnostics',
          methodName: 'check',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<String>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _CalendarEndpoint {
  _CalendarEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_idt.ByteData> exportFreeBusy(
    _ist.TestSessionBuilder sessionBuilder,
    _imwtl5fr.CalendarFreeBusyQuery query,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'exportFreeBusy',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'exportFreeBusy',
          parameters: _ist.testObjectToJson({'query': query}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_idt.ByteData>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i3y4q8eh.CalendarFreeBusyView> freeBusy(
    _ist.TestSessionBuilder sessionBuilder,
    _imwtl5fr.CalendarFreeBusyQuery query,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'freeBusy',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'freeBusy',
          parameters: _ist.testObjectToJson({'query': query}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i3y4q8eh.CalendarFreeBusyView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ied1lssg.CalendarMutationReceipt?> create(
    _ist.TestSessionBuilder sessionBuilder,
    _i287wpc6.CalendarCreateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'create',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'create',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ied1lssg.CalendarMutationReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_id91u9he.CalendarView> getCalendar(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue calendarId,
    List<_i3d02yxy.CalendarFieldGroup> fieldGroups,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'getCalendar',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'getCalendar',
          parameters: _ist.testObjectToJson({
            'calendarId': calendarId,
            'fieldGroups': fieldGroups,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_id91u9he.CalendarView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ibhixnze.CalendarPage> list(
    _ist.TestSessionBuilder sessionBuilder, {
    required int pageSize,
    required List<_i3d02yxy.CalendarFieldGroup> fieldGroups,
    String? cursor,
    _ith8xeb5.CalendarCategoryFilter? categoryFilter,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'list',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'list',
          parameters: _ist.testObjectToJson({
            'pageSize': pageSize,
            'fieldGroups': fieldGroups,
            'cursor': cursor,
            'categoryFilter': categoryFilter,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ibhixnze.CalendarPage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ied1lssg.CalendarMutationReceipt?> updateMetadata(
    _ist.TestSessionBuilder sessionBuilder,
    _io29vhgw.CalendarMetadataUpdateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'updateMetadata',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'updateMetadata',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ied1lssg.CalendarMutationReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ied1lssg.CalendarMutationReceipt?> updatePresentation(
    _ist.TestSessionBuilder sessionBuilder,
    _i1sjay6c.CalendarPresentationUpdateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'updatePresentation',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'updatePresentation',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ied1lssg.CalendarMutationReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ied1lssg.CalendarMutationReceipt?> updateProtocolMetadata(
    _ist.TestSessionBuilder sessionBuilder,
    _i53ouodu.CalendarProtocolMetadataUpdateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'updateProtocolMetadata',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'updateProtocolMetadata',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ied1lssg.CalendarMutationReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ied1lssg.CalendarMutationReceipt?> updateSupplementalMetadata(
    _ist.TestSessionBuilder sessionBuilder,
    _ito4h8gf.CalendarSupplementalMetadataUpdateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'updateSupplementalMetadata',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'updateSupplementalMetadata',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ied1lssg.CalendarMutationReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ied1lssg.CalendarMutationReceipt?> updateSettings(
    _ist.TestSessionBuilder sessionBuilder,
    _i3f5mgyk.CalendarSettingsUpdateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'updateSettings',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'updateSettings',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ied1lssg.CalendarMutationReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iwx7nyid.CalendarSubjectView>> subjects(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue calendarId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'subjects',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'subjects',
          parameters: _ist.testObjectToJson({'calendarId': calendarId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<List<_iwx7nyid.CalendarSubjectView>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ied1lssg.CalendarMutationReceipt?> changeSubject(
    _ist.TestSessionBuilder sessionBuilder,
    _ib1wmljm.CalendarSubjectChangeRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'changeSubject',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'changeSubject',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ied1lssg.CalendarMutationReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ied1lssg.CalendarMutationReceipt?> delete(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue calendarId,
    int expectedRevision,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendar',
            method: 'delete',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendar',
          methodName: 'delete',
          parameters: _ist.testObjectToJson({
            'calendarId': calendarId,
            'expectedRevision': expectedRevision,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ied1lssg.CalendarMutationReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _CalendarEventEndpoint {
  _CalendarEventEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_indjw715.CalendarOrganizerAddStatus> organizerAddStatus(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'organizerAddStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'organizerAddStatus',
          parameters: _ist.testObjectToJson({'eventId': eventId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_indjw715.CalendarOrganizerAddStatus>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iinttnye.CalendarOrganizerAddReceipt> addOccurrenceAndNotify(
    _ist.TestSessionBuilder sessionBuilder,
    _ih2pnkxw.CalendarOrganizerAddCommand command,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'addOccurrenceAndNotify',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'addOccurrenceAndNotify',
          parameters: _ist.testObjectToJson({'command': command}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iinttnye.CalendarOrganizerAddReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i7wgmb3l.CalendarRefreshPage> listEventRefresh(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
    int pageSize,
    String? cursor,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'listEventRefresh',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'listEventRefresh',
          parameters: _ist.testObjectToJson({
            'eventId': eventId,
            'pageSize': pageSize,
            'cursor': cursor,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i7wgmb3l.CalendarRefreshPage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<void> dismissEventRefresh(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
    _is.UuidValue requestId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'dismissEventRefresh',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'dismissEventRefresh',
          parameters: _ist.testObjectToJson({
            'eventId': eventId,
            'requestId': requestId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<void>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iydoprrg.CalendarRefreshResendReceipt> resendEventRefresh(
    _ist.TestSessionBuilder sessionBuilder,
    _idrwihi2.CalendarRefreshResendCommand command,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'resendEventRefresh',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'resendEventRefresh',
          parameters: _ist.testObjectToJson({'command': command}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iydoprrg.CalendarRefreshResendReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ifhgp6vp.CalendarEventOccurrencePage> listOccurrences(
    _ist.TestSessionBuilder sessionBuilder,
    _i4otvlq0.CalendarEventOccurrenceListQuery query,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'listOccurrences',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'listOccurrences',
          parameters: _ist.testObjectToJson({'query': query}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ifhgp6vp.CalendarEventOccurrencePage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_irjxy316.CalendarEventReceipt?> updateTextMetadata(
    _ist.TestSessionBuilder sessionBuilder,
    _iowqejyn.CalendarEventTextMetadataRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'updateTextMetadata',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'updateTextMetadata',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_irjxy316.CalendarEventReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_irjxy316.CalendarEventReceipt?> updateDescriptiveMetadata(
    _ist.TestSessionBuilder sessionBuilder,
    _irn5q4mc.CalendarEventDescriptiveRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'updateDescriptiveMetadata',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'updateDescriptiveMetadata',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_irjxy316.CalendarEventReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_isrkk9n1.CalendarSchedulingInstanceResponsesView>
  schedulingInstanceResponses(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
    _i3rsvgvx.CalendarEventTiming originalStart,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'schedulingInstanceResponses',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'schedulingInstanceResponses',
          parameters: _ist.testObjectToJson({
            'eventId': eventId,
            'originalStart': originalStart,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_isrkk9n1.CalendarSchedulingInstanceResponsesView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iorx7nwv.CalendarSchedulingResponsesView> schedulingResponses(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'schedulingResponses',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'schedulingResponses',
          parameters: _ist.testObjectToJson({'eventId': eventId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iorx7nwv.CalendarSchedulingResponsesView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ivnk0jd2.CalendarSchedulingReplySourceView>>
  schedulingReplySources(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'schedulingReplySources',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'schedulingReplySources',
          parameters: _ist.testObjectToJson({'eventId': eventId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<List<_ivnk0jd2.CalendarSchedulingReplySourceView>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iafjnu1c.CalendarSchedulingReplyDocument> schedulingReplySource(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
    _is.UuidValue sourceId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'schedulingReplySource',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'schedulingReplySource',
          parameters: _ist.testObjectToJson({
            'eventId': eventId,
            'sourceId': sourceId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iafjnu1c.CalendarSchedulingReplyDocument>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igqgquq7.CalendarSchedulingReceipt> reopenPublishedAndNotify(
    _ist.TestSessionBuilder sessionBuilder,
    _idfk8xbx.CalendarSchedulingReopenRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'reopenPublishedAndNotify',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'reopenPublishedAndNotify',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igqgquq7.CalendarSchedulingReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igqgquq7.CalendarSchedulingReceipt> restoreOccurrenceAndNotify(
    _ist.TestSessionBuilder sessionBuilder,
    _ij9idrbi.CalendarSchedulingOccurrenceRestoreRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'restoreOccurrenceAndNotify',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'restoreOccurrenceAndNotify',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igqgquq7.CalendarSchedulingReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igqgquq7.CalendarSchedulingReceipt> cancelOccurrenceAndNotify(
    _ist.TestSessionBuilder sessionBuilder,
    _ihunri6y.CalendarSchedulingOccurrenceCancelRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'cancelOccurrenceAndNotify',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'cancelOccurrenceAndNotify',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igqgquq7.CalendarSchedulingReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igqgquq7.CalendarSchedulingReceipt> cancelFutureAndNotify(
    _ist.TestSessionBuilder sessionBuilder,
    _i94uqkmt.CalendarSchedulingFutureCancelRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'cancelFutureAndNotify',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'cancelFutureAndNotify',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igqgquq7.CalendarSchedulingReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igqgquq7.CalendarSchedulingReceipt> restoreFutureAndNotify(
    _ist.TestSessionBuilder sessionBuilder,
    _ik03rg78.CalendarSchedulingFutureRestoreRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'restoreFutureAndNotify',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'restoreFutureAndNotify',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igqgquq7.CalendarSchedulingReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_in85ti94.CalendarEventCounterView>> listEventCounters(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'listEventCounters',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'listEventCounters',
          parameters: _ist.testObjectToJson({'eventId': eventId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<List<_in85ti94.CalendarEventCounterView>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<void> dismissEventCounter(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
    _is.UuidValue proposalId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'dismissEventCounter',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'dismissEventCounter',
          parameters: _ist.testObjectToJson({
            'eventId': eventId,
            'proposalId': proposalId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<void>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<String> eventCounterSource(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
    _is.UuidValue proposalId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'eventCounterSource',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'eventCounterSource',
          parameters: _ist.testObjectToJson({
            'eventId': eventId,
            'proposalId': proposalId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<String>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ii2a4e3p.CalendarEventCounterReceipt> decideEventCounter(
    _ist.TestSessionBuilder sessionBuilder,
    _ilru1419.CalendarEventCounterDecision decision,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'decideEventCounter',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'decideEventCounter',
          parameters: _ist.testObjectToJson({'decision': decision}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ii2a4e3p.CalendarEventCounterReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igqgquq7.CalendarSchedulingReceipt> saveAndPublishInformation(
    _ist.TestSessionBuilder sessionBuilder,
    _igziosqt.CalendarSchedulingSaveRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'saveAndPublishInformation',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'saveAndPublishInformation',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igqgquq7.CalendarSchedulingReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igqgquq7.CalendarSchedulingReceipt> cancelPublishedInformation(
    _ist.TestSessionBuilder sessionBuilder,
    _ih6si8n9.CalendarSchedulingCancelRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'cancelPublishedInformation',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'cancelPublishedInformation',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igqgquq7.CalendarSchedulingReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igqgquq7.CalendarSchedulingReceipt> reopenPublishedInformation(
    _ist.TestSessionBuilder sessionBuilder,
    _idfk8xbx.CalendarSchedulingReopenRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'reopenPublishedInformation',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'reopenPublishedInformation',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igqgquq7.CalendarSchedulingReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ia2bd5e3.CalendarSchedulingView> informationPublicationStatus(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'informationPublicationStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'informationPublicationStatus',
          parameters: _ist.testObjectToJson({'eventId': eventId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ia2bd5e3.CalendarSchedulingView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igqgquq7.CalendarSchedulingReceipt> saveAndNotify(
    _ist.TestSessionBuilder sessionBuilder,
    _igziosqt.CalendarSchedulingSaveRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'saveAndNotify',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'saveAndNotify',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igqgquq7.CalendarSchedulingReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igqgquq7.CalendarSchedulingReceipt> cancelAndNotify(
    _ist.TestSessionBuilder sessionBuilder,
    _ih6si8n9.CalendarSchedulingCancelRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'cancelAndNotify',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'cancelAndNotify',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igqgquq7.CalendarSchedulingReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ia2bd5e3.CalendarSchedulingView> schedulingStatus(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'schedulingStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'schedulingStatus',
          parameters: _ist.testObjectToJson({'eventId': eventId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ia2bd5e3.CalendarSchedulingView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ihod1iqv.CalendarEventReplaceResult> replaceFromImport(
    _ist.TestSessionBuilder sessionBuilder,
    _i6eqxu43.CalendarEventReplaceRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'replaceFromImport',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'replaceFromImport',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ihod1iqv.CalendarEventReplaceResult>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_idt.ByteData> exportEvents(
    _ist.TestSessionBuilder sessionBuilder,
    _i6dxskz2.CalendarEventExportRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'exportEvents',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'exportEvents',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_idt.ByteData>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iaw5gnbe.CalendarEventImportResult> importEvents(
    _ist.TestSessionBuilder sessionBuilder,
    _iqjmvy9m.CalendarEventImportRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'importEvents',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'importEvents',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iaw5gnbe.CalendarEventImportResult>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_irjxy316.CalendarEventReceipt?> create(
    _ist.TestSessionBuilder sessionBuilder,
    _ixcfd9h0.CalendarEventCreateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'create',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'create',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_irjxy316.CalendarEventReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6zsydj7.CalendarEventView> getEvent(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
    List<_il5gdr09.CalendarEventFieldGroup> groups,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'getEvent',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'getEvent',
          parameters: _ist.testObjectToJson({
            'eventId': eventId,
            'groups': groups,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i6zsydj7.CalendarEventView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i092pg3q.CalendarEventPage> list(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue calendarId, {
    required int pageSize,
    required List<_il5gdr09.CalendarEventFieldGroup> fieldGroups,
    String? cursor,
    _ith8xeb5.CalendarCategoryFilter? categoryFilter,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'list',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'list',
          parameters: _ist.testObjectToJson({
            'calendarId': calendarId,
            'pageSize': pageSize,
            'fieldGroups': fieldGroups,
            'cursor': cursor,
            'categoryFilter': categoryFilter,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i092pg3q.CalendarEventPage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i2qqvmw2.CalendarEventOccurrencePreview> preview(
    _ist.TestSessionBuilder sessionBuilder,
    _i7o3kzld.CalendarEventOccurrenceQuery query,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'preview',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'preview',
          parameters: _ist.testObjectToJson({'query': query}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i2qqvmw2.CalendarEventOccurrencePreview>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_irjxy316.CalendarEventReceipt?> update(
    _ist.TestSessionBuilder sessionBuilder,
    _iabs06xo.CalendarEventUpdateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'update',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'update',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_irjxy316.CalendarEventReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_irjxy316.CalendarEventReceipt?> changeStatus(
    _ist.TestSessionBuilder sessionBuilder,
    _ib916yyf.CalendarEventStatusRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'changeStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'changeStatus',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_irjxy316.CalendarEventReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_irjxy316.CalendarEventReceipt?> changeOccurrence(
    _ist.TestSessionBuilder sessionBuilder,
    _ixyxs14v.CalendarEventOccurrenceChange request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'changeOccurrence',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'changeOccurrence',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_irjxy316.CalendarEventReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_irjxy316.CalendarEventReceipt?> changeOccurrenceContent(
    _ist.TestSessionBuilder sessionBuilder,
    _is52sdtb.CalendarEventOccurrenceContentRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'changeOccurrenceContent',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'changeOccurrenceContent',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_irjxy316.CalendarEventReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_irjxy316.CalendarEventReceipt?> changeFutureContent(
    _ist.TestSessionBuilder sessionBuilder,
    _iq9kxxbr.CalendarEventFutureContentRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'changeFutureContent',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'changeFutureContent',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_irjxy316.CalendarEventReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_irjxy316.CalendarEventReceipt?> deleteEvent(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue eventId,
    int expectedRevision,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarEvent',
            method: 'deleteEvent',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarEvent',
          methodName: 'deleteEvent',
          parameters: _ist.testObjectToJson({
            'eventId': eventId,
            'expectedRevision': expectedRevision,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_irjxy316.CalendarEventReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _CalendarFreeBusyExchangeEndpoint {
  _CalendarFreeBusyExchangeEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_id23kppo.CalendarFreeBusyMessagePage> listFreeBusyInbox(
    _ist.TestSessionBuilder sessionBuilder, {
    required int pageSize,
    String? cursor,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'listFreeBusyInbox',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'listFreeBusyInbox',
          parameters: _ist.testObjectToJson({
            'pageSize': pageSize,
            'cursor': cursor,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_id23kppo.CalendarFreeBusyMessagePage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i1mp8x1h.CalendarFreeBusyMessageView> getFreeBusyMessage(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue sourceId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'getFreeBusyMessage',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'getFreeBusyMessage',
          parameters: _ist.testObjectToJson({'sourceId': sourceId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i1mp8x1h.CalendarFreeBusyMessageView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_idt.ByteData> getFreeBusySource(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue sourceId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'getFreeBusySource',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'getFreeBusySource',
          parameters: _ist.testObjectToJson({'sourceId': sourceId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_idt.ByteData>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i1mp8x1h.CalendarFreeBusyMessageView> dismissFreeBusyMessage(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue sourceId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'dismissFreeBusyMessage',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'dismissFreeBusyMessage',
          parameters: _ist.testObjectToJson({'sourceId': sourceId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i1mp8x1h.CalendarFreeBusyMessageView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iqgc1pi8.CalendarFreeBusyOutgoingPage> listFreeBusyOutgoing(
    _ist.TestSessionBuilder sessionBuilder, {
    required int pageSize,
    String? cursor,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'listFreeBusyOutgoing',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'listFreeBusyOutgoing',
          parameters: _ist.testObjectToJson({
            'pageSize': pageSize,
            'cursor': cursor,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iqgc1pi8.CalendarFreeBusyOutgoingPage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i11y1qo0.CalendarFreeBusyDeliveryPage> freeBusyDeliveryActivity(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue commandId, {
    required int pageSize,
    String? cursor,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'freeBusyDeliveryActivity',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'freeBusyDeliveryActivity',
          parameters: _ist.testObjectToJson({
            'commandId': commandId,
            'pageSize': pageSize,
            'cursor': cursor,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i11y1qo0.CalendarFreeBusyDeliveryPage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt> publishFreeBusy(
    _ist.TestSessionBuilder sessionBuilder,
    _izrclvdh.CalendarFreeBusyPublishRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'publishFreeBusy',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'publishFreeBusy',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt> requestFreeBusy(
    _ist.TestSessionBuilder sessionBuilder,
    _izrclvdh.CalendarFreeBusyPublishRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'requestFreeBusy',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'requestFreeBusy',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt> publishSubjectFreeBusy(
    _ist.TestSessionBuilder sessionBuilder,
    _i4v47y46.CalendarSubjectFreeBusyPublishRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'publishSubjectFreeBusy',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'publishSubjectFreeBusy',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt> replyFreeBusy(
    _ist.TestSessionBuilder sessionBuilder,
    _i62tyvsw.CalendarFreeBusyReplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'replyFreeBusy',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'replyFreeBusy',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt> refuseFreeBusy(
    _ist.TestSessionBuilder sessionBuilder,
    _i62tyvsw.CalendarFreeBusyReplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'refuseFreeBusy',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'refuseFreeBusy',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt> withdrawFreeBusyCommand(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue commandId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarFreeBusyExchange',
            method: 'withdrawFreeBusyCommand',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarFreeBusyExchange',
          methodName: 'withdrawFreeBusyCommand',
          parameters: _ist.testObjectToJson({'commandId': commandId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ike0m53m.CalendarFreeBusyCommandReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _CalendarIncomingPublicationEndpoint {
  _CalendarIncomingPublicationEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_i7gex12j.CalendarIncomingPublicationPage> list(
    _ist.TestSessionBuilder sessionBuilder,
    _ixepoeah.CalendarIncomingPublicationQuery query,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'list',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'list',
          parameters: _ist.testObjectToJson({'query': query}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i7gex12j.CalendarIncomingPublicationPage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_izhvn025.CalendarIncomingPublicationView> getEntry(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'getEntry',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'getEntry',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_izhvn025.CalendarIncomingPublicationView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i0xpi5q7.CalendarIncomingPublicationSourceView> getSource(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    _is.UuidValue sourceId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'getSource',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'getSource',
          parameters: _ist.testObjectToJson({
            'id': id,
            'sourceId': sourceId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i0xpi5q7.CalendarIncomingPublicationSourceView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<void> dismiss(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    int expectedRevision,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'dismiss',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'dismiss',
          parameters: _ist.testObjectToJson({
            'id': id,
            'expectedRevision': expectedRevision,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<void>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i9vymzn5.CalendarIncomingPublicationLinkView?> getLink(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'getLink',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'getLink',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i9vymzn5.CalendarIncomingPublicationLinkView?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ifo8g0lk.CalendarIncomingPublicationCommandReceipt>
  addToCalendar(
    _ist.TestSessionBuilder sessionBuilder,
    _ixdjc3o1.CalendarIncomingPublicationAddRequest input,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'addToCalendar',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'addToCalendar',
          parameters: _ist.testObjectToJson({'input': input}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ifo8g0lk.CalendarIncomingPublicationCommandReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ifo8g0lk.CalendarIncomingPublicationCommandReceipt> applySource(
    _ist.TestSessionBuilder sessionBuilder,
    _inbibr77.CalendarIncomingPublicationApplyRequest input,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'applySource',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'applySource',
          parameters: _ist.testObjectToJson({'input': input}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ifo8g0lk.CalendarIncomingPublicationCommandReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ilsi57yd.CalendarIncomingPublicationBundleSourceView>
  getBundleSource(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    _is.UuidValue sourceId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'getBundleSource',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'getBundleSource',
          parameters: _ist.testObjectToJson({
            'id': id,
            'sourceId': sourceId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
              _localUniqueSession,
              _localCallContext.arguments,
            ) as _ida.Future<
              _ilsi57yd.CalendarIncomingPublicationBundleSourceView
            >);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ivnaptop.CalendarIncomingPublicationBundleLinkView?>
  getBundleLink(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'getBundleLink',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'getBundleLink',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ivnaptop.CalendarIncomingPublicationBundleLinkView?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ifo8g0lk.CalendarIncomingPublicationCommandReceipt>
  addBundleToCalendar(
    _ist.TestSessionBuilder sessionBuilder,
    _ixdjc3o1.CalendarIncomingPublicationAddRequest input,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'addBundleToCalendar',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'addBundleToCalendar',
          parameters: _ist.testObjectToJson({'input': input}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ifo8g0lk.CalendarIncomingPublicationCommandReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ifo8g0lk.CalendarIncomingPublicationCommandReceipt>
  applyBundleSource(
    _ist.TestSessionBuilder sessionBuilder,
    _inbibr77.CalendarIncomingPublicationApplyRequest input,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarIncomingPublication',
            method: 'applyBundleSource',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarIncomingPublication',
          methodName: 'applyBundleSource',
          parameters: _ist.testObjectToJson({'input': input}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ifo8g0lk.CalendarIncomingPublicationCommandReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _CalendarInvitationEndpoint {
  _CalendarInvitationEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_i22hzt6n.CalendarAttendeeCounterReview> attendeeCounters(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'attendeeCounters',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'attendeeCounters',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i22hzt6n.CalendarAttendeeCounterReview>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_io92jppn.CalendarAttendeeCounterView> proposeAttendeeCounter(
    _ist.TestSessionBuilder sessionBuilder,
    _it8cgguc.CalendarAttendeeCounterCommand command,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'proposeAttendeeCounter',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'proposeAttendeeCounter',
          parameters: _ist.testObjectToJson({'command': command}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_io92jppn.CalendarAttendeeCounterView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_istz2iqz.CalendarAttendeeCounterSource> attendeeCounterSource(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    _is.UuidValue proposalId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'attendeeCounterSource',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'attendeeCounterSource',
          parameters: _ist.testObjectToJson({
            'id': id,
            'proposalId': proposalId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_istz2iqz.CalendarAttendeeCounterSource>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ib6n0eqd.CalendarInvitationAddView>> additions(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue? id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'additions',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'additions',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<List<_ib6n0eqd.CalendarInvitationAddView>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<void> dismissAddition(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue noticeId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'dismissAddition',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'dismissAddition',
          parameters: _ist.testObjectToJson({'noticeId': noticeId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<void>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_idhrzycx.CalendarInvitationAddApplyReceipt> applyAddition(
    _ist.TestSessionBuilder sessionBuilder,
    _ijuemlkq.CalendarInvitationAddCommand command,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyAddition',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyAddition',
          parameters: _ist.testObjectToJson({'command': command}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_idhrzycx.CalendarInvitationAddApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i3fh5jln.CalendarAttendeeRefreshView> attendeeRefresh(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'attendeeRefresh',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'attendeeRefresh',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i3fh5jln.CalendarAttendeeRefreshView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i3fh5jln.CalendarAttendeeRefreshView> requestAttendeeRefresh(
    _ist.TestSessionBuilder sessionBuilder,
    _ivkavtfp.CalendarAttendeeRefreshCommand command,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'requestAttendeeRefresh',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'requestAttendeeRefresh',
          parameters: _ist.testObjectToJson({'command': command}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i3fh5jln.CalendarAttendeeRefreshView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ienzv1fd.CalendarInvitationView>> list(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'list',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'list',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<List<_ienzv1fd.CalendarInvitationView>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ienzv1fd.CalendarInvitationView> getInvitation(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'getInvitation',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'getInvitation',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ienzv1fd.CalendarInvitationView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ifi5u0vl.CalendarInvitationSourceView>> sources(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'sources',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'sources',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<List<_ifi5u0vl.CalendarInvitationSourceView>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i0si9ea3.CalendarInvitationDocument> source(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    _is.UuidValue sourceId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'source',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'source',
          parameters: _ist.testObjectToJson({
            'id': id,
            'sourceId': sourceId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i0si9ea3.CalendarInvitationDocument>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<void> dismiss(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    int expectedRevision,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'dismiss',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'dismiss',
          parameters: _ist.testObjectToJson({
            'id': id,
            'expectedRevision': expectedRevision,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<void>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iunzc6nn.CalendarInvitationAdoptionReceipt?> link(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'link',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'link',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iunzc6nn.CalendarInvitationAdoptionReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iunzc6nn.CalendarInvitationAdoptionReceipt> adopt(
    _ist.TestSessionBuilder sessionBuilder,
    _ia1wppub.CalendarInvitationAdoptionRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'adopt',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'adopt',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iunzc6nn.CalendarInvitationAdoptionReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_it55tvb3.CalendarInvitationApplicationView> application(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'application',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'application',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_it55tvb3.CalendarInvitationApplicationView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ixqfzads.CalendarInvitationBundleApplicationView>
  bundleApplication(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'bundleApplication',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'bundleApplication',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ixqfzads.CalendarInvitationBundleApplicationView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ixqfzads.CalendarInvitationBundleApplicationView>
  detachedBundleApplication(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'detachedBundleApplication',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'detachedBundleApplication',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ixqfzads.CalendarInvitationBundleApplicationView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt>
  applyDetachedBundleUpdate(
    _ist.TestSessionBuilder sessionBuilder,
    _i3h34hei.CalendarInvitationApplyRequest request,
    _i3rsvgvx.CalendarEventTiming original,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyDetachedBundleUpdate',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyDetachedBundleUpdate',
          parameters: _ist.testObjectToJson({
            'request': request,
            'original': original,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt> applyBundleUpdate(
    _ist.TestSessionBuilder sessionBuilder,
    _i3h34hei.CalendarInvitationApplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyBundleUpdate',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyBundleUpdate',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt> applyUpdate(
    _ist.TestSessionBuilder sessionBuilder,
    _i3h34hei.CalendarInvitationApplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyUpdate',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyUpdate',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt> applyCancellation(
    _ist.TestSessionBuilder sessionBuilder,
    _i3h34hei.CalendarInvitationApplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyCancellation',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyCancellation',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ib1sbzev.CalendarInvitationOccurrenceApplicationView>
  occurrenceApplication(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'occurrenceApplication',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'occurrenceApplication',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
              _localUniqueSession,
              _localCallContext.arguments,
            ) as _ida.Future<
              _ib1sbzev.CalendarInvitationOccurrenceApplicationView
            >);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ib1sbzev.CalendarInvitationOccurrenceApplicationView>
  rangeApplication(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'rangeApplication',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'rangeApplication',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
              _localUniqueSession,
              _localCallContext.arguments,
            ) as _ida.Future<
              _ib1sbzev.CalendarInvitationOccurrenceApplicationView
            >);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ib1sbzev.CalendarInvitationOccurrenceApplicationView>
  rangeRestorationApplication(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'rangeRestorationApplication',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'rangeRestorationApplication',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
              _localUniqueSession,
              _localCallContext.arguments,
            ) as _ida.Future<
              _ib1sbzev.CalendarInvitationOccurrenceApplicationView
            >);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ihn04pvw.CalendarInvitationOccurrenceApplyReceipt>
  applyRangeRestoration(
    _ist.TestSessionBuilder sessionBuilder,
    _ituh8bkh.CalendarInvitationOccurrenceApplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyRangeRestoration',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyRangeRestoration',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ihn04pvw.CalendarInvitationOccurrenceApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ihn04pvw.CalendarInvitationOccurrenceApplyReceipt>
  applyRangeUpdate(
    _ist.TestSessionBuilder sessionBuilder,
    _ituh8bkh.CalendarInvitationOccurrenceApplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyRangeUpdate',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyRangeUpdate',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ihn04pvw.CalendarInvitationOccurrenceApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ihn04pvw.CalendarInvitationOccurrenceApplyReceipt>
  applyRangeCancellation(
    _ist.TestSessionBuilder sessionBuilder,
    _ituh8bkh.CalendarInvitationOccurrenceApplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyRangeCancellation',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyRangeCancellation',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ihn04pvw.CalendarInvitationOccurrenceApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ihn04pvw.CalendarInvitationOccurrenceApplyReceipt>
  applyOccurrenceUpdate(
    _ist.TestSessionBuilder sessionBuilder,
    _ituh8bkh.CalendarInvitationOccurrenceApplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyOccurrenceUpdate',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyOccurrenceUpdate',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ihn04pvw.CalendarInvitationOccurrenceApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ihn04pvw.CalendarInvitationOccurrenceApplyReceipt>
  applyOccurrenceCancellation(
    _ist.TestSessionBuilder sessionBuilder,
    _ituh8bkh.CalendarInvitationOccurrenceApplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyOccurrenceCancellation',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyOccurrenceCancellation',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ihn04pvw.CalendarInvitationOccurrenceApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt> applyBundleCancellation(
    _ist.TestSessionBuilder sessionBuilder,
    _i3h34hei.CalendarInvitationApplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyBundleCancellation',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyBundleCancellation',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt> applyBundleReopening(
    _ist.TestSessionBuilder sessionBuilder,
    _i3h34hei.CalendarInvitationApplyRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'applyBundleReopening',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'applyBundleReopening',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_imp6ds4w.CalendarInvitationApplyReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i98knljr.CalendarInvitationResponseView> response(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'response',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'response',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i98knljr.CalendarInvitationResponseView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_icy7qc8h.CalendarInvitationResponseActivityView>>
  responseActivity(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'responseActivity',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'responseActivity',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
              _localUniqueSession,
              _localCallContext.arguments,
            ) as _ida.Future<
              List<_icy7qc8h.CalendarInvitationResponseActivityView>
            >);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i4le44qp.CalendarInvitationResponseReceipt> sendResponse(
    _ist.TestSessionBuilder sessionBuilder,
    _iemmwj8c.CalendarInvitationResponseRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'sendResponse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'sendResponse',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i4le44qp.CalendarInvitationResponseReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i98knljr.CalendarInvitationResponseView> bundleResponse(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'bundleResponse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'bundleResponse',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i98knljr.CalendarInvitationResponseView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_icy7qc8h.CalendarInvitationResponseActivityView>>
  bundleResponseActivity(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'bundleResponseActivity',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'bundleResponseActivity',
          parameters: _ist.testObjectToJson({'id': id}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
              _localUniqueSession,
              _localCallContext.arguments,
            ) as _ida.Future<
              List<_icy7qc8h.CalendarInvitationResponseActivityView>
            >);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i4le44qp.CalendarInvitationResponseReceipt> sendBundleResponse(
    _ist.TestSessionBuilder sessionBuilder,
    _iemmwj8c.CalendarInvitationResponseRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'sendBundleResponse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'sendBundleResponse',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i4le44qp.CalendarInvitationResponseReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i8fx5upg.CalendarInvitationBundleOccurrenceResponseView>
  bundleOccurrenceResponse(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    _i3rsvgvx.CalendarEventTiming originalStart,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'bundleOccurrenceResponse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'bundleOccurrenceResponse',
          parameters: _ist.testObjectToJson({
            'id': id,
            'originalStart': originalStart,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
              _localUniqueSession,
              _localCallContext.arguments,
            ) as _ida.Future<
              _i8fx5upg.CalendarInvitationBundleOccurrenceResponseView
            >);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_icy7qc8h.CalendarInvitationResponseActivityView>>
  bundleOccurrenceResponseActivity(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    _i3rsvgvx.CalendarEventTiming originalStart,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'bundleOccurrenceResponseActivity',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'bundleOccurrenceResponseActivity',
          parameters: _ist.testObjectToJson({
            'id': id,
            'originalStart': originalStart,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
              _localUniqueSession,
              _localCallContext.arguments,
            ) as _ida.Future<
              List<_icy7qc8h.CalendarInvitationResponseActivityView>
            >);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i4le44qp.CalendarInvitationResponseReceipt>
  sendBundleOccurrenceResponse(
    _ist.TestSessionBuilder sessionBuilder,
    _i21ov7xc.CalendarInvitationBundleOccurrenceResponseRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'sendBundleOccurrenceResponse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'sendBundleOccurrenceResponse',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i4le44qp.CalendarInvitationResponseReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i99iocew.CalendarInvitationRecurringOccurrenceResponseView>
  recurringOccurrenceResponse(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    _i3rsvgvx.CalendarEventTiming originalStart,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'recurringOccurrenceResponse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'recurringOccurrenceResponse',
          parameters: _ist.testObjectToJson({
            'id': id,
            'originalStart': originalStart,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
              _localUniqueSession,
              _localCallContext.arguments,
            ) as _ida.Future<
              _i99iocew.CalendarInvitationRecurringOccurrenceResponseView
            >);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_icy7qc8h.CalendarInvitationResponseActivityView>>
  recurringOccurrenceResponseActivity(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    _i3rsvgvx.CalendarEventTiming originalStart,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'recurringOccurrenceResponseActivity',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'recurringOccurrenceResponseActivity',
          parameters: _ist.testObjectToJson({
            'id': id,
            'originalStart': originalStart,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
              _localUniqueSession,
              _localCallContext.arguments,
            ) as _ida.Future<
              List<_icy7qc8h.CalendarInvitationResponseActivityView>
            >);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i4le44qp.CalendarInvitationResponseReceipt>
  sendRecurringOccurrenceResponse(
    _ist.TestSessionBuilder sessionBuilder,
    _ia9u0mnt.CalendarInvitationRecurringOccurrenceResponseRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'sendRecurringOccurrenceResponse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'sendRecurringOccurrenceResponse',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i4le44qp.CalendarInvitationResponseReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix24wi6l.CalendarInvitationSuffixResponsePreview>
  occurrenceSuffixResponse(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue id,
    _i3rsvgvx.CalendarEventTiming firstOriginal,
    _i3rsvgvx.CalendarEventTiming lastOriginal,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'occurrenceSuffixResponse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'occurrenceSuffixResponse',
          parameters: _ist.testObjectToJson({
            'id': id,
            'firstOriginal': firstOriginal,
            'lastOriginal': lastOriginal,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix24wi6l.CalendarInvitationSuffixResponsePreview>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i46j9u7b.CalendarInvitationSuffixResponseReceipt>
  sendOccurrenceSuffixResponse(
    _ist.TestSessionBuilder sessionBuilder,
    _imz0p8ii.CalendarInvitationSuffixResponseRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarInvitation',
            method: 'sendOccurrenceSuffixResponse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarInvitation',
          methodName: 'sendOccurrenceSuffixResponse',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i46j9u7b.CalendarInvitationSuffixResponseReceipt>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _CalendarTaskEndpoint {
  _CalendarTaskEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> cancelFuture(
    _ist.TestSessionBuilder sessionBuilder,
    _i6ovmism.CalendarTaskOccurrenceCutoffRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'cancelFuture',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'cancelFuture',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> restoreFuture(
    _ist.TestSessionBuilder sessionBuilder,
    _i6ovmism.CalendarTaskOccurrenceCutoffRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'restoreFuture',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'restoreFuture',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> updateTextMetadata(
    _ist.TestSessionBuilder sessionBuilder,
    _i2kaqe7j.CalendarTaskTextMetadataRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'updateTextMetadata',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'updateTextMetadata',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> adoptSource(
    _ist.TestSessionBuilder sessionBuilder,
    _ihtgmve1.CalendarSourceAdoptionRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'adoptSource',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'adoptSource',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_igldhn4m.CalendarTaskReplaceResult> replaceFromImport(
    _ist.TestSessionBuilder sessionBuilder,
    _ibprdq7s.CalendarTaskReplaceRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'replaceFromImport',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'replaceFromImport',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_igldhn4m.CalendarTaskReplaceResult>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_idt.ByteData> exportTasks(
    _ist.TestSessionBuilder sessionBuilder,
    _iqudlnxz.CalendarTaskExportRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'exportTasks',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'exportTasks',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_idt.ByteData>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imwandrw.CalendarTaskImportResult> importTasks(
    _ist.TestSessionBuilder sessionBuilder,
    _in2ug0m6.CalendarTaskImportRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'importTasks',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'importTasks',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_imwandrw.CalendarTaskImportResult>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> create(
    _ist.TestSessionBuilder sessionBuilder,
    _i9cxsmu8.CalendarTaskCreateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'create',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'create',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iz0gxasm.CalendarTaskView> getTask(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue taskId,
    List<_ik0gz7r1.CalendarTaskFieldGroup> groups,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'getTask',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'getTask',
          parameters: _ist.testObjectToJson({
            'taskId': taskId,
            'groups': groups,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iz0gxasm.CalendarTaskView>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ig64r97r.CalendarTaskPage> list(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue calendarId, {
    required int pageSize,
    required List<_ik0gz7r1.CalendarTaskFieldGroup> fieldGroups,
    String? cursor,
    _ith8xeb5.CalendarCategoryFilter? categoryFilter,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'list',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'list',
          parameters: _ist.testObjectToJson({
            'calendarId': calendarId,
            'pageSize': pageSize,
            'fieldGroups': fieldGroups,
            'cursor': cursor,
            'categoryFilter': categoryFilter,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ig64r97r.CalendarTaskPage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> update(
    _ist.TestSessionBuilder sessionBuilder,
    _ifljty0a.CalendarTaskUpdateRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'update',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'update',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> changeProgress(
    _ist.TestSessionBuilder sessionBuilder,
    _ilb9fjz5.CalendarTaskProgressRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'changeProgress',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'changeProgress',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> changeAssignments(
    _ist.TestSessionBuilder sessionBuilder,
    _iuliypfa.CalendarTaskAssignmentsRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'changeAssignments',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'changeAssignments',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> deleteTask(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue taskId,
    int expectedRevision,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'deleteTask',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'deleteTask',
          parameters: _ist.testObjectToJson({
            'taskId': taskId,
            'expectedRevision': expectedRevision,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i8v6r7o6.CalendarTaskOccurrencePreview> previewOccurrences(
    _ist.TestSessionBuilder sessionBuilder,
    _i3q14sij.CalendarTaskOccurrenceQuery query,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'previewOccurrences',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'previewOccurrences',
          parameters: _ist.testObjectToJson({'query': query}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_i8v6r7o6.CalendarTaskOccurrencePreview>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> changeOccurrenceTiming(
    _ist.TestSessionBuilder sessionBuilder,
    _i4pulpcp.CalendarTaskOccurrenceTimingRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'changeOccurrenceTiming',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'changeOccurrenceTiming',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> changeOccurrenceProgress(
    _ist.TestSessionBuilder sessionBuilder,
    _ingyryea.CalendarTaskOccurrenceProgressRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'changeOccurrenceProgress',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'changeOccurrenceProgress',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> changeOccurrenceContent(
    _ist.TestSessionBuilder sessionBuilder,
    _ien69b9c.CalendarTaskOccurrenceContentRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'changeOccurrenceContent',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'changeOccurrenceContent',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix5y5076.CalendarTaskReceipt?> changeFutureContent(
    _ist.TestSessionBuilder sessionBuilder,
    _ijwyy9b8.CalendarTaskFutureContentRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'changeFutureContent',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'changeFutureContent',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_ix5y5076.CalendarTaskReceipt?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iqgurf9e.CalendarTaskHistoryPage> occurrenceHistory(
    _ist.TestSessionBuilder sessionBuilder,
    _issl6zlo.CalendarTaskHistoryQuery query,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'calendarTask',
            method: 'occurrenceHistory',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'calendarTask',
          methodName: 'occurrenceHistory',
          parameters: _ist.testObjectToJson({'query': query}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue = await (_localCallContext.method.call(
          _localUniqueSession,
          _localCallContext.arguments,
        ) as _ida.Future<_iqgurf9e.CalendarTaskHistoryPage>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

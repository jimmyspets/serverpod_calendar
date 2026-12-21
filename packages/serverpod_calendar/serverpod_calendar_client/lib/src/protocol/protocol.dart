/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_calendar_client/src/protocol/calendar_alarm_view.dart'
    as _i39h9w7l;
import 'package:serverpod_calendar_client/src/protocol/calendar_availability_view.dart'
    as _imwdhk62;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_counter_view.dart'
    as _iun1f108;
import 'package:serverpod_calendar_client/src/protocol/calendar_event_field_group.dart'
    as _icxx5h8a;
import 'package:serverpod_calendar_client/src/protocol/calendar_field_group.dart'
    as _ioi1smgh;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_add_view.dart'
    as _i1z0rztl;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_response_activity_view.dart'
    as _ihlye3x3;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_source_view.dart'
    as _i7zq6sue;
import 'package:serverpod_calendar_client/src/protocol/calendar_invitation_view.dart'
    as _igeeqe4z;
import 'package:serverpod_calendar_client/src/protocol/calendar_scheduling_reply_source_view.dart'
    as _ibmpwk5c;
import 'package:serverpod_calendar_client/src/protocol/calendar_subject_view.dart'
    as _iad1u4rm;
import 'package:serverpod_calendar_client/src/protocol/calendar_task_field_group.dart'
    as _i6s1er1y;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:serverpod_notifications_client/serverpod_notifications_client.dart'
    as _i9wvmat7;

import 'calendar_alarm_action_kind.dart' as _ihv8htej;
import 'calendar_alarm_action_request.dart' as _ivvkdcds;
import 'calendar_alarm_action_view.dart' as _ixqjnkie;
import 'calendar_alarm_activity_kind.dart' as _ik5ajwd4;
import 'calendar_alarm_activity_page.dart' as _iruhg2yq;
import 'calendar_alarm_anchor.dart' as _iv448ru6;
import 'calendar_alarm_create_request.dart' as _iu47syqa;
import 'calendar_alarm_definition.dart' as _irif99jb;
import 'calendar_alarm_duration.dart' as _i1qnv8jf;
import 'calendar_alarm_firing_kind.dart' as _i8okwxwj;
import 'calendar_alarm_firing_state.dart' as _ihos0r46;
import 'calendar_alarm_firing_view.dart' as _i7xuciin;
import 'calendar_alarm_parent.dart' as _iiyuulin;
import 'calendar_alarm_parent_kind.dart' as _ig3zti62;
import 'calendar_alarm_plan_status.dart' as _irtomk7p;
import 'calendar_alarm_source_timings.dart' as _ig76ry9v;
import 'calendar_alarm_update_request.dart' as _im2lo7e9;
import 'calendar_alarm_view.dart' as _ie7u1nxa;
import 'calendar_attendee_counter_command.dart' as _ivx59syk;
import 'calendar_attendee_counter_review.dart' as _i7dxvddy;
import 'calendar_attendee_counter_source.dart' as _ietlp4q9;
import 'calendar_attendee_counter_view.dart' as _ig0y3sua;
import 'calendar_attendee_refresh_command.dart' as _id6m67f7;
import 'calendar_attendee_refresh_view.dart' as _iyptnwhe;
import 'calendar_availability_category_group.dart' as _iywbqexh;
import 'calendar_availability_class.dart' as _iucw7bzg;
import 'calendar_availability_content.dart' as _ifxxil5c;
import 'calendar_availability_create_request.dart' as _iwwk2w9d;
import 'calendar_availability_export_request.dart' as _ipddbn84;
import 'calendar_availability_export_selection.dart' as _incs3y0d;
import 'calendar_availability_extension.dart' as _ip5gybl4;
import 'calendar_availability_import_request.dart' as _i6rm14nf;
import 'calendar_availability_import_result.dart' as _iyvmsn4t;
import 'calendar_availability_occurrence_change.dart' as _i7tpo82q;
import 'calendar_availability_occurrence_preview.dart' as _inpm99jj;
import 'calendar_availability_occurrence_query.dart' as _iv6wf0pl;
import 'calendar_availability_opening.dart' as _i8tf9h36;
import 'calendar_availability_opening_edits.dart' as _id5ke9r5;
import 'calendar_availability_opening_protocol_state.dart' as _ix3hb3ib;
import 'calendar_availability_organizer.dart' as _i5oc0nlo;
import 'calendar_availability_override_protocol_state.dart' as _i33h9mr5;
import 'calendar_availability_protocol_state.dart' as _ib9yzivj;
import 'calendar_availability_receipt.dart' as _is1luycx;
import 'calendar_availability_replace_receipt.dart' as _iiw2d6as;
import 'calendar_availability_replace_request.dart' as _ir631vai;
import 'calendar_availability_replace_result.dart' as _itahk50i;
import 'calendar_availability_search_mode.dart' as _iam4llos;
import 'calendar_availability_search_query.dart' as _idixoqjq;
import 'calendar_availability_search_view.dart' as _i99fx1rw;
import 'calendar_availability_slot.dart' as _i45h4t8f;
import 'calendar_availability_source_metadata.dart' as _i15w6qdl;
import 'calendar_availability_target.dart' as _iwbqbnec;
import 'calendar_availability_text.dart' as _itw42wa3;
import 'calendar_availability_text_parameters.dart' as _ipbm7ji7;
import 'calendar_availability_update_request.dart' as _igv5u6jv;
import 'calendar_availability_view.dart' as _izmf6fpk;
import 'calendar_category.dart' as _icnza73c;
import 'calendar_category_filter.dart' as _i9j129by;
import 'calendar_create_request.dart' as _i8chn2wc;
import 'calendar_event_by_day.dart' as _iq7751s4;
import 'calendar_event_civil.dart' as _i1bb5k1r;
import 'calendar_event_content.dart' as _id4cvk34;
import 'calendar_event_content_action.dart' as _ing6pwn6;
import 'calendar_event_content_field.dart' as _ipyf9yt3;
import 'calendar_event_counter_decision.dart' as _i35m1yx0;
import 'calendar_event_counter_disposition.dart' as _imuicpsh;
import 'calendar_event_counter_receipt.dart' as _i4ekuuhl;
import 'calendar_event_counter_view.dart' as _i49wseus;
import 'calendar_event_create_request.dart' as _i0orp171;
import 'calendar_event_descriptive_metadata.dart' as _i0bvx67a;
import 'calendar_event_descriptive_request.dart' as _ibq0xtgn;
import 'calendar_event_duration.dart' as _idn2i48l;
import 'calendar_event_export_request.dart' as _ifgpnp3a;
import 'calendar_event_export_selection.dart' as _ijug927r;
import 'calendar_event_field_group.dart' as _iftiwkuj;
import 'calendar_event_frequency.dart' as _i2q54gr5;
import 'calendar_event_future_content_action.dart' as _i6xceo5e;
import 'calendar_event_future_content_anchor.dart' as _iz0iq46x;
import 'calendar_event_future_content_change.dart' as _iyqlyy5g;
import 'calendar_event_future_content_request.dart' as _i4qtofm1;
import 'calendar_event_future_override.dart' as _imbjv41e;
import 'calendar_event_geographic_position.dart' as _iloy79hd;
import 'calendar_event_import_request.dart' as _ixo47kyf;
import 'calendar_event_import_result.dart' as _iduchdjm;
import 'calendar_event_occurrence.dart' as _isyqnyev;
import 'calendar_event_occurrence_action.dart' as _icnciyzp;
import 'calendar_event_occurrence_change.dart' as _i7imxrlz;
import 'calendar_event_occurrence_content.dart' as _io4uvjqi;
import 'calendar_event_occurrence_content_change.dart' as _iikl1ga8;
import 'calendar_event_occurrence_content_request.dart' as _iaip8d0d;
import 'calendar_event_occurrence_list_item.dart' as _i6x6hm0f;
import 'calendar_event_occurrence_list_query.dart' as _iayv5gu3;
import 'calendar_event_occurrence_page.dart' as _ifm4sinz;
import 'calendar_event_occurrence_preview.dart' as _i1a4s0rt;
import 'calendar_event_occurrence_protocol_version.dart' as _im5iu6ju;
import 'calendar_event_occurrence_query.dart' as _ivs4ir3j;
import 'calendar_event_origin.dart' as _ipbrznp8;
import 'calendar_event_page.dart' as _iaayjmj1;
import 'calendar_event_protocol_version.dart' as _iblfo3t0;
import 'calendar_event_receipt.dart' as _i500bvo7;
import 'calendar_event_recurrence.dart' as _iqxs44bf;
import 'calendar_event_replace_receipt.dart' as _ii1x02jx;
import 'calendar_event_replace_request.dart' as _ikx66n5r;
import 'calendar_event_replace_result.dart' as _ipzyec4h;
import 'calendar_event_resource_group.dart' as _iiajf89w;
import 'calendar_event_rule.dart' as _iovyzq1q;
import 'calendar_event_single_override.dart' as _iq1kxi25;
import 'calendar_event_status.dart' as _ivzxk9bc;
import 'calendar_event_status_request.dart' as _i3kbbl30;
import 'calendar_event_text_metadata_request.dart' as _iswwug34;
import 'calendar_event_text_parameters.dart' as _isfojy12;
import 'calendar_event_time_kind.dart' as _idbnuf6y;
import 'calendar_event_timing.dart' as _ieswiaty;
import 'calendar_event_timing_overrides.dart' as _ijijze99;
import 'calendar_event_transparency.dart' as _iwjkdwy7;
import 'calendar_event_update_request.dart' as _i3ofr0ug;
import 'calendar_event_view.dart' as _iqr733fy;
import 'calendar_exception.dart' as _ioicq9ju;
import 'calendar_failure_code.dart' as _i7h2f30k;
import 'calendar_field_group.dart' as _i73hgz1s;
import 'calendar_free_busy_command_receipt.dart' as _i9q3ycvj;
import 'calendar_free_busy_coverage.dart' as _ia3n9q23;
import 'calendar_free_busy_delivery_page.dart' as _iic8trbt;
import 'calendar_free_busy_delivery_view.dart' as _i4xvuj0s;
import 'calendar_free_busy_ingress_receipt.dart' as _iuvx5swm;
import 'calendar_free_busy_kind.dart' as _izms466b;
import 'calendar_free_busy_message_page.dart' as _ix45g82h;
import 'calendar_free_busy_message_view.dart' as _iu6vjwqv;
import 'calendar_free_busy_outgoing_page.dart' as _ixc6x69o;
import 'calendar_free_busy_outgoing_view.dart' as _ilawc3ua;
import 'calendar_free_busy_period.dart' as _i82zcrxb;
import 'calendar_free_busy_publish_request.dart' as _i519q1rj;
import 'calendar_free_busy_query.dart' as _idid5g6i;
import 'calendar_free_busy_reply_request.dart' as _iudtc3li;
import 'calendar_free_busy_view.dart' as _i3b615hg;
import 'calendar_image_link.dart' as _igf45b52;
import 'calendar_incoming_publication_add_request.dart' as _iw4tkvp1;
import 'calendar_incoming_publication_apply_request.dart' as _iwx57dr8;
import 'calendar_incoming_publication_bundle_link_view.dart' as _iuuwg5p1;
import 'calendar_incoming_publication_bundle_source_view.dart' as _i643jity;
import 'calendar_incoming_publication_command_receipt.dart' as _i81webjm;
import 'calendar_incoming_publication_component_version.dart' as _ifx9uy7a;
import 'calendar_incoming_publication_ingress_receipt.dart' as _i6qpukro;
import 'calendar_incoming_publication_kind.dart' as _ing1vpo7;
import 'calendar_incoming_publication_link_view.dart' as _iojcncoe;
import 'calendar_incoming_publication_outcome.dart' as _ireg3hht;
import 'calendar_incoming_publication_page.dart' as _ipev9cub;
import 'calendar_incoming_publication_query.dart' as _img1js07;
import 'calendar_incoming_publication_source_view.dart' as _ikrc1px6;
import 'calendar_incoming_publication_view.dart' as _i2n6sv2t;
import 'calendar_invitation_add_apply_receipt.dart' as _ie5yqb7g;
import 'calendar_invitation_add_command.dart' as _ithhp3sm;
import 'calendar_invitation_add_ingress_receipt.dart' as _i9qreb95;
import 'calendar_invitation_add_view.dart' as _ioif1psv;
import 'calendar_invitation_adoption_receipt.dart' as _ib1s0vrr;
import 'calendar_invitation_adoption_request.dart' as _imimov8l;
import 'calendar_invitation_application_view.dart' as _i8svxjh1;
import 'calendar_invitation_apply_receipt.dart' as _ic2yh4ry;
import 'calendar_invitation_apply_request.dart' as _iivrx0vm;
import 'calendar_invitation_bundle_application_view.dart' as _idg5aw79;
import 'calendar_invitation_bundle_component_version.dart' as _iu3tvjvj;
import 'calendar_invitation_bundle_occurrence_response_request.dart'
    as _iwp546an;
import 'calendar_invitation_bundle_occurrence_response_view.dart' as _inbjcy2u;
import 'calendar_invitation_document.dart' as _iwcng7rp;
import 'calendar_invitation_occurrence_application_view.dart' as _i15b7t0e;
import 'calendar_invitation_occurrence_apply_receipt.dart' as _iyajy5op;
import 'calendar_invitation_occurrence_apply_request.dart' as _ioottw62;
import 'calendar_invitation_outcome.dart' as _i98zwsq8;
import 'calendar_invitation_receipt.dart' as _iy372k0z;
import 'calendar_invitation_recurring_occurrence_response_request.dart'
    as _in08foqc;
import 'calendar_invitation_recurring_occurrence_response_view.dart'
    as _i1w0hlab;
import 'calendar_invitation_response_activity_view.dart' as _ip5pithb;
import 'calendar_invitation_response_choice.dart' as _il64jj9v;
import 'calendar_invitation_response_delivery_state.dart' as _iw51ozry;
import 'calendar_invitation_response_receipt.dart' as _ig6twu0d;
import 'calendar_invitation_response_request.dart' as _iw3qnr12;
import 'calendar_invitation_response_view.dart' as _irmbkh1p;
import 'calendar_invitation_source_kind.dart' as _ilccsff7;
import 'calendar_invitation_source_view.dart' as _itix6re9;
import 'calendar_invitation_suffix_response_preview.dart' as _imk05b8r;
import 'calendar_invitation_suffix_response_receipt.dart' as _ie21cgh4;
import 'calendar_invitation_suffix_response_request.dart' as _ihpz9x52;
import 'calendar_invitation_suffix_response_target.dart' as _i3lxyy4g;
import 'calendar_invitation_view.dart' as _ifs5c7mj;
import 'calendar_item_category_group.dart' as _i3iolgr8;
import 'calendar_item_comment.dart' as _itx19m90;
import 'calendar_item_text_metadata_field.dart' as _i12tuyl5;
import 'calendar_item_text_metadata_patch.dart' as _ikwi9ryb;
import 'calendar_metadata_update_request.dart' as _i759fw3a;
import 'calendar_mutation_receipt.dart' as _iq0eskk0;
import 'calendar_no_rule_fallback.dart' as _itts4qyp;
import 'calendar_organizer_add_command.dart' as _icp3yxak;
import 'calendar_organizer_add_receipt.dart' as _im1gkwhx;
import 'calendar_organizer_add_status.dart' as _im0hjcv7;
import 'calendar_page.dart' as _i0jfcg0j;
import 'calendar_presentation_update_request.dart' as _i9m9yk5s;
import 'calendar_protocol_identity.dart' as _iyrimg3m;
import 'calendar_protocol_metadata.dart' as _itchuj1l;
import 'calendar_protocol_metadata_update_request.dart' as _iyawor89;
import 'calendar_refresh_hint.dart' as _ifsfk5xq;
import 'calendar_refresh_page.dart' as _ij9vpzf6;
import 'calendar_refresh_resend_command.dart' as _ikhx3d3p;
import 'calendar_refresh_resend_receipt.dart' as _ibfxx8fm;
import 'calendar_refresh_view.dart' as _i34hhk2q;
import 'calendar_scheduling_attendee_response_view.dart' as _itopoldj;
import 'calendar_scheduling_binding_purpose.dart' as _igxtgzw0;
import 'calendar_scheduling_cancel_request.dart' as _i4uu6f5m;
import 'calendar_scheduling_delivery_state.dart' as _it5jr5tm;
import 'calendar_scheduling_delivery_view.dart' as _i63ky642;
import 'calendar_scheduling_future_cancel_request.dart' as _ihsj0hhk;
import 'calendar_scheduling_future_restore_request.dart' as _irhn2ly4;
import 'calendar_scheduling_instance_responses_view.dart' as _i8yevrne;
import 'calendar_scheduling_occurrence_cancel_request.dart' as _ia8x0otq;
import 'calendar_scheduling_occurrence_restore_request.dart' as _io2t7cny;
import 'calendar_scheduling_participation.dart' as _iot0xi24;
import 'calendar_scheduling_publication_kind.dart' as _il38fbb4;
import 'calendar_scheduling_receipt.dart' as _izftntkw;
import 'calendar_scheduling_reopen_request.dart' as _iv2f51nm;
import 'calendar_scheduling_reply_document.dart' as _iqen8jmy;
import 'calendar_scheduling_reply_outcome.dart' as _ikqvfn4d;
import 'calendar_scheduling_reply_receipt.dart' as _iwdevo6h;
import 'calendar_scheduling_reply_source_view.dart' as _i2peuvqu;
import 'calendar_scheduling_responses_view.dart' as _ixbxcx0r;
import 'calendar_scheduling_save_request.dart' as _icabxeyo;
import 'calendar_scheduling_view.dart' as _is73suzs;
import 'calendar_settings_update_request.dart' as _i66us6t1;
import 'calendar_source_adoption_request.dart' as _i98lzah5;
import 'calendar_subject_action.dart' as _i41idnki;
import 'calendar_subject_availability.dart' as _imo3vsmf;
import 'calendar_subject_change_request.dart' as _iuzjb8ji;
import 'calendar_subject_free_busy_export_request.dart' as _i3eqorm2;
import 'calendar_subject_free_busy_publish_request.dart' as _i63u4lba;
import 'calendar_subject_view.dart' as _ir7mv910;
import 'calendar_supplemental_metadata.dart' as _ixppc388;
import 'calendar_supplemental_metadata_update_request.dart' as _iqx8dg15;
import 'calendar_task_assignee.dart' as _ih5e3u6u;
import 'calendar_task_assignments_request.dart' as _ipa1soge;
import 'calendar_task_content.dart' as _if7nbvl8;
import 'calendar_task_content_action.dart' as _ihwe765g;
import 'calendar_task_content_field.dart' as _i496rta0;
import 'calendar_task_create_request.dart' as _iipxdkwq;
import 'calendar_task_export_request.dart' as _i10340hl;
import 'calendar_task_export_selection.dart' as _i71mi7ri;
import 'calendar_task_field_group.dart' as _isemqyyv;
import 'calendar_task_future_content_action.dart' as _ingny0ca;
import 'calendar_task_future_content_anchor.dart' as _isfmshlq;
import 'calendar_task_future_content_change.dart' as _i3tz21th;
import 'calendar_task_future_content_request.dart' as _i7nc78ed;
import 'calendar_task_future_content_rules.dart' as _ia1d47u3;
import 'calendar_task_history_entry.dart' as _idhalyap;
import 'calendar_task_history_page.dart' as _ibsdsx6x;
import 'calendar_task_history_query.dart' as _i1vdb6de;
import 'calendar_task_import_request.dart' as _isw8fcv3;
import 'calendar_task_import_result.dart' as _izrxa9vy;
import 'calendar_task_occurrence.dart' as _isgg83d3;
import 'calendar_task_occurrence_content.dart' as _irmu5f0n;
import 'calendar_task_occurrence_content_change.dart' as _isfljanw;
import 'calendar_task_occurrence_content_request.dart' as _iw338tmt;
import 'calendar_task_occurrence_cutoff_request.dart' as _i9bpqwwt;
import 'calendar_task_occurrence_preview.dart' as _id9j5e7y;
import 'calendar_task_occurrence_progress_request.dart' as _irw24ank;
import 'calendar_task_occurrence_query.dart' as _ixy579wj;
import 'calendar_task_occurrence_timing_request.dart' as _ii9v7kdj;
import 'calendar_task_page.dart' as _i276ujfk;
import 'calendar_task_progress.dart' as _ikcsq95s;
import 'calendar_task_progress_action.dart' as _i6s7yrua;
import 'calendar_task_progress_request.dart' as _in6zlsph;
import 'calendar_task_protocol_version.dart' as _iz9t6x1i;
import 'calendar_task_receipt.dart' as _im9usybn;
import 'calendar_task_replace_receipt.dart' as _ib5z6spp;
import 'calendar_task_replace_request.dart' as _ibpx2vjc;
import 'calendar_task_replace_result.dart' as _iyf2qeht;
import 'calendar_task_status.dart' as _iiahrdev;
import 'calendar_task_text_metadata_request.dart' as _it8lhctx;
import 'calendar_task_time_kind.dart' as _ijhc2xsq;
import 'calendar_task_timing.dart' as _i9h8y8lg;
import 'calendar_task_update_request.dart' as _in7cuxyg;
import 'calendar_task_view.dart' as _ii3yrr21;
import 'calendar_text_parameters.dart' as _iffxqqc7;
import 'calendar_text_variant.dart' as _itcy22f3;
import 'calendar_view.dart' as _ivspd2q7;
export 'calendar_alarm_action_kind.dart';
export 'calendar_alarm_action_request.dart';
export 'calendar_alarm_action_view.dart';
export 'calendar_alarm_activity_kind.dart';
export 'calendar_alarm_activity_page.dart';
export 'calendar_alarm_anchor.dart';
export 'calendar_alarm_create_request.dart';
export 'calendar_alarm_definition.dart';
export 'calendar_alarm_duration.dart';
export 'calendar_alarm_firing_kind.dart';
export 'calendar_alarm_firing_state.dart';
export 'calendar_alarm_firing_view.dart';
export 'calendar_alarm_parent.dart';
export 'calendar_alarm_parent_kind.dart';
export 'calendar_alarm_plan_status.dart';
export 'calendar_alarm_source_timings.dart';
export 'calendar_alarm_update_request.dart';
export 'calendar_alarm_view.dart';
export 'calendar_attendee_counter_command.dart';
export 'calendar_attendee_counter_review.dart';
export 'calendar_attendee_counter_source.dart';
export 'calendar_attendee_counter_view.dart';
export 'calendar_attendee_refresh_command.dart';
export 'calendar_attendee_refresh_view.dart';
export 'calendar_availability_category_group.dart';
export 'calendar_availability_class.dart';
export 'calendar_availability_content.dart';
export 'calendar_availability_create_request.dart';
export 'calendar_availability_export_request.dart';
export 'calendar_availability_export_selection.dart';
export 'calendar_availability_extension.dart';
export 'calendar_availability_import_request.dart';
export 'calendar_availability_import_result.dart';
export 'calendar_availability_occurrence_change.dart';
export 'calendar_availability_occurrence_preview.dart';
export 'calendar_availability_occurrence_query.dart';
export 'calendar_availability_opening.dart';
export 'calendar_availability_opening_edits.dart';
export 'calendar_availability_opening_protocol_state.dart';
export 'calendar_availability_organizer.dart';
export 'calendar_availability_override_protocol_state.dart';
export 'calendar_availability_protocol_state.dart';
export 'calendar_availability_receipt.dart';
export 'calendar_availability_replace_receipt.dart';
export 'calendar_availability_replace_request.dart';
export 'calendar_availability_replace_result.dart';
export 'calendar_availability_search_mode.dart';
export 'calendar_availability_search_query.dart';
export 'calendar_availability_search_view.dart';
export 'calendar_availability_slot.dart';
export 'calendar_availability_source_metadata.dart';
export 'calendar_availability_target.dart';
export 'calendar_availability_text.dart';
export 'calendar_availability_text_parameters.dart';
export 'calendar_availability_update_request.dart';
export 'calendar_availability_view.dart';
export 'calendar_category.dart';
export 'calendar_category_filter.dart';
export 'calendar_create_request.dart';
export 'calendar_event_by_day.dart';
export 'calendar_event_civil.dart';
export 'calendar_event_content.dart';
export 'calendar_event_content_action.dart';
export 'calendar_event_content_field.dart';
export 'calendar_event_counter_decision.dart';
export 'calendar_event_counter_disposition.dart';
export 'calendar_event_counter_receipt.dart';
export 'calendar_event_counter_view.dart';
export 'calendar_event_create_request.dart';
export 'calendar_event_descriptive_metadata.dart';
export 'calendar_event_descriptive_request.dart';
export 'calendar_event_duration.dart';
export 'calendar_event_export_request.dart';
export 'calendar_event_export_selection.dart';
export 'calendar_event_field_group.dart';
export 'calendar_event_frequency.dart';
export 'calendar_event_future_content_action.dart';
export 'calendar_event_future_content_anchor.dart';
export 'calendar_event_future_content_change.dart';
export 'calendar_event_future_content_request.dart';
export 'calendar_event_future_override.dart';
export 'calendar_event_geographic_position.dart';
export 'calendar_event_import_request.dart';
export 'calendar_event_import_result.dart';
export 'calendar_event_occurrence.dart';
export 'calendar_event_occurrence_action.dart';
export 'calendar_event_occurrence_change.dart';
export 'calendar_event_occurrence_content.dart';
export 'calendar_event_occurrence_content_change.dart';
export 'calendar_event_occurrence_content_request.dart';
export 'calendar_event_occurrence_list_item.dart';
export 'calendar_event_occurrence_list_query.dart';
export 'calendar_event_occurrence_page.dart';
export 'calendar_event_occurrence_preview.dart';
export 'calendar_event_occurrence_protocol_version.dart';
export 'calendar_event_occurrence_query.dart';
export 'calendar_event_origin.dart';
export 'calendar_event_page.dart';
export 'calendar_event_protocol_version.dart';
export 'calendar_event_receipt.dart';
export 'calendar_event_recurrence.dart';
export 'calendar_event_replace_receipt.dart';
export 'calendar_event_replace_request.dart';
export 'calendar_event_replace_result.dart';
export 'calendar_event_resource_group.dart';
export 'calendar_event_rule.dart';
export 'calendar_event_single_override.dart';
export 'calendar_event_status.dart';
export 'calendar_event_status_request.dart';
export 'calendar_event_text_metadata_request.dart';
export 'calendar_event_text_parameters.dart';
export 'calendar_event_time_kind.dart';
export 'calendar_event_timing.dart';
export 'calendar_event_timing_overrides.dart';
export 'calendar_event_transparency.dart';
export 'calendar_event_update_request.dart';
export 'calendar_event_view.dart';
export 'calendar_exception.dart';
export 'calendar_failure_code.dart';
export 'calendar_field_group.dart';
export 'calendar_free_busy_command_receipt.dart';
export 'calendar_free_busy_coverage.dart';
export 'calendar_free_busy_delivery_page.dart';
export 'calendar_free_busy_delivery_view.dart';
export 'calendar_free_busy_ingress_receipt.dart';
export 'calendar_free_busy_kind.dart';
export 'calendar_free_busy_message_page.dart';
export 'calendar_free_busy_message_view.dart';
export 'calendar_free_busy_outgoing_page.dart';
export 'calendar_free_busy_outgoing_view.dart';
export 'calendar_free_busy_period.dart';
export 'calendar_free_busy_publish_request.dart';
export 'calendar_free_busy_query.dart';
export 'calendar_free_busy_reply_request.dart';
export 'calendar_free_busy_view.dart';
export 'calendar_image_link.dart';
export 'calendar_incoming_publication_add_request.dart';
export 'calendar_incoming_publication_apply_request.dart';
export 'calendar_incoming_publication_bundle_link_view.dart';
export 'calendar_incoming_publication_bundle_source_view.dart';
export 'calendar_incoming_publication_command_receipt.dart';
export 'calendar_incoming_publication_component_version.dart';
export 'calendar_incoming_publication_ingress_receipt.dart';
export 'calendar_incoming_publication_kind.dart';
export 'calendar_incoming_publication_link_view.dart';
export 'calendar_incoming_publication_outcome.dart';
export 'calendar_incoming_publication_page.dart';
export 'calendar_incoming_publication_query.dart';
export 'calendar_incoming_publication_source_view.dart';
export 'calendar_incoming_publication_view.dart';
export 'calendar_invitation_add_apply_receipt.dart';
export 'calendar_invitation_add_command.dart';
export 'calendar_invitation_add_ingress_receipt.dart';
export 'calendar_invitation_add_view.dart';
export 'calendar_invitation_adoption_receipt.dart';
export 'calendar_invitation_adoption_request.dart';
export 'calendar_invitation_application_view.dart';
export 'calendar_invitation_apply_receipt.dart';
export 'calendar_invitation_apply_request.dart';
export 'calendar_invitation_bundle_application_view.dart';
export 'calendar_invitation_bundle_component_version.dart';
export 'calendar_invitation_bundle_occurrence_response_request.dart';
export 'calendar_invitation_bundle_occurrence_response_view.dart';
export 'calendar_invitation_document.dart';
export 'calendar_invitation_occurrence_application_view.dart';
export 'calendar_invitation_occurrence_apply_receipt.dart';
export 'calendar_invitation_occurrence_apply_request.dart';
export 'calendar_invitation_outcome.dart';
export 'calendar_invitation_receipt.dart';
export 'calendar_invitation_recurring_occurrence_response_request.dart';
export 'calendar_invitation_recurring_occurrence_response_view.dart';
export 'calendar_invitation_response_activity_view.dart';
export 'calendar_invitation_response_choice.dart';
export 'calendar_invitation_response_delivery_state.dart';
export 'calendar_invitation_response_receipt.dart';
export 'calendar_invitation_response_request.dart';
export 'calendar_invitation_response_view.dart';
export 'calendar_invitation_source_kind.dart';
export 'calendar_invitation_source_view.dart';
export 'calendar_invitation_suffix_response_preview.dart';
export 'calendar_invitation_suffix_response_receipt.dart';
export 'calendar_invitation_suffix_response_request.dart';
export 'calendar_invitation_suffix_response_target.dart';
export 'calendar_invitation_view.dart';
export 'calendar_item_category_group.dart';
export 'calendar_item_comment.dart';
export 'calendar_item_text_metadata_field.dart';
export 'calendar_item_text_metadata_patch.dart';
export 'calendar_metadata_update_request.dart';
export 'calendar_mutation_receipt.dart';
export 'calendar_no_rule_fallback.dart';
export 'calendar_organizer_add_command.dart';
export 'calendar_organizer_add_receipt.dart';
export 'calendar_organizer_add_status.dart';
export 'calendar_page.dart';
export 'calendar_presentation_update_request.dart';
export 'calendar_protocol_identity.dart';
export 'calendar_protocol_metadata.dart';
export 'calendar_protocol_metadata_update_request.dart';
export 'calendar_refresh_hint.dart';
export 'calendar_refresh_page.dart';
export 'calendar_refresh_resend_command.dart';
export 'calendar_refresh_resend_receipt.dart';
export 'calendar_refresh_view.dart';
export 'calendar_scheduling_attendee_response_view.dart';
export 'calendar_scheduling_binding_purpose.dart';
export 'calendar_scheduling_cancel_request.dart';
export 'calendar_scheduling_delivery_state.dart';
export 'calendar_scheduling_delivery_view.dart';
export 'calendar_scheduling_future_cancel_request.dart';
export 'calendar_scheduling_future_restore_request.dart';
export 'calendar_scheduling_instance_responses_view.dart';
export 'calendar_scheduling_occurrence_cancel_request.dart';
export 'calendar_scheduling_occurrence_restore_request.dart';
export 'calendar_scheduling_participation.dart';
export 'calendar_scheduling_publication_kind.dart';
export 'calendar_scheduling_receipt.dart';
export 'calendar_scheduling_reopen_request.dart';
export 'calendar_scheduling_reply_document.dart';
export 'calendar_scheduling_reply_outcome.dart';
export 'calendar_scheduling_reply_receipt.dart';
export 'calendar_scheduling_reply_source_view.dart';
export 'calendar_scheduling_responses_view.dart';
export 'calendar_scheduling_save_request.dart';
export 'calendar_scheduling_view.dart';
export 'calendar_settings_update_request.dart';
export 'calendar_source_adoption_request.dart';
export 'calendar_subject_action.dart';
export 'calendar_subject_availability.dart';
export 'calendar_subject_change_request.dart';
export 'calendar_subject_free_busy_export_request.dart';
export 'calendar_subject_free_busy_publish_request.dart';
export 'calendar_subject_view.dart';
export 'calendar_supplemental_metadata.dart';
export 'calendar_supplemental_metadata_update_request.dart';
export 'calendar_task_assignee.dart';
export 'calendar_task_assignments_request.dart';
export 'calendar_task_content.dart';
export 'calendar_task_content_action.dart';
export 'calendar_task_content_field.dart';
export 'calendar_task_create_request.dart';
export 'calendar_task_export_request.dart';
export 'calendar_task_export_selection.dart';
export 'calendar_task_field_group.dart';
export 'calendar_task_future_content_action.dart';
export 'calendar_task_future_content_anchor.dart';
export 'calendar_task_future_content_change.dart';
export 'calendar_task_future_content_request.dart';
export 'calendar_task_future_content_rules.dart';
export 'calendar_task_history_entry.dart';
export 'calendar_task_history_page.dart';
export 'calendar_task_history_query.dart';
export 'calendar_task_import_request.dart';
export 'calendar_task_import_result.dart';
export 'calendar_task_occurrence.dart';
export 'calendar_task_occurrence_content.dart';
export 'calendar_task_occurrence_content_change.dart';
export 'calendar_task_occurrence_content_request.dart';
export 'calendar_task_occurrence_cutoff_request.dart';
export 'calendar_task_occurrence_preview.dart';
export 'calendar_task_occurrence_progress_request.dart';
export 'calendar_task_occurrence_query.dart';
export 'calendar_task_occurrence_timing_request.dart';
export 'calendar_task_page.dart';
export 'calendar_task_progress.dart';
export 'calendar_task_progress_action.dart';
export 'calendar_task_progress_request.dart';
export 'calendar_task_protocol_version.dart';
export 'calendar_task_receipt.dart';
export 'calendar_task_replace_receipt.dart';
export 'calendar_task_replace_request.dart';
export 'calendar_task_replace_result.dart';
export 'calendar_task_status.dart';
export 'calendar_task_text_metadata_request.dart';
export 'calendar_task_time_kind.dart';
export 'calendar_task_timing.dart';
export 'calendar_task_update_request.dart';
export 'calendar_task_view.dart';
export 'calendar_text_parameters.dart';
export 'calendar_text_variant.dart';
export 'calendar_view.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  final Set<_isc.SerializationManager> _hostProtocols = {};

  @override
  _isc.ProtocolDeserialization
  get deserializationMetadata => _isc.ProtocolDeserialization.cached(
    this,
    types: const [
      _isc.getType<_ihv8htej.CalendarAlarmActionKind>,
      _isc.getType<_ivvkdcds.CalendarAlarmActionRequest>,
      _isc.getType<_ixqjnkie.CalendarAlarmActionView>,
      _isc.getType<_ik5ajwd4.CalendarAlarmActivityKind>,
      _isc.getType<_iruhg2yq.CalendarAlarmActivityPage>,
      _isc.getType<_iv448ru6.CalendarAlarmAnchor>,
      _isc.getType<_iu47syqa.CalendarAlarmCreateRequest>,
      _isc.getType<_irif99jb.CalendarAlarmDefinition>,
      _isc.getType<_i1qnv8jf.CalendarAlarmDuration>,
      _isc.getType<_i8okwxwj.CalendarAlarmFiringKind>,
      _isc.getType<_ihos0r46.CalendarAlarmFiringState>,
      _isc.getType<_i7xuciin.CalendarAlarmFiringView>,
      _isc.getType<_iiyuulin.CalendarAlarmParent>,
      _isc.getType<_ig3zti62.CalendarAlarmParentKind>,
      _isc.getType<_irtomk7p.CalendarAlarmPlanStatus>,
      _isc.getType<_ig76ry9v.CalendarAlarmSourceTimings>,
      _isc.getType<_im2lo7e9.CalendarAlarmUpdateRequest>,
      _isc.getType<_ie7u1nxa.CalendarAlarmView>,
      _isc.getType<_ivx59syk.CalendarAttendeeCounterCommand>,
      _isc.getType<_i7dxvddy.CalendarAttendeeCounterReview>,
      _isc.getType<_ietlp4q9.CalendarAttendeeCounterSource>,
      _isc.getType<_ig0y3sua.CalendarAttendeeCounterView>,
      _isc.getType<_id6m67f7.CalendarAttendeeRefreshCommand>,
      _isc.getType<_iyptnwhe.CalendarAttendeeRefreshView>,
      _isc.getType<_iywbqexh.CalendarAvailabilityCategoryGroup>,
      _isc.getType<_iucw7bzg.CalendarAvailabilityClass>,
      _isc.getType<_ifxxil5c.CalendarAvailabilityContent>,
      _isc.getType<_iwwk2w9d.CalendarAvailabilityCreateRequest>,
      _isc.getType<_ipddbn84.CalendarAvailabilityExportRequest>,
      _isc.getType<_incs3y0d.CalendarAvailabilityExportSelection>,
      _isc.getType<_ip5gybl4.CalendarAvailabilityExtension>,
      _isc.getType<_i6rm14nf.CalendarAvailabilityImportRequest>,
      _isc.getType<_iyvmsn4t.CalendarAvailabilityImportResult>,
      _isc.getType<_i7tpo82q.CalendarAvailabilityOccurrenceChange>,
      _isc.getType<_inpm99jj.CalendarAvailabilityOccurrencePreview>,
      _isc.getType<_iv6wf0pl.CalendarAvailabilityOccurrenceQuery>,
      _isc.getType<_i8tf9h36.CalendarAvailabilityOpening>,
      _isc.getType<_id5ke9r5.CalendarAvailabilityOpeningEdits>,
      _isc.getType<_ix3hb3ib.CalendarAvailabilityOpeningProtocolState>,
      _isc.getType<_i5oc0nlo.CalendarAvailabilityOrganizer>,
      _isc.getType<_i33h9mr5.CalendarAvailabilityOverrideProtocolState>,
      _isc.getType<_ib9yzivj.CalendarAvailabilityProtocolState>,
      _isc.getType<_is1luycx.CalendarAvailabilityReceipt>,
      _isc.getType<_iiw2d6as.CalendarAvailabilityReplaceReceipt>,
      _isc.getType<_ir631vai.CalendarAvailabilityReplaceRequest>,
      _isc.getType<_itahk50i.CalendarAvailabilityReplaceResult>,
      _isc.getType<_iam4llos.CalendarAvailabilitySearchMode>,
      _isc.getType<_idixoqjq.CalendarAvailabilitySearchQuery>,
      _isc.getType<_i99fx1rw.CalendarAvailabilitySearchView>,
      _isc.getType<_i45h4t8f.CalendarAvailabilitySlot>,
      _isc.getType<_i15w6qdl.CalendarAvailabilitySourceMetadata>,
      _isc.getType<_iwbqbnec.CalendarAvailabilityTarget>,
      _isc.getType<_itw42wa3.CalendarAvailabilityText>,
      _isc.getType<_ipbm7ji7.CalendarAvailabilityTextParameters>,
      _isc.getType<_igv5u6jv.CalendarAvailabilityUpdateRequest>,
      _isc.getType<_izmf6fpk.CalendarAvailabilityView>,
      _isc.getType<_icnza73c.CalendarCategory>,
      _isc.getType<_i9j129by.CalendarCategoryFilter>,
      _isc.getType<_i8chn2wc.CalendarCreateRequest>,
      _isc.getType<_iq7751s4.CalendarEventByDay>,
      _isc.getType<_i1bb5k1r.CalendarEventCivil>,
      _isc.getType<_id4cvk34.CalendarEventContent>,
      _isc.getType<_ing6pwn6.CalendarEventContentAction>,
      _isc.getType<_ipyf9yt3.CalendarEventContentField>,
      _isc.getType<_i35m1yx0.CalendarEventCounterDecision>,
      _isc.getType<_imuicpsh.CalendarEventCounterDisposition>,
      _isc.getType<_i4ekuuhl.CalendarEventCounterReceipt>,
      _isc.getType<_i49wseus.CalendarEventCounterView>,
      _isc.getType<_i0orp171.CalendarEventCreateRequest>,
      _isc.getType<_i0bvx67a.CalendarEventDescriptiveMetadata>,
      _isc.getType<_ibq0xtgn.CalendarEventDescriptiveRequest>,
      _isc.getType<_idn2i48l.CalendarEventDuration>,
      _isc.getType<_ifgpnp3a.CalendarEventExportRequest>,
      _isc.getType<_ijug927r.CalendarEventExportSelection>,
      _isc.getType<_iftiwkuj.CalendarEventFieldGroup>,
      _isc.getType<_i2q54gr5.CalendarEventFrequency>,
      _isc.getType<_i6xceo5e.CalendarEventFutureContentAction>,
      _isc.getType<_iz0iq46x.CalendarEventFutureContentAnchor>,
      _isc.getType<_iyqlyy5g.CalendarEventFutureContentChange>,
      _isc.getType<_i4qtofm1.CalendarEventFutureContentRequest>,
      _isc.getType<_imbjv41e.CalendarEventFutureOverride>,
      _isc.getType<_iloy79hd.CalendarEventGeographicPosition>,
      _isc.getType<_ixo47kyf.CalendarEventImportRequest>,
      _isc.getType<_iduchdjm.CalendarEventImportResult>,
      _isc.getType<_isyqnyev.CalendarEventOccurrence>,
      _isc.getType<_icnciyzp.CalendarEventOccurrenceAction>,
      _isc.getType<_i7imxrlz.CalendarEventOccurrenceChange>,
      _isc.getType<_io4uvjqi.CalendarEventOccurrenceContent>,
      _isc.getType<_iikl1ga8.CalendarEventOccurrenceContentChange>,
      _isc.getType<_iaip8d0d.CalendarEventOccurrenceContentRequest>,
      _isc.getType<_i6x6hm0f.CalendarEventOccurrenceListItem>,
      _isc.getType<_iayv5gu3.CalendarEventOccurrenceListQuery>,
      _isc.getType<_ifm4sinz.CalendarEventOccurrencePage>,
      _isc.getType<_i1a4s0rt.CalendarEventOccurrencePreview>,
      _isc.getType<_im5iu6ju.CalendarEventOccurrenceProtocolVersion>,
      _isc.getType<_ivs4ir3j.CalendarEventOccurrenceQuery>,
      _isc.getType<_ipbrznp8.CalendarEventOrigin>,
      _isc.getType<_iaayjmj1.CalendarEventPage>,
      _isc.getType<_iblfo3t0.CalendarEventProtocolVersion>,
      _isc.getType<_i500bvo7.CalendarEventReceipt>,
      _isc.getType<_iqxs44bf.CalendarEventRecurrence>,
      _isc.getType<_ii1x02jx.CalendarEventReplaceReceipt>,
      _isc.getType<_ikx66n5r.CalendarEventReplaceRequest>,
      _isc.getType<_ipzyec4h.CalendarEventReplaceResult>,
      _isc.getType<_iiajf89w.CalendarEventResourceGroup>,
      _isc.getType<_iovyzq1q.CalendarEventRule>,
      _isc.getType<_iq1kxi25.CalendarEventSingleOverride>,
      _isc.getType<_ivzxk9bc.CalendarEventStatus>,
      _isc.getType<_i3kbbl30.CalendarEventStatusRequest>,
      _isc.getType<_iswwug34.CalendarEventTextMetadataRequest>,
      _isc.getType<_isfojy12.CalendarEventTextParameters>,
      _isc.getType<_idbnuf6y.CalendarEventTimeKind>,
      _isc.getType<_ieswiaty.CalendarEventTiming>,
      _isc.getType<_ijijze99.CalendarEventTimingOverrides>,
      _isc.getType<_iwjkdwy7.CalendarEventTransparency>,
      _isc.getType<_i3ofr0ug.CalendarEventUpdateRequest>,
      _isc.getType<_iqr733fy.CalendarEventView>,
      _isc.getType<_ioicq9ju.CalendarException>,
      _isc.getType<_i7h2f30k.CalendarFailureCode>,
      _isc.getType<_i73hgz1s.CalendarFieldGroup>,
      _isc.getType<_i9q3ycvj.CalendarFreeBusyCommandReceipt>,
      _isc.getType<_ia3n9q23.CalendarFreeBusyCoverage>,
      _isc.getType<_iic8trbt.CalendarFreeBusyDeliveryPage>,
      _isc.getType<_i4xvuj0s.CalendarFreeBusyDeliveryView>,
      _isc.getType<_iuvx5swm.CalendarFreeBusyIngressReceipt>,
      _isc.getType<_izms466b.CalendarFreeBusyKind>,
      _isc.getType<_ix45g82h.CalendarFreeBusyMessagePage>,
      _isc.getType<_iu6vjwqv.CalendarFreeBusyMessageView>,
      _isc.getType<_ixc6x69o.CalendarFreeBusyOutgoingPage>,
      _isc.getType<_ilawc3ua.CalendarFreeBusyOutgoingView>,
      _isc.getType<_i82zcrxb.CalendarFreeBusyPeriod>,
      _isc.getType<_i519q1rj.CalendarFreeBusyPublishRequest>,
      _isc.getType<_idid5g6i.CalendarFreeBusyQuery>,
      _isc.getType<_iudtc3li.CalendarFreeBusyReplyRequest>,
      _isc.getType<_i3b615hg.CalendarFreeBusyView>,
      _isc.getType<_igf45b52.CalendarImageLink>,
      _isc.getType<_iw4tkvp1.CalendarIncomingPublicationAddRequest>,
      _isc.getType<_iwx57dr8.CalendarIncomingPublicationApplyRequest>,
      _isc.getType<_iuuwg5p1.CalendarIncomingPublicationBundleLinkView>,
      _isc.getType<_i643jity.CalendarIncomingPublicationBundleSourceView>,
      _isc.getType<_i81webjm.CalendarIncomingPublicationCommandReceipt>,
      _isc.getType<_ifx9uy7a.CalendarIncomingPublicationComponentVersion>,
      _isc.getType<_i6qpukro.CalendarIncomingPublicationIngressReceipt>,
      _isc.getType<_ing1vpo7.CalendarIncomingPublicationKind>,
      _isc.getType<_iojcncoe.CalendarIncomingPublicationLinkView>,
      _isc.getType<_ireg3hht.CalendarIncomingPublicationOutcome>,
      _isc.getType<_ipev9cub.CalendarIncomingPublicationPage>,
      _isc.getType<_img1js07.CalendarIncomingPublicationQuery>,
      _isc.getType<_ikrc1px6.CalendarIncomingPublicationSourceView>,
      _isc.getType<_i2n6sv2t.CalendarIncomingPublicationView>,
      _isc.getType<_ie5yqb7g.CalendarInvitationAddApplyReceipt>,
      _isc.getType<_ithhp3sm.CalendarInvitationAddCommand>,
      _isc.getType<_i9qreb95.CalendarInvitationAddIngressReceipt>,
      _isc.getType<_ioif1psv.CalendarInvitationAddView>,
      _isc.getType<_ib1s0vrr.CalendarInvitationAdoptionReceipt>,
      _isc.getType<_imimov8l.CalendarInvitationAdoptionRequest>,
      _isc.getType<_i8svxjh1.CalendarInvitationApplicationView>,
      _isc.getType<_ic2yh4ry.CalendarInvitationApplyReceipt>,
      _isc.getType<_iivrx0vm.CalendarInvitationApplyRequest>,
      _isc.getType<_idg5aw79.CalendarInvitationBundleApplicationView>,
      _isc.getType<_iu3tvjvj.CalendarInvitationBundleComponentVersion>,
      _isc.getType<_iwp546an.CalendarInvitationBundleOccurrenceResponseRequest>,
      _isc.getType<_inbjcy2u.CalendarInvitationBundleOccurrenceResponseView>,
      _isc.getType<_iwcng7rp.CalendarInvitationDocument>,
      _isc.getType<_i15b7t0e.CalendarInvitationOccurrenceApplicationView>,
      _isc.getType<_iyajy5op.CalendarInvitationOccurrenceApplyReceipt>,
      _isc.getType<_ioottw62.CalendarInvitationOccurrenceApplyRequest>,
      _isc.getType<_i98zwsq8.CalendarInvitationOutcome>,
      _isc.getType<_iy372k0z.CalendarInvitationReceipt>,
      _isc.getType<
        _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest
      >,
      _isc.getType<_i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView>,
      _isc.getType<_ip5pithb.CalendarInvitationResponseActivityView>,
      _isc.getType<_il64jj9v.CalendarInvitationResponseChoice>,
      _isc.getType<_iw51ozry.CalendarInvitationResponseDeliveryState>,
      _isc.getType<_ig6twu0d.CalendarInvitationResponseReceipt>,
      _isc.getType<_iw3qnr12.CalendarInvitationResponseRequest>,
      _isc.getType<_irmbkh1p.CalendarInvitationResponseView>,
      _isc.getType<_ilccsff7.CalendarInvitationSourceKind>,
      _isc.getType<_itix6re9.CalendarInvitationSourceView>,
      _isc.getType<_imk05b8r.CalendarInvitationSuffixResponsePreview>,
      _isc.getType<_ie21cgh4.CalendarInvitationSuffixResponseReceipt>,
      _isc.getType<_ihpz9x52.CalendarInvitationSuffixResponseRequest>,
      _isc.getType<_i3lxyy4g.CalendarInvitationSuffixResponseTarget>,
      _isc.getType<_ifs5c7mj.CalendarInvitationView>,
      _isc.getType<_i3iolgr8.CalendarItemCategoryGroup>,
      _isc.getType<_itx19m90.CalendarItemComment>,
      _isc.getType<_i12tuyl5.CalendarItemTextMetadataField>,
      _isc.getType<_ikwi9ryb.CalendarItemTextMetadataPatch>,
      _isc.getType<_i759fw3a.CalendarMetadataUpdateRequest>,
      _isc.getType<_iq0eskk0.CalendarMutationReceipt>,
      _isc.getType<_itts4qyp.CalendarNoRuleFallback>,
      _isc.getType<_icp3yxak.CalendarOrganizerAddCommand>,
      _isc.getType<_im1gkwhx.CalendarOrganizerAddReceipt>,
      _isc.getType<_im0hjcv7.CalendarOrganizerAddStatus>,
      _isc.getType<_i0jfcg0j.CalendarPage>,
      _isc.getType<_i9m9yk5s.CalendarPresentationUpdateRequest>,
      _isc.getType<_iyrimg3m.CalendarProtocolIdentity>,
      _isc.getType<_itchuj1l.CalendarProtocolMetadata>,
      _isc.getType<_iyawor89.CalendarProtocolMetadataUpdateRequest>,
      _isc.getType<_ifsfk5xq.CalendarRefreshHint>,
      _isc.getType<_ij9vpzf6.CalendarRefreshPage>,
      _isc.getType<_ikhx3d3p.CalendarRefreshResendCommand>,
      _isc.getType<_ibfxx8fm.CalendarRefreshResendReceipt>,
      _isc.getType<_i34hhk2q.CalendarRefreshView>,
      _isc.getType<_itopoldj.CalendarSchedulingAttendeeResponseView>,
      _isc.getType<_igxtgzw0.CalendarSchedulingBindingPurpose>,
      _isc.getType<_i4uu6f5m.CalendarSchedulingCancelRequest>,
      _isc.getType<_it5jr5tm.CalendarSchedulingDeliveryState>,
      _isc.getType<_i63ky642.CalendarSchedulingDeliveryView>,
      _isc.getType<_ihsj0hhk.CalendarSchedulingFutureCancelRequest>,
      _isc.getType<_irhn2ly4.CalendarSchedulingFutureRestoreRequest>,
      _isc.getType<_i8yevrne.CalendarSchedulingInstanceResponsesView>,
      _isc.getType<_ia8x0otq.CalendarSchedulingOccurrenceCancelRequest>,
      _isc.getType<_io2t7cny.CalendarSchedulingOccurrenceRestoreRequest>,
      _isc.getType<_iot0xi24.CalendarSchedulingParticipation>,
      _isc.getType<_il38fbb4.CalendarSchedulingPublicationKind>,
      _isc.getType<_izftntkw.CalendarSchedulingReceipt>,
      _isc.getType<_iv2f51nm.CalendarSchedulingReopenRequest>,
      _isc.getType<_iqen8jmy.CalendarSchedulingReplyDocument>,
      _isc.getType<_ikqvfn4d.CalendarSchedulingReplyOutcome>,
      _isc.getType<_iwdevo6h.CalendarSchedulingReplyReceipt>,
      _isc.getType<_i2peuvqu.CalendarSchedulingReplySourceView>,
      _isc.getType<_ixbxcx0r.CalendarSchedulingResponsesView>,
      _isc.getType<_icabxeyo.CalendarSchedulingSaveRequest>,
      _isc.getType<_is73suzs.CalendarSchedulingView>,
      _isc.getType<_i66us6t1.CalendarSettingsUpdateRequest>,
      _isc.getType<_i98lzah5.CalendarSourceAdoptionRequest>,
      _isc.getType<_i41idnki.CalendarSubjectAction>,
      _isc.getType<_imo3vsmf.CalendarSubjectAvailability>,
      _isc.getType<_iuzjb8ji.CalendarSubjectChangeRequest>,
      _isc.getType<_i3eqorm2.CalendarSubjectFreeBusyExportRequest>,
      _isc.getType<_i63u4lba.CalendarSubjectFreeBusyPublishRequest>,
      _isc.getType<_ir7mv910.CalendarSubjectView>,
      _isc.getType<_ixppc388.CalendarSupplementalMetadata>,
      _isc.getType<_iqx8dg15.CalendarSupplementalMetadataUpdateRequest>,
      _isc.getType<_ih5e3u6u.CalendarTaskAssignee>,
      _isc.getType<_ipa1soge.CalendarTaskAssignmentsRequest>,
      _isc.getType<_if7nbvl8.CalendarTaskContent>,
      _isc.getType<_ihwe765g.CalendarTaskContentAction>,
      _isc.getType<_i496rta0.CalendarTaskContentField>,
      _isc.getType<_iipxdkwq.CalendarTaskCreateRequest>,
      _isc.getType<_i10340hl.CalendarTaskExportRequest>,
      _isc.getType<_i71mi7ri.CalendarTaskExportSelection>,
      _isc.getType<_isemqyyv.CalendarTaskFieldGroup>,
      _isc.getType<_ingny0ca.CalendarTaskFutureContentAction>,
      _isc.getType<_isfmshlq.CalendarTaskFutureContentAnchor>,
      _isc.getType<_i3tz21th.CalendarTaskFutureContentChange>,
      _isc.getType<_i7nc78ed.CalendarTaskFutureContentRequest>,
      _isc.getType<_ia1d47u3.CalendarTaskFutureContentRules>,
      _isc.getType<_idhalyap.CalendarTaskHistoryEntry>,
      _isc.getType<_ibsdsx6x.CalendarTaskHistoryPage>,
      _isc.getType<_i1vdb6de.CalendarTaskHistoryQuery>,
      _isc.getType<_isw8fcv3.CalendarTaskImportRequest>,
      _isc.getType<_izrxa9vy.CalendarTaskImportResult>,
      _isc.getType<_isgg83d3.CalendarTaskOccurrence>,
      _isc.getType<_irmu5f0n.CalendarTaskOccurrenceContent>,
      _isc.getType<_isfljanw.CalendarTaskOccurrenceContentChange>,
      _isc.getType<_iw338tmt.CalendarTaskOccurrenceContentRequest>,
      _isc.getType<_i9bpqwwt.CalendarTaskOccurrenceCutoffRequest>,
      _isc.getType<_id9j5e7y.CalendarTaskOccurrencePreview>,
      _isc.getType<_irw24ank.CalendarTaskOccurrenceProgressRequest>,
      _isc.getType<_ixy579wj.CalendarTaskOccurrenceQuery>,
      _isc.getType<_ii9v7kdj.CalendarTaskOccurrenceTimingRequest>,
      _isc.getType<_i276ujfk.CalendarTaskPage>,
      _isc.getType<_ikcsq95s.CalendarTaskProgress>,
      _isc.getType<_i6s7yrua.CalendarTaskProgressAction>,
      _isc.getType<_in6zlsph.CalendarTaskProgressRequest>,
      _isc.getType<_iz9t6x1i.CalendarTaskProtocolVersion>,
      _isc.getType<_im9usybn.CalendarTaskReceipt>,
      _isc.getType<_ib5z6spp.CalendarTaskReplaceReceipt>,
      _isc.getType<_ibpx2vjc.CalendarTaskReplaceRequest>,
      _isc.getType<_iyf2qeht.CalendarTaskReplaceResult>,
      _isc.getType<_iiahrdev.CalendarTaskStatus>,
      _isc.getType<_it8lhctx.CalendarTaskTextMetadataRequest>,
      _isc.getType<_ijhc2xsq.CalendarTaskTimeKind>,
      _isc.getType<_i9h8y8lg.CalendarTaskTiming>,
      _isc.getType<_in7cuxyg.CalendarTaskUpdateRequest>,
      _isc.getType<_ii3yrr21.CalendarTaskView>,
      _isc.getType<_iffxqqc7.CalendarTextParameters>,
      _isc.getType<_itcy22f3.CalendarTextVariant>,
      _isc.getType<_ivspd2q7.CalendarView>,
      _isc.getType<_ihv8htej.CalendarAlarmActionKind?>,
      _isc.getType<_ivvkdcds.CalendarAlarmActionRequest?>,
      _isc.getType<_ixqjnkie.CalendarAlarmActionView?>,
      _isc.getType<_ik5ajwd4.CalendarAlarmActivityKind?>,
      _isc.getType<_iruhg2yq.CalendarAlarmActivityPage?>,
      _isc.getType<_iv448ru6.CalendarAlarmAnchor?>,
      _isc.getType<_iu47syqa.CalendarAlarmCreateRequest?>,
      _isc.getType<_irif99jb.CalendarAlarmDefinition?>,
      _isc.getType<_i1qnv8jf.CalendarAlarmDuration?>,
      _isc.getType<_i8okwxwj.CalendarAlarmFiringKind?>,
      _isc.getType<_ihos0r46.CalendarAlarmFiringState?>,
      _isc.getType<_i7xuciin.CalendarAlarmFiringView?>,
      _isc.getType<_iiyuulin.CalendarAlarmParent?>,
      _isc.getType<_ig3zti62.CalendarAlarmParentKind?>,
      _isc.getType<_irtomk7p.CalendarAlarmPlanStatus?>,
      _isc.getType<_ig76ry9v.CalendarAlarmSourceTimings?>,
      _isc.getType<_im2lo7e9.CalendarAlarmUpdateRequest?>,
      _isc.getType<_ie7u1nxa.CalendarAlarmView?>,
      _isc.getType<_ivx59syk.CalendarAttendeeCounterCommand?>,
      _isc.getType<_i7dxvddy.CalendarAttendeeCounterReview?>,
      _isc.getType<_ietlp4q9.CalendarAttendeeCounterSource?>,
      _isc.getType<_ig0y3sua.CalendarAttendeeCounterView?>,
      _isc.getType<_id6m67f7.CalendarAttendeeRefreshCommand?>,
      _isc.getType<_iyptnwhe.CalendarAttendeeRefreshView?>,
      _isc.getType<_iywbqexh.CalendarAvailabilityCategoryGroup?>,
      _isc.getType<_iucw7bzg.CalendarAvailabilityClass?>,
      _isc.getType<_ifxxil5c.CalendarAvailabilityContent?>,
      _isc.getType<_iwwk2w9d.CalendarAvailabilityCreateRequest?>,
      _isc.getType<_ipddbn84.CalendarAvailabilityExportRequest?>,
      _isc.getType<_incs3y0d.CalendarAvailabilityExportSelection?>,
      _isc.getType<_ip5gybl4.CalendarAvailabilityExtension?>,
      _isc.getType<_i6rm14nf.CalendarAvailabilityImportRequest?>,
      _isc.getType<_iyvmsn4t.CalendarAvailabilityImportResult?>,
      _isc.getType<_i7tpo82q.CalendarAvailabilityOccurrenceChange?>,
      _isc.getType<_inpm99jj.CalendarAvailabilityOccurrencePreview?>,
      _isc.getType<_iv6wf0pl.CalendarAvailabilityOccurrenceQuery?>,
      _isc.getType<_i8tf9h36.CalendarAvailabilityOpening?>,
      _isc.getType<_id5ke9r5.CalendarAvailabilityOpeningEdits?>,
      _isc.getType<_ix3hb3ib.CalendarAvailabilityOpeningProtocolState?>,
      _isc.getType<_i5oc0nlo.CalendarAvailabilityOrganizer?>,
      _isc.getType<_i33h9mr5.CalendarAvailabilityOverrideProtocolState?>,
      _isc.getType<_ib9yzivj.CalendarAvailabilityProtocolState?>,
      _isc.getType<_is1luycx.CalendarAvailabilityReceipt?>,
      _isc.getType<_iiw2d6as.CalendarAvailabilityReplaceReceipt?>,
      _isc.getType<_ir631vai.CalendarAvailabilityReplaceRequest?>,
      _isc.getType<_itahk50i.CalendarAvailabilityReplaceResult?>,
      _isc.getType<_iam4llos.CalendarAvailabilitySearchMode?>,
      _isc.getType<_idixoqjq.CalendarAvailabilitySearchQuery?>,
      _isc.getType<_i99fx1rw.CalendarAvailabilitySearchView?>,
      _isc.getType<_i45h4t8f.CalendarAvailabilitySlot?>,
      _isc.getType<_i15w6qdl.CalendarAvailabilitySourceMetadata?>,
      _isc.getType<_iwbqbnec.CalendarAvailabilityTarget?>,
      _isc.getType<_itw42wa3.CalendarAvailabilityText?>,
      _isc.getType<_ipbm7ji7.CalendarAvailabilityTextParameters?>,
      _isc.getType<_igv5u6jv.CalendarAvailabilityUpdateRequest?>,
      _isc.getType<_izmf6fpk.CalendarAvailabilityView?>,
      _isc.getType<_icnza73c.CalendarCategory?>,
      _isc.getType<_i9j129by.CalendarCategoryFilter?>,
      _isc.getType<_i8chn2wc.CalendarCreateRequest?>,
      _isc.getType<_iq7751s4.CalendarEventByDay?>,
      _isc.getType<_i1bb5k1r.CalendarEventCivil?>,
      _isc.getType<_id4cvk34.CalendarEventContent?>,
      _isc.getType<_ing6pwn6.CalendarEventContentAction?>,
      _isc.getType<_ipyf9yt3.CalendarEventContentField?>,
      _isc.getType<_i35m1yx0.CalendarEventCounterDecision?>,
      _isc.getType<_imuicpsh.CalendarEventCounterDisposition?>,
      _isc.getType<_i4ekuuhl.CalendarEventCounterReceipt?>,
      _isc.getType<_i49wseus.CalendarEventCounterView?>,
      _isc.getType<_i0orp171.CalendarEventCreateRequest?>,
      _isc.getType<_i0bvx67a.CalendarEventDescriptiveMetadata?>,
      _isc.getType<_ibq0xtgn.CalendarEventDescriptiveRequest?>,
      _isc.getType<_idn2i48l.CalendarEventDuration?>,
      _isc.getType<_ifgpnp3a.CalendarEventExportRequest?>,
      _isc.getType<_ijug927r.CalendarEventExportSelection?>,
      _isc.getType<_iftiwkuj.CalendarEventFieldGroup?>,
      _isc.getType<_i2q54gr5.CalendarEventFrequency?>,
      _isc.getType<_i6xceo5e.CalendarEventFutureContentAction?>,
      _isc.getType<_iz0iq46x.CalendarEventFutureContentAnchor?>,
      _isc.getType<_iyqlyy5g.CalendarEventFutureContentChange?>,
      _isc.getType<_i4qtofm1.CalendarEventFutureContentRequest?>,
      _isc.getType<_imbjv41e.CalendarEventFutureOverride?>,
      _isc.getType<_iloy79hd.CalendarEventGeographicPosition?>,
      _isc.getType<_ixo47kyf.CalendarEventImportRequest?>,
      _isc.getType<_iduchdjm.CalendarEventImportResult?>,
      _isc.getType<_isyqnyev.CalendarEventOccurrence?>,
      _isc.getType<_icnciyzp.CalendarEventOccurrenceAction?>,
      _isc.getType<_i7imxrlz.CalendarEventOccurrenceChange?>,
      _isc.getType<_io4uvjqi.CalendarEventOccurrenceContent?>,
      _isc.getType<_iikl1ga8.CalendarEventOccurrenceContentChange?>,
      _isc.getType<_iaip8d0d.CalendarEventOccurrenceContentRequest?>,
      _isc.getType<_i6x6hm0f.CalendarEventOccurrenceListItem?>,
      _isc.getType<_iayv5gu3.CalendarEventOccurrenceListQuery?>,
      _isc.getType<_ifm4sinz.CalendarEventOccurrencePage?>,
      _isc.getType<_i1a4s0rt.CalendarEventOccurrencePreview?>,
      _isc.getType<_im5iu6ju.CalendarEventOccurrenceProtocolVersion?>,
      _isc.getType<_ivs4ir3j.CalendarEventOccurrenceQuery?>,
      _isc.getType<_ipbrznp8.CalendarEventOrigin?>,
      _isc.getType<_iaayjmj1.CalendarEventPage?>,
      _isc.getType<_iblfo3t0.CalendarEventProtocolVersion?>,
      _isc.getType<_i500bvo7.CalendarEventReceipt?>,
      _isc.getType<_iqxs44bf.CalendarEventRecurrence?>,
      _isc.getType<_ii1x02jx.CalendarEventReplaceReceipt?>,
      _isc.getType<_ikx66n5r.CalendarEventReplaceRequest?>,
      _isc.getType<_ipzyec4h.CalendarEventReplaceResult?>,
      _isc.getType<_iiajf89w.CalendarEventResourceGroup?>,
      _isc.getType<_iovyzq1q.CalendarEventRule?>,
      _isc.getType<_iq1kxi25.CalendarEventSingleOverride?>,
      _isc.getType<_ivzxk9bc.CalendarEventStatus?>,
      _isc.getType<_i3kbbl30.CalendarEventStatusRequest?>,
      _isc.getType<_iswwug34.CalendarEventTextMetadataRequest?>,
      _isc.getType<_isfojy12.CalendarEventTextParameters?>,
      _isc.getType<_idbnuf6y.CalendarEventTimeKind?>,
      _isc.getType<_ieswiaty.CalendarEventTiming?>,
      _isc.getType<_ijijze99.CalendarEventTimingOverrides?>,
      _isc.getType<_iwjkdwy7.CalendarEventTransparency?>,
      _isc.getType<_i3ofr0ug.CalendarEventUpdateRequest?>,
      _isc.getType<_iqr733fy.CalendarEventView?>,
      _isc.getType<_ioicq9ju.CalendarException?>,
      _isc.getType<_i7h2f30k.CalendarFailureCode?>,
      _isc.getType<_i73hgz1s.CalendarFieldGroup?>,
      _isc.getType<_i9q3ycvj.CalendarFreeBusyCommandReceipt?>,
      _isc.getType<_ia3n9q23.CalendarFreeBusyCoverage?>,
      _isc.getType<_iic8trbt.CalendarFreeBusyDeliveryPage?>,
      _isc.getType<_i4xvuj0s.CalendarFreeBusyDeliveryView?>,
      _isc.getType<_iuvx5swm.CalendarFreeBusyIngressReceipt?>,
      _isc.getType<_izms466b.CalendarFreeBusyKind?>,
      _isc.getType<_ix45g82h.CalendarFreeBusyMessagePage?>,
      _isc.getType<_iu6vjwqv.CalendarFreeBusyMessageView?>,
      _isc.getType<_ixc6x69o.CalendarFreeBusyOutgoingPage?>,
      _isc.getType<_ilawc3ua.CalendarFreeBusyOutgoingView?>,
      _isc.getType<_i82zcrxb.CalendarFreeBusyPeriod?>,
      _isc.getType<_i519q1rj.CalendarFreeBusyPublishRequest?>,
      _isc.getType<_idid5g6i.CalendarFreeBusyQuery?>,
      _isc.getType<_iudtc3li.CalendarFreeBusyReplyRequest?>,
      _isc.getType<_i3b615hg.CalendarFreeBusyView?>,
      _isc.getType<_igf45b52.CalendarImageLink?>,
      _isc.getType<_iw4tkvp1.CalendarIncomingPublicationAddRequest?>,
      _isc.getType<_iwx57dr8.CalendarIncomingPublicationApplyRequest?>,
      _isc.getType<_iuuwg5p1.CalendarIncomingPublicationBundleLinkView?>,
      _isc.getType<_i643jity.CalendarIncomingPublicationBundleSourceView?>,
      _isc.getType<_i81webjm.CalendarIncomingPublicationCommandReceipt?>,
      _isc.getType<_ifx9uy7a.CalendarIncomingPublicationComponentVersion?>,
      _isc.getType<_i6qpukro.CalendarIncomingPublicationIngressReceipt?>,
      _isc.getType<_ing1vpo7.CalendarIncomingPublicationKind?>,
      _isc.getType<_iojcncoe.CalendarIncomingPublicationLinkView?>,
      _isc.getType<_ireg3hht.CalendarIncomingPublicationOutcome?>,
      _isc.getType<_ipev9cub.CalendarIncomingPublicationPage?>,
      _isc.getType<_img1js07.CalendarIncomingPublicationQuery?>,
      _isc.getType<_ikrc1px6.CalendarIncomingPublicationSourceView?>,
      _isc.getType<_i2n6sv2t.CalendarIncomingPublicationView?>,
      _isc.getType<_ie5yqb7g.CalendarInvitationAddApplyReceipt?>,
      _isc.getType<_ithhp3sm.CalendarInvitationAddCommand?>,
      _isc.getType<_i9qreb95.CalendarInvitationAddIngressReceipt?>,
      _isc.getType<_ioif1psv.CalendarInvitationAddView?>,
      _isc.getType<_ib1s0vrr.CalendarInvitationAdoptionReceipt?>,
      _isc.getType<_imimov8l.CalendarInvitationAdoptionRequest?>,
      _isc.getType<_i8svxjh1.CalendarInvitationApplicationView?>,
      _isc.getType<_ic2yh4ry.CalendarInvitationApplyReceipt?>,
      _isc.getType<_iivrx0vm.CalendarInvitationApplyRequest?>,
      _isc.getType<_idg5aw79.CalendarInvitationBundleApplicationView?>,
      _isc.getType<_iu3tvjvj.CalendarInvitationBundleComponentVersion?>,
      _isc.getType<
        _iwp546an.CalendarInvitationBundleOccurrenceResponseRequest?
      >,
      _isc.getType<_inbjcy2u.CalendarInvitationBundleOccurrenceResponseView?>,
      _isc.getType<_iwcng7rp.CalendarInvitationDocument?>,
      _isc.getType<_i15b7t0e.CalendarInvitationOccurrenceApplicationView?>,
      _isc.getType<_iyajy5op.CalendarInvitationOccurrenceApplyReceipt?>,
      _isc.getType<_ioottw62.CalendarInvitationOccurrenceApplyRequest?>,
      _isc.getType<_i98zwsq8.CalendarInvitationOutcome?>,
      _isc.getType<_iy372k0z.CalendarInvitationReceipt?>,
      _isc.getType<
        _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest?
      >,
      _isc.getType<
        _i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView?
      >,
      _isc.getType<_ip5pithb.CalendarInvitationResponseActivityView?>,
      _isc.getType<_il64jj9v.CalendarInvitationResponseChoice?>,
      _isc.getType<_iw51ozry.CalendarInvitationResponseDeliveryState?>,
      _isc.getType<_ig6twu0d.CalendarInvitationResponseReceipt?>,
      _isc.getType<_iw3qnr12.CalendarInvitationResponseRequest?>,
      _isc.getType<_irmbkh1p.CalendarInvitationResponseView?>,
      _isc.getType<_ilccsff7.CalendarInvitationSourceKind?>,
      _isc.getType<_itix6re9.CalendarInvitationSourceView?>,
      _isc.getType<_imk05b8r.CalendarInvitationSuffixResponsePreview?>,
      _isc.getType<_ie21cgh4.CalendarInvitationSuffixResponseReceipt?>,
      _isc.getType<_ihpz9x52.CalendarInvitationSuffixResponseRequest?>,
      _isc.getType<_i3lxyy4g.CalendarInvitationSuffixResponseTarget?>,
      _isc.getType<_ifs5c7mj.CalendarInvitationView?>,
      _isc.getType<_i3iolgr8.CalendarItemCategoryGroup?>,
      _isc.getType<_itx19m90.CalendarItemComment?>,
      _isc.getType<_i12tuyl5.CalendarItemTextMetadataField?>,
      _isc.getType<_ikwi9ryb.CalendarItemTextMetadataPatch?>,
      _isc.getType<_i759fw3a.CalendarMetadataUpdateRequest?>,
      _isc.getType<_iq0eskk0.CalendarMutationReceipt?>,
      _isc.getType<_itts4qyp.CalendarNoRuleFallback?>,
      _isc.getType<_icp3yxak.CalendarOrganizerAddCommand?>,
      _isc.getType<_im1gkwhx.CalendarOrganizerAddReceipt?>,
      _isc.getType<_im0hjcv7.CalendarOrganizerAddStatus?>,
      _isc.getType<_i0jfcg0j.CalendarPage?>,
      _isc.getType<_i9m9yk5s.CalendarPresentationUpdateRequest?>,
      _isc.getType<_iyrimg3m.CalendarProtocolIdentity?>,
      _isc.getType<_itchuj1l.CalendarProtocolMetadata?>,
      _isc.getType<_iyawor89.CalendarProtocolMetadataUpdateRequest?>,
      _isc.getType<_ifsfk5xq.CalendarRefreshHint?>,
      _isc.getType<_ij9vpzf6.CalendarRefreshPage?>,
      _isc.getType<_ikhx3d3p.CalendarRefreshResendCommand?>,
      _isc.getType<_ibfxx8fm.CalendarRefreshResendReceipt?>,
      _isc.getType<_i34hhk2q.CalendarRefreshView?>,
      _isc.getType<_itopoldj.CalendarSchedulingAttendeeResponseView?>,
      _isc.getType<_igxtgzw0.CalendarSchedulingBindingPurpose?>,
      _isc.getType<_i4uu6f5m.CalendarSchedulingCancelRequest?>,
      _isc.getType<_it5jr5tm.CalendarSchedulingDeliveryState?>,
      _isc.getType<_i63ky642.CalendarSchedulingDeliveryView?>,
      _isc.getType<_ihsj0hhk.CalendarSchedulingFutureCancelRequest?>,
      _isc.getType<_irhn2ly4.CalendarSchedulingFutureRestoreRequest?>,
      _isc.getType<_i8yevrne.CalendarSchedulingInstanceResponsesView?>,
      _isc.getType<_ia8x0otq.CalendarSchedulingOccurrenceCancelRequest?>,
      _isc.getType<_io2t7cny.CalendarSchedulingOccurrenceRestoreRequest?>,
      _isc.getType<_iot0xi24.CalendarSchedulingParticipation?>,
      _isc.getType<_il38fbb4.CalendarSchedulingPublicationKind?>,
      _isc.getType<_izftntkw.CalendarSchedulingReceipt?>,
      _isc.getType<_iv2f51nm.CalendarSchedulingReopenRequest?>,
      _isc.getType<_iqen8jmy.CalendarSchedulingReplyDocument?>,
      _isc.getType<_ikqvfn4d.CalendarSchedulingReplyOutcome?>,
      _isc.getType<_iwdevo6h.CalendarSchedulingReplyReceipt?>,
      _isc.getType<_i2peuvqu.CalendarSchedulingReplySourceView?>,
      _isc.getType<_ixbxcx0r.CalendarSchedulingResponsesView?>,
      _isc.getType<_icabxeyo.CalendarSchedulingSaveRequest?>,
      _isc.getType<_is73suzs.CalendarSchedulingView?>,
      _isc.getType<_i66us6t1.CalendarSettingsUpdateRequest?>,
      _isc.getType<_i98lzah5.CalendarSourceAdoptionRequest?>,
      _isc.getType<_i41idnki.CalendarSubjectAction?>,
      _isc.getType<_imo3vsmf.CalendarSubjectAvailability?>,
      _isc.getType<_iuzjb8ji.CalendarSubjectChangeRequest?>,
      _isc.getType<_i3eqorm2.CalendarSubjectFreeBusyExportRequest?>,
      _isc.getType<_i63u4lba.CalendarSubjectFreeBusyPublishRequest?>,
      _isc.getType<_ir7mv910.CalendarSubjectView?>,
      _isc.getType<_ixppc388.CalendarSupplementalMetadata?>,
      _isc.getType<_iqx8dg15.CalendarSupplementalMetadataUpdateRequest?>,
      _isc.getType<_ih5e3u6u.CalendarTaskAssignee?>,
      _isc.getType<_ipa1soge.CalendarTaskAssignmentsRequest?>,
      _isc.getType<_if7nbvl8.CalendarTaskContent?>,
      _isc.getType<_ihwe765g.CalendarTaskContentAction?>,
      _isc.getType<_i496rta0.CalendarTaskContentField?>,
      _isc.getType<_iipxdkwq.CalendarTaskCreateRequest?>,
      _isc.getType<_i10340hl.CalendarTaskExportRequest?>,
      _isc.getType<_i71mi7ri.CalendarTaskExportSelection?>,
      _isc.getType<_isemqyyv.CalendarTaskFieldGroup?>,
      _isc.getType<_ingny0ca.CalendarTaskFutureContentAction?>,
      _isc.getType<_isfmshlq.CalendarTaskFutureContentAnchor?>,
      _isc.getType<_i3tz21th.CalendarTaskFutureContentChange?>,
      _isc.getType<_i7nc78ed.CalendarTaskFutureContentRequest?>,
      _isc.getType<_ia1d47u3.CalendarTaskFutureContentRules?>,
      _isc.getType<_idhalyap.CalendarTaskHistoryEntry?>,
      _isc.getType<_ibsdsx6x.CalendarTaskHistoryPage?>,
      _isc.getType<_i1vdb6de.CalendarTaskHistoryQuery?>,
      _isc.getType<_isw8fcv3.CalendarTaskImportRequest?>,
      _isc.getType<_izrxa9vy.CalendarTaskImportResult?>,
      _isc.getType<_isgg83d3.CalendarTaskOccurrence?>,
      _isc.getType<_irmu5f0n.CalendarTaskOccurrenceContent?>,
      _isc.getType<_isfljanw.CalendarTaskOccurrenceContentChange?>,
      _isc.getType<_iw338tmt.CalendarTaskOccurrenceContentRequest?>,
      _isc.getType<_i9bpqwwt.CalendarTaskOccurrenceCutoffRequest?>,
      _isc.getType<_id9j5e7y.CalendarTaskOccurrencePreview?>,
      _isc.getType<_irw24ank.CalendarTaskOccurrenceProgressRequest?>,
      _isc.getType<_ixy579wj.CalendarTaskOccurrenceQuery?>,
      _isc.getType<_ii9v7kdj.CalendarTaskOccurrenceTimingRequest?>,
      _isc.getType<_i276ujfk.CalendarTaskPage?>,
      _isc.getType<_ikcsq95s.CalendarTaskProgress?>,
      _isc.getType<_i6s7yrua.CalendarTaskProgressAction?>,
      _isc.getType<_in6zlsph.CalendarTaskProgressRequest?>,
      _isc.getType<_iz9t6x1i.CalendarTaskProtocolVersion?>,
      _isc.getType<_im9usybn.CalendarTaskReceipt?>,
      _isc.getType<_ib5z6spp.CalendarTaskReplaceReceipt?>,
      _isc.getType<_ibpx2vjc.CalendarTaskReplaceRequest?>,
      _isc.getType<_iyf2qeht.CalendarTaskReplaceResult?>,
      _isc.getType<_iiahrdev.CalendarTaskStatus?>,
      _isc.getType<_it8lhctx.CalendarTaskTextMetadataRequest?>,
      _isc.getType<_ijhc2xsq.CalendarTaskTimeKind?>,
      _isc.getType<_i9h8y8lg.CalendarTaskTiming?>,
      _isc.getType<_in7cuxyg.CalendarTaskUpdateRequest?>,
      _isc.getType<_ii3yrr21.CalendarTaskView?>,
      _isc.getType<_iffxqqc7.CalendarTextParameters?>,
      _isc.getType<_itcy22f3.CalendarTextVariant?>,
      _isc.getType<_ivspd2q7.CalendarView?>,
      _isc.getType<List<_i7xuciin.CalendarAlarmFiringView>>,
      _isc.getType<List<_ixqjnkie.CalendarAlarmActionView>>,
      _isc.getType<List<_irif99jb.CalendarAlarmDefinition>>,
      _isc.getType<List<_ig0y3sua.CalendarAttendeeCounterView>>,
      _isc.getType<List<String>>,
      _isc.getType<List<_i8tf9h36.CalendarAvailabilityOpening>>,
      _isc.getType<List<String>?>,
      _isc.getType<List<_ip5gybl4.CalendarAvailabilityExtension>>,
      _isc.getType<List<_ip5gybl4.CalendarAvailabilityExtension>?>,
      _isc.getType<List<_iywbqexh.CalendarAvailabilityCategoryGroup>>,
      _isc.getType<List<_iywbqexh.CalendarAvailabilityCategoryGroup>?>,
      _isc.getType<List<_itw42wa3.CalendarAvailabilityText>>,
      _isc.getType<List<_itw42wa3.CalendarAvailabilityText>?>,
      _isc.getType<List<_incs3y0d.CalendarAvailabilityExportSelection>>,
      _isc.getType<List<_is1luycx.CalendarAvailabilityReceipt>>,
      _isc.getType<List<_isyqnyev.CalendarEventOccurrence>>,
      _isc.getType<List<_ieswiaty.CalendarEventTiming>>,
      _isc.getType<List<_ieswiaty.CalendarEventTiming>?>,
      _isc.getType<List<_i33h9mr5.CalendarAvailabilityOverrideProtocolState>>,
      _isc.getType<List<_i33h9mr5.CalendarAvailabilityOverrideProtocolState>?>,
      _isc.getType<List<_ix3hb3ib.CalendarAvailabilityOpeningProtocolState>>,
      _isc.getType<List<_iiw2d6as.CalendarAvailabilityReplaceReceipt>>,
      _isc.getType<List<_iwbqbnec.CalendarAvailabilityTarget>>,
      _isc.getType<List<_imo3vsmf.CalendarSubjectAvailability>>,
      _isc.getType<List<_i45h4t8f.CalendarAvailabilitySlot>>,
      _isc.getType<List<_iffxqqc7.CalendarTextParameters?>>,
      _isc.getType<List<_iffxqqc7.CalendarTextParameters?>?>,
      _isc.getType<List<_id5ke9r5.CalendarAvailabilityOpeningEdits>>,
      _isc.getType<List<_id5ke9r5.CalendarAvailabilityOpeningEdits>?>,
      _isc.getType<List<_iiajf89w.CalendarEventResourceGroup>>,
      _isc.getType<List<_ijug927r.CalendarEventExportSelection>>,
      _isc.getType<List<_iyqlyy5g.CalendarEventFutureContentChange>>,
      _isc.getType<List<_i500bvo7.CalendarEventReceipt>>,
      _isc.getType<List<_iz0iq46x.CalendarEventFutureContentAnchor>>,
      _isc.getType<List<_iz0iq46x.CalendarEventFutureContentAnchor>?>,
      _isc.getType<List<_iikl1ga8.CalendarEventOccurrenceContentChange>>,
      _isc.getType<List<_iftiwkuj.CalendarEventFieldGroup>>,
      _isc.getType<List<_i6x6hm0f.CalendarEventOccurrenceListItem>>,
      _isc.getType<List<_iftiwkuj.CalendarEventFieldGroup>?>,
      _isc.getType<List<_iqr733fy.CalendarEventView>>,
      _isc.getType<List<_ii1x02jx.CalendarEventReplaceReceipt>>,
      _isc.getType<List<_iq7751s4.CalendarEventByDay>>,
      _isc.getType<List<int>>,
      _isc.getType<List<_iq1kxi25.CalendarEventSingleOverride>>,
      _isc.getType<List<_imbjv41e.CalendarEventFutureOverride>>,
      _isc.getType<List<_im5iu6ju.CalendarEventOccurrenceProtocolVersion>>,
      _isc.getType<List<_im5iu6ju.CalendarEventOccurrenceProtocolVersion>?>,
      _isc.getType<List<_iiajf89w.CalendarEventResourceGroup>?>,
      _isc.getType<List<_i3iolgr8.CalendarItemCategoryGroup>>,
      _isc.getType<List<_i3iolgr8.CalendarItemCategoryGroup>?>,
      _isc.getType<List<_itx19m90.CalendarItemComment>>,
      _isc.getType<List<_itx19m90.CalendarItemComment>?>,
      _isc.getType<List<_isc.UuidValue>>,
      _isc.getType<List<_i4xvuj0s.CalendarFreeBusyDeliveryView>>,
      _isc.getType<List<_iu6vjwqv.CalendarFreeBusyMessageView>>,
      _isc.getType<List<_ilawc3ua.CalendarFreeBusyOutgoingView>>,
      _isc.getType<List<_i82zcrxb.CalendarFreeBusyPeriod>>,
      _isc.getType<List<_ifx9uy7a.CalendarIncomingPublicationComponentVersion>>,
      _isc.getType<
        List<_ifx9uy7a.CalendarIncomingPublicationComponentVersion>?
      >,
      _isc.getType<List<_i2n6sv2t.CalendarIncomingPublicationView>>,
      _isc.getType<List<_iu3tvjvj.CalendarInvitationBundleComponentVersion>>,
      _isc.getType<List<_iu3tvjvj.CalendarInvitationBundleComponentVersion>?>,
      _isc.getType<List<_i3lxyy4g.CalendarInvitationSuffixResponseTarget>>,
      _isc.getType<List<_irmbkh1p.CalendarInvitationResponseView>>,
      _isc.getType<List<_i12tuyl5.CalendarItemTextMetadataField>>,
      _isc.getType<List<_i63ky642.CalendarSchedulingDeliveryView>>,
      _isc.getType<List<_ivspd2q7.CalendarView>>,
      _isc.getType<List<_itcy22f3.CalendarTextVariant>>,
      _isc.getType<List<_i34hhk2q.CalendarRefreshView>>,
      _isc.getType<List<_itopoldj.CalendarSchedulingAttendeeResponseView>>,
      _isc.getType<List<_icnza73c.CalendarCategory>>,
      _isc.getType<List<_igf45b52.CalendarImageLink>>,
      _isc.getType<List<_ih5e3u6u.CalendarTaskAssignee>>,
      _isc.getType<List<_i71mi7ri.CalendarTaskExportSelection>>,
      _isc.getType<List<_i3tz21th.CalendarTaskFutureContentChange>>,
      _isc.getType<List<_idhalyap.CalendarTaskHistoryEntry>>,
      _isc.getType<List<_im9usybn.CalendarTaskReceipt>>,
      _isc.getType<List<_isfmshlq.CalendarTaskFutureContentAnchor>>,
      _isc.getType<List<_isfmshlq.CalendarTaskFutureContentAnchor>?>,
      _isc.getType<List<_isfljanw.CalendarTaskOccurrenceContentChange>>,
      _isc.getType<List<_isemqyyv.CalendarTaskFieldGroup>>,
      _isc.getType<List<_isgg83d3.CalendarTaskOccurrence>>,
      _isc.getType<List<_isemqyyv.CalendarTaskFieldGroup>?>,
      _isc.getType<List<_ii3yrr21.CalendarTaskView>>,
      _isc.getType<List<_ib5z6spp.CalendarTaskReplaceReceipt>>,
      _isc.getType<List<_ih5e3u6u.CalendarTaskAssignee>?>,
      _isc.getType<List<_i73hgz1s.CalendarFieldGroup>>,
      _isc.getType<List<_i39h9w7l.CalendarAlarmView>>,
      _isc.getType<List<_imwdhk62.CalendarAvailabilityView>>,
      _isc.getType<List<_ioi1smgh.CalendarFieldGroup>>,
      _isc.getType<List<_iad1u4rm.CalendarSubjectView>>,
      _isc.getType<List<_ibmpwk5c.CalendarSchedulingReplySourceView>>,
      _isc.getType<List<_iun1f108.CalendarEventCounterView>>,
      _isc.getType<List<_icxx5h8a.CalendarEventFieldGroup>>,
      _isc.getType<List<_i1z0rztl.CalendarInvitationAddView>>,
      _isc.getType<List<_igeeqe4z.CalendarInvitationView>>,
      _isc.getType<List<_i7zq6sue.CalendarInvitationSourceView>>,
      _isc.getType<List<_ihlye3x3.CalendarInvitationResponseActivityView>>,
      _isc.getType<List<_i6s1er1y.CalendarTaskFieldGroup>>,
    ],
    modules: const [_i9wvmat7.Protocol.new],
    classNames: const [
      'CalendarAlarmActionKind',
      'CalendarAlarmActionRequest',
      'CalendarAlarmActionView',
      'CalendarAlarmActivityKind',
      'CalendarAlarmActivityPage',
      'CalendarAlarmAnchor',
      'CalendarAlarmCreateRequest',
      'CalendarAlarmDefinition',
      'CalendarAlarmDuration',
      'CalendarAlarmFiringKind',
      'CalendarAlarmFiringState',
      'CalendarAlarmFiringView',
      'CalendarAlarmParent',
      'CalendarAlarmParentKind',
      'CalendarAlarmPlanStatus',
      'CalendarAlarmSourceTimings',
      'CalendarAlarmUpdateRequest',
      'CalendarAlarmView',
      'CalendarAttendeeCounterCommand',
      'CalendarAttendeeCounterReview',
      'CalendarAttendeeCounterSource',
      'CalendarAttendeeCounterView',
      'CalendarAttendeeRefreshCommand',
      'CalendarAttendeeRefreshView',
      'CalendarAvailabilityCategoryGroup',
      'CalendarAvailabilityClass',
      'CalendarAvailabilityContent',
      'CalendarAvailabilityCreateRequest',
      'CalendarAvailabilityExportRequest',
      'CalendarAvailabilityExportSelection',
      'CalendarAvailabilityExtension',
      'CalendarAvailabilityImportRequest',
      'CalendarAvailabilityImportResult',
      'CalendarAvailabilityOccurrenceChange',
      'CalendarAvailabilityOccurrencePreview',
      'CalendarAvailabilityOccurrenceQuery',
      'CalendarAvailabilityOpening',
      'CalendarAvailabilityOpeningEdits',
      'CalendarAvailabilityOpeningProtocolState',
      'CalendarAvailabilityOrganizer',
      'CalendarAvailabilityOverrideProtocolState',
      'CalendarAvailabilityProtocolState',
      'CalendarAvailabilityReceipt',
      'CalendarAvailabilityReplaceReceipt',
      'CalendarAvailabilityReplaceRequest',
      'CalendarAvailabilityReplaceResult',
      'CalendarAvailabilitySearchMode',
      'CalendarAvailabilitySearchQuery',
      'CalendarAvailabilitySearchView',
      'CalendarAvailabilitySlot',
      'CalendarAvailabilitySourceMetadata',
      'CalendarAvailabilityTarget',
      'CalendarAvailabilityText',
      'CalendarAvailabilityTextParameters',
      'CalendarAvailabilityUpdateRequest',
      'CalendarAvailabilityView',
      'CalendarCategory',
      'CalendarCategoryFilter',
      'CalendarCreateRequest',
      'CalendarEventByDay',
      'CalendarEventCivil',
      'CalendarEventContent',
      'CalendarEventContentAction',
      'CalendarEventContentField',
      'CalendarEventCounterDecision',
      'CalendarEventCounterDisposition',
      'CalendarEventCounterReceipt',
      'CalendarEventCounterView',
      'CalendarEventCreateRequest',
      'CalendarEventDescriptiveMetadata',
      'CalendarEventDescriptiveRequest',
      'CalendarEventDuration',
      'CalendarEventExportRequest',
      'CalendarEventExportSelection',
      'CalendarEventFieldGroup',
      'CalendarEventFrequency',
      'CalendarEventFutureContentAction',
      'CalendarEventFutureContentAnchor',
      'CalendarEventFutureContentChange',
      'CalendarEventFutureContentRequest',
      'CalendarEventFutureOverride',
      'CalendarEventGeographicPosition',
      'CalendarEventImportRequest',
      'CalendarEventImportResult',
      'CalendarEventOccurrence',
      'CalendarEventOccurrenceAction',
      'CalendarEventOccurrenceChange',
      'CalendarEventOccurrenceContent',
      'CalendarEventOccurrenceContentChange',
      'CalendarEventOccurrenceContentRequest',
      'CalendarEventOccurrenceListItem',
      'CalendarEventOccurrenceListQuery',
      'CalendarEventOccurrencePage',
      'CalendarEventOccurrencePreview',
      'CalendarEventOccurrenceProtocolVersion',
      'CalendarEventOccurrenceQuery',
      'CalendarEventOrigin',
      'CalendarEventPage',
      'CalendarEventProtocolVersion',
      'CalendarEventReceipt',
      'CalendarEventRecurrence',
      'CalendarEventReplaceReceipt',
      'CalendarEventReplaceRequest',
      'CalendarEventReplaceResult',
      'CalendarEventResourceGroup',
      'CalendarEventRule',
      'CalendarEventSingleOverride',
      'CalendarEventStatus',
      'CalendarEventStatusRequest',
      'CalendarEventTextMetadataRequest',
      'CalendarEventTextParameters',
      'CalendarEventTimeKind',
      'CalendarEventTiming',
      'CalendarEventTimingOverrides',
      'CalendarEventTransparency',
      'CalendarEventUpdateRequest',
      'CalendarEventView',
      'CalendarException',
      'CalendarFailureCode',
      'CalendarFieldGroup',
      'CalendarFreeBusyCommandReceipt',
      'CalendarFreeBusyCoverage',
      'CalendarFreeBusyDeliveryPage',
      'CalendarFreeBusyDeliveryView',
      'CalendarFreeBusyIngressReceipt',
      'CalendarFreeBusyKind',
      'CalendarFreeBusyMessagePage',
      'CalendarFreeBusyMessageView',
      'CalendarFreeBusyOutgoingPage',
      'CalendarFreeBusyOutgoingView',
      'CalendarFreeBusyPeriod',
      'CalendarFreeBusyPublishRequest',
      'CalendarFreeBusyQuery',
      'CalendarFreeBusyReplyRequest',
      'CalendarFreeBusyView',
      'CalendarImageLink',
      'CalendarIncomingPublicationAddRequest',
      'CalendarIncomingPublicationApplyRequest',
      'CalendarIncomingPublicationBundleLinkView',
      'CalendarIncomingPublicationBundleSourceView',
      'CalendarIncomingPublicationCommandReceipt',
      'CalendarIncomingPublicationComponentVersion',
      'CalendarIncomingPublicationIngressReceipt',
      'CalendarIncomingPublicationKind',
      'CalendarIncomingPublicationLinkView',
      'CalendarIncomingPublicationOutcome',
      'CalendarIncomingPublicationPage',
      'CalendarIncomingPublicationQuery',
      'CalendarIncomingPublicationSourceView',
      'CalendarIncomingPublicationView',
      'CalendarInvitationAddApplyReceipt',
      'CalendarInvitationAddCommand',
      'CalendarInvitationAddIngressReceipt',
      'CalendarInvitationAddView',
      'CalendarInvitationAdoptionReceipt',
      'CalendarInvitationAdoptionRequest',
      'CalendarInvitationApplicationView',
      'CalendarInvitationApplyReceipt',
      'CalendarInvitationApplyRequest',
      'CalendarInvitationBundleApplicationView',
      'CalendarInvitationBundleComponentVersion',
      'CalendarInvitationBundleOccurrenceResponseRequest',
      'CalendarInvitationBundleOccurrenceResponseView',
      'CalendarInvitationDocument',
      'CalendarInvitationOccurrenceApplicationView',
      'CalendarInvitationOccurrenceApplyReceipt',
      'CalendarInvitationOccurrenceApplyRequest',
      'CalendarInvitationOutcome',
      'CalendarInvitationReceipt',
      'CalendarInvitationRecurringOccurrenceResponseRequest',
      'CalendarInvitationRecurringOccurrenceResponseView',
      'CalendarInvitationResponseActivityView',
      'CalendarInvitationResponseChoice',
      'CalendarInvitationResponseDeliveryState',
      'CalendarInvitationResponseReceipt',
      'CalendarInvitationResponseRequest',
      'CalendarInvitationResponseView',
      'CalendarInvitationSourceKind',
      'CalendarInvitationSourceView',
      'CalendarInvitationSuffixResponsePreview',
      'CalendarInvitationSuffixResponseReceipt',
      'CalendarInvitationSuffixResponseRequest',
      'CalendarInvitationSuffixResponseTarget',
      'CalendarInvitationView',
      'CalendarItemCategoryGroup',
      'CalendarItemComment',
      'CalendarItemTextMetadataField',
      'CalendarItemTextMetadataPatch',
      'CalendarMetadataUpdateRequest',
      'CalendarMutationReceipt',
      'CalendarNoRuleFallback',
      'CalendarOrganizerAddCommand',
      'CalendarOrganizerAddReceipt',
      'CalendarOrganizerAddStatus',
      'CalendarPage',
      'CalendarPresentationUpdateRequest',
      'CalendarProtocolIdentity',
      'CalendarProtocolMetadata',
      'CalendarProtocolMetadataUpdateRequest',
      'CalendarRefreshHint',
      'CalendarRefreshPage',
      'CalendarRefreshResendCommand',
      'CalendarRefreshResendReceipt',
      'CalendarRefreshView',
      'CalendarSchedulingAttendeeResponseView',
      'CalendarSchedulingBindingPurpose',
      'CalendarSchedulingCancelRequest',
      'CalendarSchedulingDeliveryState',
      'CalendarSchedulingDeliveryView',
      'CalendarSchedulingFutureCancelRequest',
      'CalendarSchedulingFutureRestoreRequest',
      'CalendarSchedulingInstanceResponsesView',
      'CalendarSchedulingOccurrenceCancelRequest',
      'CalendarSchedulingOccurrenceRestoreRequest',
      'CalendarSchedulingParticipation',
      'CalendarSchedulingPublicationKind',
      'CalendarSchedulingReceipt',
      'CalendarSchedulingReopenRequest',
      'CalendarSchedulingReplyDocument',
      'CalendarSchedulingReplyOutcome',
      'CalendarSchedulingReplyReceipt',
      'CalendarSchedulingReplySourceView',
      'CalendarSchedulingResponsesView',
      'CalendarSchedulingSaveRequest',
      'CalendarSchedulingView',
      'CalendarSettingsUpdateRequest',
      'CalendarSourceAdoptionRequest',
      'CalendarSubjectAction',
      'CalendarSubjectAvailability',
      'CalendarSubjectChangeRequest',
      'CalendarSubjectFreeBusyExportRequest',
      'CalendarSubjectFreeBusyPublishRequest',
      'CalendarSubjectView',
      'CalendarSupplementalMetadata',
      'CalendarSupplementalMetadataUpdateRequest',
      'CalendarTaskAssignee',
      'CalendarTaskAssignmentsRequest',
      'CalendarTaskContent',
      'CalendarTaskContentAction',
      'CalendarTaskContentField',
      'CalendarTaskCreateRequest',
      'CalendarTaskExportRequest',
      'CalendarTaskExportSelection',
      'CalendarTaskFieldGroup',
      'CalendarTaskFutureContentAction',
      'CalendarTaskFutureContentAnchor',
      'CalendarTaskFutureContentChange',
      'CalendarTaskFutureContentRequest',
      'CalendarTaskFutureContentRules',
      'CalendarTaskHistoryEntry',
      'CalendarTaskHistoryPage',
      'CalendarTaskHistoryQuery',
      'CalendarTaskImportRequest',
      'CalendarTaskImportResult',
      'CalendarTaskOccurrence',
      'CalendarTaskOccurrenceContent',
      'CalendarTaskOccurrenceContentChange',
      'CalendarTaskOccurrenceContentRequest',
      'CalendarTaskOccurrenceCutoffRequest',
      'CalendarTaskOccurrencePreview',
      'CalendarTaskOccurrenceProgressRequest',
      'CalendarTaskOccurrenceQuery',
      'CalendarTaskOccurrenceTimingRequest',
      'CalendarTaskPage',
      'CalendarTaskProgress',
      'CalendarTaskProgressAction',
      'CalendarTaskProgressRequest',
      'CalendarTaskProtocolVersion',
      'CalendarTaskReceipt',
      'CalendarTaskReplaceReceipt',
      'CalendarTaskReplaceRequest',
      'CalendarTaskReplaceResult',
      'CalendarTaskStatus',
      'CalendarTaskTextMetadataRequest',
      'CalendarTaskTimeKind',
      'CalendarTaskTiming',
      'CalendarTaskUpdateRequest',
      'CalendarTaskView',
      'CalendarTextParameters',
      'CalendarTextVariant',
      'CalendarView',
    ],
    classNamePrefix: 'serverpod_calendar.',
  );

  void registerHostProtocol(
    String projectName,
    _isc.SerializationManager protocol,
  ) {
    _hostProtocols.add(protocol);
  }

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.normalizeClassName(
        _isc.ProtocolDeserialization.readClassName(data),
        prefix: 'serverpod_calendar.',
      );

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = _isc.ProtocolDeserialization.normalizeClassName(
      rawDataClassName,
      prefix: 'serverpod_calendar.',
    );
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ihv8htej.CalendarAlarmActionKind) {
      return _ihv8htej.CalendarAlarmActionKind.fromJson(data) as T;
    }
    if (t == _ivvkdcds.CalendarAlarmActionRequest) {
      return _ivvkdcds.CalendarAlarmActionRequest.fromJson(data) as T;
    }
    if (t == _ixqjnkie.CalendarAlarmActionView) {
      return _ixqjnkie.CalendarAlarmActionView.fromJson(data) as T;
    }
    if (t == _ik5ajwd4.CalendarAlarmActivityKind) {
      return _ik5ajwd4.CalendarAlarmActivityKind.fromJson(data) as T;
    }
    if (t == _iruhg2yq.CalendarAlarmActivityPage) {
      return _iruhg2yq.CalendarAlarmActivityPage.fromJson(data) as T;
    }
    if (t == _iv448ru6.CalendarAlarmAnchor) {
      return _iv448ru6.CalendarAlarmAnchor.fromJson(data) as T;
    }
    if (t == _iu47syqa.CalendarAlarmCreateRequest) {
      return _iu47syqa.CalendarAlarmCreateRequest.fromJson(data) as T;
    }
    if (t == _irif99jb.CalendarAlarmDefinition) {
      return _irif99jb.CalendarAlarmDefinition.fromJson(data) as T;
    }
    if (t == _i1qnv8jf.CalendarAlarmDuration) {
      return _i1qnv8jf.CalendarAlarmDuration.fromJson(data) as T;
    }
    if (t == _i8okwxwj.CalendarAlarmFiringKind) {
      return _i8okwxwj.CalendarAlarmFiringKind.fromJson(data) as T;
    }
    if (t == _ihos0r46.CalendarAlarmFiringState) {
      return _ihos0r46.CalendarAlarmFiringState.fromJson(data) as T;
    }
    if (t == _i7xuciin.CalendarAlarmFiringView) {
      return _i7xuciin.CalendarAlarmFiringView.fromJson(data) as T;
    }
    if (t == _iiyuulin.CalendarAlarmParent) {
      return _iiyuulin.CalendarAlarmParent.fromJson(data) as T;
    }
    if (t == _ig3zti62.CalendarAlarmParentKind) {
      return _ig3zti62.CalendarAlarmParentKind.fromJson(data) as T;
    }
    if (t == _irtomk7p.CalendarAlarmPlanStatus) {
      return _irtomk7p.CalendarAlarmPlanStatus.fromJson(data) as T;
    }
    if (t == _ig76ry9v.CalendarAlarmSourceTimings) {
      return _ig76ry9v.CalendarAlarmSourceTimings.fromJson(data) as T;
    }
    if (t == _im2lo7e9.CalendarAlarmUpdateRequest) {
      return _im2lo7e9.CalendarAlarmUpdateRequest.fromJson(data) as T;
    }
    if (t == _ie7u1nxa.CalendarAlarmView) {
      return _ie7u1nxa.CalendarAlarmView.fromJson(data) as T;
    }
    if (t == _ivx59syk.CalendarAttendeeCounterCommand) {
      return _ivx59syk.CalendarAttendeeCounterCommand.fromJson(data) as T;
    }
    if (t == _i7dxvddy.CalendarAttendeeCounterReview) {
      return _i7dxvddy.CalendarAttendeeCounterReview.fromJson(data) as T;
    }
    if (t == _ietlp4q9.CalendarAttendeeCounterSource) {
      return _ietlp4q9.CalendarAttendeeCounterSource.fromJson(data) as T;
    }
    if (t == _ig0y3sua.CalendarAttendeeCounterView) {
      return _ig0y3sua.CalendarAttendeeCounterView.fromJson(data) as T;
    }
    if (t == _id6m67f7.CalendarAttendeeRefreshCommand) {
      return _id6m67f7.CalendarAttendeeRefreshCommand.fromJson(data) as T;
    }
    if (t == _iyptnwhe.CalendarAttendeeRefreshView) {
      return _iyptnwhe.CalendarAttendeeRefreshView.fromJson(data) as T;
    }
    if (t == _iywbqexh.CalendarAvailabilityCategoryGroup) {
      return _iywbqexh.CalendarAvailabilityCategoryGroup.fromJson(data) as T;
    }
    if (t == _iucw7bzg.CalendarAvailabilityClass) {
      return _iucw7bzg.CalendarAvailabilityClass.fromJson(data) as T;
    }
    if (t == _ifxxil5c.CalendarAvailabilityContent) {
      return _ifxxil5c.CalendarAvailabilityContent.fromJson(data) as T;
    }
    if (t == _iwwk2w9d.CalendarAvailabilityCreateRequest) {
      return _iwwk2w9d.CalendarAvailabilityCreateRequest.fromJson(data) as T;
    }
    if (t == _ipddbn84.CalendarAvailabilityExportRequest) {
      return _ipddbn84.CalendarAvailabilityExportRequest.fromJson(data) as T;
    }
    if (t == _incs3y0d.CalendarAvailabilityExportSelection) {
      return _incs3y0d.CalendarAvailabilityExportSelection.fromJson(data) as T;
    }
    if (t == _ip5gybl4.CalendarAvailabilityExtension) {
      return _ip5gybl4.CalendarAvailabilityExtension.fromJson(data) as T;
    }
    if (t == _i6rm14nf.CalendarAvailabilityImportRequest) {
      return _i6rm14nf.CalendarAvailabilityImportRequest.fromJson(data) as T;
    }
    if (t == _iyvmsn4t.CalendarAvailabilityImportResult) {
      return _iyvmsn4t.CalendarAvailabilityImportResult.fromJson(data) as T;
    }
    if (t == _i7tpo82q.CalendarAvailabilityOccurrenceChange) {
      return _i7tpo82q.CalendarAvailabilityOccurrenceChange.fromJson(data) as T;
    }
    if (t == _inpm99jj.CalendarAvailabilityOccurrencePreview) {
      return _inpm99jj.CalendarAvailabilityOccurrencePreview.fromJson(data)
          as T;
    }
    if (t == _iv6wf0pl.CalendarAvailabilityOccurrenceQuery) {
      return _iv6wf0pl.CalendarAvailabilityOccurrenceQuery.fromJson(data) as T;
    }
    if (t == _i8tf9h36.CalendarAvailabilityOpening) {
      return _i8tf9h36.CalendarAvailabilityOpening.fromJson(data) as T;
    }
    if (t == _id5ke9r5.CalendarAvailabilityOpeningEdits) {
      return _id5ke9r5.CalendarAvailabilityOpeningEdits.fromJson(data) as T;
    }
    if (t == _ix3hb3ib.CalendarAvailabilityOpeningProtocolState) {
      return _ix3hb3ib.CalendarAvailabilityOpeningProtocolState.fromJson(data)
          as T;
    }
    if (t == _i5oc0nlo.CalendarAvailabilityOrganizer) {
      return _i5oc0nlo.CalendarAvailabilityOrganizer.fromJson(data) as T;
    }
    if (t == _i33h9mr5.CalendarAvailabilityOverrideProtocolState) {
      return _i33h9mr5.CalendarAvailabilityOverrideProtocolState.fromJson(data)
          as T;
    }
    if (t == _ib9yzivj.CalendarAvailabilityProtocolState) {
      return _ib9yzivj.CalendarAvailabilityProtocolState.fromJson(data) as T;
    }
    if (t == _is1luycx.CalendarAvailabilityReceipt) {
      return _is1luycx.CalendarAvailabilityReceipt.fromJson(data) as T;
    }
    if (t == _iiw2d6as.CalendarAvailabilityReplaceReceipt) {
      return _iiw2d6as.CalendarAvailabilityReplaceReceipt.fromJson(data) as T;
    }
    if (t == _ir631vai.CalendarAvailabilityReplaceRequest) {
      return _ir631vai.CalendarAvailabilityReplaceRequest.fromJson(data) as T;
    }
    if (t == _itahk50i.CalendarAvailabilityReplaceResult) {
      return _itahk50i.CalendarAvailabilityReplaceResult.fromJson(data) as T;
    }
    if (t == _iam4llos.CalendarAvailabilitySearchMode) {
      return _iam4llos.CalendarAvailabilitySearchMode.fromJson(data) as T;
    }
    if (t == _idixoqjq.CalendarAvailabilitySearchQuery) {
      return _idixoqjq.CalendarAvailabilitySearchQuery.fromJson(data) as T;
    }
    if (t == _i99fx1rw.CalendarAvailabilitySearchView) {
      return _i99fx1rw.CalendarAvailabilitySearchView.fromJson(data) as T;
    }
    if (t == _i45h4t8f.CalendarAvailabilitySlot) {
      return _i45h4t8f.CalendarAvailabilitySlot.fromJson(data) as T;
    }
    if (t == _i15w6qdl.CalendarAvailabilitySourceMetadata) {
      return _i15w6qdl.CalendarAvailabilitySourceMetadata.fromJson(data) as T;
    }
    if (t == _iwbqbnec.CalendarAvailabilityTarget) {
      return _iwbqbnec.CalendarAvailabilityTarget.fromJson(data) as T;
    }
    if (t == _itw42wa3.CalendarAvailabilityText) {
      return _itw42wa3.CalendarAvailabilityText.fromJson(data) as T;
    }
    if (t == _ipbm7ji7.CalendarAvailabilityTextParameters) {
      return _ipbm7ji7.CalendarAvailabilityTextParameters.fromJson(data) as T;
    }
    if (t == _igv5u6jv.CalendarAvailabilityUpdateRequest) {
      return _igv5u6jv.CalendarAvailabilityUpdateRequest.fromJson(data) as T;
    }
    if (t == _izmf6fpk.CalendarAvailabilityView) {
      return _izmf6fpk.CalendarAvailabilityView.fromJson(data) as T;
    }
    if (t == _icnza73c.CalendarCategory) {
      return _icnza73c.CalendarCategory.fromJson(data) as T;
    }
    if (t == _i9j129by.CalendarCategoryFilter) {
      return _i9j129by.CalendarCategoryFilter.fromJson(data) as T;
    }
    if (t == _i8chn2wc.CalendarCreateRequest) {
      return _i8chn2wc.CalendarCreateRequest.fromJson(data) as T;
    }
    if (t == _iq7751s4.CalendarEventByDay) {
      return _iq7751s4.CalendarEventByDay.fromJson(data) as T;
    }
    if (t == _i1bb5k1r.CalendarEventCivil) {
      return _i1bb5k1r.CalendarEventCivil.fromJson(data) as T;
    }
    if (t == _id4cvk34.CalendarEventContent) {
      return _id4cvk34.CalendarEventContent.fromJson(data) as T;
    }
    if (t == _ing6pwn6.CalendarEventContentAction) {
      return _ing6pwn6.CalendarEventContentAction.fromJson(data) as T;
    }
    if (t == _ipyf9yt3.CalendarEventContentField) {
      return _ipyf9yt3.CalendarEventContentField.fromJson(data) as T;
    }
    if (t == _i35m1yx0.CalendarEventCounterDecision) {
      return _i35m1yx0.CalendarEventCounterDecision.fromJson(data) as T;
    }
    if (t == _imuicpsh.CalendarEventCounterDisposition) {
      return _imuicpsh.CalendarEventCounterDisposition.fromJson(data) as T;
    }
    if (t == _i4ekuuhl.CalendarEventCounterReceipt) {
      return _i4ekuuhl.CalendarEventCounterReceipt.fromJson(data) as T;
    }
    if (t == _i49wseus.CalendarEventCounterView) {
      return _i49wseus.CalendarEventCounterView.fromJson(data) as T;
    }
    if (t == _i0orp171.CalendarEventCreateRequest) {
      return _i0orp171.CalendarEventCreateRequest.fromJson(data) as T;
    }
    if (t == _i0bvx67a.CalendarEventDescriptiveMetadata) {
      return _i0bvx67a.CalendarEventDescriptiveMetadata.fromJson(data) as T;
    }
    if (t == _ibq0xtgn.CalendarEventDescriptiveRequest) {
      return _ibq0xtgn.CalendarEventDescriptiveRequest.fromJson(data) as T;
    }
    if (t == _idn2i48l.CalendarEventDuration) {
      return _idn2i48l.CalendarEventDuration.fromJson(data) as T;
    }
    if (t == _ifgpnp3a.CalendarEventExportRequest) {
      return _ifgpnp3a.CalendarEventExportRequest.fromJson(data) as T;
    }
    if (t == _ijug927r.CalendarEventExportSelection) {
      return _ijug927r.CalendarEventExportSelection.fromJson(data) as T;
    }
    if (t == _iftiwkuj.CalendarEventFieldGroup) {
      return _iftiwkuj.CalendarEventFieldGroup.fromJson(data) as T;
    }
    if (t == _i2q54gr5.CalendarEventFrequency) {
      return _i2q54gr5.CalendarEventFrequency.fromJson(data) as T;
    }
    if (t == _i6xceo5e.CalendarEventFutureContentAction) {
      return _i6xceo5e.CalendarEventFutureContentAction.fromJson(data) as T;
    }
    if (t == _iz0iq46x.CalendarEventFutureContentAnchor) {
      return _iz0iq46x.CalendarEventFutureContentAnchor.fromJson(data) as T;
    }
    if (t == _iyqlyy5g.CalendarEventFutureContentChange) {
      return _iyqlyy5g.CalendarEventFutureContentChange.fromJson(data) as T;
    }
    if (t == _i4qtofm1.CalendarEventFutureContentRequest) {
      return _i4qtofm1.CalendarEventFutureContentRequest.fromJson(data) as T;
    }
    if (t == _imbjv41e.CalendarEventFutureOverride) {
      return _imbjv41e.CalendarEventFutureOverride.fromJson(data) as T;
    }
    if (t == _iloy79hd.CalendarEventGeographicPosition) {
      return _iloy79hd.CalendarEventGeographicPosition.fromJson(data) as T;
    }
    if (t == _ixo47kyf.CalendarEventImportRequest) {
      return _ixo47kyf.CalendarEventImportRequest.fromJson(data) as T;
    }
    if (t == _iduchdjm.CalendarEventImportResult) {
      return _iduchdjm.CalendarEventImportResult.fromJson(data) as T;
    }
    if (t == _isyqnyev.CalendarEventOccurrence) {
      return _isyqnyev.CalendarEventOccurrence.fromJson(data) as T;
    }
    if (t == _icnciyzp.CalendarEventOccurrenceAction) {
      return _icnciyzp.CalendarEventOccurrenceAction.fromJson(data) as T;
    }
    if (t == _i7imxrlz.CalendarEventOccurrenceChange) {
      return _i7imxrlz.CalendarEventOccurrenceChange.fromJson(data) as T;
    }
    if (t == _io4uvjqi.CalendarEventOccurrenceContent) {
      return _io4uvjqi.CalendarEventOccurrenceContent.fromJson(data) as T;
    }
    if (t == _iikl1ga8.CalendarEventOccurrenceContentChange) {
      return _iikl1ga8.CalendarEventOccurrenceContentChange.fromJson(data) as T;
    }
    if (t == _iaip8d0d.CalendarEventOccurrenceContentRequest) {
      return _iaip8d0d.CalendarEventOccurrenceContentRequest.fromJson(data)
          as T;
    }
    if (t == _i6x6hm0f.CalendarEventOccurrenceListItem) {
      return _i6x6hm0f.CalendarEventOccurrenceListItem.fromJson(data) as T;
    }
    if (t == _iayv5gu3.CalendarEventOccurrenceListQuery) {
      return _iayv5gu3.CalendarEventOccurrenceListQuery.fromJson(data) as T;
    }
    if (t == _ifm4sinz.CalendarEventOccurrencePage) {
      return _ifm4sinz.CalendarEventOccurrencePage.fromJson(data) as T;
    }
    if (t == _i1a4s0rt.CalendarEventOccurrencePreview) {
      return _i1a4s0rt.CalendarEventOccurrencePreview.fromJson(data) as T;
    }
    if (t == _im5iu6ju.CalendarEventOccurrenceProtocolVersion) {
      return _im5iu6ju.CalendarEventOccurrenceProtocolVersion.fromJson(data)
          as T;
    }
    if (t == _ivs4ir3j.CalendarEventOccurrenceQuery) {
      return _ivs4ir3j.CalendarEventOccurrenceQuery.fromJson(data) as T;
    }
    if (t == _ipbrznp8.CalendarEventOrigin) {
      return _ipbrznp8.CalendarEventOrigin.fromJson(data) as T;
    }
    if (t == _iaayjmj1.CalendarEventPage) {
      return _iaayjmj1.CalendarEventPage.fromJson(data) as T;
    }
    if (t == _iblfo3t0.CalendarEventProtocolVersion) {
      return _iblfo3t0.CalendarEventProtocolVersion.fromJson(data) as T;
    }
    if (t == _i500bvo7.CalendarEventReceipt) {
      return _i500bvo7.CalendarEventReceipt.fromJson(data) as T;
    }
    if (t == _iqxs44bf.CalendarEventRecurrence) {
      return _iqxs44bf.CalendarEventRecurrence.fromJson(data) as T;
    }
    if (t == _ii1x02jx.CalendarEventReplaceReceipt) {
      return _ii1x02jx.CalendarEventReplaceReceipt.fromJson(data) as T;
    }
    if (t == _ikx66n5r.CalendarEventReplaceRequest) {
      return _ikx66n5r.CalendarEventReplaceRequest.fromJson(data) as T;
    }
    if (t == _ipzyec4h.CalendarEventReplaceResult) {
      return _ipzyec4h.CalendarEventReplaceResult.fromJson(data) as T;
    }
    if (t == _iiajf89w.CalendarEventResourceGroup) {
      return _iiajf89w.CalendarEventResourceGroup.fromJson(data) as T;
    }
    if (t == _iovyzq1q.CalendarEventRule) {
      return _iovyzq1q.CalendarEventRule.fromJson(data) as T;
    }
    if (t == _iq1kxi25.CalendarEventSingleOverride) {
      return _iq1kxi25.CalendarEventSingleOverride.fromJson(data) as T;
    }
    if (t == _ivzxk9bc.CalendarEventStatus) {
      return _ivzxk9bc.CalendarEventStatus.fromJson(data) as T;
    }
    if (t == _i3kbbl30.CalendarEventStatusRequest) {
      return _i3kbbl30.CalendarEventStatusRequest.fromJson(data) as T;
    }
    if (t == _iswwug34.CalendarEventTextMetadataRequest) {
      return _iswwug34.CalendarEventTextMetadataRequest.fromJson(data) as T;
    }
    if (t == _isfojy12.CalendarEventTextParameters) {
      return _isfojy12.CalendarEventTextParameters.fromJson(data) as T;
    }
    if (t == _idbnuf6y.CalendarEventTimeKind) {
      return _idbnuf6y.CalendarEventTimeKind.fromJson(data) as T;
    }
    if (t == _ieswiaty.CalendarEventTiming) {
      return _ieswiaty.CalendarEventTiming.fromJson(data) as T;
    }
    if (t == _ijijze99.CalendarEventTimingOverrides) {
      return _ijijze99.CalendarEventTimingOverrides.fromJson(data) as T;
    }
    if (t == _iwjkdwy7.CalendarEventTransparency) {
      return _iwjkdwy7.CalendarEventTransparency.fromJson(data) as T;
    }
    if (t == _i3ofr0ug.CalendarEventUpdateRequest) {
      return _i3ofr0ug.CalendarEventUpdateRequest.fromJson(data) as T;
    }
    if (t == _iqr733fy.CalendarEventView) {
      return _iqr733fy.CalendarEventView.fromJson(data) as T;
    }
    if (t == _ioicq9ju.CalendarException) {
      return _ioicq9ju.CalendarException.fromJson(data) as T;
    }
    if (t == _i7h2f30k.CalendarFailureCode) {
      return _i7h2f30k.CalendarFailureCode.fromJson(data) as T;
    }
    if (t == _i73hgz1s.CalendarFieldGroup) {
      return _i73hgz1s.CalendarFieldGroup.fromJson(data) as T;
    }
    if (t == _i9q3ycvj.CalendarFreeBusyCommandReceipt) {
      return _i9q3ycvj.CalendarFreeBusyCommandReceipt.fromJson(data) as T;
    }
    if (t == _ia3n9q23.CalendarFreeBusyCoverage) {
      return _ia3n9q23.CalendarFreeBusyCoverage.fromJson(data) as T;
    }
    if (t == _iic8trbt.CalendarFreeBusyDeliveryPage) {
      return _iic8trbt.CalendarFreeBusyDeliveryPage.fromJson(data) as T;
    }
    if (t == _i4xvuj0s.CalendarFreeBusyDeliveryView) {
      return _i4xvuj0s.CalendarFreeBusyDeliveryView.fromJson(data) as T;
    }
    if (t == _iuvx5swm.CalendarFreeBusyIngressReceipt) {
      return _iuvx5swm.CalendarFreeBusyIngressReceipt.fromJson(data) as T;
    }
    if (t == _izms466b.CalendarFreeBusyKind) {
      return _izms466b.CalendarFreeBusyKind.fromJson(data) as T;
    }
    if (t == _ix45g82h.CalendarFreeBusyMessagePage) {
      return _ix45g82h.CalendarFreeBusyMessagePage.fromJson(data) as T;
    }
    if (t == _iu6vjwqv.CalendarFreeBusyMessageView) {
      return _iu6vjwqv.CalendarFreeBusyMessageView.fromJson(data) as T;
    }
    if (t == _ixc6x69o.CalendarFreeBusyOutgoingPage) {
      return _ixc6x69o.CalendarFreeBusyOutgoingPage.fromJson(data) as T;
    }
    if (t == _ilawc3ua.CalendarFreeBusyOutgoingView) {
      return _ilawc3ua.CalendarFreeBusyOutgoingView.fromJson(data) as T;
    }
    if (t == _i82zcrxb.CalendarFreeBusyPeriod) {
      return _i82zcrxb.CalendarFreeBusyPeriod.fromJson(data) as T;
    }
    if (t == _i519q1rj.CalendarFreeBusyPublishRequest) {
      return _i519q1rj.CalendarFreeBusyPublishRequest.fromJson(data) as T;
    }
    if (t == _idid5g6i.CalendarFreeBusyQuery) {
      return _idid5g6i.CalendarFreeBusyQuery.fromJson(data) as T;
    }
    if (t == _iudtc3li.CalendarFreeBusyReplyRequest) {
      return _iudtc3li.CalendarFreeBusyReplyRequest.fromJson(data) as T;
    }
    if (t == _i3b615hg.CalendarFreeBusyView) {
      return _i3b615hg.CalendarFreeBusyView.fromJson(data) as T;
    }
    if (t == _igf45b52.CalendarImageLink) {
      return _igf45b52.CalendarImageLink.fromJson(data) as T;
    }
    if (t == _iw4tkvp1.CalendarIncomingPublicationAddRequest) {
      return _iw4tkvp1.CalendarIncomingPublicationAddRequest.fromJson(data)
          as T;
    }
    if (t == _iwx57dr8.CalendarIncomingPublicationApplyRequest) {
      return _iwx57dr8.CalendarIncomingPublicationApplyRequest.fromJson(data)
          as T;
    }
    if (t == _iuuwg5p1.CalendarIncomingPublicationBundleLinkView) {
      return _iuuwg5p1.CalendarIncomingPublicationBundleLinkView.fromJson(data)
          as T;
    }
    if (t == _i643jity.CalendarIncomingPublicationBundleSourceView) {
      return _i643jity.CalendarIncomingPublicationBundleSourceView.fromJson(
        data,
      ) as T;
    }
    if (t == _i81webjm.CalendarIncomingPublicationCommandReceipt) {
      return _i81webjm.CalendarIncomingPublicationCommandReceipt.fromJson(data)
          as T;
    }
    if (t == _ifx9uy7a.CalendarIncomingPublicationComponentVersion) {
      return _ifx9uy7a.CalendarIncomingPublicationComponentVersion.fromJson(
        data,
      ) as T;
    }
    if (t == _i6qpukro.CalendarIncomingPublicationIngressReceipt) {
      return _i6qpukro.CalendarIncomingPublicationIngressReceipt.fromJson(data)
          as T;
    }
    if (t == _ing1vpo7.CalendarIncomingPublicationKind) {
      return _ing1vpo7.CalendarIncomingPublicationKind.fromJson(data) as T;
    }
    if (t == _iojcncoe.CalendarIncomingPublicationLinkView) {
      return _iojcncoe.CalendarIncomingPublicationLinkView.fromJson(data) as T;
    }
    if (t == _ireg3hht.CalendarIncomingPublicationOutcome) {
      return _ireg3hht.CalendarIncomingPublicationOutcome.fromJson(data) as T;
    }
    if (t == _ipev9cub.CalendarIncomingPublicationPage) {
      return _ipev9cub.CalendarIncomingPublicationPage.fromJson(data) as T;
    }
    if (t == _img1js07.CalendarIncomingPublicationQuery) {
      return _img1js07.CalendarIncomingPublicationQuery.fromJson(data) as T;
    }
    if (t == _ikrc1px6.CalendarIncomingPublicationSourceView) {
      return _ikrc1px6.CalendarIncomingPublicationSourceView.fromJson(data)
          as T;
    }
    if (t == _i2n6sv2t.CalendarIncomingPublicationView) {
      return _i2n6sv2t.CalendarIncomingPublicationView.fromJson(data) as T;
    }
    if (t == _ie5yqb7g.CalendarInvitationAddApplyReceipt) {
      return _ie5yqb7g.CalendarInvitationAddApplyReceipt.fromJson(data) as T;
    }
    if (t == _ithhp3sm.CalendarInvitationAddCommand) {
      return _ithhp3sm.CalendarInvitationAddCommand.fromJson(data) as T;
    }
    if (t == _i9qreb95.CalendarInvitationAddIngressReceipt) {
      return _i9qreb95.CalendarInvitationAddIngressReceipt.fromJson(data) as T;
    }
    if (t == _ioif1psv.CalendarInvitationAddView) {
      return _ioif1psv.CalendarInvitationAddView.fromJson(data) as T;
    }
    if (t == _ib1s0vrr.CalendarInvitationAdoptionReceipt) {
      return _ib1s0vrr.CalendarInvitationAdoptionReceipt.fromJson(data) as T;
    }
    if (t == _imimov8l.CalendarInvitationAdoptionRequest) {
      return _imimov8l.CalendarInvitationAdoptionRequest.fromJson(data) as T;
    }
    if (t == _i8svxjh1.CalendarInvitationApplicationView) {
      return _i8svxjh1.CalendarInvitationApplicationView.fromJson(data) as T;
    }
    if (t == _ic2yh4ry.CalendarInvitationApplyReceipt) {
      return _ic2yh4ry.CalendarInvitationApplyReceipt.fromJson(data) as T;
    }
    if (t == _iivrx0vm.CalendarInvitationApplyRequest) {
      return _iivrx0vm.CalendarInvitationApplyRequest.fromJson(data) as T;
    }
    if (t == _idg5aw79.CalendarInvitationBundleApplicationView) {
      return _idg5aw79.CalendarInvitationBundleApplicationView.fromJson(data)
          as T;
    }
    if (t == _iu3tvjvj.CalendarInvitationBundleComponentVersion) {
      return _iu3tvjvj.CalendarInvitationBundleComponentVersion.fromJson(data)
          as T;
    }
    if (t == _iwp546an.CalendarInvitationBundleOccurrenceResponseRequest) {
      return _iwp546an
              .CalendarInvitationBundleOccurrenceResponseRequest.fromJson(data)
          as T;
    }
    if (t == _inbjcy2u.CalendarInvitationBundleOccurrenceResponseView) {
      return _inbjcy2u.CalendarInvitationBundleOccurrenceResponseView.fromJson(
        data,
      ) as T;
    }
    if (t == _iwcng7rp.CalendarInvitationDocument) {
      return _iwcng7rp.CalendarInvitationDocument.fromJson(data) as T;
    }
    if (t == _i15b7t0e.CalendarInvitationOccurrenceApplicationView) {
      return _i15b7t0e.CalendarInvitationOccurrenceApplicationView.fromJson(
        data,
      ) as T;
    }
    if (t == _iyajy5op.CalendarInvitationOccurrenceApplyReceipt) {
      return _iyajy5op.CalendarInvitationOccurrenceApplyReceipt.fromJson(data)
          as T;
    }
    if (t == _ioottw62.CalendarInvitationOccurrenceApplyRequest) {
      return _ioottw62.CalendarInvitationOccurrenceApplyRequest.fromJson(data)
          as T;
    }
    if (t == _i98zwsq8.CalendarInvitationOutcome) {
      return _i98zwsq8.CalendarInvitationOutcome.fromJson(data) as T;
    }
    if (t == _iy372k0z.CalendarInvitationReceipt) {
      return _iy372k0z.CalendarInvitationReceipt.fromJson(data) as T;
    }
    if (t == _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest) {
      return _in08foqc
              .CalendarInvitationRecurringOccurrenceResponseRequest.fromJson(
            data,
          )
          as T;
    }
    if (t == _i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView) {
      return _i1w0hlab
              .CalendarInvitationRecurringOccurrenceResponseView.fromJson(data)
          as T;
    }
    if (t == _ip5pithb.CalendarInvitationResponseActivityView) {
      return _ip5pithb.CalendarInvitationResponseActivityView.fromJson(data)
          as T;
    }
    if (t == _il64jj9v.CalendarInvitationResponseChoice) {
      return _il64jj9v.CalendarInvitationResponseChoice.fromJson(data) as T;
    }
    if (t == _iw51ozry.CalendarInvitationResponseDeliveryState) {
      return _iw51ozry.CalendarInvitationResponseDeliveryState.fromJson(data)
          as T;
    }
    if (t == _ig6twu0d.CalendarInvitationResponseReceipt) {
      return _ig6twu0d.CalendarInvitationResponseReceipt.fromJson(data) as T;
    }
    if (t == _iw3qnr12.CalendarInvitationResponseRequest) {
      return _iw3qnr12.CalendarInvitationResponseRequest.fromJson(data) as T;
    }
    if (t == _irmbkh1p.CalendarInvitationResponseView) {
      return _irmbkh1p.CalendarInvitationResponseView.fromJson(data) as T;
    }
    if (t == _ilccsff7.CalendarInvitationSourceKind) {
      return _ilccsff7.CalendarInvitationSourceKind.fromJson(data) as T;
    }
    if (t == _itix6re9.CalendarInvitationSourceView) {
      return _itix6re9.CalendarInvitationSourceView.fromJson(data) as T;
    }
    if (t == _imk05b8r.CalendarInvitationSuffixResponsePreview) {
      return _imk05b8r.CalendarInvitationSuffixResponsePreview.fromJson(data)
          as T;
    }
    if (t == _ie21cgh4.CalendarInvitationSuffixResponseReceipt) {
      return _ie21cgh4.CalendarInvitationSuffixResponseReceipt.fromJson(data)
          as T;
    }
    if (t == _ihpz9x52.CalendarInvitationSuffixResponseRequest) {
      return _ihpz9x52.CalendarInvitationSuffixResponseRequest.fromJson(data)
          as T;
    }
    if (t == _i3lxyy4g.CalendarInvitationSuffixResponseTarget) {
      return _i3lxyy4g.CalendarInvitationSuffixResponseTarget.fromJson(data)
          as T;
    }
    if (t == _ifs5c7mj.CalendarInvitationView) {
      return _ifs5c7mj.CalendarInvitationView.fromJson(data) as T;
    }
    if (t == _i3iolgr8.CalendarItemCategoryGroup) {
      return _i3iolgr8.CalendarItemCategoryGroup.fromJson(data) as T;
    }
    if (t == _itx19m90.CalendarItemComment) {
      return _itx19m90.CalendarItemComment.fromJson(data) as T;
    }
    if (t == _i12tuyl5.CalendarItemTextMetadataField) {
      return _i12tuyl5.CalendarItemTextMetadataField.fromJson(data) as T;
    }
    if (t == _ikwi9ryb.CalendarItemTextMetadataPatch) {
      return _ikwi9ryb.CalendarItemTextMetadataPatch.fromJson(data) as T;
    }
    if (t == _i759fw3a.CalendarMetadataUpdateRequest) {
      return _i759fw3a.CalendarMetadataUpdateRequest.fromJson(data) as T;
    }
    if (t == _iq0eskk0.CalendarMutationReceipt) {
      return _iq0eskk0.CalendarMutationReceipt.fromJson(data) as T;
    }
    if (t == _itts4qyp.CalendarNoRuleFallback) {
      return _itts4qyp.CalendarNoRuleFallback.fromJson(data) as T;
    }
    if (t == _icp3yxak.CalendarOrganizerAddCommand) {
      return _icp3yxak.CalendarOrganizerAddCommand.fromJson(data) as T;
    }
    if (t == _im1gkwhx.CalendarOrganizerAddReceipt) {
      return _im1gkwhx.CalendarOrganizerAddReceipt.fromJson(data) as T;
    }
    if (t == _im0hjcv7.CalendarOrganizerAddStatus) {
      return _im0hjcv7.CalendarOrganizerAddStatus.fromJson(data) as T;
    }
    if (t == _i0jfcg0j.CalendarPage) {
      return _i0jfcg0j.CalendarPage.fromJson(data) as T;
    }
    if (t == _i9m9yk5s.CalendarPresentationUpdateRequest) {
      return _i9m9yk5s.CalendarPresentationUpdateRequest.fromJson(data) as T;
    }
    if (t == _iyrimg3m.CalendarProtocolIdentity) {
      return _iyrimg3m.CalendarProtocolIdentity.fromJson(data) as T;
    }
    if (t == _itchuj1l.CalendarProtocolMetadata) {
      return _itchuj1l.CalendarProtocolMetadata.fromJson(data) as T;
    }
    if (t == _iyawor89.CalendarProtocolMetadataUpdateRequest) {
      return _iyawor89.CalendarProtocolMetadataUpdateRequest.fromJson(data)
          as T;
    }
    if (t == _ifsfk5xq.CalendarRefreshHint) {
      return _ifsfk5xq.CalendarRefreshHint.fromJson(data) as T;
    }
    if (t == _ij9vpzf6.CalendarRefreshPage) {
      return _ij9vpzf6.CalendarRefreshPage.fromJson(data) as T;
    }
    if (t == _ikhx3d3p.CalendarRefreshResendCommand) {
      return _ikhx3d3p.CalendarRefreshResendCommand.fromJson(data) as T;
    }
    if (t == _ibfxx8fm.CalendarRefreshResendReceipt) {
      return _ibfxx8fm.CalendarRefreshResendReceipt.fromJson(data) as T;
    }
    if (t == _i34hhk2q.CalendarRefreshView) {
      return _i34hhk2q.CalendarRefreshView.fromJson(data) as T;
    }
    if (t == _itopoldj.CalendarSchedulingAttendeeResponseView) {
      return _itopoldj.CalendarSchedulingAttendeeResponseView.fromJson(data)
          as T;
    }
    if (t == _igxtgzw0.CalendarSchedulingBindingPurpose) {
      return _igxtgzw0.CalendarSchedulingBindingPurpose.fromJson(data) as T;
    }
    if (t == _i4uu6f5m.CalendarSchedulingCancelRequest) {
      return _i4uu6f5m.CalendarSchedulingCancelRequest.fromJson(data) as T;
    }
    if (t == _it5jr5tm.CalendarSchedulingDeliveryState) {
      return _it5jr5tm.CalendarSchedulingDeliveryState.fromJson(data) as T;
    }
    if (t == _i63ky642.CalendarSchedulingDeliveryView) {
      return _i63ky642.CalendarSchedulingDeliveryView.fromJson(data) as T;
    }
    if (t == _ihsj0hhk.CalendarSchedulingFutureCancelRequest) {
      return _ihsj0hhk.CalendarSchedulingFutureCancelRequest.fromJson(data)
          as T;
    }
    if (t == _irhn2ly4.CalendarSchedulingFutureRestoreRequest) {
      return _irhn2ly4.CalendarSchedulingFutureRestoreRequest.fromJson(data)
          as T;
    }
    if (t == _i8yevrne.CalendarSchedulingInstanceResponsesView) {
      return _i8yevrne.CalendarSchedulingInstanceResponsesView.fromJson(data)
          as T;
    }
    if (t == _ia8x0otq.CalendarSchedulingOccurrenceCancelRequest) {
      return _ia8x0otq.CalendarSchedulingOccurrenceCancelRequest.fromJson(data)
          as T;
    }
    if (t == _io2t7cny.CalendarSchedulingOccurrenceRestoreRequest) {
      return _io2t7cny.CalendarSchedulingOccurrenceRestoreRequest.fromJson(data)
          as T;
    }
    if (t == _iot0xi24.CalendarSchedulingParticipation) {
      return _iot0xi24.CalendarSchedulingParticipation.fromJson(data) as T;
    }
    if (t == _il38fbb4.CalendarSchedulingPublicationKind) {
      return _il38fbb4.CalendarSchedulingPublicationKind.fromJson(data) as T;
    }
    if (t == _izftntkw.CalendarSchedulingReceipt) {
      return _izftntkw.CalendarSchedulingReceipt.fromJson(data) as T;
    }
    if (t == _iv2f51nm.CalendarSchedulingReopenRequest) {
      return _iv2f51nm.CalendarSchedulingReopenRequest.fromJson(data) as T;
    }
    if (t == _iqen8jmy.CalendarSchedulingReplyDocument) {
      return _iqen8jmy.CalendarSchedulingReplyDocument.fromJson(data) as T;
    }
    if (t == _ikqvfn4d.CalendarSchedulingReplyOutcome) {
      return _ikqvfn4d.CalendarSchedulingReplyOutcome.fromJson(data) as T;
    }
    if (t == _iwdevo6h.CalendarSchedulingReplyReceipt) {
      return _iwdevo6h.CalendarSchedulingReplyReceipt.fromJson(data) as T;
    }
    if (t == _i2peuvqu.CalendarSchedulingReplySourceView) {
      return _i2peuvqu.CalendarSchedulingReplySourceView.fromJson(data) as T;
    }
    if (t == _ixbxcx0r.CalendarSchedulingResponsesView) {
      return _ixbxcx0r.CalendarSchedulingResponsesView.fromJson(data) as T;
    }
    if (t == _icabxeyo.CalendarSchedulingSaveRequest) {
      return _icabxeyo.CalendarSchedulingSaveRequest.fromJson(data) as T;
    }
    if (t == _is73suzs.CalendarSchedulingView) {
      return _is73suzs.CalendarSchedulingView.fromJson(data) as T;
    }
    if (t == _i66us6t1.CalendarSettingsUpdateRequest) {
      return _i66us6t1.CalendarSettingsUpdateRequest.fromJson(data) as T;
    }
    if (t == _i98lzah5.CalendarSourceAdoptionRequest) {
      return _i98lzah5.CalendarSourceAdoptionRequest.fromJson(data) as T;
    }
    if (t == _i41idnki.CalendarSubjectAction) {
      return _i41idnki.CalendarSubjectAction.fromJson(data) as T;
    }
    if (t == _imo3vsmf.CalendarSubjectAvailability) {
      return _imo3vsmf.CalendarSubjectAvailability.fromJson(data) as T;
    }
    if (t == _iuzjb8ji.CalendarSubjectChangeRequest) {
      return _iuzjb8ji.CalendarSubjectChangeRequest.fromJson(data) as T;
    }
    if (t == _i3eqorm2.CalendarSubjectFreeBusyExportRequest) {
      return _i3eqorm2.CalendarSubjectFreeBusyExportRequest.fromJson(data) as T;
    }
    if (t == _i63u4lba.CalendarSubjectFreeBusyPublishRequest) {
      return _i63u4lba.CalendarSubjectFreeBusyPublishRequest.fromJson(data)
          as T;
    }
    if (t == _ir7mv910.CalendarSubjectView) {
      return _ir7mv910.CalendarSubjectView.fromJson(data) as T;
    }
    if (t == _ixppc388.CalendarSupplementalMetadata) {
      return _ixppc388.CalendarSupplementalMetadata.fromJson(data) as T;
    }
    if (t == _iqx8dg15.CalendarSupplementalMetadataUpdateRequest) {
      return _iqx8dg15.CalendarSupplementalMetadataUpdateRequest.fromJson(data)
          as T;
    }
    if (t == _ih5e3u6u.CalendarTaskAssignee) {
      return _ih5e3u6u.CalendarTaskAssignee.fromJson(data) as T;
    }
    if (t == _ipa1soge.CalendarTaskAssignmentsRequest) {
      return _ipa1soge.CalendarTaskAssignmentsRequest.fromJson(data) as T;
    }
    if (t == _if7nbvl8.CalendarTaskContent) {
      return _if7nbvl8.CalendarTaskContent.fromJson(data) as T;
    }
    if (t == _ihwe765g.CalendarTaskContentAction) {
      return _ihwe765g.CalendarTaskContentAction.fromJson(data) as T;
    }
    if (t == _i496rta0.CalendarTaskContentField) {
      return _i496rta0.CalendarTaskContentField.fromJson(data) as T;
    }
    if (t == _iipxdkwq.CalendarTaskCreateRequest) {
      return _iipxdkwq.CalendarTaskCreateRequest.fromJson(data) as T;
    }
    if (t == _i10340hl.CalendarTaskExportRequest) {
      return _i10340hl.CalendarTaskExportRequest.fromJson(data) as T;
    }
    if (t == _i71mi7ri.CalendarTaskExportSelection) {
      return _i71mi7ri.CalendarTaskExportSelection.fromJson(data) as T;
    }
    if (t == _isemqyyv.CalendarTaskFieldGroup) {
      return _isemqyyv.CalendarTaskFieldGroup.fromJson(data) as T;
    }
    if (t == _ingny0ca.CalendarTaskFutureContentAction) {
      return _ingny0ca.CalendarTaskFutureContentAction.fromJson(data) as T;
    }
    if (t == _isfmshlq.CalendarTaskFutureContentAnchor) {
      return _isfmshlq.CalendarTaskFutureContentAnchor.fromJson(data) as T;
    }
    if (t == _i3tz21th.CalendarTaskFutureContentChange) {
      return _i3tz21th.CalendarTaskFutureContentChange.fromJson(data) as T;
    }
    if (t == _i7nc78ed.CalendarTaskFutureContentRequest) {
      return _i7nc78ed.CalendarTaskFutureContentRequest.fromJson(data) as T;
    }
    if (t == _ia1d47u3.CalendarTaskFutureContentRules) {
      return _ia1d47u3.CalendarTaskFutureContentRules.fromJson(data) as T;
    }
    if (t == _idhalyap.CalendarTaskHistoryEntry) {
      return _idhalyap.CalendarTaskHistoryEntry.fromJson(data) as T;
    }
    if (t == _ibsdsx6x.CalendarTaskHistoryPage) {
      return _ibsdsx6x.CalendarTaskHistoryPage.fromJson(data) as T;
    }
    if (t == _i1vdb6de.CalendarTaskHistoryQuery) {
      return _i1vdb6de.CalendarTaskHistoryQuery.fromJson(data) as T;
    }
    if (t == _isw8fcv3.CalendarTaskImportRequest) {
      return _isw8fcv3.CalendarTaskImportRequest.fromJson(data) as T;
    }
    if (t == _izrxa9vy.CalendarTaskImportResult) {
      return _izrxa9vy.CalendarTaskImportResult.fromJson(data) as T;
    }
    if (t == _isgg83d3.CalendarTaskOccurrence) {
      return _isgg83d3.CalendarTaskOccurrence.fromJson(data) as T;
    }
    if (t == _irmu5f0n.CalendarTaskOccurrenceContent) {
      return _irmu5f0n.CalendarTaskOccurrenceContent.fromJson(data) as T;
    }
    if (t == _isfljanw.CalendarTaskOccurrenceContentChange) {
      return _isfljanw.CalendarTaskOccurrenceContentChange.fromJson(data) as T;
    }
    if (t == _iw338tmt.CalendarTaskOccurrenceContentRequest) {
      return _iw338tmt.CalendarTaskOccurrenceContentRequest.fromJson(data) as T;
    }
    if (t == _i9bpqwwt.CalendarTaskOccurrenceCutoffRequest) {
      return _i9bpqwwt.CalendarTaskOccurrenceCutoffRequest.fromJson(data) as T;
    }
    if (t == _id9j5e7y.CalendarTaskOccurrencePreview) {
      return _id9j5e7y.CalendarTaskOccurrencePreview.fromJson(data) as T;
    }
    if (t == _irw24ank.CalendarTaskOccurrenceProgressRequest) {
      return _irw24ank.CalendarTaskOccurrenceProgressRequest.fromJson(data)
          as T;
    }
    if (t == _ixy579wj.CalendarTaskOccurrenceQuery) {
      return _ixy579wj.CalendarTaskOccurrenceQuery.fromJson(data) as T;
    }
    if (t == _ii9v7kdj.CalendarTaskOccurrenceTimingRequest) {
      return _ii9v7kdj.CalendarTaskOccurrenceTimingRequest.fromJson(data) as T;
    }
    if (t == _i276ujfk.CalendarTaskPage) {
      return _i276ujfk.CalendarTaskPage.fromJson(data) as T;
    }
    if (t == _ikcsq95s.CalendarTaskProgress) {
      return _ikcsq95s.CalendarTaskProgress.fromJson(data) as T;
    }
    if (t == _i6s7yrua.CalendarTaskProgressAction) {
      return _i6s7yrua.CalendarTaskProgressAction.fromJson(data) as T;
    }
    if (t == _in6zlsph.CalendarTaskProgressRequest) {
      return _in6zlsph.CalendarTaskProgressRequest.fromJson(data) as T;
    }
    if (t == _iz9t6x1i.CalendarTaskProtocolVersion) {
      return _iz9t6x1i.CalendarTaskProtocolVersion.fromJson(data) as T;
    }
    if (t == _im9usybn.CalendarTaskReceipt) {
      return _im9usybn.CalendarTaskReceipt.fromJson(data) as T;
    }
    if (t == _ib5z6spp.CalendarTaskReplaceReceipt) {
      return _ib5z6spp.CalendarTaskReplaceReceipt.fromJson(data) as T;
    }
    if (t == _ibpx2vjc.CalendarTaskReplaceRequest) {
      return _ibpx2vjc.CalendarTaskReplaceRequest.fromJson(data) as T;
    }
    if (t == _iyf2qeht.CalendarTaskReplaceResult) {
      return _iyf2qeht.CalendarTaskReplaceResult.fromJson(data) as T;
    }
    if (t == _iiahrdev.CalendarTaskStatus) {
      return _iiahrdev.CalendarTaskStatus.fromJson(data) as T;
    }
    if (t == _it8lhctx.CalendarTaskTextMetadataRequest) {
      return _it8lhctx.CalendarTaskTextMetadataRequest.fromJson(data) as T;
    }
    if (t == _ijhc2xsq.CalendarTaskTimeKind) {
      return _ijhc2xsq.CalendarTaskTimeKind.fromJson(data) as T;
    }
    if (t == _i9h8y8lg.CalendarTaskTiming) {
      return _i9h8y8lg.CalendarTaskTiming.fromJson(data) as T;
    }
    if (t == _in7cuxyg.CalendarTaskUpdateRequest) {
      return _in7cuxyg.CalendarTaskUpdateRequest.fromJson(data) as T;
    }
    if (t == _ii3yrr21.CalendarTaskView) {
      return _ii3yrr21.CalendarTaskView.fromJson(data) as T;
    }
    if (t == _iffxqqc7.CalendarTextParameters) {
      return _iffxqqc7.CalendarTextParameters.fromJson(data) as T;
    }
    if (t == _itcy22f3.CalendarTextVariant) {
      return _itcy22f3.CalendarTextVariant.fromJson(data) as T;
    }
    if (t == _ivspd2q7.CalendarView) {
      return _ivspd2q7.CalendarView.fromJson(data) as T;
    }
    if (t == _isc.getType<_ihv8htej.CalendarAlarmActionKind?>()) {
      return (data != null
              ? _ihv8htej.CalendarAlarmActionKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ivvkdcds.CalendarAlarmActionRequest?>()) {
      return (data != null
              ? _ivvkdcds.CalendarAlarmActionRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixqjnkie.CalendarAlarmActionView?>()) {
      return (data != null
              ? _ixqjnkie.CalendarAlarmActionView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ik5ajwd4.CalendarAlarmActivityKind?>()) {
      return (data != null
              ? _ik5ajwd4.CalendarAlarmActivityKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iruhg2yq.CalendarAlarmActivityPage?>()) {
      return (data != null
              ? _iruhg2yq.CalendarAlarmActivityPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iv448ru6.CalendarAlarmAnchor?>()) {
      return (data != null
              ? _iv448ru6.CalendarAlarmAnchor.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iu47syqa.CalendarAlarmCreateRequest?>()) {
      return (data != null
              ? _iu47syqa.CalendarAlarmCreateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irif99jb.CalendarAlarmDefinition?>()) {
      return (data != null
              ? _irif99jb.CalendarAlarmDefinition.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i1qnv8jf.CalendarAlarmDuration?>()) {
      return (data != null
              ? _i1qnv8jf.CalendarAlarmDuration.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8okwxwj.CalendarAlarmFiringKind?>()) {
      return (data != null
              ? _i8okwxwj.CalendarAlarmFiringKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihos0r46.CalendarAlarmFiringState?>()) {
      return (data != null
              ? _ihos0r46.CalendarAlarmFiringState.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7xuciin.CalendarAlarmFiringView?>()) {
      return (data != null
              ? _i7xuciin.CalendarAlarmFiringView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iiyuulin.CalendarAlarmParent?>()) {
      return (data != null
              ? _iiyuulin.CalendarAlarmParent.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ig3zti62.CalendarAlarmParentKind?>()) {
      return (data != null
              ? _ig3zti62.CalendarAlarmParentKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irtomk7p.CalendarAlarmPlanStatus?>()) {
      return (data != null
              ? _irtomk7p.CalendarAlarmPlanStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ig76ry9v.CalendarAlarmSourceTimings?>()) {
      return (data != null
              ? _ig76ry9v.CalendarAlarmSourceTimings.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_im2lo7e9.CalendarAlarmUpdateRequest?>()) {
      return (data != null
              ? _im2lo7e9.CalendarAlarmUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ie7u1nxa.CalendarAlarmView?>()) {
      return (data != null ? _ie7u1nxa.CalendarAlarmView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivx59syk.CalendarAttendeeCounterCommand?>()) {
      return (data != null
              ? _ivx59syk.CalendarAttendeeCounterCommand.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7dxvddy.CalendarAttendeeCounterReview?>()) {
      return (data != null
              ? _i7dxvddy.CalendarAttendeeCounterReview.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ietlp4q9.CalendarAttendeeCounterSource?>()) {
      return (data != null
              ? _ietlp4q9.CalendarAttendeeCounterSource.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ig0y3sua.CalendarAttendeeCounterView?>()) {
      return (data != null
              ? _ig0y3sua.CalendarAttendeeCounterView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_id6m67f7.CalendarAttendeeRefreshCommand?>()) {
      return (data != null
              ? _id6m67f7.CalendarAttendeeRefreshCommand.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyptnwhe.CalendarAttendeeRefreshView?>()) {
      return (data != null
              ? _iyptnwhe.CalendarAttendeeRefreshView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iywbqexh.CalendarAvailabilityCategoryGroup?>()) {
      return (data != null
              ? _iywbqexh.CalendarAvailabilityCategoryGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iucw7bzg.CalendarAvailabilityClass?>()) {
      return (data != null
              ? _iucw7bzg.CalendarAvailabilityClass.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifxxil5c.CalendarAvailabilityContent?>()) {
      return (data != null
              ? _ifxxil5c.CalendarAvailabilityContent.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwwk2w9d.CalendarAvailabilityCreateRequest?>()) {
      return (data != null
              ? _iwwk2w9d.CalendarAvailabilityCreateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipddbn84.CalendarAvailabilityExportRequest?>()) {
      return (data != null
              ? _ipddbn84.CalendarAvailabilityExportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_incs3y0d.CalendarAvailabilityExportSelection?>()) {
      return (data != null
              ? _incs3y0d.CalendarAvailabilityExportSelection.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ip5gybl4.CalendarAvailabilityExtension?>()) {
      return (data != null
              ? _ip5gybl4.CalendarAvailabilityExtension.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6rm14nf.CalendarAvailabilityImportRequest?>()) {
      return (data != null
              ? _i6rm14nf.CalendarAvailabilityImportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyvmsn4t.CalendarAvailabilityImportResult?>()) {
      return (data != null
              ? _iyvmsn4t.CalendarAvailabilityImportResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7tpo82q.CalendarAvailabilityOccurrenceChange?>()) {
      return (data != null
              ? _i7tpo82q.CalendarAvailabilityOccurrenceChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_inpm99jj.CalendarAvailabilityOccurrencePreview?>()) {
      return (data != null
              ? _inpm99jj.CalendarAvailabilityOccurrencePreview.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iv6wf0pl.CalendarAvailabilityOccurrenceQuery?>()) {
      return (data != null
              ? _iv6wf0pl.CalendarAvailabilityOccurrenceQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8tf9h36.CalendarAvailabilityOpening?>()) {
      return (data != null
              ? _i8tf9h36.CalendarAvailabilityOpening.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_id5ke9r5.CalendarAvailabilityOpeningEdits?>()) {
      return (data != null
              ? _id5ke9r5.CalendarAvailabilityOpeningEdits.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_ix3hb3ib.CalendarAvailabilityOpeningProtocolState?>()) {
      return (data != null
              ? _ix3hb3ib.CalendarAvailabilityOpeningProtocolState.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _isc.getType<_i5oc0nlo.CalendarAvailabilityOrganizer?>()) {
      return (data != null
              ? _i5oc0nlo.CalendarAvailabilityOrganizer.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_i33h9mr5.CalendarAvailabilityOverrideProtocolState?>()) {
      return (data != null
              ? _i33h9mr5.CalendarAvailabilityOverrideProtocolState.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _isc.getType<_ib9yzivj.CalendarAvailabilityProtocolState?>()) {
      return (data != null
              ? _ib9yzivj.CalendarAvailabilityProtocolState.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_is1luycx.CalendarAvailabilityReceipt?>()) {
      return (data != null
              ? _is1luycx.CalendarAvailabilityReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iiw2d6as.CalendarAvailabilityReplaceReceipt?>()) {
      return (data != null
              ? _iiw2d6as.CalendarAvailabilityReplaceReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ir631vai.CalendarAvailabilityReplaceRequest?>()) {
      return (data != null
              ? _ir631vai.CalendarAvailabilityReplaceRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itahk50i.CalendarAvailabilityReplaceResult?>()) {
      return (data != null
              ? _itahk50i.CalendarAvailabilityReplaceResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iam4llos.CalendarAvailabilitySearchMode?>()) {
      return (data != null
              ? _iam4llos.CalendarAvailabilitySearchMode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idixoqjq.CalendarAvailabilitySearchQuery?>()) {
      return (data != null
              ? _idixoqjq.CalendarAvailabilitySearchQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i99fx1rw.CalendarAvailabilitySearchView?>()) {
      return (data != null
              ? _i99fx1rw.CalendarAvailabilitySearchView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i45h4t8f.CalendarAvailabilitySlot?>()) {
      return (data != null
              ? _i45h4t8f.CalendarAvailabilitySlot.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i15w6qdl.CalendarAvailabilitySourceMetadata?>()) {
      return (data != null
              ? _i15w6qdl.CalendarAvailabilitySourceMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwbqbnec.CalendarAvailabilityTarget?>()) {
      return (data != null
              ? _iwbqbnec.CalendarAvailabilityTarget.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itw42wa3.CalendarAvailabilityText?>()) {
      return (data != null
              ? _itw42wa3.CalendarAvailabilityText.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipbm7ji7.CalendarAvailabilityTextParameters?>()) {
      return (data != null
              ? _ipbm7ji7.CalendarAvailabilityTextParameters.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_igv5u6jv.CalendarAvailabilityUpdateRequest?>()) {
      return (data != null
              ? _igv5u6jv.CalendarAvailabilityUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izmf6fpk.CalendarAvailabilityView?>()) {
      return (data != null
              ? _izmf6fpk.CalendarAvailabilityView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_icnza73c.CalendarCategory?>()) {
      return (data != null ? _icnza73c.CalendarCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9j129by.CalendarCategoryFilter?>()) {
      return (data != null
              ? _i9j129by.CalendarCategoryFilter.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8chn2wc.CalendarCreateRequest?>()) {
      return (data != null
              ? _i8chn2wc.CalendarCreateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iq7751s4.CalendarEventByDay?>()) {
      return (data != null ? _iq7751s4.CalendarEventByDay.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1bb5k1r.CalendarEventCivil?>()) {
      return (data != null ? _i1bb5k1r.CalendarEventCivil.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_id4cvk34.CalendarEventContent?>()) {
      return (data != null
              ? _id4cvk34.CalendarEventContent.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ing6pwn6.CalendarEventContentAction?>()) {
      return (data != null
              ? _ing6pwn6.CalendarEventContentAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipyf9yt3.CalendarEventContentField?>()) {
      return (data != null
              ? _ipyf9yt3.CalendarEventContentField.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i35m1yx0.CalendarEventCounterDecision?>()) {
      return (data != null
              ? _i35m1yx0.CalendarEventCounterDecision.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imuicpsh.CalendarEventCounterDisposition?>()) {
      return (data != null
              ? _imuicpsh.CalendarEventCounterDisposition.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4ekuuhl.CalendarEventCounterReceipt?>()) {
      return (data != null
              ? _i4ekuuhl.CalendarEventCounterReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i49wseus.CalendarEventCounterView?>()) {
      return (data != null
              ? _i49wseus.CalendarEventCounterView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i0orp171.CalendarEventCreateRequest?>()) {
      return (data != null
              ? _i0orp171.CalendarEventCreateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i0bvx67a.CalendarEventDescriptiveMetadata?>()) {
      return (data != null
              ? _i0bvx67a.CalendarEventDescriptiveMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibq0xtgn.CalendarEventDescriptiveRequest?>()) {
      return (data != null
              ? _ibq0xtgn.CalendarEventDescriptiveRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idn2i48l.CalendarEventDuration?>()) {
      return (data != null
              ? _idn2i48l.CalendarEventDuration.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifgpnp3a.CalendarEventExportRequest?>()) {
      return (data != null
              ? _ifgpnp3a.CalendarEventExportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijug927r.CalendarEventExportSelection?>()) {
      return (data != null
              ? _ijug927r.CalendarEventExportSelection.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iftiwkuj.CalendarEventFieldGroup?>()) {
      return (data != null
              ? _iftiwkuj.CalendarEventFieldGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2q54gr5.CalendarEventFrequency?>()) {
      return (data != null
              ? _i2q54gr5.CalendarEventFrequency.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6xceo5e.CalendarEventFutureContentAction?>()) {
      return (data != null
              ? _i6xceo5e.CalendarEventFutureContentAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iz0iq46x.CalendarEventFutureContentAnchor?>()) {
      return (data != null
              ? _iz0iq46x.CalendarEventFutureContentAnchor.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyqlyy5g.CalendarEventFutureContentChange?>()) {
      return (data != null
              ? _iyqlyy5g.CalendarEventFutureContentChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4qtofm1.CalendarEventFutureContentRequest?>()) {
      return (data != null
              ? _i4qtofm1.CalendarEventFutureContentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imbjv41e.CalendarEventFutureOverride?>()) {
      return (data != null
              ? _imbjv41e.CalendarEventFutureOverride.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iloy79hd.CalendarEventGeographicPosition?>()) {
      return (data != null
              ? _iloy79hd.CalendarEventGeographicPosition.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixo47kyf.CalendarEventImportRequest?>()) {
      return (data != null
              ? _ixo47kyf.CalendarEventImportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iduchdjm.CalendarEventImportResult?>()) {
      return (data != null
              ? _iduchdjm.CalendarEventImportResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isyqnyev.CalendarEventOccurrence?>()) {
      return (data != null
              ? _isyqnyev.CalendarEventOccurrence.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_icnciyzp.CalendarEventOccurrenceAction?>()) {
      return (data != null
              ? _icnciyzp.CalendarEventOccurrenceAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7imxrlz.CalendarEventOccurrenceChange?>()) {
      return (data != null
              ? _i7imxrlz.CalendarEventOccurrenceChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_io4uvjqi.CalendarEventOccurrenceContent?>()) {
      return (data != null
              ? _io4uvjqi.CalendarEventOccurrenceContent.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iikl1ga8.CalendarEventOccurrenceContentChange?>()) {
      return (data != null
              ? _iikl1ga8.CalendarEventOccurrenceContentChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iaip8d0d.CalendarEventOccurrenceContentRequest?>()) {
      return (data != null
              ? _iaip8d0d.CalendarEventOccurrenceContentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6x6hm0f.CalendarEventOccurrenceListItem?>()) {
      return (data != null
              ? _i6x6hm0f.CalendarEventOccurrenceListItem.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iayv5gu3.CalendarEventOccurrenceListQuery?>()) {
      return (data != null
              ? _iayv5gu3.CalendarEventOccurrenceListQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifm4sinz.CalendarEventOccurrencePage?>()) {
      return (data != null
              ? _ifm4sinz.CalendarEventOccurrencePage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i1a4s0rt.CalendarEventOccurrencePreview?>()) {
      return (data != null
              ? _i1a4s0rt.CalendarEventOccurrencePreview.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_im5iu6ju.CalendarEventOccurrenceProtocolVersion?>()) {
      return (data != null
              ? _im5iu6ju.CalendarEventOccurrenceProtocolVersion.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ivs4ir3j.CalendarEventOccurrenceQuery?>()) {
      return (data != null
              ? _ivs4ir3j.CalendarEventOccurrenceQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipbrznp8.CalendarEventOrigin?>()) {
      return (data != null
              ? _ipbrznp8.CalendarEventOrigin.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iaayjmj1.CalendarEventPage?>()) {
      return (data != null ? _iaayjmj1.CalendarEventPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iblfo3t0.CalendarEventProtocolVersion?>()) {
      return (data != null
              ? _iblfo3t0.CalendarEventProtocolVersion.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i500bvo7.CalendarEventReceipt?>()) {
      return (data != null
              ? _i500bvo7.CalendarEventReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqxs44bf.CalendarEventRecurrence?>()) {
      return (data != null
              ? _iqxs44bf.CalendarEventRecurrence.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ii1x02jx.CalendarEventReplaceReceipt?>()) {
      return (data != null
              ? _ii1x02jx.CalendarEventReplaceReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikx66n5r.CalendarEventReplaceRequest?>()) {
      return (data != null
              ? _ikx66n5r.CalendarEventReplaceRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipzyec4h.CalendarEventReplaceResult?>()) {
      return (data != null
              ? _ipzyec4h.CalendarEventReplaceResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iiajf89w.CalendarEventResourceGroup?>()) {
      return (data != null
              ? _iiajf89w.CalendarEventResourceGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iovyzq1q.CalendarEventRule?>()) {
      return (data != null ? _iovyzq1q.CalendarEventRule.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq1kxi25.CalendarEventSingleOverride?>()) {
      return (data != null
              ? _iq1kxi25.CalendarEventSingleOverride.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ivzxk9bc.CalendarEventStatus?>()) {
      return (data != null
              ? _ivzxk9bc.CalendarEventStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3kbbl30.CalendarEventStatusRequest?>()) {
      return (data != null
              ? _i3kbbl30.CalendarEventStatusRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iswwug34.CalendarEventTextMetadataRequest?>()) {
      return (data != null
              ? _iswwug34.CalendarEventTextMetadataRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isfojy12.CalendarEventTextParameters?>()) {
      return (data != null
              ? _isfojy12.CalendarEventTextParameters.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idbnuf6y.CalendarEventTimeKind?>()) {
      return (data != null
              ? _idbnuf6y.CalendarEventTimeKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ieswiaty.CalendarEventTiming?>()) {
      return (data != null
              ? _ieswiaty.CalendarEventTiming.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijijze99.CalendarEventTimingOverrides?>()) {
      return (data != null
              ? _ijijze99.CalendarEventTimingOverrides.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwjkdwy7.CalendarEventTransparency?>()) {
      return (data != null
              ? _iwjkdwy7.CalendarEventTransparency.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3ofr0ug.CalendarEventUpdateRequest?>()) {
      return (data != null
              ? _i3ofr0ug.CalendarEventUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqr733fy.CalendarEventView?>()) {
      return (data != null ? _iqr733fy.CalendarEventView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ioicq9ju.CalendarException?>()) {
      return (data != null ? _ioicq9ju.CalendarException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7h2f30k.CalendarFailureCode?>()) {
      return (data != null
              ? _i7h2f30k.CalendarFailureCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i73hgz1s.CalendarFieldGroup?>()) {
      return (data != null ? _i73hgz1s.CalendarFieldGroup.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9q3ycvj.CalendarFreeBusyCommandReceipt?>()) {
      return (data != null
              ? _i9q3ycvj.CalendarFreeBusyCommandReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ia3n9q23.CalendarFreeBusyCoverage?>()) {
      return (data != null
              ? _ia3n9q23.CalendarFreeBusyCoverage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iic8trbt.CalendarFreeBusyDeliveryPage?>()) {
      return (data != null
              ? _iic8trbt.CalendarFreeBusyDeliveryPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4xvuj0s.CalendarFreeBusyDeliveryView?>()) {
      return (data != null
              ? _i4xvuj0s.CalendarFreeBusyDeliveryView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iuvx5swm.CalendarFreeBusyIngressReceipt?>()) {
      return (data != null
              ? _iuvx5swm.CalendarFreeBusyIngressReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izms466b.CalendarFreeBusyKind?>()) {
      return (data != null
              ? _izms466b.CalendarFreeBusyKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ix45g82h.CalendarFreeBusyMessagePage?>()) {
      return (data != null
              ? _ix45g82h.CalendarFreeBusyMessagePage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iu6vjwqv.CalendarFreeBusyMessageView?>()) {
      return (data != null
              ? _iu6vjwqv.CalendarFreeBusyMessageView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixc6x69o.CalendarFreeBusyOutgoingPage?>()) {
      return (data != null
              ? _ixc6x69o.CalendarFreeBusyOutgoingPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ilawc3ua.CalendarFreeBusyOutgoingView?>()) {
      return (data != null
              ? _ilawc3ua.CalendarFreeBusyOutgoingView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i82zcrxb.CalendarFreeBusyPeriod?>()) {
      return (data != null
              ? _i82zcrxb.CalendarFreeBusyPeriod.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i519q1rj.CalendarFreeBusyPublishRequest?>()) {
      return (data != null
              ? _i519q1rj.CalendarFreeBusyPublishRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idid5g6i.CalendarFreeBusyQuery?>()) {
      return (data != null
              ? _idid5g6i.CalendarFreeBusyQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iudtc3li.CalendarFreeBusyReplyRequest?>()) {
      return (data != null
              ? _iudtc3li.CalendarFreeBusyReplyRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3b615hg.CalendarFreeBusyView?>()) {
      return (data != null
              ? _i3b615hg.CalendarFreeBusyView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_igf45b52.CalendarImageLink?>()) {
      return (data != null ? _igf45b52.CalendarImageLink.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iw4tkvp1.CalendarIncomingPublicationAddRequest?>()) {
      return (data != null
              ? _iw4tkvp1.CalendarIncomingPublicationAddRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_iwx57dr8.CalendarIncomingPublicationApplyRequest?>()) {
      return (data != null
              ? _iwx57dr8.CalendarIncomingPublicationApplyRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_iuuwg5p1.CalendarIncomingPublicationBundleLinkView?>()) {
      return (data != null
              ? _iuuwg5p1.CalendarIncomingPublicationBundleLinkView.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc
            .getType<
              _i643jity.CalendarIncomingPublicationBundleSourceView?
            >()) {
      return (data != null
              ? _i643jity.CalendarIncomingPublicationBundleSourceView.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_i81webjm.CalendarIncomingPublicationCommandReceipt?>()) {
      return (data != null
              ? _i81webjm.CalendarIncomingPublicationCommandReceipt.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc
            .getType<
              _ifx9uy7a.CalendarIncomingPublicationComponentVersion?
            >()) {
      return (data != null
              ? _ifx9uy7a.CalendarIncomingPublicationComponentVersion.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_i6qpukro.CalendarIncomingPublicationIngressReceipt?>()) {
      return (data != null
              ? _i6qpukro.CalendarIncomingPublicationIngressReceipt.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _isc.getType<_ing1vpo7.CalendarIncomingPublicationKind?>()) {
      return (data != null
              ? _ing1vpo7.CalendarIncomingPublicationKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iojcncoe.CalendarIncomingPublicationLinkView?>()) {
      return (data != null
              ? _iojcncoe.CalendarIncomingPublicationLinkView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ireg3hht.CalendarIncomingPublicationOutcome?>()) {
      return (data != null
              ? _ireg3hht.CalendarIncomingPublicationOutcome.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipev9cub.CalendarIncomingPublicationPage?>()) {
      return (data != null
              ? _ipev9cub.CalendarIncomingPublicationPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_img1js07.CalendarIncomingPublicationQuery?>()) {
      return (data != null
              ? _img1js07.CalendarIncomingPublicationQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikrc1px6.CalendarIncomingPublicationSourceView?>()) {
      return (data != null
              ? _ikrc1px6.CalendarIncomingPublicationSourceView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2n6sv2t.CalendarIncomingPublicationView?>()) {
      return (data != null
              ? _i2n6sv2t.CalendarIncomingPublicationView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ie5yqb7g.CalendarInvitationAddApplyReceipt?>()) {
      return (data != null
              ? _ie5yqb7g.CalendarInvitationAddApplyReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ithhp3sm.CalendarInvitationAddCommand?>()) {
      return (data != null
              ? _ithhp3sm.CalendarInvitationAddCommand.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9qreb95.CalendarInvitationAddIngressReceipt?>()) {
      return (data != null
              ? _i9qreb95.CalendarInvitationAddIngressReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ioif1psv.CalendarInvitationAddView?>()) {
      return (data != null
              ? _ioif1psv.CalendarInvitationAddView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ib1s0vrr.CalendarInvitationAdoptionReceipt?>()) {
      return (data != null
              ? _ib1s0vrr.CalendarInvitationAdoptionReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imimov8l.CalendarInvitationAdoptionRequest?>()) {
      return (data != null
              ? _imimov8l.CalendarInvitationAdoptionRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8svxjh1.CalendarInvitationApplicationView?>()) {
      return (data != null
              ? _i8svxjh1.CalendarInvitationApplicationView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ic2yh4ry.CalendarInvitationApplyReceipt?>()) {
      return (data != null
              ? _ic2yh4ry.CalendarInvitationApplyReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iivrx0vm.CalendarInvitationApplyRequest?>()) {
      return (data != null
              ? _iivrx0vm.CalendarInvitationApplyRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_idg5aw79.CalendarInvitationBundleApplicationView?>()) {
      return (data != null
              ? _idg5aw79.CalendarInvitationBundleApplicationView.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_iu3tvjvj.CalendarInvitationBundleComponentVersion?>()) {
      return (data != null
              ? _iu3tvjvj.CalendarInvitationBundleComponentVersion.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc
            .getType<
              _iwp546an.CalendarInvitationBundleOccurrenceResponseRequest?
            >()) {
      return (data != null
              ? _iwp546an
                    .CalendarInvitationBundleOccurrenceResponseRequest.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc
            .getType<
              _inbjcy2u.CalendarInvitationBundleOccurrenceResponseView?
            >()) {
      return (data != null
              ? _inbjcy2u
                    .CalendarInvitationBundleOccurrenceResponseView.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _isc.getType<_iwcng7rp.CalendarInvitationDocument?>()) {
      return (data != null
              ? _iwcng7rp.CalendarInvitationDocument.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc
            .getType<
              _i15b7t0e.CalendarInvitationOccurrenceApplicationView?
            >()) {
      return (data != null
              ? _i15b7t0e.CalendarInvitationOccurrenceApplicationView.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_iyajy5op.CalendarInvitationOccurrenceApplyReceipt?>()) {
      return (data != null
              ? _iyajy5op.CalendarInvitationOccurrenceApplyReceipt.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_ioottw62.CalendarInvitationOccurrenceApplyRequest?>()) {
      return (data != null
              ? _ioottw62.CalendarInvitationOccurrenceApplyRequest.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _isc.getType<_i98zwsq8.CalendarInvitationOutcome?>()) {
      return (data != null
              ? _i98zwsq8.CalendarInvitationOutcome.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iy372k0z.CalendarInvitationReceipt?>()) {
      return (data != null
              ? _iy372k0z.CalendarInvitationReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc
            .getType<
              _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest?
            >()) {
      return (data != null
              ? _in08foqc
                    .CalendarInvitationRecurringOccurrenceResponseRequest.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc
            .getType<
              _i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView?
            >()) {
      return (data != null
              ? _i1w0hlab
                    .CalendarInvitationRecurringOccurrenceResponseView.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_ip5pithb.CalendarInvitationResponseActivityView?>()) {
      return (data != null
              ? _ip5pithb.CalendarInvitationResponseActivityView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_il64jj9v.CalendarInvitationResponseChoice?>()) {
      return (data != null
              ? _il64jj9v.CalendarInvitationResponseChoice.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_iw51ozry.CalendarInvitationResponseDeliveryState?>()) {
      return (data != null
              ? _iw51ozry.CalendarInvitationResponseDeliveryState.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ig6twu0d.CalendarInvitationResponseReceipt?>()) {
      return (data != null
              ? _ig6twu0d.CalendarInvitationResponseReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iw3qnr12.CalendarInvitationResponseRequest?>()) {
      return (data != null
              ? _iw3qnr12.CalendarInvitationResponseRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irmbkh1p.CalendarInvitationResponseView?>()) {
      return (data != null
              ? _irmbkh1p.CalendarInvitationResponseView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ilccsff7.CalendarInvitationSourceKind?>()) {
      return (data != null
              ? _ilccsff7.CalendarInvitationSourceKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itix6re9.CalendarInvitationSourceView?>()) {
      return (data != null
              ? _itix6re9.CalendarInvitationSourceView.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_imk05b8r.CalendarInvitationSuffixResponsePreview?>()) {
      return (data != null
              ? _imk05b8r.CalendarInvitationSuffixResponsePreview.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_ie21cgh4.CalendarInvitationSuffixResponseReceipt?>()) {
      return (data != null
              ? _ie21cgh4.CalendarInvitationSuffixResponseReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_ihpz9x52.CalendarInvitationSuffixResponseRequest?>()) {
      return (data != null
              ? _ihpz9x52.CalendarInvitationSuffixResponseRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_i3lxyy4g.CalendarInvitationSuffixResponseTarget?>()) {
      return (data != null
              ? _i3lxyy4g.CalendarInvitationSuffixResponseTarget.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifs5c7mj.CalendarInvitationView?>()) {
      return (data != null
              ? _ifs5c7mj.CalendarInvitationView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3iolgr8.CalendarItemCategoryGroup?>()) {
      return (data != null
              ? _i3iolgr8.CalendarItemCategoryGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itx19m90.CalendarItemComment?>()) {
      return (data != null
              ? _itx19m90.CalendarItemComment.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i12tuyl5.CalendarItemTextMetadataField?>()) {
      return (data != null
              ? _i12tuyl5.CalendarItemTextMetadataField.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikwi9ryb.CalendarItemTextMetadataPatch?>()) {
      return (data != null
              ? _ikwi9ryb.CalendarItemTextMetadataPatch.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i759fw3a.CalendarMetadataUpdateRequest?>()) {
      return (data != null
              ? _i759fw3a.CalendarMetadataUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iq0eskk0.CalendarMutationReceipt?>()) {
      return (data != null
              ? _iq0eskk0.CalendarMutationReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itts4qyp.CalendarNoRuleFallback?>()) {
      return (data != null
              ? _itts4qyp.CalendarNoRuleFallback.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_icp3yxak.CalendarOrganizerAddCommand?>()) {
      return (data != null
              ? _icp3yxak.CalendarOrganizerAddCommand.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_im1gkwhx.CalendarOrganizerAddReceipt?>()) {
      return (data != null
              ? _im1gkwhx.CalendarOrganizerAddReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_im0hjcv7.CalendarOrganizerAddStatus?>()) {
      return (data != null
              ? _im0hjcv7.CalendarOrganizerAddStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i0jfcg0j.CalendarPage?>()) {
      return (data != null ? _i0jfcg0j.CalendarPage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9m9yk5s.CalendarPresentationUpdateRequest?>()) {
      return (data != null
              ? _i9m9yk5s.CalendarPresentationUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyrimg3m.CalendarProtocolIdentity?>()) {
      return (data != null
              ? _iyrimg3m.CalendarProtocolIdentity.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itchuj1l.CalendarProtocolMetadata?>()) {
      return (data != null
              ? _itchuj1l.CalendarProtocolMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyawor89.CalendarProtocolMetadataUpdateRequest?>()) {
      return (data != null
              ? _iyawor89.CalendarProtocolMetadataUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifsfk5xq.CalendarRefreshHint?>()) {
      return (data != null
              ? _ifsfk5xq.CalendarRefreshHint.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ij9vpzf6.CalendarRefreshPage?>()) {
      return (data != null
              ? _ij9vpzf6.CalendarRefreshPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikhx3d3p.CalendarRefreshResendCommand?>()) {
      return (data != null
              ? _ikhx3d3p.CalendarRefreshResendCommand.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibfxx8fm.CalendarRefreshResendReceipt?>()) {
      return (data != null
              ? _ibfxx8fm.CalendarRefreshResendReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i34hhk2q.CalendarRefreshView?>()) {
      return (data != null
              ? _i34hhk2q.CalendarRefreshView.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_itopoldj.CalendarSchedulingAttendeeResponseView?>()) {
      return (data != null
              ? _itopoldj.CalendarSchedulingAttendeeResponseView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_igxtgzw0.CalendarSchedulingBindingPurpose?>()) {
      return (data != null
              ? _igxtgzw0.CalendarSchedulingBindingPurpose.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4uu6f5m.CalendarSchedulingCancelRequest?>()) {
      return (data != null
              ? _i4uu6f5m.CalendarSchedulingCancelRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_it5jr5tm.CalendarSchedulingDeliveryState?>()) {
      return (data != null
              ? _it5jr5tm.CalendarSchedulingDeliveryState.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i63ky642.CalendarSchedulingDeliveryView?>()) {
      return (data != null
              ? _i63ky642.CalendarSchedulingDeliveryView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihsj0hhk.CalendarSchedulingFutureCancelRequest?>()) {
      return (data != null
              ? _ihsj0hhk.CalendarSchedulingFutureCancelRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_irhn2ly4.CalendarSchedulingFutureRestoreRequest?>()) {
      return (data != null
              ? _irhn2ly4.CalendarSchedulingFutureRestoreRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_i8yevrne.CalendarSchedulingInstanceResponsesView?>()) {
      return (data != null
              ? _i8yevrne.CalendarSchedulingInstanceResponsesView.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_ia8x0otq.CalendarSchedulingOccurrenceCancelRequest?>()) {
      return (data != null
              ? _ia8x0otq.CalendarSchedulingOccurrenceCancelRequest.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_io2t7cny.CalendarSchedulingOccurrenceRestoreRequest?>()) {
      return (data != null
              ? _io2t7cny.CalendarSchedulingOccurrenceRestoreRequest.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _isc.getType<_iot0xi24.CalendarSchedulingParticipation?>()) {
      return (data != null
              ? _iot0xi24.CalendarSchedulingParticipation.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_il38fbb4.CalendarSchedulingPublicationKind?>()) {
      return (data != null
              ? _il38fbb4.CalendarSchedulingPublicationKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izftntkw.CalendarSchedulingReceipt?>()) {
      return (data != null
              ? _izftntkw.CalendarSchedulingReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iv2f51nm.CalendarSchedulingReopenRequest?>()) {
      return (data != null
              ? _iv2f51nm.CalendarSchedulingReopenRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqen8jmy.CalendarSchedulingReplyDocument?>()) {
      return (data != null
              ? _iqen8jmy.CalendarSchedulingReplyDocument.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikqvfn4d.CalendarSchedulingReplyOutcome?>()) {
      return (data != null
              ? _ikqvfn4d.CalendarSchedulingReplyOutcome.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwdevo6h.CalendarSchedulingReplyReceipt?>()) {
      return (data != null
              ? _iwdevo6h.CalendarSchedulingReplyReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2peuvqu.CalendarSchedulingReplySourceView?>()) {
      return (data != null
              ? _i2peuvqu.CalendarSchedulingReplySourceView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixbxcx0r.CalendarSchedulingResponsesView?>()) {
      return (data != null
              ? _ixbxcx0r.CalendarSchedulingResponsesView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_icabxeyo.CalendarSchedulingSaveRequest?>()) {
      return (data != null
              ? _icabxeyo.CalendarSchedulingSaveRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_is73suzs.CalendarSchedulingView?>()) {
      return (data != null
              ? _is73suzs.CalendarSchedulingView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i66us6t1.CalendarSettingsUpdateRequest?>()) {
      return (data != null
              ? _i66us6t1.CalendarSettingsUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i98lzah5.CalendarSourceAdoptionRequest?>()) {
      return (data != null
              ? _i98lzah5.CalendarSourceAdoptionRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i41idnki.CalendarSubjectAction?>()) {
      return (data != null
              ? _i41idnki.CalendarSubjectAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imo3vsmf.CalendarSubjectAvailability?>()) {
      return (data != null
              ? _imo3vsmf.CalendarSubjectAvailability.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iuzjb8ji.CalendarSubjectChangeRequest?>()) {
      return (data != null
              ? _iuzjb8ji.CalendarSubjectChangeRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3eqorm2.CalendarSubjectFreeBusyExportRequest?>()) {
      return (data != null
              ? _i3eqorm2.CalendarSubjectFreeBusyExportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i63u4lba.CalendarSubjectFreeBusyPublishRequest?>()) {
      return (data != null
              ? _i63u4lba.CalendarSubjectFreeBusyPublishRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ir7mv910.CalendarSubjectView?>()) {
      return (data != null
              ? _ir7mv910.CalendarSubjectView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixppc388.CalendarSupplementalMetadata?>()) {
      return (data != null
              ? _ixppc388.CalendarSupplementalMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _isc.getType<_iqx8dg15.CalendarSupplementalMetadataUpdateRequest?>()) {
      return (data != null
              ? _iqx8dg15.CalendarSupplementalMetadataUpdateRequest.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _isc.getType<_ih5e3u6u.CalendarTaskAssignee?>()) {
      return (data != null
              ? _ih5e3u6u.CalendarTaskAssignee.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipa1soge.CalendarTaskAssignmentsRequest?>()) {
      return (data != null
              ? _ipa1soge.CalendarTaskAssignmentsRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_if7nbvl8.CalendarTaskContent?>()) {
      return (data != null
              ? _if7nbvl8.CalendarTaskContent.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihwe765g.CalendarTaskContentAction?>()) {
      return (data != null
              ? _ihwe765g.CalendarTaskContentAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i496rta0.CalendarTaskContentField?>()) {
      return (data != null
              ? _i496rta0.CalendarTaskContentField.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iipxdkwq.CalendarTaskCreateRequest?>()) {
      return (data != null
              ? _iipxdkwq.CalendarTaskCreateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i10340hl.CalendarTaskExportRequest?>()) {
      return (data != null
              ? _i10340hl.CalendarTaskExportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i71mi7ri.CalendarTaskExportSelection?>()) {
      return (data != null
              ? _i71mi7ri.CalendarTaskExportSelection.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isemqyyv.CalendarTaskFieldGroup?>()) {
      return (data != null
              ? _isemqyyv.CalendarTaskFieldGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ingny0ca.CalendarTaskFutureContentAction?>()) {
      return (data != null
              ? _ingny0ca.CalendarTaskFutureContentAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isfmshlq.CalendarTaskFutureContentAnchor?>()) {
      return (data != null
              ? _isfmshlq.CalendarTaskFutureContentAnchor.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3tz21th.CalendarTaskFutureContentChange?>()) {
      return (data != null
              ? _i3tz21th.CalendarTaskFutureContentChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7nc78ed.CalendarTaskFutureContentRequest?>()) {
      return (data != null
              ? _i7nc78ed.CalendarTaskFutureContentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ia1d47u3.CalendarTaskFutureContentRules?>()) {
      return (data != null
              ? _ia1d47u3.CalendarTaskFutureContentRules.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idhalyap.CalendarTaskHistoryEntry?>()) {
      return (data != null
              ? _idhalyap.CalendarTaskHistoryEntry.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibsdsx6x.CalendarTaskHistoryPage?>()) {
      return (data != null
              ? _ibsdsx6x.CalendarTaskHistoryPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i1vdb6de.CalendarTaskHistoryQuery?>()) {
      return (data != null
              ? _i1vdb6de.CalendarTaskHistoryQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isw8fcv3.CalendarTaskImportRequest?>()) {
      return (data != null
              ? _isw8fcv3.CalendarTaskImportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izrxa9vy.CalendarTaskImportResult?>()) {
      return (data != null
              ? _izrxa9vy.CalendarTaskImportResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isgg83d3.CalendarTaskOccurrence?>()) {
      return (data != null
              ? _isgg83d3.CalendarTaskOccurrence.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irmu5f0n.CalendarTaskOccurrenceContent?>()) {
      return (data != null
              ? _irmu5f0n.CalendarTaskOccurrenceContent.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isfljanw.CalendarTaskOccurrenceContentChange?>()) {
      return (data != null
              ? _isfljanw.CalendarTaskOccurrenceContentChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iw338tmt.CalendarTaskOccurrenceContentRequest?>()) {
      return (data != null
              ? _iw338tmt.CalendarTaskOccurrenceContentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9bpqwwt.CalendarTaskOccurrenceCutoffRequest?>()) {
      return (data != null
              ? _i9bpqwwt.CalendarTaskOccurrenceCutoffRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_id9j5e7y.CalendarTaskOccurrencePreview?>()) {
      return (data != null
              ? _id9j5e7y.CalendarTaskOccurrencePreview.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irw24ank.CalendarTaskOccurrenceProgressRequest?>()) {
      return (data != null
              ? _irw24ank.CalendarTaskOccurrenceProgressRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixy579wj.CalendarTaskOccurrenceQuery?>()) {
      return (data != null
              ? _ixy579wj.CalendarTaskOccurrenceQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ii9v7kdj.CalendarTaskOccurrenceTimingRequest?>()) {
      return (data != null
              ? _ii9v7kdj.CalendarTaskOccurrenceTimingRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i276ujfk.CalendarTaskPage?>()) {
      return (data != null ? _i276ujfk.CalendarTaskPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikcsq95s.CalendarTaskProgress?>()) {
      return (data != null
              ? _ikcsq95s.CalendarTaskProgress.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6s7yrua.CalendarTaskProgressAction?>()) {
      return (data != null
              ? _i6s7yrua.CalendarTaskProgressAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_in6zlsph.CalendarTaskProgressRequest?>()) {
      return (data != null
              ? _in6zlsph.CalendarTaskProgressRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iz9t6x1i.CalendarTaskProtocolVersion?>()) {
      return (data != null
              ? _iz9t6x1i.CalendarTaskProtocolVersion.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_im9usybn.CalendarTaskReceipt?>()) {
      return (data != null
              ? _im9usybn.CalendarTaskReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ib5z6spp.CalendarTaskReplaceReceipt?>()) {
      return (data != null
              ? _ib5z6spp.CalendarTaskReplaceReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibpx2vjc.CalendarTaskReplaceRequest?>()) {
      return (data != null
              ? _ibpx2vjc.CalendarTaskReplaceRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyf2qeht.CalendarTaskReplaceResult?>()) {
      return (data != null
              ? _iyf2qeht.CalendarTaskReplaceResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iiahrdev.CalendarTaskStatus?>()) {
      return (data != null ? _iiahrdev.CalendarTaskStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_it8lhctx.CalendarTaskTextMetadataRequest?>()) {
      return (data != null
              ? _it8lhctx.CalendarTaskTextMetadataRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijhc2xsq.CalendarTaskTimeKind?>()) {
      return (data != null
              ? _ijhc2xsq.CalendarTaskTimeKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9h8y8lg.CalendarTaskTiming?>()) {
      return (data != null ? _i9h8y8lg.CalendarTaskTiming.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_in7cuxyg.CalendarTaskUpdateRequest?>()) {
      return (data != null
              ? _in7cuxyg.CalendarTaskUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ii3yrr21.CalendarTaskView?>()) {
      return (data != null ? _ii3yrr21.CalendarTaskView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iffxqqc7.CalendarTextParameters?>()) {
      return (data != null
              ? _iffxqqc7.CalendarTextParameters.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itcy22f3.CalendarTextVariant?>()) {
      return (data != null
              ? _itcy22f3.CalendarTextVariant.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ivspd2q7.CalendarView?>()) {
      return (data != null ? _ivspd2q7.CalendarView.fromJson(data) : null) as T;
    }
    if (t == List<_i7xuciin.CalendarAlarmFiringView>) {
      return (data as List)
              .map((e) => deserialize<_i7xuciin.CalendarAlarmFiringView>(e))
              .toList()
          as T;
    }
    if (t == List<_ixqjnkie.CalendarAlarmActionView>) {
      return (data as List)
              .map((e) => deserialize<_ixqjnkie.CalendarAlarmActionView>(e))
              .toList()
          as T;
    }
    if (t == List<_irif99jb.CalendarAlarmDefinition>) {
      return (data as List)
              .map((e) => deserialize<_irif99jb.CalendarAlarmDefinition>(e))
              .toList()
          as T;
    }
    if (t == List<_ig0y3sua.CalendarAttendeeCounterView>) {
      return (data as List)
              .map((e) => deserialize<_ig0y3sua.CalendarAttendeeCounterView>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i8tf9h36.CalendarAvailabilityOpening>) {
      return (data as List)
              .map((e) => deserialize<_i8tf9h36.CalendarAvailabilityOpening>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_ip5gybl4.CalendarAvailabilityExtension>) {
      return (data as List)
              .map(
                (e) => deserialize<_ip5gybl4.CalendarAvailabilityExtension>(e),
              )
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_ip5gybl4.CalendarAvailabilityExtension>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<_ip5gybl4.CalendarAvailabilityExtension>(
                            e,
                          ),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_iywbqexh.CalendarAvailabilityCategoryGroup>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_iywbqexh.CalendarAvailabilityCategoryGroup>(e),
              )
              .toList()
          as T;
    }
    if (t ==
        _isc.getType<List<_iywbqexh.CalendarAvailabilityCategoryGroup>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<
                            _iywbqexh.CalendarAvailabilityCategoryGroup
                          >(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_itw42wa3.CalendarAvailabilityText>) {
      return (data as List)
              .map((e) => deserialize<_itw42wa3.CalendarAvailabilityText>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_itw42wa3.CalendarAvailabilityText>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) => deserialize<_itw42wa3.CalendarAvailabilityText>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_incs3y0d.CalendarAvailabilityExportSelection>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_incs3y0d.CalendarAvailabilityExportSelection>(
                      e,
                    ),
              )
              .toList()
          as T;
    }
    if (t == List<_is1luycx.CalendarAvailabilityReceipt>) {
      return (data as List)
              .map((e) => deserialize<_is1luycx.CalendarAvailabilityReceipt>(e))
              .toList()
          as T;
    }
    if (t == List<_isyqnyev.CalendarEventOccurrence>) {
      return (data as List)
              .map((e) => deserialize<_isyqnyev.CalendarEventOccurrence>(e))
              .toList()
          as T;
    }
    if (t == List<_ieswiaty.CalendarEventTiming>) {
      return (data as List)
              .map((e) => deserialize<_ieswiaty.CalendarEventTiming>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_ieswiaty.CalendarEventTiming>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ieswiaty.CalendarEventTiming>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i33h9mr5.CalendarAvailabilityOverrideProtocolState>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<
                      _i33h9mr5.CalendarAvailabilityOverrideProtocolState
                    >(e),
              )
              .toList()
          as T;
    }
    if (t ==
        _isc
            .getType<
              List<_i33h9mr5.CalendarAvailabilityOverrideProtocolState>?
            >()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<
                            _i33h9mr5.CalendarAvailabilityOverrideProtocolState
                          >(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ix3hb3ib.CalendarAvailabilityOpeningProtocolState>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<
                      _ix3hb3ib.CalendarAvailabilityOpeningProtocolState
                    >(e),
              )
              .toList()
          as T;
    }
    if (t == List<_iiw2d6as.CalendarAvailabilityReplaceReceipt>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_iiw2d6as.CalendarAvailabilityReplaceReceipt>(
                      e,
                    ),
              )
              .toList()
          as T;
    }
    if (t == List<_iwbqbnec.CalendarAvailabilityTarget>) {
      return (data as List)
              .map((e) => deserialize<_iwbqbnec.CalendarAvailabilityTarget>(e))
              .toList()
          as T;
    }
    if (t == List<_imo3vsmf.CalendarSubjectAvailability>) {
      return (data as List)
              .map((e) => deserialize<_imo3vsmf.CalendarSubjectAvailability>(e))
              .toList()
          as T;
    }
    if (t == List<_i45h4t8f.CalendarAvailabilitySlot>) {
      return (data as List)
              .map((e) => deserialize<_i45h4t8f.CalendarAvailabilitySlot>(e))
              .toList()
          as T;
    }
    if (t == List<_iffxqqc7.CalendarTextParameters?>) {
      return (data as List)
              .map((e) => deserialize<_iffxqqc7.CalendarTextParameters?>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_iffxqqc7.CalendarTextParameters?>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) => deserialize<_iffxqqc7.CalendarTextParameters?>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_id5ke9r5.CalendarAvailabilityOpeningEdits>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_id5ke9r5.CalendarAvailabilityOpeningEdits>(e),
              )
              .toList()
          as T;
    }
    if (t ==
        _isc.getType<List<_id5ke9r5.CalendarAvailabilityOpeningEdits>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<
                            _id5ke9r5.CalendarAvailabilityOpeningEdits
                          >(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_iiajf89w.CalendarEventResourceGroup>) {
      return (data as List)
              .map((e) => deserialize<_iiajf89w.CalendarEventResourceGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_ijug927r.CalendarEventExportSelection>) {
      return (data as List)
              .map(
                (e) => deserialize<_ijug927r.CalendarEventExportSelection>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_iyqlyy5g.CalendarEventFutureContentChange>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_iyqlyy5g.CalendarEventFutureContentChange>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_i500bvo7.CalendarEventReceipt>) {
      return (data as List)
              .map((e) => deserialize<_i500bvo7.CalendarEventReceipt>(e))
              .toList()
          as T;
    }
    if (t == List<_iz0iq46x.CalendarEventFutureContentAnchor>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_iz0iq46x.CalendarEventFutureContentAnchor>(e),
              )
              .toList()
          as T;
    }
    if (t ==
        _isc.getType<List<_iz0iq46x.CalendarEventFutureContentAnchor>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<
                            _iz0iq46x.CalendarEventFutureContentAnchor
                          >(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_iikl1ga8.CalendarEventOccurrenceContentChange>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_iikl1ga8.CalendarEventOccurrenceContentChange>(
                      e,
                    ),
              )
              .toList()
          as T;
    }
    if (t == List<_iftiwkuj.CalendarEventFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_iftiwkuj.CalendarEventFieldGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_i6x6hm0f.CalendarEventOccurrenceListItem>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_i6x6hm0f.CalendarEventOccurrenceListItem>(e),
              )
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_iftiwkuj.CalendarEventFieldGroup>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) => deserialize<_iftiwkuj.CalendarEventFieldGroup>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_iqr733fy.CalendarEventView>) {
      return (data as List)
              .map((e) => deserialize<_iqr733fy.CalendarEventView>(e))
              .toList()
          as T;
    }
    if (t == List<_ii1x02jx.CalendarEventReplaceReceipt>) {
      return (data as List)
              .map((e) => deserialize<_ii1x02jx.CalendarEventReplaceReceipt>(e))
              .toList()
          as T;
    }
    if (t == List<_iq7751s4.CalendarEventByDay>) {
      return (data as List)
              .map((e) => deserialize<_iq7751s4.CalendarEventByDay>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_iq1kxi25.CalendarEventSingleOverride>) {
      return (data as List)
              .map((e) => deserialize<_iq1kxi25.CalendarEventSingleOverride>(e))
              .toList()
          as T;
    }
    if (t == List<_imbjv41e.CalendarEventFutureOverride>) {
      return (data as List)
              .map((e) => deserialize<_imbjv41e.CalendarEventFutureOverride>(e))
              .toList()
          as T;
    }
    if (t == List<_im5iu6ju.CalendarEventOccurrenceProtocolVersion>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<
                      _im5iu6ju.CalendarEventOccurrenceProtocolVersion
                    >(e),
              )
              .toList()
          as T;
    }
    if (t ==
        _isc
            .getType<
              List<_im5iu6ju.CalendarEventOccurrenceProtocolVersion>?
            >()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<
                            _im5iu6ju.CalendarEventOccurrenceProtocolVersion
                          >(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == _isc.getType<List<_iiajf89w.CalendarEventResourceGroup>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<_iiajf89w.CalendarEventResourceGroup>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i3iolgr8.CalendarItemCategoryGroup>) {
      return (data as List)
              .map((e) => deserialize<_i3iolgr8.CalendarItemCategoryGroup>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_i3iolgr8.CalendarItemCategoryGroup>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<_i3iolgr8.CalendarItemCategoryGroup>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_itx19m90.CalendarItemComment>) {
      return (data as List)
              .map((e) => deserialize<_itx19m90.CalendarItemComment>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_itx19m90.CalendarItemComment>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_itx19m90.CalendarItemComment>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_isc.UuidValue>) {
      return (data as List).map((e) => deserialize<_isc.UuidValue>(e)).toList()
          as T;
    }
    if (t == List<_i4xvuj0s.CalendarFreeBusyDeliveryView>) {
      return (data as List)
              .map(
                (e) => deserialize<_i4xvuj0s.CalendarFreeBusyDeliveryView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_iu6vjwqv.CalendarFreeBusyMessageView>) {
      return (data as List)
              .map((e) => deserialize<_iu6vjwqv.CalendarFreeBusyMessageView>(e))
              .toList()
          as T;
    }
    if (t == List<_ilawc3ua.CalendarFreeBusyOutgoingView>) {
      return (data as List)
              .map(
                (e) => deserialize<_ilawc3ua.CalendarFreeBusyOutgoingView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_i82zcrxb.CalendarFreeBusyPeriod>) {
      return (data as List)
              .map((e) => deserialize<_i82zcrxb.CalendarFreeBusyPeriod>(e))
              .toList()
          as T;
    }
    if (t == List<_ifx9uy7a.CalendarIncomingPublicationComponentVersion>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<
                      _ifx9uy7a.CalendarIncomingPublicationComponentVersion
                    >(e),
              )
              .toList()
          as T;
    }
    if (t ==
        _isc
            .getType<
              List<_ifx9uy7a.CalendarIncomingPublicationComponentVersion>?
            >()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<
                            _ifx9uy7a.CalendarIncomingPublicationComponentVersion
                          >(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i2n6sv2t.CalendarIncomingPublicationView>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_i2n6sv2t.CalendarIncomingPublicationView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_iu3tvjvj.CalendarInvitationBundleComponentVersion>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<
                      _iu3tvjvj.CalendarInvitationBundleComponentVersion
                    >(e),
              )
              .toList()
          as T;
    }
    if (t ==
        _isc
            .getType<
              List<_iu3tvjvj.CalendarInvitationBundleComponentVersion>?
            >()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<
                            _iu3tvjvj.CalendarInvitationBundleComponentVersion
                          >(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i3lxyy4g.CalendarInvitationSuffixResponseTarget>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<
                      _i3lxyy4g.CalendarInvitationSuffixResponseTarget
                    >(e),
              )
              .toList()
          as T;
    }
    if (t == List<_irmbkh1p.CalendarInvitationResponseView>) {
      return (data as List)
              .map(
                (e) => deserialize<_irmbkh1p.CalendarInvitationResponseView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_i12tuyl5.CalendarItemTextMetadataField>) {
      return (data as List)
              .map(
                (e) => deserialize<_i12tuyl5.CalendarItemTextMetadataField>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_i63ky642.CalendarSchedulingDeliveryView>) {
      return (data as List)
              .map(
                (e) => deserialize<_i63ky642.CalendarSchedulingDeliveryView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_ivspd2q7.CalendarView>) {
      return (data as List)
              .map((e) => deserialize<_ivspd2q7.CalendarView>(e))
              .toList()
          as T;
    }
    if (t == List<_itcy22f3.CalendarTextVariant>) {
      return (data as List)
              .map((e) => deserialize<_itcy22f3.CalendarTextVariant>(e))
              .toList()
          as T;
    }
    if (t == List<_i34hhk2q.CalendarRefreshView>) {
      return (data as List)
              .map((e) => deserialize<_i34hhk2q.CalendarRefreshView>(e))
              .toList()
          as T;
    }
    if (t == List<_itopoldj.CalendarSchedulingAttendeeResponseView>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<
                      _itopoldj.CalendarSchedulingAttendeeResponseView
                    >(e),
              )
              .toList()
          as T;
    }
    if (t == List<_icnza73c.CalendarCategory>) {
      return (data as List)
              .map((e) => deserialize<_icnza73c.CalendarCategory>(e))
              .toList()
          as T;
    }
    if (t == List<_igf45b52.CalendarImageLink>) {
      return (data as List)
              .map((e) => deserialize<_igf45b52.CalendarImageLink>(e))
              .toList()
          as T;
    }
    if (t == List<_ih5e3u6u.CalendarTaskAssignee>) {
      return (data as List)
              .map((e) => deserialize<_ih5e3u6u.CalendarTaskAssignee>(e))
              .toList()
          as T;
    }
    if (t == List<_i71mi7ri.CalendarTaskExportSelection>) {
      return (data as List)
              .map((e) => deserialize<_i71mi7ri.CalendarTaskExportSelection>(e))
              .toList()
          as T;
    }
    if (t == List<_i3tz21th.CalendarTaskFutureContentChange>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_i3tz21th.CalendarTaskFutureContentChange>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_idhalyap.CalendarTaskHistoryEntry>) {
      return (data as List)
              .map((e) => deserialize<_idhalyap.CalendarTaskHistoryEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_im9usybn.CalendarTaskReceipt>) {
      return (data as List)
              .map((e) => deserialize<_im9usybn.CalendarTaskReceipt>(e))
              .toList()
          as T;
    }
    if (t == List<_isfmshlq.CalendarTaskFutureContentAnchor>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_isfmshlq.CalendarTaskFutureContentAnchor>(e),
              )
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_isfmshlq.CalendarTaskFutureContentAnchor>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<
                            _isfmshlq.CalendarTaskFutureContentAnchor
                          >(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_isfljanw.CalendarTaskOccurrenceContentChange>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_isfljanw.CalendarTaskOccurrenceContentChange>(
                      e,
                    ),
              )
              .toList()
          as T;
    }
    if (t == List<_isemqyyv.CalendarTaskFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_isemqyyv.CalendarTaskFieldGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_isgg83d3.CalendarTaskOccurrence>) {
      return (data as List)
              .map((e) => deserialize<_isgg83d3.CalendarTaskOccurrence>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_isemqyyv.CalendarTaskFieldGroup>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) => deserialize<_isemqyyv.CalendarTaskFieldGroup>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ii3yrr21.CalendarTaskView>) {
      return (data as List)
              .map((e) => deserialize<_ii3yrr21.CalendarTaskView>(e))
              .toList()
          as T;
    }
    if (t == List<_ib5z6spp.CalendarTaskReplaceReceipt>) {
      return (data as List)
              .map((e) => deserialize<_ib5z6spp.CalendarTaskReplaceReceipt>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_ih5e3u6u.CalendarTaskAssignee>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ih5e3u6u.CalendarTaskAssignee>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i73hgz1s.CalendarFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_i73hgz1s.CalendarFieldGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_i39h9w7l.CalendarAlarmView>) {
      return (data as List)
              .map((e) => deserialize<_i39h9w7l.CalendarAlarmView>(e))
              .toList()
          as T;
    }
    if (t == List<_imwdhk62.CalendarAvailabilityView>) {
      return (data as List)
              .map((e) => deserialize<_imwdhk62.CalendarAvailabilityView>(e))
              .toList()
          as T;
    }
    if (t == List<_ioi1smgh.CalendarFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_ioi1smgh.CalendarFieldGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_iad1u4rm.CalendarSubjectView>) {
      return (data as List)
              .map((e) => deserialize<_iad1u4rm.CalendarSubjectView>(e))
              .toList()
          as T;
    }
    if (t == List<_ibmpwk5c.CalendarSchedulingReplySourceView>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_ibmpwk5c.CalendarSchedulingReplySourceView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_iun1f108.CalendarEventCounterView>) {
      return (data as List)
              .map((e) => deserialize<_iun1f108.CalendarEventCounterView>(e))
              .toList()
          as T;
    }
    if (t == List<_icxx5h8a.CalendarEventFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_icxx5h8a.CalendarEventFieldGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_i1z0rztl.CalendarInvitationAddView>) {
      return (data as List)
              .map((e) => deserialize<_i1z0rztl.CalendarInvitationAddView>(e))
              .toList()
          as T;
    }
    if (t == List<_igeeqe4z.CalendarInvitationView>) {
      return (data as List)
              .map((e) => deserialize<_igeeqe4z.CalendarInvitationView>(e))
              .toList()
          as T;
    }
    if (t == List<_i7zq6sue.CalendarInvitationSourceView>) {
      return (data as List)
              .map(
                (e) => deserialize<_i7zq6sue.CalendarInvitationSourceView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_ihlye3x3.CalendarInvitationResponseActivityView>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<
                      _ihlye3x3.CalendarInvitationResponseActivityView
                    >(e),
              )
              .toList()
          as T;
    }
    if (t == List<_i6s1er1y.CalendarTaskFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_i6s1er1y.CalendarTaskFieldGroup>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ihv8htej.CalendarAlarmActionKind => 'CalendarAlarmActionKind',
      _ivvkdcds.CalendarAlarmActionRequest => 'CalendarAlarmActionRequest',
      _ixqjnkie.CalendarAlarmActionView => 'CalendarAlarmActionView',
      _ik5ajwd4.CalendarAlarmActivityKind => 'CalendarAlarmActivityKind',
      _iruhg2yq.CalendarAlarmActivityPage => 'CalendarAlarmActivityPage',
      _iv448ru6.CalendarAlarmAnchor => 'CalendarAlarmAnchor',
      _iu47syqa.CalendarAlarmCreateRequest => 'CalendarAlarmCreateRequest',
      _irif99jb.CalendarAlarmDefinition => 'CalendarAlarmDefinition',
      _i1qnv8jf.CalendarAlarmDuration => 'CalendarAlarmDuration',
      _i8okwxwj.CalendarAlarmFiringKind => 'CalendarAlarmFiringKind',
      _ihos0r46.CalendarAlarmFiringState => 'CalendarAlarmFiringState',
      _i7xuciin.CalendarAlarmFiringView => 'CalendarAlarmFiringView',
      _iiyuulin.CalendarAlarmParent => 'CalendarAlarmParent',
      _ig3zti62.CalendarAlarmParentKind => 'CalendarAlarmParentKind',
      _irtomk7p.CalendarAlarmPlanStatus => 'CalendarAlarmPlanStatus',
      _ig76ry9v.CalendarAlarmSourceTimings => 'CalendarAlarmSourceTimings',
      _im2lo7e9.CalendarAlarmUpdateRequest => 'CalendarAlarmUpdateRequest',
      _ie7u1nxa.CalendarAlarmView => 'CalendarAlarmView',
      _ivx59syk.CalendarAttendeeCounterCommand =>
        'CalendarAttendeeCounterCommand',
      _i7dxvddy.CalendarAttendeeCounterReview =>
        'CalendarAttendeeCounterReview',
      _ietlp4q9.CalendarAttendeeCounterSource =>
        'CalendarAttendeeCounterSource',
      _ig0y3sua.CalendarAttendeeCounterView => 'CalendarAttendeeCounterView',
      _id6m67f7.CalendarAttendeeRefreshCommand =>
        'CalendarAttendeeRefreshCommand',
      _iyptnwhe.CalendarAttendeeRefreshView => 'CalendarAttendeeRefreshView',
      _iywbqexh.CalendarAvailabilityCategoryGroup =>
        'CalendarAvailabilityCategoryGroup',
      _iucw7bzg.CalendarAvailabilityClass => 'CalendarAvailabilityClass',
      _ifxxil5c.CalendarAvailabilityContent => 'CalendarAvailabilityContent',
      _iwwk2w9d.CalendarAvailabilityCreateRequest =>
        'CalendarAvailabilityCreateRequest',
      _ipddbn84.CalendarAvailabilityExportRequest =>
        'CalendarAvailabilityExportRequest',
      _incs3y0d.CalendarAvailabilityExportSelection =>
        'CalendarAvailabilityExportSelection',
      _ip5gybl4.CalendarAvailabilityExtension =>
        'CalendarAvailabilityExtension',
      _i6rm14nf.CalendarAvailabilityImportRequest =>
        'CalendarAvailabilityImportRequest',
      _iyvmsn4t.CalendarAvailabilityImportResult =>
        'CalendarAvailabilityImportResult',
      _i7tpo82q.CalendarAvailabilityOccurrenceChange =>
        'CalendarAvailabilityOccurrenceChange',
      _inpm99jj.CalendarAvailabilityOccurrencePreview =>
        'CalendarAvailabilityOccurrencePreview',
      _iv6wf0pl.CalendarAvailabilityOccurrenceQuery =>
        'CalendarAvailabilityOccurrenceQuery',
      _i8tf9h36.CalendarAvailabilityOpening => 'CalendarAvailabilityOpening',
      _id5ke9r5.CalendarAvailabilityOpeningEdits =>
        'CalendarAvailabilityOpeningEdits',
      _ix3hb3ib.CalendarAvailabilityOpeningProtocolState =>
        'CalendarAvailabilityOpeningProtocolState',
      _i5oc0nlo.CalendarAvailabilityOrganizer =>
        'CalendarAvailabilityOrganizer',
      _i33h9mr5.CalendarAvailabilityOverrideProtocolState =>
        'CalendarAvailabilityOverrideProtocolState',
      _ib9yzivj.CalendarAvailabilityProtocolState =>
        'CalendarAvailabilityProtocolState',
      _is1luycx.CalendarAvailabilityReceipt => 'CalendarAvailabilityReceipt',
      _iiw2d6as.CalendarAvailabilityReplaceReceipt =>
        'CalendarAvailabilityReplaceReceipt',
      _ir631vai.CalendarAvailabilityReplaceRequest =>
        'CalendarAvailabilityReplaceRequest',
      _itahk50i.CalendarAvailabilityReplaceResult =>
        'CalendarAvailabilityReplaceResult',
      _iam4llos.CalendarAvailabilitySearchMode =>
        'CalendarAvailabilitySearchMode',
      _idixoqjq.CalendarAvailabilitySearchQuery =>
        'CalendarAvailabilitySearchQuery',
      _i99fx1rw.CalendarAvailabilitySearchView =>
        'CalendarAvailabilitySearchView',
      _i45h4t8f.CalendarAvailabilitySlot => 'CalendarAvailabilitySlot',
      _i15w6qdl.CalendarAvailabilitySourceMetadata =>
        'CalendarAvailabilitySourceMetadata',
      _iwbqbnec.CalendarAvailabilityTarget => 'CalendarAvailabilityTarget',
      _itw42wa3.CalendarAvailabilityText => 'CalendarAvailabilityText',
      _ipbm7ji7.CalendarAvailabilityTextParameters =>
        'CalendarAvailabilityTextParameters',
      _igv5u6jv.CalendarAvailabilityUpdateRequest =>
        'CalendarAvailabilityUpdateRequest',
      _izmf6fpk.CalendarAvailabilityView => 'CalendarAvailabilityView',
      _icnza73c.CalendarCategory => 'CalendarCategory',
      _i9j129by.CalendarCategoryFilter => 'CalendarCategoryFilter',
      _i8chn2wc.CalendarCreateRequest => 'CalendarCreateRequest',
      _iq7751s4.CalendarEventByDay => 'CalendarEventByDay',
      _i1bb5k1r.CalendarEventCivil => 'CalendarEventCivil',
      _id4cvk34.CalendarEventContent => 'CalendarEventContent',
      _ing6pwn6.CalendarEventContentAction => 'CalendarEventContentAction',
      _ipyf9yt3.CalendarEventContentField => 'CalendarEventContentField',
      _i35m1yx0.CalendarEventCounterDecision => 'CalendarEventCounterDecision',
      _imuicpsh.CalendarEventCounterDisposition =>
        'CalendarEventCounterDisposition',
      _i4ekuuhl.CalendarEventCounterReceipt => 'CalendarEventCounterReceipt',
      _i49wseus.CalendarEventCounterView => 'CalendarEventCounterView',
      _i0orp171.CalendarEventCreateRequest => 'CalendarEventCreateRequest',
      _i0bvx67a.CalendarEventDescriptiveMetadata =>
        'CalendarEventDescriptiveMetadata',
      _ibq0xtgn.CalendarEventDescriptiveRequest =>
        'CalendarEventDescriptiveRequest',
      _idn2i48l.CalendarEventDuration => 'CalendarEventDuration',
      _ifgpnp3a.CalendarEventExportRequest => 'CalendarEventExportRequest',
      _ijug927r.CalendarEventExportSelection => 'CalendarEventExportSelection',
      _iftiwkuj.CalendarEventFieldGroup => 'CalendarEventFieldGroup',
      _i2q54gr5.CalendarEventFrequency => 'CalendarEventFrequency',
      _i6xceo5e.CalendarEventFutureContentAction =>
        'CalendarEventFutureContentAction',
      _iz0iq46x.CalendarEventFutureContentAnchor =>
        'CalendarEventFutureContentAnchor',
      _iyqlyy5g.CalendarEventFutureContentChange =>
        'CalendarEventFutureContentChange',
      _i4qtofm1.CalendarEventFutureContentRequest =>
        'CalendarEventFutureContentRequest',
      _imbjv41e.CalendarEventFutureOverride => 'CalendarEventFutureOverride',
      _iloy79hd.CalendarEventGeographicPosition =>
        'CalendarEventGeographicPosition',
      _ixo47kyf.CalendarEventImportRequest => 'CalendarEventImportRequest',
      _iduchdjm.CalendarEventImportResult => 'CalendarEventImportResult',
      _isyqnyev.CalendarEventOccurrence => 'CalendarEventOccurrence',
      _icnciyzp.CalendarEventOccurrenceAction =>
        'CalendarEventOccurrenceAction',
      _i7imxrlz.CalendarEventOccurrenceChange =>
        'CalendarEventOccurrenceChange',
      _io4uvjqi.CalendarEventOccurrenceContent =>
        'CalendarEventOccurrenceContent',
      _iikl1ga8.CalendarEventOccurrenceContentChange =>
        'CalendarEventOccurrenceContentChange',
      _iaip8d0d.CalendarEventOccurrenceContentRequest =>
        'CalendarEventOccurrenceContentRequest',
      _i6x6hm0f.CalendarEventOccurrenceListItem =>
        'CalendarEventOccurrenceListItem',
      _iayv5gu3.CalendarEventOccurrenceListQuery =>
        'CalendarEventOccurrenceListQuery',
      _ifm4sinz.CalendarEventOccurrencePage => 'CalendarEventOccurrencePage',
      _i1a4s0rt.CalendarEventOccurrencePreview =>
        'CalendarEventOccurrencePreview',
      _im5iu6ju.CalendarEventOccurrenceProtocolVersion =>
        'CalendarEventOccurrenceProtocolVersion',
      _ivs4ir3j.CalendarEventOccurrenceQuery => 'CalendarEventOccurrenceQuery',
      _ipbrznp8.CalendarEventOrigin => 'CalendarEventOrigin',
      _iaayjmj1.CalendarEventPage => 'CalendarEventPage',
      _iblfo3t0.CalendarEventProtocolVersion => 'CalendarEventProtocolVersion',
      _i500bvo7.CalendarEventReceipt => 'CalendarEventReceipt',
      _iqxs44bf.CalendarEventRecurrence => 'CalendarEventRecurrence',
      _ii1x02jx.CalendarEventReplaceReceipt => 'CalendarEventReplaceReceipt',
      _ikx66n5r.CalendarEventReplaceRequest => 'CalendarEventReplaceRequest',
      _ipzyec4h.CalendarEventReplaceResult => 'CalendarEventReplaceResult',
      _iiajf89w.CalendarEventResourceGroup => 'CalendarEventResourceGroup',
      _iovyzq1q.CalendarEventRule => 'CalendarEventRule',
      _iq1kxi25.CalendarEventSingleOverride => 'CalendarEventSingleOverride',
      _ivzxk9bc.CalendarEventStatus => 'CalendarEventStatus',
      _i3kbbl30.CalendarEventStatusRequest => 'CalendarEventStatusRequest',
      _iswwug34.CalendarEventTextMetadataRequest =>
        'CalendarEventTextMetadataRequest',
      _isfojy12.CalendarEventTextParameters => 'CalendarEventTextParameters',
      _idbnuf6y.CalendarEventTimeKind => 'CalendarEventTimeKind',
      _ieswiaty.CalendarEventTiming => 'CalendarEventTiming',
      _ijijze99.CalendarEventTimingOverrides => 'CalendarEventTimingOverrides',
      _iwjkdwy7.CalendarEventTransparency => 'CalendarEventTransparency',
      _i3ofr0ug.CalendarEventUpdateRequest => 'CalendarEventUpdateRequest',
      _iqr733fy.CalendarEventView => 'CalendarEventView',
      _ioicq9ju.CalendarException => 'CalendarException',
      _i7h2f30k.CalendarFailureCode => 'CalendarFailureCode',
      _i73hgz1s.CalendarFieldGroup => 'CalendarFieldGroup',
      _i9q3ycvj.CalendarFreeBusyCommandReceipt =>
        'CalendarFreeBusyCommandReceipt',
      _ia3n9q23.CalendarFreeBusyCoverage => 'CalendarFreeBusyCoverage',
      _iic8trbt.CalendarFreeBusyDeliveryPage => 'CalendarFreeBusyDeliveryPage',
      _i4xvuj0s.CalendarFreeBusyDeliveryView => 'CalendarFreeBusyDeliveryView',
      _iuvx5swm.CalendarFreeBusyIngressReceipt =>
        'CalendarFreeBusyIngressReceipt',
      _izms466b.CalendarFreeBusyKind => 'CalendarFreeBusyKind',
      _ix45g82h.CalendarFreeBusyMessagePage => 'CalendarFreeBusyMessagePage',
      _iu6vjwqv.CalendarFreeBusyMessageView => 'CalendarFreeBusyMessageView',
      _ixc6x69o.CalendarFreeBusyOutgoingPage => 'CalendarFreeBusyOutgoingPage',
      _ilawc3ua.CalendarFreeBusyOutgoingView => 'CalendarFreeBusyOutgoingView',
      _i82zcrxb.CalendarFreeBusyPeriod => 'CalendarFreeBusyPeriod',
      _i519q1rj.CalendarFreeBusyPublishRequest =>
        'CalendarFreeBusyPublishRequest',
      _idid5g6i.CalendarFreeBusyQuery => 'CalendarFreeBusyQuery',
      _iudtc3li.CalendarFreeBusyReplyRequest => 'CalendarFreeBusyReplyRequest',
      _i3b615hg.CalendarFreeBusyView => 'CalendarFreeBusyView',
      _igf45b52.CalendarImageLink => 'CalendarImageLink',
      _iw4tkvp1.CalendarIncomingPublicationAddRequest =>
        'CalendarIncomingPublicationAddRequest',
      _iwx57dr8.CalendarIncomingPublicationApplyRequest =>
        'CalendarIncomingPublicationApplyRequest',
      _iuuwg5p1.CalendarIncomingPublicationBundleLinkView =>
        'CalendarIncomingPublicationBundleLinkView',
      _i643jity.CalendarIncomingPublicationBundleSourceView =>
        'CalendarIncomingPublicationBundleSourceView',
      _i81webjm.CalendarIncomingPublicationCommandReceipt =>
        'CalendarIncomingPublicationCommandReceipt',
      _ifx9uy7a.CalendarIncomingPublicationComponentVersion =>
        'CalendarIncomingPublicationComponentVersion',
      _i6qpukro.CalendarIncomingPublicationIngressReceipt =>
        'CalendarIncomingPublicationIngressReceipt',
      _ing1vpo7.CalendarIncomingPublicationKind =>
        'CalendarIncomingPublicationKind',
      _iojcncoe.CalendarIncomingPublicationLinkView =>
        'CalendarIncomingPublicationLinkView',
      _ireg3hht.CalendarIncomingPublicationOutcome =>
        'CalendarIncomingPublicationOutcome',
      _ipev9cub.CalendarIncomingPublicationPage =>
        'CalendarIncomingPublicationPage',
      _img1js07.CalendarIncomingPublicationQuery =>
        'CalendarIncomingPublicationQuery',
      _ikrc1px6.CalendarIncomingPublicationSourceView =>
        'CalendarIncomingPublicationSourceView',
      _i2n6sv2t.CalendarIncomingPublicationView =>
        'CalendarIncomingPublicationView',
      _ie5yqb7g.CalendarInvitationAddApplyReceipt =>
        'CalendarInvitationAddApplyReceipt',
      _ithhp3sm.CalendarInvitationAddCommand => 'CalendarInvitationAddCommand',
      _i9qreb95.CalendarInvitationAddIngressReceipt =>
        'CalendarInvitationAddIngressReceipt',
      _ioif1psv.CalendarInvitationAddView => 'CalendarInvitationAddView',
      _ib1s0vrr.CalendarInvitationAdoptionReceipt =>
        'CalendarInvitationAdoptionReceipt',
      _imimov8l.CalendarInvitationAdoptionRequest =>
        'CalendarInvitationAdoptionRequest',
      _i8svxjh1.CalendarInvitationApplicationView =>
        'CalendarInvitationApplicationView',
      _ic2yh4ry.CalendarInvitationApplyReceipt =>
        'CalendarInvitationApplyReceipt',
      _iivrx0vm.CalendarInvitationApplyRequest =>
        'CalendarInvitationApplyRequest',
      _idg5aw79.CalendarInvitationBundleApplicationView =>
        'CalendarInvitationBundleApplicationView',
      _iu3tvjvj.CalendarInvitationBundleComponentVersion =>
        'CalendarInvitationBundleComponentVersion',
      _iwp546an.CalendarInvitationBundleOccurrenceResponseRequest =>
        'CalendarInvitationBundleOccurrenceResponseRequest',
      _inbjcy2u.CalendarInvitationBundleOccurrenceResponseView =>
        'CalendarInvitationBundleOccurrenceResponseView',
      _iwcng7rp.CalendarInvitationDocument => 'CalendarInvitationDocument',
      _i15b7t0e.CalendarInvitationOccurrenceApplicationView =>
        'CalendarInvitationOccurrenceApplicationView',
      _iyajy5op.CalendarInvitationOccurrenceApplyReceipt =>
        'CalendarInvitationOccurrenceApplyReceipt',
      _ioottw62.CalendarInvitationOccurrenceApplyRequest =>
        'CalendarInvitationOccurrenceApplyRequest',
      _i98zwsq8.CalendarInvitationOutcome => 'CalendarInvitationOutcome',
      _iy372k0z.CalendarInvitationReceipt => 'CalendarInvitationReceipt',
      _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest =>
        'CalendarInvitationRecurringOccurrenceResponseRequest',
      _i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView =>
        'CalendarInvitationRecurringOccurrenceResponseView',
      _ip5pithb.CalendarInvitationResponseActivityView =>
        'CalendarInvitationResponseActivityView',
      _il64jj9v.CalendarInvitationResponseChoice =>
        'CalendarInvitationResponseChoice',
      _iw51ozry.CalendarInvitationResponseDeliveryState =>
        'CalendarInvitationResponseDeliveryState',
      _ig6twu0d.CalendarInvitationResponseReceipt =>
        'CalendarInvitationResponseReceipt',
      _iw3qnr12.CalendarInvitationResponseRequest =>
        'CalendarInvitationResponseRequest',
      _irmbkh1p.CalendarInvitationResponseView =>
        'CalendarInvitationResponseView',
      _ilccsff7.CalendarInvitationSourceKind => 'CalendarInvitationSourceKind',
      _itix6re9.CalendarInvitationSourceView => 'CalendarInvitationSourceView',
      _imk05b8r.CalendarInvitationSuffixResponsePreview =>
        'CalendarInvitationSuffixResponsePreview',
      _ie21cgh4.CalendarInvitationSuffixResponseReceipt =>
        'CalendarInvitationSuffixResponseReceipt',
      _ihpz9x52.CalendarInvitationSuffixResponseRequest =>
        'CalendarInvitationSuffixResponseRequest',
      _i3lxyy4g.CalendarInvitationSuffixResponseTarget =>
        'CalendarInvitationSuffixResponseTarget',
      _ifs5c7mj.CalendarInvitationView => 'CalendarInvitationView',
      _i3iolgr8.CalendarItemCategoryGroup => 'CalendarItemCategoryGroup',
      _itx19m90.CalendarItemComment => 'CalendarItemComment',
      _i12tuyl5.CalendarItemTextMetadataField =>
        'CalendarItemTextMetadataField',
      _ikwi9ryb.CalendarItemTextMetadataPatch =>
        'CalendarItemTextMetadataPatch',
      _i759fw3a.CalendarMetadataUpdateRequest =>
        'CalendarMetadataUpdateRequest',
      _iq0eskk0.CalendarMutationReceipt => 'CalendarMutationReceipt',
      _itts4qyp.CalendarNoRuleFallback => 'CalendarNoRuleFallback',
      _icp3yxak.CalendarOrganizerAddCommand => 'CalendarOrganizerAddCommand',
      _im1gkwhx.CalendarOrganizerAddReceipt => 'CalendarOrganizerAddReceipt',
      _im0hjcv7.CalendarOrganizerAddStatus => 'CalendarOrganizerAddStatus',
      _i0jfcg0j.CalendarPage => 'CalendarPage',
      _i9m9yk5s.CalendarPresentationUpdateRequest =>
        'CalendarPresentationUpdateRequest',
      _iyrimg3m.CalendarProtocolIdentity => 'CalendarProtocolIdentity',
      _itchuj1l.CalendarProtocolMetadata => 'CalendarProtocolMetadata',
      _iyawor89.CalendarProtocolMetadataUpdateRequest =>
        'CalendarProtocolMetadataUpdateRequest',
      _ifsfk5xq.CalendarRefreshHint => 'CalendarRefreshHint',
      _ij9vpzf6.CalendarRefreshPage => 'CalendarRefreshPage',
      _ikhx3d3p.CalendarRefreshResendCommand => 'CalendarRefreshResendCommand',
      _ibfxx8fm.CalendarRefreshResendReceipt => 'CalendarRefreshResendReceipt',
      _i34hhk2q.CalendarRefreshView => 'CalendarRefreshView',
      _itopoldj.CalendarSchedulingAttendeeResponseView =>
        'CalendarSchedulingAttendeeResponseView',
      _igxtgzw0.CalendarSchedulingBindingPurpose =>
        'CalendarSchedulingBindingPurpose',
      _i4uu6f5m.CalendarSchedulingCancelRequest =>
        'CalendarSchedulingCancelRequest',
      _it5jr5tm.CalendarSchedulingDeliveryState =>
        'CalendarSchedulingDeliveryState',
      _i63ky642.CalendarSchedulingDeliveryView =>
        'CalendarSchedulingDeliveryView',
      _ihsj0hhk.CalendarSchedulingFutureCancelRequest =>
        'CalendarSchedulingFutureCancelRequest',
      _irhn2ly4.CalendarSchedulingFutureRestoreRequest =>
        'CalendarSchedulingFutureRestoreRequest',
      _i8yevrne.CalendarSchedulingInstanceResponsesView =>
        'CalendarSchedulingInstanceResponsesView',
      _ia8x0otq.CalendarSchedulingOccurrenceCancelRequest =>
        'CalendarSchedulingOccurrenceCancelRequest',
      _io2t7cny.CalendarSchedulingOccurrenceRestoreRequest =>
        'CalendarSchedulingOccurrenceRestoreRequest',
      _iot0xi24.CalendarSchedulingParticipation =>
        'CalendarSchedulingParticipation',
      _il38fbb4.CalendarSchedulingPublicationKind =>
        'CalendarSchedulingPublicationKind',
      _izftntkw.CalendarSchedulingReceipt => 'CalendarSchedulingReceipt',
      _iv2f51nm.CalendarSchedulingReopenRequest =>
        'CalendarSchedulingReopenRequest',
      _iqen8jmy.CalendarSchedulingReplyDocument =>
        'CalendarSchedulingReplyDocument',
      _ikqvfn4d.CalendarSchedulingReplyOutcome =>
        'CalendarSchedulingReplyOutcome',
      _iwdevo6h.CalendarSchedulingReplyReceipt =>
        'CalendarSchedulingReplyReceipt',
      _i2peuvqu.CalendarSchedulingReplySourceView =>
        'CalendarSchedulingReplySourceView',
      _ixbxcx0r.CalendarSchedulingResponsesView =>
        'CalendarSchedulingResponsesView',
      _icabxeyo.CalendarSchedulingSaveRequest =>
        'CalendarSchedulingSaveRequest',
      _is73suzs.CalendarSchedulingView => 'CalendarSchedulingView',
      _i66us6t1.CalendarSettingsUpdateRequest =>
        'CalendarSettingsUpdateRequest',
      _i98lzah5.CalendarSourceAdoptionRequest =>
        'CalendarSourceAdoptionRequest',
      _i41idnki.CalendarSubjectAction => 'CalendarSubjectAction',
      _imo3vsmf.CalendarSubjectAvailability => 'CalendarSubjectAvailability',
      _iuzjb8ji.CalendarSubjectChangeRequest => 'CalendarSubjectChangeRequest',
      _i3eqorm2.CalendarSubjectFreeBusyExportRequest =>
        'CalendarSubjectFreeBusyExportRequest',
      _i63u4lba.CalendarSubjectFreeBusyPublishRequest =>
        'CalendarSubjectFreeBusyPublishRequest',
      _ir7mv910.CalendarSubjectView => 'CalendarSubjectView',
      _ixppc388.CalendarSupplementalMetadata => 'CalendarSupplementalMetadata',
      _iqx8dg15.CalendarSupplementalMetadataUpdateRequest =>
        'CalendarSupplementalMetadataUpdateRequest',
      _ih5e3u6u.CalendarTaskAssignee => 'CalendarTaskAssignee',
      _ipa1soge.CalendarTaskAssignmentsRequest =>
        'CalendarTaskAssignmentsRequest',
      _if7nbvl8.CalendarTaskContent => 'CalendarTaskContent',
      _ihwe765g.CalendarTaskContentAction => 'CalendarTaskContentAction',
      _i496rta0.CalendarTaskContentField => 'CalendarTaskContentField',
      _iipxdkwq.CalendarTaskCreateRequest => 'CalendarTaskCreateRequest',
      _i10340hl.CalendarTaskExportRequest => 'CalendarTaskExportRequest',
      _i71mi7ri.CalendarTaskExportSelection => 'CalendarTaskExportSelection',
      _isemqyyv.CalendarTaskFieldGroup => 'CalendarTaskFieldGroup',
      _ingny0ca.CalendarTaskFutureContentAction =>
        'CalendarTaskFutureContentAction',
      _isfmshlq.CalendarTaskFutureContentAnchor =>
        'CalendarTaskFutureContentAnchor',
      _i3tz21th.CalendarTaskFutureContentChange =>
        'CalendarTaskFutureContentChange',
      _i7nc78ed.CalendarTaskFutureContentRequest =>
        'CalendarTaskFutureContentRequest',
      _ia1d47u3.CalendarTaskFutureContentRules =>
        'CalendarTaskFutureContentRules',
      _idhalyap.CalendarTaskHistoryEntry => 'CalendarTaskHistoryEntry',
      _ibsdsx6x.CalendarTaskHistoryPage => 'CalendarTaskHistoryPage',
      _i1vdb6de.CalendarTaskHistoryQuery => 'CalendarTaskHistoryQuery',
      _isw8fcv3.CalendarTaskImportRequest => 'CalendarTaskImportRequest',
      _izrxa9vy.CalendarTaskImportResult => 'CalendarTaskImportResult',
      _isgg83d3.CalendarTaskOccurrence => 'CalendarTaskOccurrence',
      _irmu5f0n.CalendarTaskOccurrenceContent =>
        'CalendarTaskOccurrenceContent',
      _isfljanw.CalendarTaskOccurrenceContentChange =>
        'CalendarTaskOccurrenceContentChange',
      _iw338tmt.CalendarTaskOccurrenceContentRequest =>
        'CalendarTaskOccurrenceContentRequest',
      _i9bpqwwt.CalendarTaskOccurrenceCutoffRequest =>
        'CalendarTaskOccurrenceCutoffRequest',
      _id9j5e7y.CalendarTaskOccurrencePreview =>
        'CalendarTaskOccurrencePreview',
      _irw24ank.CalendarTaskOccurrenceProgressRequest =>
        'CalendarTaskOccurrenceProgressRequest',
      _ixy579wj.CalendarTaskOccurrenceQuery => 'CalendarTaskOccurrenceQuery',
      _ii9v7kdj.CalendarTaskOccurrenceTimingRequest =>
        'CalendarTaskOccurrenceTimingRequest',
      _i276ujfk.CalendarTaskPage => 'CalendarTaskPage',
      _ikcsq95s.CalendarTaskProgress => 'CalendarTaskProgress',
      _i6s7yrua.CalendarTaskProgressAction => 'CalendarTaskProgressAction',
      _in6zlsph.CalendarTaskProgressRequest => 'CalendarTaskProgressRequest',
      _iz9t6x1i.CalendarTaskProtocolVersion => 'CalendarTaskProtocolVersion',
      _im9usybn.CalendarTaskReceipt => 'CalendarTaskReceipt',
      _ib5z6spp.CalendarTaskReplaceReceipt => 'CalendarTaskReplaceReceipt',
      _ibpx2vjc.CalendarTaskReplaceRequest => 'CalendarTaskReplaceRequest',
      _iyf2qeht.CalendarTaskReplaceResult => 'CalendarTaskReplaceResult',
      _iiahrdev.CalendarTaskStatus => 'CalendarTaskStatus',
      _it8lhctx.CalendarTaskTextMetadataRequest =>
        'CalendarTaskTextMetadataRequest',
      _ijhc2xsq.CalendarTaskTimeKind => 'CalendarTaskTimeKind',
      _i9h8y8lg.CalendarTaskTiming => 'CalendarTaskTiming',
      _in7cuxyg.CalendarTaskUpdateRequest => 'CalendarTaskUpdateRequest',
      _ii3yrr21.CalendarTaskView => 'CalendarTaskView',
      _iffxqqc7.CalendarTextParameters => 'CalendarTextParameters',
      _itcy22f3.CalendarTextVariant => 'CalendarTextVariant',
      _ivspd2q7.CalendarView => 'CalendarView',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'serverpod_calendar.',
        '',
      );
    }

    switch (data) {
      case _ihv8htej.CalendarAlarmActionKind():
        return 'CalendarAlarmActionKind';
      case _ivvkdcds.CalendarAlarmActionRequest():
        return 'CalendarAlarmActionRequest';
      case _ixqjnkie.CalendarAlarmActionView():
        return 'CalendarAlarmActionView';
      case _ik5ajwd4.CalendarAlarmActivityKind():
        return 'CalendarAlarmActivityKind';
      case _iruhg2yq.CalendarAlarmActivityPage():
        return 'CalendarAlarmActivityPage';
      case _iv448ru6.CalendarAlarmAnchor():
        return 'CalendarAlarmAnchor';
      case _iu47syqa.CalendarAlarmCreateRequest():
        return 'CalendarAlarmCreateRequest';
      case _irif99jb.CalendarAlarmDefinition():
        return 'CalendarAlarmDefinition';
      case _i1qnv8jf.CalendarAlarmDuration():
        return 'CalendarAlarmDuration';
      case _i8okwxwj.CalendarAlarmFiringKind():
        return 'CalendarAlarmFiringKind';
      case _ihos0r46.CalendarAlarmFiringState():
        return 'CalendarAlarmFiringState';
      case _i7xuciin.CalendarAlarmFiringView():
        return 'CalendarAlarmFiringView';
      case _iiyuulin.CalendarAlarmParent():
        return 'CalendarAlarmParent';
      case _ig3zti62.CalendarAlarmParentKind():
        return 'CalendarAlarmParentKind';
      case _irtomk7p.CalendarAlarmPlanStatus():
        return 'CalendarAlarmPlanStatus';
      case _ig76ry9v.CalendarAlarmSourceTimings():
        return 'CalendarAlarmSourceTimings';
      case _im2lo7e9.CalendarAlarmUpdateRequest():
        return 'CalendarAlarmUpdateRequest';
      case _ie7u1nxa.CalendarAlarmView():
        return 'CalendarAlarmView';
      case _ivx59syk.CalendarAttendeeCounterCommand():
        return 'CalendarAttendeeCounterCommand';
      case _i7dxvddy.CalendarAttendeeCounterReview():
        return 'CalendarAttendeeCounterReview';
      case _ietlp4q9.CalendarAttendeeCounterSource():
        return 'CalendarAttendeeCounterSource';
      case _ig0y3sua.CalendarAttendeeCounterView():
        return 'CalendarAttendeeCounterView';
      case _id6m67f7.CalendarAttendeeRefreshCommand():
        return 'CalendarAttendeeRefreshCommand';
      case _iyptnwhe.CalendarAttendeeRefreshView():
        return 'CalendarAttendeeRefreshView';
      case _iywbqexh.CalendarAvailabilityCategoryGroup():
        return 'CalendarAvailabilityCategoryGroup';
      case _iucw7bzg.CalendarAvailabilityClass():
        return 'CalendarAvailabilityClass';
      case _ifxxil5c.CalendarAvailabilityContent():
        return 'CalendarAvailabilityContent';
      case _iwwk2w9d.CalendarAvailabilityCreateRequest():
        return 'CalendarAvailabilityCreateRequest';
      case _ipddbn84.CalendarAvailabilityExportRequest():
        return 'CalendarAvailabilityExportRequest';
      case _incs3y0d.CalendarAvailabilityExportSelection():
        return 'CalendarAvailabilityExportSelection';
      case _ip5gybl4.CalendarAvailabilityExtension():
        return 'CalendarAvailabilityExtension';
      case _i6rm14nf.CalendarAvailabilityImportRequest():
        return 'CalendarAvailabilityImportRequest';
      case _iyvmsn4t.CalendarAvailabilityImportResult():
        return 'CalendarAvailabilityImportResult';
      case _i7tpo82q.CalendarAvailabilityOccurrenceChange():
        return 'CalendarAvailabilityOccurrenceChange';
      case _inpm99jj.CalendarAvailabilityOccurrencePreview():
        return 'CalendarAvailabilityOccurrencePreview';
      case _iv6wf0pl.CalendarAvailabilityOccurrenceQuery():
        return 'CalendarAvailabilityOccurrenceQuery';
      case _i8tf9h36.CalendarAvailabilityOpening():
        return 'CalendarAvailabilityOpening';
      case _id5ke9r5.CalendarAvailabilityOpeningEdits():
        return 'CalendarAvailabilityOpeningEdits';
      case _ix3hb3ib.CalendarAvailabilityOpeningProtocolState():
        return 'CalendarAvailabilityOpeningProtocolState';
      case _i5oc0nlo.CalendarAvailabilityOrganizer():
        return 'CalendarAvailabilityOrganizer';
      case _i33h9mr5.CalendarAvailabilityOverrideProtocolState():
        return 'CalendarAvailabilityOverrideProtocolState';
      case _ib9yzivj.CalendarAvailabilityProtocolState():
        return 'CalendarAvailabilityProtocolState';
      case _is1luycx.CalendarAvailabilityReceipt():
        return 'CalendarAvailabilityReceipt';
      case _iiw2d6as.CalendarAvailabilityReplaceReceipt():
        return 'CalendarAvailabilityReplaceReceipt';
      case _ir631vai.CalendarAvailabilityReplaceRequest():
        return 'CalendarAvailabilityReplaceRequest';
      case _itahk50i.CalendarAvailabilityReplaceResult():
        return 'CalendarAvailabilityReplaceResult';
      case _iam4llos.CalendarAvailabilitySearchMode():
        return 'CalendarAvailabilitySearchMode';
      case _idixoqjq.CalendarAvailabilitySearchQuery():
        return 'CalendarAvailabilitySearchQuery';
      case _i99fx1rw.CalendarAvailabilitySearchView():
        return 'CalendarAvailabilitySearchView';
      case _i45h4t8f.CalendarAvailabilitySlot():
        return 'CalendarAvailabilitySlot';
      case _i15w6qdl.CalendarAvailabilitySourceMetadata():
        return 'CalendarAvailabilitySourceMetadata';
      case _iwbqbnec.CalendarAvailabilityTarget():
        return 'CalendarAvailabilityTarget';
      case _itw42wa3.CalendarAvailabilityText():
        return 'CalendarAvailabilityText';
      case _ipbm7ji7.CalendarAvailabilityTextParameters():
        return 'CalendarAvailabilityTextParameters';
      case _igv5u6jv.CalendarAvailabilityUpdateRequest():
        return 'CalendarAvailabilityUpdateRequest';
      case _izmf6fpk.CalendarAvailabilityView():
        return 'CalendarAvailabilityView';
      case _icnza73c.CalendarCategory():
        return 'CalendarCategory';
      case _i9j129by.CalendarCategoryFilter():
        return 'CalendarCategoryFilter';
      case _i8chn2wc.CalendarCreateRequest():
        return 'CalendarCreateRequest';
      case _iq7751s4.CalendarEventByDay():
        return 'CalendarEventByDay';
      case _i1bb5k1r.CalendarEventCivil():
        return 'CalendarEventCivil';
      case _id4cvk34.CalendarEventContent():
        return 'CalendarEventContent';
      case _ing6pwn6.CalendarEventContentAction():
        return 'CalendarEventContentAction';
      case _ipyf9yt3.CalendarEventContentField():
        return 'CalendarEventContentField';
      case _i35m1yx0.CalendarEventCounterDecision():
        return 'CalendarEventCounterDecision';
      case _imuicpsh.CalendarEventCounterDisposition():
        return 'CalendarEventCounterDisposition';
      case _i4ekuuhl.CalendarEventCounterReceipt():
        return 'CalendarEventCounterReceipt';
      case _i49wseus.CalendarEventCounterView():
        return 'CalendarEventCounterView';
      case _i0orp171.CalendarEventCreateRequest():
        return 'CalendarEventCreateRequest';
      case _i0bvx67a.CalendarEventDescriptiveMetadata():
        return 'CalendarEventDescriptiveMetadata';
      case _ibq0xtgn.CalendarEventDescriptiveRequest():
        return 'CalendarEventDescriptiveRequest';
      case _idn2i48l.CalendarEventDuration():
        return 'CalendarEventDuration';
      case _ifgpnp3a.CalendarEventExportRequest():
        return 'CalendarEventExportRequest';
      case _ijug927r.CalendarEventExportSelection():
        return 'CalendarEventExportSelection';
      case _iftiwkuj.CalendarEventFieldGroup():
        return 'CalendarEventFieldGroup';
      case _i2q54gr5.CalendarEventFrequency():
        return 'CalendarEventFrequency';
      case _i6xceo5e.CalendarEventFutureContentAction():
        return 'CalendarEventFutureContentAction';
      case _iz0iq46x.CalendarEventFutureContentAnchor():
        return 'CalendarEventFutureContentAnchor';
      case _iyqlyy5g.CalendarEventFutureContentChange():
        return 'CalendarEventFutureContentChange';
      case _i4qtofm1.CalendarEventFutureContentRequest():
        return 'CalendarEventFutureContentRequest';
      case _imbjv41e.CalendarEventFutureOverride():
        return 'CalendarEventFutureOverride';
      case _iloy79hd.CalendarEventGeographicPosition():
        return 'CalendarEventGeographicPosition';
      case _ixo47kyf.CalendarEventImportRequest():
        return 'CalendarEventImportRequest';
      case _iduchdjm.CalendarEventImportResult():
        return 'CalendarEventImportResult';
      case _isyqnyev.CalendarEventOccurrence():
        return 'CalendarEventOccurrence';
      case _icnciyzp.CalendarEventOccurrenceAction():
        return 'CalendarEventOccurrenceAction';
      case _i7imxrlz.CalendarEventOccurrenceChange():
        return 'CalendarEventOccurrenceChange';
      case _io4uvjqi.CalendarEventOccurrenceContent():
        return 'CalendarEventOccurrenceContent';
      case _iikl1ga8.CalendarEventOccurrenceContentChange():
        return 'CalendarEventOccurrenceContentChange';
      case _iaip8d0d.CalendarEventOccurrenceContentRequest():
        return 'CalendarEventOccurrenceContentRequest';
      case _i6x6hm0f.CalendarEventOccurrenceListItem():
        return 'CalendarEventOccurrenceListItem';
      case _iayv5gu3.CalendarEventOccurrenceListQuery():
        return 'CalendarEventOccurrenceListQuery';
      case _ifm4sinz.CalendarEventOccurrencePage():
        return 'CalendarEventOccurrencePage';
      case _i1a4s0rt.CalendarEventOccurrencePreview():
        return 'CalendarEventOccurrencePreview';
      case _im5iu6ju.CalendarEventOccurrenceProtocolVersion():
        return 'CalendarEventOccurrenceProtocolVersion';
      case _ivs4ir3j.CalendarEventOccurrenceQuery():
        return 'CalendarEventOccurrenceQuery';
      case _ipbrznp8.CalendarEventOrigin():
        return 'CalendarEventOrigin';
      case _iaayjmj1.CalendarEventPage():
        return 'CalendarEventPage';
      case _iblfo3t0.CalendarEventProtocolVersion():
        return 'CalendarEventProtocolVersion';
      case _i500bvo7.CalendarEventReceipt():
        return 'CalendarEventReceipt';
      case _iqxs44bf.CalendarEventRecurrence():
        return 'CalendarEventRecurrence';
      case _ii1x02jx.CalendarEventReplaceReceipt():
        return 'CalendarEventReplaceReceipt';
      case _ikx66n5r.CalendarEventReplaceRequest():
        return 'CalendarEventReplaceRequest';
      case _ipzyec4h.CalendarEventReplaceResult():
        return 'CalendarEventReplaceResult';
      case _iiajf89w.CalendarEventResourceGroup():
        return 'CalendarEventResourceGroup';
      case _iovyzq1q.CalendarEventRule():
        return 'CalendarEventRule';
      case _iq1kxi25.CalendarEventSingleOverride():
        return 'CalendarEventSingleOverride';
      case _ivzxk9bc.CalendarEventStatus():
        return 'CalendarEventStatus';
      case _i3kbbl30.CalendarEventStatusRequest():
        return 'CalendarEventStatusRequest';
      case _iswwug34.CalendarEventTextMetadataRequest():
        return 'CalendarEventTextMetadataRequest';
      case _isfojy12.CalendarEventTextParameters():
        return 'CalendarEventTextParameters';
      case _idbnuf6y.CalendarEventTimeKind():
        return 'CalendarEventTimeKind';
      case _ieswiaty.CalendarEventTiming():
        return 'CalendarEventTiming';
      case _ijijze99.CalendarEventTimingOverrides():
        return 'CalendarEventTimingOverrides';
      case _iwjkdwy7.CalendarEventTransparency():
        return 'CalendarEventTransparency';
      case _i3ofr0ug.CalendarEventUpdateRequest():
        return 'CalendarEventUpdateRequest';
      case _iqr733fy.CalendarEventView():
        return 'CalendarEventView';
      case _ioicq9ju.CalendarException():
        return 'CalendarException';
      case _i7h2f30k.CalendarFailureCode():
        return 'CalendarFailureCode';
      case _i73hgz1s.CalendarFieldGroup():
        return 'CalendarFieldGroup';
      case _i9q3ycvj.CalendarFreeBusyCommandReceipt():
        return 'CalendarFreeBusyCommandReceipt';
      case _ia3n9q23.CalendarFreeBusyCoverage():
        return 'CalendarFreeBusyCoverage';
      case _iic8trbt.CalendarFreeBusyDeliveryPage():
        return 'CalendarFreeBusyDeliveryPage';
      case _i4xvuj0s.CalendarFreeBusyDeliveryView():
        return 'CalendarFreeBusyDeliveryView';
      case _iuvx5swm.CalendarFreeBusyIngressReceipt():
        return 'CalendarFreeBusyIngressReceipt';
      case _izms466b.CalendarFreeBusyKind():
        return 'CalendarFreeBusyKind';
      case _ix45g82h.CalendarFreeBusyMessagePage():
        return 'CalendarFreeBusyMessagePage';
      case _iu6vjwqv.CalendarFreeBusyMessageView():
        return 'CalendarFreeBusyMessageView';
      case _ixc6x69o.CalendarFreeBusyOutgoingPage():
        return 'CalendarFreeBusyOutgoingPage';
      case _ilawc3ua.CalendarFreeBusyOutgoingView():
        return 'CalendarFreeBusyOutgoingView';
      case _i82zcrxb.CalendarFreeBusyPeriod():
        return 'CalendarFreeBusyPeriod';
      case _i519q1rj.CalendarFreeBusyPublishRequest():
        return 'CalendarFreeBusyPublishRequest';
      case _idid5g6i.CalendarFreeBusyQuery():
        return 'CalendarFreeBusyQuery';
      case _iudtc3li.CalendarFreeBusyReplyRequest():
        return 'CalendarFreeBusyReplyRequest';
      case _i3b615hg.CalendarFreeBusyView():
        return 'CalendarFreeBusyView';
      case _igf45b52.CalendarImageLink():
        return 'CalendarImageLink';
      case _iw4tkvp1.CalendarIncomingPublicationAddRequest():
        return 'CalendarIncomingPublicationAddRequest';
      case _iwx57dr8.CalendarIncomingPublicationApplyRequest():
        return 'CalendarIncomingPublicationApplyRequest';
      case _iuuwg5p1.CalendarIncomingPublicationBundleLinkView():
        return 'CalendarIncomingPublicationBundleLinkView';
      case _i643jity.CalendarIncomingPublicationBundleSourceView():
        return 'CalendarIncomingPublicationBundleSourceView';
      case _i81webjm.CalendarIncomingPublicationCommandReceipt():
        return 'CalendarIncomingPublicationCommandReceipt';
      case _ifx9uy7a.CalendarIncomingPublicationComponentVersion():
        return 'CalendarIncomingPublicationComponentVersion';
      case _i6qpukro.CalendarIncomingPublicationIngressReceipt():
        return 'CalendarIncomingPublicationIngressReceipt';
      case _ing1vpo7.CalendarIncomingPublicationKind():
        return 'CalendarIncomingPublicationKind';
      case _iojcncoe.CalendarIncomingPublicationLinkView():
        return 'CalendarIncomingPublicationLinkView';
      case _ireg3hht.CalendarIncomingPublicationOutcome():
        return 'CalendarIncomingPublicationOutcome';
      case _ipev9cub.CalendarIncomingPublicationPage():
        return 'CalendarIncomingPublicationPage';
      case _img1js07.CalendarIncomingPublicationQuery():
        return 'CalendarIncomingPublicationQuery';
      case _ikrc1px6.CalendarIncomingPublicationSourceView():
        return 'CalendarIncomingPublicationSourceView';
      case _i2n6sv2t.CalendarIncomingPublicationView():
        return 'CalendarIncomingPublicationView';
      case _ie5yqb7g.CalendarInvitationAddApplyReceipt():
        return 'CalendarInvitationAddApplyReceipt';
      case _ithhp3sm.CalendarInvitationAddCommand():
        return 'CalendarInvitationAddCommand';
      case _i9qreb95.CalendarInvitationAddIngressReceipt():
        return 'CalendarInvitationAddIngressReceipt';
      case _ioif1psv.CalendarInvitationAddView():
        return 'CalendarInvitationAddView';
      case _ib1s0vrr.CalendarInvitationAdoptionReceipt():
        return 'CalendarInvitationAdoptionReceipt';
      case _imimov8l.CalendarInvitationAdoptionRequest():
        return 'CalendarInvitationAdoptionRequest';
      case _i8svxjh1.CalendarInvitationApplicationView():
        return 'CalendarInvitationApplicationView';
      case _ic2yh4ry.CalendarInvitationApplyReceipt():
        return 'CalendarInvitationApplyReceipt';
      case _iivrx0vm.CalendarInvitationApplyRequest():
        return 'CalendarInvitationApplyRequest';
      case _idg5aw79.CalendarInvitationBundleApplicationView():
        return 'CalendarInvitationBundleApplicationView';
      case _iu3tvjvj.CalendarInvitationBundleComponentVersion():
        return 'CalendarInvitationBundleComponentVersion';
      case _iwp546an.CalendarInvitationBundleOccurrenceResponseRequest():
        return 'CalendarInvitationBundleOccurrenceResponseRequest';
      case _inbjcy2u.CalendarInvitationBundleOccurrenceResponseView():
        return 'CalendarInvitationBundleOccurrenceResponseView';
      case _iwcng7rp.CalendarInvitationDocument():
        return 'CalendarInvitationDocument';
      case _i15b7t0e.CalendarInvitationOccurrenceApplicationView():
        return 'CalendarInvitationOccurrenceApplicationView';
      case _iyajy5op.CalendarInvitationOccurrenceApplyReceipt():
        return 'CalendarInvitationOccurrenceApplyReceipt';
      case _ioottw62.CalendarInvitationOccurrenceApplyRequest():
        return 'CalendarInvitationOccurrenceApplyRequest';
      case _i98zwsq8.CalendarInvitationOutcome():
        return 'CalendarInvitationOutcome';
      case _iy372k0z.CalendarInvitationReceipt():
        return 'CalendarInvitationReceipt';
      case _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest():
        return 'CalendarInvitationRecurringOccurrenceResponseRequest';
      case _i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView():
        return 'CalendarInvitationRecurringOccurrenceResponseView';
      case _ip5pithb.CalendarInvitationResponseActivityView():
        return 'CalendarInvitationResponseActivityView';
      case _il64jj9v.CalendarInvitationResponseChoice():
        return 'CalendarInvitationResponseChoice';
      case _iw51ozry.CalendarInvitationResponseDeliveryState():
        return 'CalendarInvitationResponseDeliveryState';
      case _ig6twu0d.CalendarInvitationResponseReceipt():
        return 'CalendarInvitationResponseReceipt';
      case _iw3qnr12.CalendarInvitationResponseRequest():
        return 'CalendarInvitationResponseRequest';
      case _irmbkh1p.CalendarInvitationResponseView():
        return 'CalendarInvitationResponseView';
      case _ilccsff7.CalendarInvitationSourceKind():
        return 'CalendarInvitationSourceKind';
      case _itix6re9.CalendarInvitationSourceView():
        return 'CalendarInvitationSourceView';
      case _imk05b8r.CalendarInvitationSuffixResponsePreview():
        return 'CalendarInvitationSuffixResponsePreview';
      case _ie21cgh4.CalendarInvitationSuffixResponseReceipt():
        return 'CalendarInvitationSuffixResponseReceipt';
      case _ihpz9x52.CalendarInvitationSuffixResponseRequest():
        return 'CalendarInvitationSuffixResponseRequest';
      case _i3lxyy4g.CalendarInvitationSuffixResponseTarget():
        return 'CalendarInvitationSuffixResponseTarget';
      case _ifs5c7mj.CalendarInvitationView():
        return 'CalendarInvitationView';
      case _i3iolgr8.CalendarItemCategoryGroup():
        return 'CalendarItemCategoryGroup';
      case _itx19m90.CalendarItemComment():
        return 'CalendarItemComment';
      case _i12tuyl5.CalendarItemTextMetadataField():
        return 'CalendarItemTextMetadataField';
      case _ikwi9ryb.CalendarItemTextMetadataPatch():
        return 'CalendarItemTextMetadataPatch';
      case _i759fw3a.CalendarMetadataUpdateRequest():
        return 'CalendarMetadataUpdateRequest';
      case _iq0eskk0.CalendarMutationReceipt():
        return 'CalendarMutationReceipt';
      case _itts4qyp.CalendarNoRuleFallback():
        return 'CalendarNoRuleFallback';
      case _icp3yxak.CalendarOrganizerAddCommand():
        return 'CalendarOrganizerAddCommand';
      case _im1gkwhx.CalendarOrganizerAddReceipt():
        return 'CalendarOrganizerAddReceipt';
      case _im0hjcv7.CalendarOrganizerAddStatus():
        return 'CalendarOrganizerAddStatus';
      case _i0jfcg0j.CalendarPage():
        return 'CalendarPage';
      case _i9m9yk5s.CalendarPresentationUpdateRequest():
        return 'CalendarPresentationUpdateRequest';
      case _iyrimg3m.CalendarProtocolIdentity():
        return 'CalendarProtocolIdentity';
      case _itchuj1l.CalendarProtocolMetadata():
        return 'CalendarProtocolMetadata';
      case _iyawor89.CalendarProtocolMetadataUpdateRequest():
        return 'CalendarProtocolMetadataUpdateRequest';
      case _ifsfk5xq.CalendarRefreshHint():
        return 'CalendarRefreshHint';
      case _ij9vpzf6.CalendarRefreshPage():
        return 'CalendarRefreshPage';
      case _ikhx3d3p.CalendarRefreshResendCommand():
        return 'CalendarRefreshResendCommand';
      case _ibfxx8fm.CalendarRefreshResendReceipt():
        return 'CalendarRefreshResendReceipt';
      case _i34hhk2q.CalendarRefreshView():
        return 'CalendarRefreshView';
      case _itopoldj.CalendarSchedulingAttendeeResponseView():
        return 'CalendarSchedulingAttendeeResponseView';
      case _igxtgzw0.CalendarSchedulingBindingPurpose():
        return 'CalendarSchedulingBindingPurpose';
      case _i4uu6f5m.CalendarSchedulingCancelRequest():
        return 'CalendarSchedulingCancelRequest';
      case _it5jr5tm.CalendarSchedulingDeliveryState():
        return 'CalendarSchedulingDeliveryState';
      case _i63ky642.CalendarSchedulingDeliveryView():
        return 'CalendarSchedulingDeliveryView';
      case _ihsj0hhk.CalendarSchedulingFutureCancelRequest():
        return 'CalendarSchedulingFutureCancelRequest';
      case _irhn2ly4.CalendarSchedulingFutureRestoreRequest():
        return 'CalendarSchedulingFutureRestoreRequest';
      case _i8yevrne.CalendarSchedulingInstanceResponsesView():
        return 'CalendarSchedulingInstanceResponsesView';
      case _ia8x0otq.CalendarSchedulingOccurrenceCancelRequest():
        return 'CalendarSchedulingOccurrenceCancelRequest';
      case _io2t7cny.CalendarSchedulingOccurrenceRestoreRequest():
        return 'CalendarSchedulingOccurrenceRestoreRequest';
      case _iot0xi24.CalendarSchedulingParticipation():
        return 'CalendarSchedulingParticipation';
      case _il38fbb4.CalendarSchedulingPublicationKind():
        return 'CalendarSchedulingPublicationKind';
      case _izftntkw.CalendarSchedulingReceipt():
        return 'CalendarSchedulingReceipt';
      case _iv2f51nm.CalendarSchedulingReopenRequest():
        return 'CalendarSchedulingReopenRequest';
      case _iqen8jmy.CalendarSchedulingReplyDocument():
        return 'CalendarSchedulingReplyDocument';
      case _ikqvfn4d.CalendarSchedulingReplyOutcome():
        return 'CalendarSchedulingReplyOutcome';
      case _iwdevo6h.CalendarSchedulingReplyReceipt():
        return 'CalendarSchedulingReplyReceipt';
      case _i2peuvqu.CalendarSchedulingReplySourceView():
        return 'CalendarSchedulingReplySourceView';
      case _ixbxcx0r.CalendarSchedulingResponsesView():
        return 'CalendarSchedulingResponsesView';
      case _icabxeyo.CalendarSchedulingSaveRequest():
        return 'CalendarSchedulingSaveRequest';
      case _is73suzs.CalendarSchedulingView():
        return 'CalendarSchedulingView';
      case _i66us6t1.CalendarSettingsUpdateRequest():
        return 'CalendarSettingsUpdateRequest';
      case _i98lzah5.CalendarSourceAdoptionRequest():
        return 'CalendarSourceAdoptionRequest';
      case _i41idnki.CalendarSubjectAction():
        return 'CalendarSubjectAction';
      case _imo3vsmf.CalendarSubjectAvailability():
        return 'CalendarSubjectAvailability';
      case _iuzjb8ji.CalendarSubjectChangeRequest():
        return 'CalendarSubjectChangeRequest';
      case _i3eqorm2.CalendarSubjectFreeBusyExportRequest():
        return 'CalendarSubjectFreeBusyExportRequest';
      case _i63u4lba.CalendarSubjectFreeBusyPublishRequest():
        return 'CalendarSubjectFreeBusyPublishRequest';
      case _ir7mv910.CalendarSubjectView():
        return 'CalendarSubjectView';
      case _ixppc388.CalendarSupplementalMetadata():
        return 'CalendarSupplementalMetadata';
      case _iqx8dg15.CalendarSupplementalMetadataUpdateRequest():
        return 'CalendarSupplementalMetadataUpdateRequest';
      case _ih5e3u6u.CalendarTaskAssignee():
        return 'CalendarTaskAssignee';
      case _ipa1soge.CalendarTaskAssignmentsRequest():
        return 'CalendarTaskAssignmentsRequest';
      case _if7nbvl8.CalendarTaskContent():
        return 'CalendarTaskContent';
      case _ihwe765g.CalendarTaskContentAction():
        return 'CalendarTaskContentAction';
      case _i496rta0.CalendarTaskContentField():
        return 'CalendarTaskContentField';
      case _iipxdkwq.CalendarTaskCreateRequest():
        return 'CalendarTaskCreateRequest';
      case _i10340hl.CalendarTaskExportRequest():
        return 'CalendarTaskExportRequest';
      case _i71mi7ri.CalendarTaskExportSelection():
        return 'CalendarTaskExportSelection';
      case _isemqyyv.CalendarTaskFieldGroup():
        return 'CalendarTaskFieldGroup';
      case _ingny0ca.CalendarTaskFutureContentAction():
        return 'CalendarTaskFutureContentAction';
      case _isfmshlq.CalendarTaskFutureContentAnchor():
        return 'CalendarTaskFutureContentAnchor';
      case _i3tz21th.CalendarTaskFutureContentChange():
        return 'CalendarTaskFutureContentChange';
      case _i7nc78ed.CalendarTaskFutureContentRequest():
        return 'CalendarTaskFutureContentRequest';
      case _ia1d47u3.CalendarTaskFutureContentRules():
        return 'CalendarTaskFutureContentRules';
      case _idhalyap.CalendarTaskHistoryEntry():
        return 'CalendarTaskHistoryEntry';
      case _ibsdsx6x.CalendarTaskHistoryPage():
        return 'CalendarTaskHistoryPage';
      case _i1vdb6de.CalendarTaskHistoryQuery():
        return 'CalendarTaskHistoryQuery';
      case _isw8fcv3.CalendarTaskImportRequest():
        return 'CalendarTaskImportRequest';
      case _izrxa9vy.CalendarTaskImportResult():
        return 'CalendarTaskImportResult';
      case _isgg83d3.CalendarTaskOccurrence():
        return 'CalendarTaskOccurrence';
      case _irmu5f0n.CalendarTaskOccurrenceContent():
        return 'CalendarTaskOccurrenceContent';
      case _isfljanw.CalendarTaskOccurrenceContentChange():
        return 'CalendarTaskOccurrenceContentChange';
      case _iw338tmt.CalendarTaskOccurrenceContentRequest():
        return 'CalendarTaskOccurrenceContentRequest';
      case _i9bpqwwt.CalendarTaskOccurrenceCutoffRequest():
        return 'CalendarTaskOccurrenceCutoffRequest';
      case _id9j5e7y.CalendarTaskOccurrencePreview():
        return 'CalendarTaskOccurrencePreview';
      case _irw24ank.CalendarTaskOccurrenceProgressRequest():
        return 'CalendarTaskOccurrenceProgressRequest';
      case _ixy579wj.CalendarTaskOccurrenceQuery():
        return 'CalendarTaskOccurrenceQuery';
      case _ii9v7kdj.CalendarTaskOccurrenceTimingRequest():
        return 'CalendarTaskOccurrenceTimingRequest';
      case _i276ujfk.CalendarTaskPage():
        return 'CalendarTaskPage';
      case _ikcsq95s.CalendarTaskProgress():
        return 'CalendarTaskProgress';
      case _i6s7yrua.CalendarTaskProgressAction():
        return 'CalendarTaskProgressAction';
      case _in6zlsph.CalendarTaskProgressRequest():
        return 'CalendarTaskProgressRequest';
      case _iz9t6x1i.CalendarTaskProtocolVersion():
        return 'CalendarTaskProtocolVersion';
      case _im9usybn.CalendarTaskReceipt():
        return 'CalendarTaskReceipt';
      case _ib5z6spp.CalendarTaskReplaceReceipt():
        return 'CalendarTaskReplaceReceipt';
      case _ibpx2vjc.CalendarTaskReplaceRequest():
        return 'CalendarTaskReplaceRequest';
      case _iyf2qeht.CalendarTaskReplaceResult():
        return 'CalendarTaskReplaceResult';
      case _iiahrdev.CalendarTaskStatus():
        return 'CalendarTaskStatus';
      case _it8lhctx.CalendarTaskTextMetadataRequest():
        return 'CalendarTaskTextMetadataRequest';
      case _ijhc2xsq.CalendarTaskTimeKind():
        return 'CalendarTaskTimeKind';
      case _i9h8y8lg.CalendarTaskTiming():
        return 'CalendarTaskTiming';
      case _in7cuxyg.CalendarTaskUpdateRequest():
        return 'CalendarTaskUpdateRequest';
      case _ii3yrr21.CalendarTaskView():
        return 'CalendarTaskView';
      case _iffxqqc7.CalendarTextParameters():
        return 'CalendarTextParameters';
      case _itcy22f3.CalendarTextVariant():
        return 'CalendarTextVariant';
      case _ivspd2q7.CalendarView():
        return 'CalendarView';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CalendarAlarmActionKind') {
      return deserialize<_ihv8htej.CalendarAlarmActionKind>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmActionRequest') {
      return deserialize<_ivvkdcds.CalendarAlarmActionRequest>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmActionView') {
      return deserialize<_ixqjnkie.CalendarAlarmActionView>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmActivityKind') {
      return deserialize<_ik5ajwd4.CalendarAlarmActivityKind>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmActivityPage') {
      return deserialize<_iruhg2yq.CalendarAlarmActivityPage>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmAnchor') {
      return deserialize<_iv448ru6.CalendarAlarmAnchor>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmCreateRequest') {
      return deserialize<_iu47syqa.CalendarAlarmCreateRequest>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmDefinition') {
      return deserialize<_irif99jb.CalendarAlarmDefinition>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmDuration') {
      return deserialize<_i1qnv8jf.CalendarAlarmDuration>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmFiringKind') {
      return deserialize<_i8okwxwj.CalendarAlarmFiringKind>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmFiringState') {
      return deserialize<_ihos0r46.CalendarAlarmFiringState>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmFiringView') {
      return deserialize<_i7xuciin.CalendarAlarmFiringView>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmParent') {
      return deserialize<_iiyuulin.CalendarAlarmParent>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmParentKind') {
      return deserialize<_ig3zti62.CalendarAlarmParentKind>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmPlanStatus') {
      return deserialize<_irtomk7p.CalendarAlarmPlanStatus>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmSourceTimings') {
      return deserialize<_ig76ry9v.CalendarAlarmSourceTimings>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmUpdateRequest') {
      return deserialize<_im2lo7e9.CalendarAlarmUpdateRequest>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmView') {
      return deserialize<_ie7u1nxa.CalendarAlarmView>(data['data']);
    }
    if (dataClassName == 'CalendarAttendeeCounterCommand') {
      return deserialize<_ivx59syk.CalendarAttendeeCounterCommand>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAttendeeCounterReview') {
      return deserialize<_i7dxvddy.CalendarAttendeeCounterReview>(data['data']);
    }
    if (dataClassName == 'CalendarAttendeeCounterSource') {
      return deserialize<_ietlp4q9.CalendarAttendeeCounterSource>(data['data']);
    }
    if (dataClassName == 'CalendarAttendeeCounterView') {
      return deserialize<_ig0y3sua.CalendarAttendeeCounterView>(data['data']);
    }
    if (dataClassName == 'CalendarAttendeeRefreshCommand') {
      return deserialize<_id6m67f7.CalendarAttendeeRefreshCommand>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAttendeeRefreshView') {
      return deserialize<_iyptnwhe.CalendarAttendeeRefreshView>(data['data']);
    }
    if (dataClassName == 'CalendarAvailabilityCategoryGroup') {
      return deserialize<_iywbqexh.CalendarAvailabilityCategoryGroup>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityClass') {
      return deserialize<_iucw7bzg.CalendarAvailabilityClass>(data['data']);
    }
    if (dataClassName == 'CalendarAvailabilityContent') {
      return deserialize<_ifxxil5c.CalendarAvailabilityContent>(data['data']);
    }
    if (dataClassName == 'CalendarAvailabilityCreateRequest') {
      return deserialize<_iwwk2w9d.CalendarAvailabilityCreateRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityExportRequest') {
      return deserialize<_ipddbn84.CalendarAvailabilityExportRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityExportSelection') {
      return deserialize<_incs3y0d.CalendarAvailabilityExportSelection>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityExtension') {
      return deserialize<_ip5gybl4.CalendarAvailabilityExtension>(data['data']);
    }
    if (dataClassName == 'CalendarAvailabilityImportRequest') {
      return deserialize<_i6rm14nf.CalendarAvailabilityImportRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityImportResult') {
      return deserialize<_iyvmsn4t.CalendarAvailabilityImportResult>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityOccurrenceChange') {
      return deserialize<_i7tpo82q.CalendarAvailabilityOccurrenceChange>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityOccurrencePreview') {
      return deserialize<_inpm99jj.CalendarAvailabilityOccurrencePreview>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityOccurrenceQuery') {
      return deserialize<_iv6wf0pl.CalendarAvailabilityOccurrenceQuery>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityOpening') {
      return deserialize<_i8tf9h36.CalendarAvailabilityOpening>(data['data']);
    }
    if (dataClassName == 'CalendarAvailabilityOpeningEdits') {
      return deserialize<_id5ke9r5.CalendarAvailabilityOpeningEdits>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityOpeningProtocolState') {
      return deserialize<_ix3hb3ib.CalendarAvailabilityOpeningProtocolState>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityOrganizer') {
      return deserialize<_i5oc0nlo.CalendarAvailabilityOrganizer>(data['data']);
    }
    if (dataClassName == 'CalendarAvailabilityOverrideProtocolState') {
      return deserialize<_i33h9mr5.CalendarAvailabilityOverrideProtocolState>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityProtocolState') {
      return deserialize<_ib9yzivj.CalendarAvailabilityProtocolState>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityReceipt') {
      return deserialize<_is1luycx.CalendarAvailabilityReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarAvailabilityReplaceReceipt') {
      return deserialize<_iiw2d6as.CalendarAvailabilityReplaceReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityReplaceRequest') {
      return deserialize<_ir631vai.CalendarAvailabilityReplaceRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityReplaceResult') {
      return deserialize<_itahk50i.CalendarAvailabilityReplaceResult>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilitySearchMode') {
      return deserialize<_iam4llos.CalendarAvailabilitySearchMode>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilitySearchQuery') {
      return deserialize<_idixoqjq.CalendarAvailabilitySearchQuery>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilitySearchView') {
      return deserialize<_i99fx1rw.CalendarAvailabilitySearchView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilitySlot') {
      return deserialize<_i45h4t8f.CalendarAvailabilitySlot>(data['data']);
    }
    if (dataClassName == 'CalendarAvailabilitySourceMetadata') {
      return deserialize<_i15w6qdl.CalendarAvailabilitySourceMetadata>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityTarget') {
      return deserialize<_iwbqbnec.CalendarAvailabilityTarget>(data['data']);
    }
    if (dataClassName == 'CalendarAvailabilityText') {
      return deserialize<_itw42wa3.CalendarAvailabilityText>(data['data']);
    }
    if (dataClassName == 'CalendarAvailabilityTextParameters') {
      return deserialize<_ipbm7ji7.CalendarAvailabilityTextParameters>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityUpdateRequest') {
      return deserialize<_igv5u6jv.CalendarAvailabilityUpdateRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAvailabilityView') {
      return deserialize<_izmf6fpk.CalendarAvailabilityView>(data['data']);
    }
    if (dataClassName == 'CalendarCategory') {
      return deserialize<_icnza73c.CalendarCategory>(data['data']);
    }
    if (dataClassName == 'CalendarCategoryFilter') {
      return deserialize<_i9j129by.CalendarCategoryFilter>(data['data']);
    }
    if (dataClassName == 'CalendarCreateRequest') {
      return deserialize<_i8chn2wc.CalendarCreateRequest>(data['data']);
    }
    if (dataClassName == 'CalendarEventByDay') {
      return deserialize<_iq7751s4.CalendarEventByDay>(data['data']);
    }
    if (dataClassName == 'CalendarEventCivil') {
      return deserialize<_i1bb5k1r.CalendarEventCivil>(data['data']);
    }
    if (dataClassName == 'CalendarEventContent') {
      return deserialize<_id4cvk34.CalendarEventContent>(data['data']);
    }
    if (dataClassName == 'CalendarEventContentAction') {
      return deserialize<_ing6pwn6.CalendarEventContentAction>(data['data']);
    }
    if (dataClassName == 'CalendarEventContentField') {
      return deserialize<_ipyf9yt3.CalendarEventContentField>(data['data']);
    }
    if (dataClassName == 'CalendarEventCounterDecision') {
      return deserialize<_i35m1yx0.CalendarEventCounterDecision>(data['data']);
    }
    if (dataClassName == 'CalendarEventCounterDisposition') {
      return deserialize<_imuicpsh.CalendarEventCounterDisposition>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventCounterReceipt') {
      return deserialize<_i4ekuuhl.CalendarEventCounterReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarEventCounterView') {
      return deserialize<_i49wseus.CalendarEventCounterView>(data['data']);
    }
    if (dataClassName == 'CalendarEventCreateRequest') {
      return deserialize<_i0orp171.CalendarEventCreateRequest>(data['data']);
    }
    if (dataClassName == 'CalendarEventDescriptiveMetadata') {
      return deserialize<_i0bvx67a.CalendarEventDescriptiveMetadata>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventDescriptiveRequest') {
      return deserialize<_ibq0xtgn.CalendarEventDescriptiveRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventDuration') {
      return deserialize<_idn2i48l.CalendarEventDuration>(data['data']);
    }
    if (dataClassName == 'CalendarEventExportRequest') {
      return deserialize<_ifgpnp3a.CalendarEventExportRequest>(data['data']);
    }
    if (dataClassName == 'CalendarEventExportSelection') {
      return deserialize<_ijug927r.CalendarEventExportSelection>(data['data']);
    }
    if (dataClassName == 'CalendarEventFieldGroup') {
      return deserialize<_iftiwkuj.CalendarEventFieldGroup>(data['data']);
    }
    if (dataClassName == 'CalendarEventFrequency') {
      return deserialize<_i2q54gr5.CalendarEventFrequency>(data['data']);
    }
    if (dataClassName == 'CalendarEventFutureContentAction') {
      return deserialize<_i6xceo5e.CalendarEventFutureContentAction>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventFutureContentAnchor') {
      return deserialize<_iz0iq46x.CalendarEventFutureContentAnchor>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventFutureContentChange') {
      return deserialize<_iyqlyy5g.CalendarEventFutureContentChange>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventFutureContentRequest') {
      return deserialize<_i4qtofm1.CalendarEventFutureContentRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventFutureOverride') {
      return deserialize<_imbjv41e.CalendarEventFutureOverride>(data['data']);
    }
    if (dataClassName == 'CalendarEventGeographicPosition') {
      return deserialize<_iloy79hd.CalendarEventGeographicPosition>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventImportRequest') {
      return deserialize<_ixo47kyf.CalendarEventImportRequest>(data['data']);
    }
    if (dataClassName == 'CalendarEventImportResult') {
      return deserialize<_iduchdjm.CalendarEventImportResult>(data['data']);
    }
    if (dataClassName == 'CalendarEventOccurrence') {
      return deserialize<_isyqnyev.CalendarEventOccurrence>(data['data']);
    }
    if (dataClassName == 'CalendarEventOccurrenceAction') {
      return deserialize<_icnciyzp.CalendarEventOccurrenceAction>(data['data']);
    }
    if (dataClassName == 'CalendarEventOccurrenceChange') {
      return deserialize<_i7imxrlz.CalendarEventOccurrenceChange>(data['data']);
    }
    if (dataClassName == 'CalendarEventOccurrenceContent') {
      return deserialize<_io4uvjqi.CalendarEventOccurrenceContent>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventOccurrenceContentChange') {
      return deserialize<_iikl1ga8.CalendarEventOccurrenceContentChange>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventOccurrenceContentRequest') {
      return deserialize<_iaip8d0d.CalendarEventOccurrenceContentRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventOccurrenceListItem') {
      return deserialize<_i6x6hm0f.CalendarEventOccurrenceListItem>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventOccurrenceListQuery') {
      return deserialize<_iayv5gu3.CalendarEventOccurrenceListQuery>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventOccurrencePage') {
      return deserialize<_ifm4sinz.CalendarEventOccurrencePage>(data['data']);
    }
    if (dataClassName == 'CalendarEventOccurrencePreview') {
      return deserialize<_i1a4s0rt.CalendarEventOccurrencePreview>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventOccurrenceProtocolVersion') {
      return deserialize<_im5iu6ju.CalendarEventOccurrenceProtocolVersion>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventOccurrenceQuery') {
      return deserialize<_ivs4ir3j.CalendarEventOccurrenceQuery>(data['data']);
    }
    if (dataClassName == 'CalendarEventOrigin') {
      return deserialize<_ipbrznp8.CalendarEventOrigin>(data['data']);
    }
    if (dataClassName == 'CalendarEventPage') {
      return deserialize<_iaayjmj1.CalendarEventPage>(data['data']);
    }
    if (dataClassName == 'CalendarEventProtocolVersion') {
      return deserialize<_iblfo3t0.CalendarEventProtocolVersion>(data['data']);
    }
    if (dataClassName == 'CalendarEventReceipt') {
      return deserialize<_i500bvo7.CalendarEventReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarEventRecurrence') {
      return deserialize<_iqxs44bf.CalendarEventRecurrence>(data['data']);
    }
    if (dataClassName == 'CalendarEventReplaceReceipt') {
      return deserialize<_ii1x02jx.CalendarEventReplaceReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarEventReplaceRequest') {
      return deserialize<_ikx66n5r.CalendarEventReplaceRequest>(data['data']);
    }
    if (dataClassName == 'CalendarEventReplaceResult') {
      return deserialize<_ipzyec4h.CalendarEventReplaceResult>(data['data']);
    }
    if (dataClassName == 'CalendarEventResourceGroup') {
      return deserialize<_iiajf89w.CalendarEventResourceGroup>(data['data']);
    }
    if (dataClassName == 'CalendarEventRule') {
      return deserialize<_iovyzq1q.CalendarEventRule>(data['data']);
    }
    if (dataClassName == 'CalendarEventSingleOverride') {
      return deserialize<_iq1kxi25.CalendarEventSingleOverride>(data['data']);
    }
    if (dataClassName == 'CalendarEventStatus') {
      return deserialize<_ivzxk9bc.CalendarEventStatus>(data['data']);
    }
    if (dataClassName == 'CalendarEventStatusRequest') {
      return deserialize<_i3kbbl30.CalendarEventStatusRequest>(data['data']);
    }
    if (dataClassName == 'CalendarEventTextMetadataRequest') {
      return deserialize<_iswwug34.CalendarEventTextMetadataRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventTextParameters') {
      return deserialize<_isfojy12.CalendarEventTextParameters>(data['data']);
    }
    if (dataClassName == 'CalendarEventTimeKind') {
      return deserialize<_idbnuf6y.CalendarEventTimeKind>(data['data']);
    }
    if (dataClassName == 'CalendarEventTiming') {
      return deserialize<_ieswiaty.CalendarEventTiming>(data['data']);
    }
    if (dataClassName == 'CalendarEventTimingOverrides') {
      return deserialize<_ijijze99.CalendarEventTimingOverrides>(data['data']);
    }
    if (dataClassName == 'CalendarEventTransparency') {
      return deserialize<_iwjkdwy7.CalendarEventTransparency>(data['data']);
    }
    if (dataClassName == 'CalendarEventUpdateRequest') {
      return deserialize<_i3ofr0ug.CalendarEventUpdateRequest>(data['data']);
    }
    if (dataClassName == 'CalendarEventView') {
      return deserialize<_iqr733fy.CalendarEventView>(data['data']);
    }
    if (dataClassName == 'CalendarException') {
      return deserialize<_ioicq9ju.CalendarException>(data['data']);
    }
    if (dataClassName == 'CalendarFailureCode') {
      return deserialize<_i7h2f30k.CalendarFailureCode>(data['data']);
    }
    if (dataClassName == 'CalendarFieldGroup') {
      return deserialize<_i73hgz1s.CalendarFieldGroup>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyCommandReceipt') {
      return deserialize<_i9q3ycvj.CalendarFreeBusyCommandReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarFreeBusyCoverage') {
      return deserialize<_ia3n9q23.CalendarFreeBusyCoverage>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyDeliveryPage') {
      return deserialize<_iic8trbt.CalendarFreeBusyDeliveryPage>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyDeliveryView') {
      return deserialize<_i4xvuj0s.CalendarFreeBusyDeliveryView>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyIngressReceipt') {
      return deserialize<_iuvx5swm.CalendarFreeBusyIngressReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarFreeBusyKind') {
      return deserialize<_izms466b.CalendarFreeBusyKind>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyMessagePage') {
      return deserialize<_ix45g82h.CalendarFreeBusyMessagePage>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyMessageView') {
      return deserialize<_iu6vjwqv.CalendarFreeBusyMessageView>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyOutgoingPage') {
      return deserialize<_ixc6x69o.CalendarFreeBusyOutgoingPage>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyOutgoingView') {
      return deserialize<_ilawc3ua.CalendarFreeBusyOutgoingView>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyPeriod') {
      return deserialize<_i82zcrxb.CalendarFreeBusyPeriod>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyPublishRequest') {
      return deserialize<_i519q1rj.CalendarFreeBusyPublishRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarFreeBusyQuery') {
      return deserialize<_idid5g6i.CalendarFreeBusyQuery>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyReplyRequest') {
      return deserialize<_iudtc3li.CalendarFreeBusyReplyRequest>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyView') {
      return deserialize<_i3b615hg.CalendarFreeBusyView>(data['data']);
    }
    if (dataClassName == 'CalendarImageLink') {
      return deserialize<_igf45b52.CalendarImageLink>(data['data']);
    }
    if (dataClassName == 'CalendarIncomingPublicationAddRequest') {
      return deserialize<_iw4tkvp1.CalendarIncomingPublicationAddRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationApplyRequest') {
      return deserialize<_iwx57dr8.CalendarIncomingPublicationApplyRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationBundleLinkView') {
      return deserialize<_iuuwg5p1.CalendarIncomingPublicationBundleLinkView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationBundleSourceView') {
      return deserialize<_i643jity.CalendarIncomingPublicationBundleSourceView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationCommandReceipt') {
      return deserialize<_i81webjm.CalendarIncomingPublicationCommandReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationComponentVersion') {
      return deserialize<_ifx9uy7a.CalendarIncomingPublicationComponentVersion>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationIngressReceipt') {
      return deserialize<_i6qpukro.CalendarIncomingPublicationIngressReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationKind') {
      return deserialize<_ing1vpo7.CalendarIncomingPublicationKind>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationLinkView') {
      return deserialize<_iojcncoe.CalendarIncomingPublicationLinkView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationOutcome') {
      return deserialize<_ireg3hht.CalendarIncomingPublicationOutcome>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationPage') {
      return deserialize<_ipev9cub.CalendarIncomingPublicationPage>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationQuery') {
      return deserialize<_img1js07.CalendarIncomingPublicationQuery>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationSourceView') {
      return deserialize<_ikrc1px6.CalendarIncomingPublicationSourceView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationView') {
      return deserialize<_i2n6sv2t.CalendarIncomingPublicationView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationAddApplyReceipt') {
      return deserialize<_ie5yqb7g.CalendarInvitationAddApplyReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationAddCommand') {
      return deserialize<_ithhp3sm.CalendarInvitationAddCommand>(data['data']);
    }
    if (dataClassName == 'CalendarInvitationAddIngressReceipt') {
      return deserialize<_i9qreb95.CalendarInvitationAddIngressReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationAddView') {
      return deserialize<_ioif1psv.CalendarInvitationAddView>(data['data']);
    }
    if (dataClassName == 'CalendarInvitationAdoptionReceipt') {
      return deserialize<_ib1s0vrr.CalendarInvitationAdoptionReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationAdoptionRequest') {
      return deserialize<_imimov8l.CalendarInvitationAdoptionRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationApplicationView') {
      return deserialize<_i8svxjh1.CalendarInvitationApplicationView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationApplyReceipt') {
      return deserialize<_ic2yh4ry.CalendarInvitationApplyReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationApplyRequest') {
      return deserialize<_iivrx0vm.CalendarInvitationApplyRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationBundleApplicationView') {
      return deserialize<_idg5aw79.CalendarInvitationBundleApplicationView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationBundleComponentVersion') {
      return deserialize<_iu3tvjvj.CalendarInvitationBundleComponentVersion>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationBundleOccurrenceResponseRequest') {
      return deserialize<
        _iwp546an.CalendarInvitationBundleOccurrenceResponseRequest
      >(data['data']);
    }
    if (dataClassName == 'CalendarInvitationBundleOccurrenceResponseView') {
      return deserialize<
        _inbjcy2u.CalendarInvitationBundleOccurrenceResponseView
      >(data['data']);
    }
    if (dataClassName == 'CalendarInvitationDocument') {
      return deserialize<_iwcng7rp.CalendarInvitationDocument>(data['data']);
    }
    if (dataClassName == 'CalendarInvitationOccurrenceApplicationView') {
      return deserialize<_i15b7t0e.CalendarInvitationOccurrenceApplicationView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationOccurrenceApplyReceipt') {
      return deserialize<_iyajy5op.CalendarInvitationOccurrenceApplyReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationOccurrenceApplyRequest') {
      return deserialize<_ioottw62.CalendarInvitationOccurrenceApplyRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationOutcome') {
      return deserialize<_i98zwsq8.CalendarInvitationOutcome>(data['data']);
    }
    if (dataClassName == 'CalendarInvitationReceipt') {
      return deserialize<_iy372k0z.CalendarInvitationReceipt>(data['data']);
    }
    if (dataClassName ==
        'CalendarInvitationRecurringOccurrenceResponseRequest') {
      return deserialize<
        _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest
      >(data['data']);
    }
    if (dataClassName == 'CalendarInvitationRecurringOccurrenceResponseView') {
      return deserialize<
        _i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView
      >(data['data']);
    }
    if (dataClassName == 'CalendarInvitationResponseActivityView') {
      return deserialize<_ip5pithb.CalendarInvitationResponseActivityView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationResponseChoice') {
      return deserialize<_il64jj9v.CalendarInvitationResponseChoice>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationResponseDeliveryState') {
      return deserialize<_iw51ozry.CalendarInvitationResponseDeliveryState>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationResponseReceipt') {
      return deserialize<_ig6twu0d.CalendarInvitationResponseReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationResponseRequest') {
      return deserialize<_iw3qnr12.CalendarInvitationResponseRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationResponseView') {
      return deserialize<_irmbkh1p.CalendarInvitationResponseView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationSourceKind') {
      return deserialize<_ilccsff7.CalendarInvitationSourceKind>(data['data']);
    }
    if (dataClassName == 'CalendarInvitationSourceView') {
      return deserialize<_itix6re9.CalendarInvitationSourceView>(data['data']);
    }
    if (dataClassName == 'CalendarInvitationSuffixResponsePreview') {
      return deserialize<_imk05b8r.CalendarInvitationSuffixResponsePreview>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationSuffixResponseReceipt') {
      return deserialize<_ie21cgh4.CalendarInvitationSuffixResponseReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationSuffixResponseRequest') {
      return deserialize<_ihpz9x52.CalendarInvitationSuffixResponseRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationSuffixResponseTarget') {
      return deserialize<_i3lxyy4g.CalendarInvitationSuffixResponseTarget>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationView') {
      return deserialize<_ifs5c7mj.CalendarInvitationView>(data['data']);
    }
    if (dataClassName == 'CalendarItemCategoryGroup') {
      return deserialize<_i3iolgr8.CalendarItemCategoryGroup>(data['data']);
    }
    if (dataClassName == 'CalendarItemComment') {
      return deserialize<_itx19m90.CalendarItemComment>(data['data']);
    }
    if (dataClassName == 'CalendarItemTextMetadataField') {
      return deserialize<_i12tuyl5.CalendarItemTextMetadataField>(data['data']);
    }
    if (dataClassName == 'CalendarItemTextMetadataPatch') {
      return deserialize<_ikwi9ryb.CalendarItemTextMetadataPatch>(data['data']);
    }
    if (dataClassName == 'CalendarMetadataUpdateRequest') {
      return deserialize<_i759fw3a.CalendarMetadataUpdateRequest>(data['data']);
    }
    if (dataClassName == 'CalendarMutationReceipt') {
      return deserialize<_iq0eskk0.CalendarMutationReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarNoRuleFallback') {
      return deserialize<_itts4qyp.CalendarNoRuleFallback>(data['data']);
    }
    if (dataClassName == 'CalendarOrganizerAddCommand') {
      return deserialize<_icp3yxak.CalendarOrganizerAddCommand>(data['data']);
    }
    if (dataClassName == 'CalendarOrganizerAddReceipt') {
      return deserialize<_im1gkwhx.CalendarOrganizerAddReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarOrganizerAddStatus') {
      return deserialize<_im0hjcv7.CalendarOrganizerAddStatus>(data['data']);
    }
    if (dataClassName == 'CalendarPage') {
      return deserialize<_i0jfcg0j.CalendarPage>(data['data']);
    }
    if (dataClassName == 'CalendarPresentationUpdateRequest') {
      return deserialize<_i9m9yk5s.CalendarPresentationUpdateRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarProtocolIdentity') {
      return deserialize<_iyrimg3m.CalendarProtocolIdentity>(data['data']);
    }
    if (dataClassName == 'CalendarProtocolMetadata') {
      return deserialize<_itchuj1l.CalendarProtocolMetadata>(data['data']);
    }
    if (dataClassName == 'CalendarProtocolMetadataUpdateRequest') {
      return deserialize<_iyawor89.CalendarProtocolMetadataUpdateRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarRefreshHint') {
      return deserialize<_ifsfk5xq.CalendarRefreshHint>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshPage') {
      return deserialize<_ij9vpzf6.CalendarRefreshPage>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshResendCommand') {
      return deserialize<_ikhx3d3p.CalendarRefreshResendCommand>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshResendReceipt') {
      return deserialize<_ibfxx8fm.CalendarRefreshResendReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshView') {
      return deserialize<_i34hhk2q.CalendarRefreshView>(data['data']);
    }
    if (dataClassName == 'CalendarSchedulingAttendeeResponseView') {
      return deserialize<_itopoldj.CalendarSchedulingAttendeeResponseView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingBindingPurpose') {
      return deserialize<_igxtgzw0.CalendarSchedulingBindingPurpose>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingCancelRequest') {
      return deserialize<_i4uu6f5m.CalendarSchedulingCancelRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingDeliveryState') {
      return deserialize<_it5jr5tm.CalendarSchedulingDeliveryState>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingDeliveryView') {
      return deserialize<_i63ky642.CalendarSchedulingDeliveryView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingFutureCancelRequest') {
      return deserialize<_ihsj0hhk.CalendarSchedulingFutureCancelRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingFutureRestoreRequest') {
      return deserialize<_irhn2ly4.CalendarSchedulingFutureRestoreRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingInstanceResponsesView') {
      return deserialize<_i8yevrne.CalendarSchedulingInstanceResponsesView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingOccurrenceCancelRequest') {
      return deserialize<_ia8x0otq.CalendarSchedulingOccurrenceCancelRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingOccurrenceRestoreRequest') {
      return deserialize<_io2t7cny.CalendarSchedulingOccurrenceRestoreRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingParticipation') {
      return deserialize<_iot0xi24.CalendarSchedulingParticipation>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingPublicationKind') {
      return deserialize<_il38fbb4.CalendarSchedulingPublicationKind>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingReceipt') {
      return deserialize<_izftntkw.CalendarSchedulingReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarSchedulingReopenRequest') {
      return deserialize<_iv2f51nm.CalendarSchedulingReopenRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingReplyDocument') {
      return deserialize<_iqen8jmy.CalendarSchedulingReplyDocument>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingReplyOutcome') {
      return deserialize<_ikqvfn4d.CalendarSchedulingReplyOutcome>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingReplyReceipt') {
      return deserialize<_iwdevo6h.CalendarSchedulingReplyReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingReplySourceView') {
      return deserialize<_i2peuvqu.CalendarSchedulingReplySourceView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingResponsesView') {
      return deserialize<_ixbxcx0r.CalendarSchedulingResponsesView>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingSaveRequest') {
      return deserialize<_icabxeyo.CalendarSchedulingSaveRequest>(data['data']);
    }
    if (dataClassName == 'CalendarSchedulingView') {
      return deserialize<_is73suzs.CalendarSchedulingView>(data['data']);
    }
    if (dataClassName == 'CalendarSettingsUpdateRequest') {
      return deserialize<_i66us6t1.CalendarSettingsUpdateRequest>(data['data']);
    }
    if (dataClassName == 'CalendarSourceAdoptionRequest') {
      return deserialize<_i98lzah5.CalendarSourceAdoptionRequest>(data['data']);
    }
    if (dataClassName == 'CalendarSubjectAction') {
      return deserialize<_i41idnki.CalendarSubjectAction>(data['data']);
    }
    if (dataClassName == 'CalendarSubjectAvailability') {
      return deserialize<_imo3vsmf.CalendarSubjectAvailability>(data['data']);
    }
    if (dataClassName == 'CalendarSubjectChangeRequest') {
      return deserialize<_iuzjb8ji.CalendarSubjectChangeRequest>(data['data']);
    }
    if (dataClassName == 'CalendarSubjectFreeBusyExportRequest') {
      return deserialize<_i3eqorm2.CalendarSubjectFreeBusyExportRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSubjectFreeBusyPublishRequest') {
      return deserialize<_i63u4lba.CalendarSubjectFreeBusyPublishRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSubjectView') {
      return deserialize<_ir7mv910.CalendarSubjectView>(data['data']);
    }
    if (dataClassName == 'CalendarSupplementalMetadata') {
      return deserialize<_ixppc388.CalendarSupplementalMetadata>(data['data']);
    }
    if (dataClassName == 'CalendarSupplementalMetadataUpdateRequest') {
      return deserialize<_iqx8dg15.CalendarSupplementalMetadataUpdateRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskAssignee') {
      return deserialize<_ih5e3u6u.CalendarTaskAssignee>(data['data']);
    }
    if (dataClassName == 'CalendarTaskAssignmentsRequest') {
      return deserialize<_ipa1soge.CalendarTaskAssignmentsRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskContent') {
      return deserialize<_if7nbvl8.CalendarTaskContent>(data['data']);
    }
    if (dataClassName == 'CalendarTaskContentAction') {
      return deserialize<_ihwe765g.CalendarTaskContentAction>(data['data']);
    }
    if (dataClassName == 'CalendarTaskContentField') {
      return deserialize<_i496rta0.CalendarTaskContentField>(data['data']);
    }
    if (dataClassName == 'CalendarTaskCreateRequest') {
      return deserialize<_iipxdkwq.CalendarTaskCreateRequest>(data['data']);
    }
    if (dataClassName == 'CalendarTaskExportRequest') {
      return deserialize<_i10340hl.CalendarTaskExportRequest>(data['data']);
    }
    if (dataClassName == 'CalendarTaskExportSelection') {
      return deserialize<_i71mi7ri.CalendarTaskExportSelection>(data['data']);
    }
    if (dataClassName == 'CalendarTaskFieldGroup') {
      return deserialize<_isemqyyv.CalendarTaskFieldGroup>(data['data']);
    }
    if (dataClassName == 'CalendarTaskFutureContentAction') {
      return deserialize<_ingny0ca.CalendarTaskFutureContentAction>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskFutureContentAnchor') {
      return deserialize<_isfmshlq.CalendarTaskFutureContentAnchor>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskFutureContentChange') {
      return deserialize<_i3tz21th.CalendarTaskFutureContentChange>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskFutureContentRequest') {
      return deserialize<_i7nc78ed.CalendarTaskFutureContentRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskFutureContentRules') {
      return deserialize<_ia1d47u3.CalendarTaskFutureContentRules>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskHistoryEntry') {
      return deserialize<_idhalyap.CalendarTaskHistoryEntry>(data['data']);
    }
    if (dataClassName == 'CalendarTaskHistoryPage') {
      return deserialize<_ibsdsx6x.CalendarTaskHistoryPage>(data['data']);
    }
    if (dataClassName == 'CalendarTaskHistoryQuery') {
      return deserialize<_i1vdb6de.CalendarTaskHistoryQuery>(data['data']);
    }
    if (dataClassName == 'CalendarTaskImportRequest') {
      return deserialize<_isw8fcv3.CalendarTaskImportRequest>(data['data']);
    }
    if (dataClassName == 'CalendarTaskImportResult') {
      return deserialize<_izrxa9vy.CalendarTaskImportResult>(data['data']);
    }
    if (dataClassName == 'CalendarTaskOccurrence') {
      return deserialize<_isgg83d3.CalendarTaskOccurrence>(data['data']);
    }
    if (dataClassName == 'CalendarTaskOccurrenceContent') {
      return deserialize<_irmu5f0n.CalendarTaskOccurrenceContent>(data['data']);
    }
    if (dataClassName == 'CalendarTaskOccurrenceContentChange') {
      return deserialize<_isfljanw.CalendarTaskOccurrenceContentChange>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskOccurrenceContentRequest') {
      return deserialize<_iw338tmt.CalendarTaskOccurrenceContentRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskOccurrenceCutoffRequest') {
      return deserialize<_i9bpqwwt.CalendarTaskOccurrenceCutoffRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskOccurrencePreview') {
      return deserialize<_id9j5e7y.CalendarTaskOccurrencePreview>(data['data']);
    }
    if (dataClassName == 'CalendarTaskOccurrenceProgressRequest') {
      return deserialize<_irw24ank.CalendarTaskOccurrenceProgressRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskOccurrenceQuery') {
      return deserialize<_ixy579wj.CalendarTaskOccurrenceQuery>(data['data']);
    }
    if (dataClassName == 'CalendarTaskOccurrenceTimingRequest') {
      return deserialize<_ii9v7kdj.CalendarTaskOccurrenceTimingRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskPage') {
      return deserialize<_i276ujfk.CalendarTaskPage>(data['data']);
    }
    if (dataClassName == 'CalendarTaskProgress') {
      return deserialize<_ikcsq95s.CalendarTaskProgress>(data['data']);
    }
    if (dataClassName == 'CalendarTaskProgressAction') {
      return deserialize<_i6s7yrua.CalendarTaskProgressAction>(data['data']);
    }
    if (dataClassName == 'CalendarTaskProgressRequest') {
      return deserialize<_in6zlsph.CalendarTaskProgressRequest>(data['data']);
    }
    if (dataClassName == 'CalendarTaskProtocolVersion') {
      return deserialize<_iz9t6x1i.CalendarTaskProtocolVersion>(data['data']);
    }
    if (dataClassName == 'CalendarTaskReceipt') {
      return deserialize<_im9usybn.CalendarTaskReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarTaskReplaceReceipt') {
      return deserialize<_ib5z6spp.CalendarTaskReplaceReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarTaskReplaceRequest') {
      return deserialize<_ibpx2vjc.CalendarTaskReplaceRequest>(data['data']);
    }
    if (dataClassName == 'CalendarTaskReplaceResult') {
      return deserialize<_iyf2qeht.CalendarTaskReplaceResult>(data['data']);
    }
    if (dataClassName == 'CalendarTaskStatus') {
      return deserialize<_iiahrdev.CalendarTaskStatus>(data['data']);
    }
    if (dataClassName == 'CalendarTaskTextMetadataRequest') {
      return deserialize<_it8lhctx.CalendarTaskTextMetadataRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskTimeKind') {
      return deserialize<_ijhc2xsq.CalendarTaskTimeKind>(data['data']);
    }
    if (dataClassName == 'CalendarTaskTiming') {
      return deserialize<_i9h8y8lg.CalendarTaskTiming>(data['data']);
    }
    if (dataClassName == 'CalendarTaskUpdateRequest') {
      return deserialize<_in7cuxyg.CalendarTaskUpdateRequest>(data['data']);
    }
    if (dataClassName == 'CalendarTaskView') {
      return deserialize<_ii3yrr21.CalendarTaskView>(data['data']);
    }
    if (dataClassName == 'CalendarTextParameters') {
      return deserialize<_iffxqqc7.CalendarTextParameters>(data['data']);
    }
    if (dataClassName == 'CalendarTextVariant') {
      return deserialize<_itcy22f3.CalendarTextVariant>(data['data']);
    }
    if (dataClassName == 'CalendarView') {
      return deserialize<_ivspd2q7.CalendarView>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_notifications.')) {
      return _i9wvmat7.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(24),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  Object? dynamicFieldToJson(
    Object? object, {
    bool forProtocol = false,
  }) {
    if ((object is List || object is Set || object is Map) ||
        getClassNameForObject(object) != null) {
      return super.dynamicFieldToJson(object, forProtocol: forProtocol);
    }
    for (final protocol in _hostProtocols) {
      final className = protocol.getClassNameForObject(object);
      if (className == null) continue;
      final host = protocol.getModuleName();
      final wrapped = {
        'className': className.contains('.') ? className : '$host.$className',
        'data': object,
      };
      return forProtocol
          ? _isc.SerializationManager.toEncodableForProtocol(wrapped)
          : _isc.SerializationManager.toEncodable(wrapped);
    }
    return super.dynamicFieldToJson(object, forProtocol: forProtocol);
  }

  @override
  dynamic deserializeDynamicFieldValue(Object? value) {
    if (value == null) return null;
    if (value is! Map<String, dynamic> || value['className'] is! String) {
      throw FormatException(
        'Dynamic fields are encoded as a Map with className and data, but got '
        '${value.runtimeType} instead.',
      );
    }
    final className = value['className'] as String;
    for (final protocol in _hostProtocols) {
      final host = protocol.getModuleName();
      final hostPrefix = '$host.';
      if (className.startsWith(hostPrefix)) {
        final strippedClassName = className.substring(hostPrefix.length);
        if (strippedClassName.contains('.')) {
          throw FormatException(
            'Dynamic field className must not use multiple prefixes: $className',
          );
        }
        final hostData = Map<String, dynamic>.from(value);
        hostData['className'] = strippedClassName;
        return protocol.deserializeByClassName(hostData);
      }
    }
    if (className.contains('.')) {
      for (final protocol in _hostProtocols) {
        try {
          return protocol.deserializeByClassName(value);
        } on _isc.DeserializationClassNameNotFoundException catch (_) {}
      }
    }
    return deserializeByClassName(value);
  }

  @override
  String getModuleName() => 'serverpod_calendar';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i9wvmat7.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

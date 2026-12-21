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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_calendar_server/src/generated/calendar_alarm_view.dart'
    as _izvxtiv8;
import 'package:serverpod_calendar_server/src/generated/calendar_availability_view.dart'
    as _i6fuga80;
import 'package:serverpod_calendar_server/src/generated/calendar_event_counter_view.dart'
    as _in85ti94;
import 'package:serverpod_calendar_server/src/generated/calendar_event_field_group.dart'
    as _il5gdr09;
import 'package:serverpod_calendar_server/src/generated/calendar_field_group.dart'
    as _i3d02yxy;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_add_view.dart'
    as _ib6n0eqd;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_response_activity_view.dart'
    as _icy7qc8h;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_source_view.dart'
    as _ifi5u0vl;
import 'package:serverpod_calendar_server/src/generated/calendar_invitation_view.dart'
    as _ienzv1fd;
import 'package:serverpod_calendar_server/src/generated/calendar_scheduling_reply_source_view.dart'
    as _ivnk0jd2;
import 'package:serverpod_calendar_server/src/generated/calendar_subject_view.dart'
    as _iwx7nyid;
import 'package:serverpod_calendar_server/src/generated/calendar_task_field_group.dart'
    as _ik0gz7r1;
import 'package:serverpod_notifications_server/serverpod_notifications_server.dart'
    as _ik9lwgjh;

import 'calendar_alarm_action_kind.dart' as _ihv8htej;
import 'calendar_alarm_action_record.dart' as _ipt2851n;
import 'calendar_alarm_action_request.dart' as _ivvkdcds;
import 'calendar_alarm_action_view.dart' as _ixqjnkie;
import 'calendar_alarm_activity_kind.dart' as _ik5ajwd4;
import 'calendar_alarm_activity_page.dart' as _iruhg2yq;
import 'calendar_alarm_anchor.dart' as _iv448ru6;
import 'calendar_alarm_create_request.dart' as _iu47syqa;
import 'calendar_alarm_definition.dart' as _irif99jb;
import 'calendar_alarm_duration.dart' as _i1qnv8jf;
import 'calendar_alarm_firing_kind.dart' as _i8okwxwj;
import 'calendar_alarm_firing_record.dart' as _ihgh57kq;
import 'calendar_alarm_firing_state.dart' as _ihos0r46;
import 'calendar_alarm_firing_view.dart' as _i7xuciin;
import 'calendar_alarm_parent.dart' as _iiyuulin;
import 'calendar_alarm_parent_kind.dart' as _ig3zti62;
import 'calendar_alarm_plan_record.dart' as _iid4j1lu;
import 'calendar_alarm_plan_status.dart' as _irtomk7p;
import 'calendar_alarm_record.dart' as _iralscit;
import 'calendar_alarm_source_timings.dart' as _ig76ry9v;
import 'calendar_alarm_update_request.dart' as _im2lo7e9;
import 'calendar_alarm_view.dart' as _ie7u1nxa;
import 'calendar_attendee_counter_attempt_record.dart' as _ic8925x9;
import 'calendar_attendee_counter_command.dart' as _ivx59syk;
import 'calendar_attendee_counter_decline_record.dart' as _i3v7zr0g;
import 'calendar_attendee_counter_record.dart' as _ifejc2d8;
import 'calendar_attendee_counter_review.dart' as _i7dxvddy;
import 'calendar_attendee_counter_source.dart' as _ietlp4q9;
import 'calendar_attendee_counter_view.dart' as _ig0y3sua;
import 'calendar_attendee_refresh_attempt_record.dart' as _iqhys38p;
import 'calendar_attendee_refresh_command.dart' as _id6m67f7;
import 'calendar_attendee_refresh_record.dart' as _ivcrs9wl;
import 'calendar_attendee_refresh_view.dart' as _iyptnwhe;
import 'calendar_availability_category_group.dart' as _iywbqexh;
import 'calendar_availability_class.dart' as _iucw7bzg;
import 'calendar_availability_content.dart' as _ifxxil5c;
import 'calendar_availability_create_request.dart' as _iwwk2w9d;
import 'calendar_availability_data_record.dart' as _ie9je6js;
import 'calendar_availability_export_request.dart' as _ipddbn84;
import 'calendar_availability_export_selection.dart' as _incs3y0d;
import 'calendar_availability_extension.dart' as _ip5gybl4;
import 'calendar_availability_import_baseline.dart' as _ivv22qfn;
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
import 'calendar_availability_record.dart' as _inwzhb5r;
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
import 'calendar_counter_attempt_record.dart' as _ij7j48w5;
import 'calendar_counter_decline_record.dart' as _itcxbr5a;
import 'calendar_counter_ingress_record.dart' as _if22iqdc;
import 'calendar_counter_proposal_record.dart' as _i4tpvr8h;
import 'calendar_create_request.dart' as _i8chn2wc;
import 'calendar_cursor_record.dart' as _iptr9vfe;
import 'calendar_data_record.dart' as _ix6i00tg;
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
import 'calendar_event_data_record.dart' as _i23wc83s;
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
import 'calendar_event_future_content_rule.dart' as _ih1cjb2e;
import 'calendar_event_future_override.dart' as _imbjv41e;
import 'calendar_event_geographic_position.dart' as _iloy79hd;
import 'calendar_event_import_baseline.dart' as _iblybidp;
import 'calendar_event_import_request.dart' as _ixo47kyf;
import 'calendar_event_import_result.dart' as _iduchdjm;
import 'calendar_event_occurrence.dart' as _isyqnyev;
import 'calendar_event_occurrence_action.dart' as _icnciyzp;
import 'calendar_event_occurrence_change.dart' as _i7imxrlz;
import 'calendar_event_occurrence_content.dart' as _io4uvjqi;
import 'calendar_event_occurrence_content_change.dart' as _iikl1ga8;
import 'calendar_event_occurrence_content_request.dart' as _iaip8d0d;
import 'calendar_event_occurrence_cursor_state.dart' as _ij33d3qn;
import 'calendar_event_occurrence_list_item.dart' as _i6x6hm0f;
import 'calendar_event_occurrence_list_query.dart' as _iayv5gu3;
import 'calendar_event_occurrence_page.dart' as _ifm4sinz;
import 'calendar_event_occurrence_preview.dart' as _i1a4s0rt;
import 'calendar_event_occurrence_protocol_version.dart' as _im5iu6ju;
import 'calendar_event_occurrence_query.dart' as _ivs4ir3j;
import 'calendar_event_origin.dart' as _ipbrznp8;
import 'calendar_event_override_protocol_state.dart' as _iml0c566;
import 'calendar_event_page.dart' as _iaayjmj1;
import 'calendar_event_protocol_state.dart' as _i8iqsbco;
import 'calendar_event_protocol_version.dart' as _iblfo3t0;
import 'calendar_event_receipt.dart' as _i500bvo7;
import 'calendar_event_record.dart' as _ilvoe14z;
import 'calendar_event_recurrence.dart' as _iqxs44bf;
import 'calendar_event_replace_receipt.dart' as _ii1x02jx;
import 'calendar_event_replace_request.dart' as _ikx66n5r;
import 'calendar_event_replace_result.dart' as _ipzyec4h;
import 'calendar_event_resource_group.dart' as _iiajf89w;
import 'calendar_event_rule.dart' as _iovyzq1q;
import 'calendar_event_single_override.dart' as _iq1kxi25;
import 'calendar_event_source_alarm.dart' as _i4dai4jt;
import 'calendar_event_source_attachment.dart' as _i20i9qxn;
import 'calendar_event_source_category_group.dart' as _iui013s0;
import 'calendar_event_source_duration.dart' as _ie9apnqv;
import 'calendar_event_source_metadata.dart' as _ic57ts5d;
import 'calendar_event_source_participant.dart' as _iypom7ai;
import 'calendar_event_source_relationship.dart' as _iksc4ly9;
import 'calendar_event_source_text.dart' as _iwa6orjz;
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
import 'calendar_free_busy_attempt_record.dart' as _i9qlg9xh;
import 'calendar_free_busy_command_receipt.dart' as _i9q3ycvj;
import 'calendar_free_busy_command_record.dart' as _iz5yr1s4;
import 'calendar_free_busy_coverage.dart' as _ia3n9q23;
import 'calendar_free_busy_delivery_page.dart' as _iic8trbt;
import 'calendar_free_busy_delivery_record.dart' as _ioj1bdx8;
import 'calendar_free_busy_delivery_view.dart' as _i4xvuj0s;
import 'calendar_free_busy_exchange_cursor_state.dart' as _ig1fjwde;
import 'calendar_free_busy_ingress_receipt.dart' as _iuvx5swm;
import 'calendar_free_busy_ingress_receipt_record.dart' as _i8hb71ml;
import 'calendar_free_busy_kind.dart' as _izms466b;
import 'calendar_free_busy_message_page.dart' as _ix45g82h;
import 'calendar_free_busy_message_view.dart' as _iu6vjwqv;
import 'calendar_free_busy_outgoing_page.dart' as _ixc6x69o;
import 'calendar_free_busy_outgoing_view.dart' as _ilawc3ua;
import 'calendar_free_busy_period.dart' as _i82zcrxb;
import 'calendar_free_busy_publish_request.dart' as _i519q1rj;
import 'calendar_free_busy_query.dart' as _idid5g6i;
import 'calendar_free_busy_reply_request.dart' as _iudtc3li;
import 'calendar_free_busy_request_head_record.dart' as _iimxpfz2;
import 'calendar_free_busy_source_record.dart' as _iorszrc2;
import 'calendar_free_busy_source_reference_record.dart' as _i08sch8y;
import 'calendar_free_busy_view.dart' as _i3b615hg;
import 'calendar_identity_record.dart' as _ibccnfmr;
import 'calendar_image_link.dart' as _igf45b52;
import 'calendar_incoming_publication_add_request.dart' as _iw4tkvp1;
import 'calendar_incoming_publication_apply_request.dart' as _iwx57dr8;
import 'calendar_incoming_publication_bundle_link_view.dart' as _iuuwg5p1;
import 'calendar_incoming_publication_bundle_source_view.dart' as _i643jity;
import 'calendar_incoming_publication_command_receipt.dart' as _i81webjm;
import 'calendar_incoming_publication_component_version.dart' as _ifx9uy7a;
import 'calendar_incoming_publication_cursor_state.dart' as _ihr6rru8;
import 'calendar_incoming_publication_ingress_receipt.dart' as _i6qpukro;
import 'calendar_incoming_publication_kind.dart' as _ing1vpo7;
import 'calendar_incoming_publication_link_record.dart' as _iba1v3yx;
import 'calendar_incoming_publication_link_view.dart' as _iojcncoe;
import 'calendar_incoming_publication_outcome.dart' as _ireg3hht;
import 'calendar_incoming_publication_page.dart' as _ipev9cub;
import 'calendar_incoming_publication_query.dart' as _img1js07;
import 'calendar_incoming_publication_receipt_record.dart' as _ijdrntd4;
import 'calendar_incoming_publication_record.dart' as _ittb7kj7;
import 'calendar_incoming_publication_source_record.dart' as _ib91v9ex;
import 'calendar_incoming_publication_source_view.dart' as _ikrc1px6;
import 'calendar_incoming_publication_view.dart' as _i2n6sv2t;
import 'calendar_invitation_add_apply_receipt.dart' as _ie5yqb7g;
import 'calendar_invitation_add_command.dart' as _ithhp3sm;
import 'calendar_invitation_add_ingress_receipt.dart' as _i9qreb95;
import 'calendar_invitation_add_ingress_record.dart' as _ittwh0ra;
import 'calendar_invitation_add_record.dart' as _id18bqll;
import 'calendar_invitation_add_view.dart' as _ioif1psv;
import 'calendar_invitation_added_original_record.dart' as _ithh9ql3;
import 'calendar_invitation_adoption_receipt.dart' as _ib1s0vrr;
import 'calendar_invitation_adoption_request.dart' as _imimov8l;
import 'calendar_invitation_application_record.dart' as _i29jhvb3;
import 'calendar_invitation_application_view.dart' as _i8svxjh1;
import 'calendar_invitation_apply_receipt.dart' as _ic2yh4ry;
import 'calendar_invitation_apply_request.dart' as _iivrx0vm;
import 'calendar_invitation_bundle_application_view.dart' as _idg5aw79;
import 'calendar_invitation_bundle_component_version.dart' as _iu3tvjvj;
import 'calendar_invitation_bundle_occurrence_response_request.dart'
    as _iwp546an;
import 'calendar_invitation_bundle_occurrence_response_view.dart' as _inbjcy2u;
import 'calendar_invitation_document.dart' as _iwcng7rp;
import 'calendar_invitation_link_record.dart' as _ibnm4ujx;
import 'calendar_invitation_occurrence_application_record.dart' as _i48y6d6c;
import 'calendar_invitation_occurrence_application_view.dart' as _i15b7t0e;
import 'calendar_invitation_occurrence_apply_receipt.dart' as _iyajy5op;
import 'calendar_invitation_occurrence_apply_request.dart' as _ioottw62;
import 'calendar_invitation_outcome.dart' as _i98zwsq8;
import 'calendar_invitation_receipt.dart' as _iy372k0z;
import 'calendar_invitation_receipt_record.dart' as _i1bc5dpy;
import 'calendar_invitation_record.dart' as _igigle43;
import 'calendar_invitation_recurring_occurrence_response_request.dart'
    as _in08foqc;
import 'calendar_invitation_recurring_occurrence_response_view.dart'
    as _i1w0hlab;
import 'calendar_invitation_response_activity_view.dart' as _ip5pithb;
import 'calendar_invitation_response_attempt_record.dart' as _i3vdxm7o;
import 'calendar_invitation_response_choice.dart' as _il64jj9v;
import 'calendar_invitation_response_delivery_state.dart' as _iw51ozry;
import 'calendar_invitation_response_receipt.dart' as _ig6twu0d;
import 'calendar_invitation_response_record.dart' as _iifvkijq;
import 'calendar_invitation_response_request.dart' as _iw3qnr12;
import 'calendar_invitation_response_selection_evidence_record.dart'
    as _i3ua2zys;
import 'calendar_invitation_response_selection_head_record.dart' as _ibromdzr;
import 'calendar_invitation_response_selection_source_pin_record.dart'
    as _i61o1q8q;
import 'calendar_invitation_response_state_record.dart' as _i5cgrgck;
import 'calendar_invitation_response_view.dart' as _irmbkh1p;
import 'calendar_invitation_source_kind.dart' as _ilccsff7;
import 'calendar_invitation_source_record.dart' as _i3yqoryt;
import 'calendar_invitation_source_view.dart' as _itix6re9;
import 'calendar_invitation_suffix_attempt_record.dart' as _ipn90kwi;
import 'calendar_invitation_suffix_response_preview.dart' as _imk05b8r;
import 'calendar_invitation_suffix_response_receipt.dart' as _ie21cgh4;
import 'calendar_invitation_suffix_response_record.dart' as _ifqmsfkk;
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
import 'calendar_organizer_add_attempt_record.dart' as _i9lhqlzl;
import 'calendar_organizer_add_command.dart' as _icp3yxak;
import 'calendar_organizer_add_delivery_record.dart' as _iax2n5o0;
import 'calendar_organizer_add_receipt.dart' as _im1gkwhx;
import 'calendar_organizer_add_record.dart' as _ifujyaag;
import 'calendar_organizer_add_status.dart' as _im0hjcv7;
import 'calendar_page.dart' as _i0jfcg0j;
import 'calendar_presentation_update_request.dart' as _i9m9yk5s;
import 'calendar_protocol_identity.dart' as _iyrimg3m;
import 'calendar_protocol_metadata.dart' as _itchuj1l;
import 'calendar_protocol_metadata_update_request.dart' as _iyawor89;
import 'calendar_refresh_attempt_record.dart' as _ica3yhav;
import 'calendar_refresh_hint.dart' as _ifsfk5xq;
import 'calendar_refresh_page.dart' as _ij9vpzf6;
import 'calendar_refresh_request_record.dart' as _ib719dyb;
import 'calendar_refresh_resend_command.dart' as _ikhx3d3p;
import 'calendar_refresh_resend_receipt.dart' as _ibfxx8fm;
import 'calendar_refresh_resend_record.dart' as _ixv6dd3b;
import 'calendar_refresh_view.dart' as _i34hhk2q;
import 'calendar_scheduling_attempt_record.dart' as _i64utb1e;
import 'calendar_scheduling_attendee_response_record.dart' as _i577nx0c;
import 'calendar_scheduling_attendee_response_view.dart' as _itopoldj;
import 'calendar_scheduling_binding_purpose.dart' as _igxtgzw0;
import 'calendar_scheduling_cancel_request.dart' as _i4uu6f5m;
import 'calendar_scheduling_delivery_record.dart' as _iuidcanh;
import 'calendar_scheduling_delivery_state.dart' as _it5jr5tm;
import 'calendar_scheduling_delivery_view.dart' as _i63ky642;
import 'calendar_scheduling_future_cancel_request.dart' as _ihsj0hhk;
import 'calendar_scheduling_future_restore_request.dart' as _irhn2ly4;
import 'calendar_scheduling_instance_responses_view.dart' as _i8yevrne;
import 'calendar_scheduling_meeting_record.dart' as _ihlqfuoo;
import 'calendar_scheduling_occurrence_cancel_request.dart' as _ia8x0otq;
import 'calendar_scheduling_occurrence_restore_request.dart' as _io2t7cny;
import 'calendar_scheduling_participation.dart' as _iot0xi24;
import 'calendar_scheduling_publication_kind.dart' as _il38fbb4;
import 'calendar_scheduling_publication_record.dart' as _ivo2647b;
import 'calendar_scheduling_receipt.dart' as _izftntkw;
import 'calendar_scheduling_reopen_request.dart' as _iv2f51nm;
import 'calendar_scheduling_reply_batch_record.dart' as _iqqo8rik;
import 'calendar_scheduling_reply_document.dart' as _iqen8jmy;
import 'calendar_scheduling_reply_outcome.dart' as _ikqvfn4d;
import 'calendar_scheduling_reply_receipt.dart' as _iwdevo6h;
import 'calendar_scheduling_reply_receipt_record.dart' as _i0njii35;
import 'calendar_scheduling_reply_source_record.dart' as _ia855khw;
import 'calendar_scheduling_reply_source_view.dart' as _i2peuvqu;
import 'calendar_scheduling_responses_view.dart' as _ixbxcx0r;
import 'calendar_scheduling_save_request.dart' as _icabxeyo;
import 'calendar_scheduling_view.dart' as _is73suzs;
import 'calendar_scope_record.dart' as _i9mvj7kq;
import 'calendar_settings_update_request.dart' as _i66us6t1;
import 'calendar_source_adoption_request.dart' as _i98lzah5;
import 'calendar_subject_action.dart' as _i41idnki;
import 'calendar_subject_availability.dart' as _imo3vsmf;
import 'calendar_subject_change_request.dart' as _iuzjb8ji;
import 'calendar_subject_free_busy_export_request.dart' as _i3eqorm2;
import 'calendar_subject_free_busy_publish_request.dart' as _i63u4lba;
import 'calendar_subject_record.dart' as _i76vfrve;
import 'calendar_subject_view.dart' as _ir7mv910;
import 'calendar_supplemental_metadata.dart' as _ixppc388;
import 'calendar_supplemental_metadata_update_request.dart' as _iqx8dg15;
import 'calendar_task_assignee.dart' as _ih5e3u6u;
import 'calendar_task_assignments_request.dart' as _ipa1soge;
import 'calendar_task_content.dart' as _if7nbvl8;
import 'calendar_task_content_action.dart' as _ihwe765g;
import 'calendar_task_content_field.dart' as _i496rta0;
import 'calendar_task_create_request.dart' as _iipxdkwq;
import 'calendar_task_data_record.dart' as _ic8eedzw;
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
import 'calendar_task_history_record.dart' as _i6c7wo1p;
import 'calendar_task_import_baseline.dart' as _iqsm27bn;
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
import 'calendar_task_occurrence_record.dart' as _i3t5ry4r;
import 'calendar_task_occurrence_timing_request.dart' as _ii9v7kdj;
import 'calendar_task_page.dart' as _i276ujfk;
import 'calendar_task_progress.dart' as _ikcsq95s;
import 'calendar_task_progress_action.dart' as _i6s7yrua;
import 'calendar_task_progress_request.dart' as _in6zlsph;
import 'calendar_task_protocol_version.dart' as _iz9t6x1i;
import 'calendar_task_receipt.dart' as _im9usybn;
import 'calendar_task_record.dart' as _irbiaacf;
import 'calendar_task_replace_receipt.dart' as _ib5z6spp;
import 'calendar_task_replace_request.dart' as _ibpx2vjc;
import 'calendar_task_replace_result.dart' as _iyf2qeht;
import 'calendar_task_source_alarm.dart' as _i00avof0;
import 'calendar_task_source_attachment.dart' as _iuzk4pe3;
import 'calendar_task_source_category_group.dart' as _iic8eifm;
import 'calendar_task_source_component.dart' as _ivqadd6c;
import 'calendar_task_source_duration.dart' as _im8khkr9;
import 'calendar_task_source_metadata.dart' as _i76q6myt;
import 'calendar_task_source_participant.dart' as _iw6fme2j;
import 'calendar_task_source_relationship.dart' as _izyrs4yl;
import 'calendar_task_source_state.dart' as _it1pm24a;
import 'calendar_task_source_text.dart' as _i9mnuab5;
import 'calendar_task_status.dart' as _iiahrdev;
import 'calendar_task_text_metadata_request.dart' as _it8lhctx;
import 'calendar_task_time_kind.dart' as _ijhc2xsq;
import 'calendar_task_timing.dart' as _i9h8y8lg;
import 'calendar_task_update_request.dart' as _in7cuxyg;
import 'calendar_task_view.dart' as _ii3yrr21;
import 'calendar_text_parameters.dart' as _iffxqqc7;
import 'calendar_text_variant.dart' as _itcy22f3;
import 'calendar_timezone_activation_record.dart' as _ik4sx8xu;
import 'calendar_view.dart' as _ivspd2q7;
export 'calendar_alarm_action_kind.dart';
export 'calendar_alarm_action_record.dart';
export 'calendar_alarm_action_request.dart';
export 'calendar_alarm_action_view.dart';
export 'calendar_alarm_activity_kind.dart';
export 'calendar_alarm_activity_page.dart';
export 'calendar_alarm_anchor.dart';
export 'calendar_alarm_create_request.dart';
export 'calendar_alarm_definition.dart';
export 'calendar_alarm_duration.dart';
export 'calendar_alarm_firing_kind.dart';
export 'calendar_alarm_firing_record.dart';
export 'calendar_alarm_firing_state.dart';
export 'calendar_alarm_firing_view.dart';
export 'calendar_alarm_parent.dart';
export 'calendar_alarm_parent_kind.dart';
export 'calendar_alarm_plan_record.dart';
export 'calendar_alarm_plan_status.dart';
export 'calendar_alarm_record.dart';
export 'calendar_alarm_source_timings.dart';
export 'calendar_alarm_update_request.dart';
export 'calendar_alarm_view.dart';
export 'calendar_attendee_counter_attempt_record.dart';
export 'calendar_attendee_counter_command.dart';
export 'calendar_attendee_counter_decline_record.dart';
export 'calendar_attendee_counter_record.dart';
export 'calendar_attendee_counter_review.dart';
export 'calendar_attendee_counter_source.dart';
export 'calendar_attendee_counter_view.dart';
export 'calendar_attendee_refresh_attempt_record.dart';
export 'calendar_attendee_refresh_command.dart';
export 'calendar_attendee_refresh_record.dart';
export 'calendar_attendee_refresh_view.dart';
export 'calendar_availability_category_group.dart';
export 'calendar_availability_class.dart';
export 'calendar_availability_content.dart';
export 'calendar_availability_create_request.dart';
export 'calendar_availability_data_record.dart';
export 'calendar_availability_export_request.dart';
export 'calendar_availability_export_selection.dart';
export 'calendar_availability_extension.dart';
export 'calendar_availability_import_baseline.dart';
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
export 'calendar_availability_record.dart';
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
export 'calendar_counter_attempt_record.dart';
export 'calendar_counter_decline_record.dart';
export 'calendar_counter_ingress_record.dart';
export 'calendar_counter_proposal_record.dart';
export 'calendar_create_request.dart';
export 'calendar_cursor_record.dart';
export 'calendar_data_record.dart';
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
export 'calendar_event_data_record.dart';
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
export 'calendar_event_future_content_rule.dart';
export 'calendar_event_future_override.dart';
export 'calendar_event_geographic_position.dart';
export 'calendar_event_import_baseline.dart';
export 'calendar_event_import_request.dart';
export 'calendar_event_import_result.dart';
export 'calendar_event_occurrence.dart';
export 'calendar_event_occurrence_action.dart';
export 'calendar_event_occurrence_change.dart';
export 'calendar_event_occurrence_content.dart';
export 'calendar_event_occurrence_content_change.dart';
export 'calendar_event_occurrence_content_request.dart';
export 'calendar_event_occurrence_cursor_state.dart';
export 'calendar_event_occurrence_list_item.dart';
export 'calendar_event_occurrence_list_query.dart';
export 'calendar_event_occurrence_page.dart';
export 'calendar_event_occurrence_preview.dart';
export 'calendar_event_occurrence_protocol_version.dart';
export 'calendar_event_occurrence_query.dart';
export 'calendar_event_origin.dart';
export 'calendar_event_override_protocol_state.dart';
export 'calendar_event_page.dart';
export 'calendar_event_protocol_state.dart';
export 'calendar_event_protocol_version.dart';
export 'calendar_event_receipt.dart';
export 'calendar_event_record.dart';
export 'calendar_event_recurrence.dart';
export 'calendar_event_replace_receipt.dart';
export 'calendar_event_replace_request.dart';
export 'calendar_event_replace_result.dart';
export 'calendar_event_resource_group.dart';
export 'calendar_event_rule.dart';
export 'calendar_event_single_override.dart';
export 'calendar_event_source_alarm.dart';
export 'calendar_event_source_attachment.dart';
export 'calendar_event_source_category_group.dart';
export 'calendar_event_source_duration.dart';
export 'calendar_event_source_metadata.dart';
export 'calendar_event_source_participant.dart';
export 'calendar_event_source_relationship.dart';
export 'calendar_event_source_text.dart';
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
export 'calendar_free_busy_attempt_record.dart';
export 'calendar_free_busy_command_receipt.dart';
export 'calendar_free_busy_command_record.dart';
export 'calendar_free_busy_coverage.dart';
export 'calendar_free_busy_delivery_page.dart';
export 'calendar_free_busy_delivery_record.dart';
export 'calendar_free_busy_delivery_view.dart';
export 'calendar_free_busy_exchange_cursor_state.dart';
export 'calendar_free_busy_ingress_receipt.dart';
export 'calendar_free_busy_ingress_receipt_record.dart';
export 'calendar_free_busy_kind.dart';
export 'calendar_free_busy_message_page.dart';
export 'calendar_free_busy_message_view.dart';
export 'calendar_free_busy_outgoing_page.dart';
export 'calendar_free_busy_outgoing_view.dart';
export 'calendar_free_busy_period.dart';
export 'calendar_free_busy_publish_request.dart';
export 'calendar_free_busy_query.dart';
export 'calendar_free_busy_reply_request.dart';
export 'calendar_free_busy_request_head_record.dart';
export 'calendar_free_busy_source_record.dart';
export 'calendar_free_busy_source_reference_record.dart';
export 'calendar_free_busy_view.dart';
export 'calendar_identity_record.dart';
export 'calendar_image_link.dart';
export 'calendar_incoming_publication_add_request.dart';
export 'calendar_incoming_publication_apply_request.dart';
export 'calendar_incoming_publication_bundle_link_view.dart';
export 'calendar_incoming_publication_bundle_source_view.dart';
export 'calendar_incoming_publication_command_receipt.dart';
export 'calendar_incoming_publication_component_version.dart';
export 'calendar_incoming_publication_cursor_state.dart';
export 'calendar_incoming_publication_ingress_receipt.dart';
export 'calendar_incoming_publication_kind.dart';
export 'calendar_incoming_publication_link_record.dart';
export 'calendar_incoming_publication_link_view.dart';
export 'calendar_incoming_publication_outcome.dart';
export 'calendar_incoming_publication_page.dart';
export 'calendar_incoming_publication_query.dart';
export 'calendar_incoming_publication_receipt_record.dart';
export 'calendar_incoming_publication_record.dart';
export 'calendar_incoming_publication_source_record.dart';
export 'calendar_incoming_publication_source_view.dart';
export 'calendar_incoming_publication_view.dart';
export 'calendar_invitation_add_apply_receipt.dart';
export 'calendar_invitation_add_command.dart';
export 'calendar_invitation_add_ingress_receipt.dart';
export 'calendar_invitation_add_ingress_record.dart';
export 'calendar_invitation_add_record.dart';
export 'calendar_invitation_add_view.dart';
export 'calendar_invitation_added_original_record.dart';
export 'calendar_invitation_adoption_receipt.dart';
export 'calendar_invitation_adoption_request.dart';
export 'calendar_invitation_application_record.dart';
export 'calendar_invitation_application_view.dart';
export 'calendar_invitation_apply_receipt.dart';
export 'calendar_invitation_apply_request.dart';
export 'calendar_invitation_bundle_application_view.dart';
export 'calendar_invitation_bundle_component_version.dart';
export 'calendar_invitation_bundle_occurrence_response_request.dart';
export 'calendar_invitation_bundle_occurrence_response_view.dart';
export 'calendar_invitation_document.dart';
export 'calendar_invitation_link_record.dart';
export 'calendar_invitation_occurrence_application_record.dart';
export 'calendar_invitation_occurrence_application_view.dart';
export 'calendar_invitation_occurrence_apply_receipt.dart';
export 'calendar_invitation_occurrence_apply_request.dart';
export 'calendar_invitation_outcome.dart';
export 'calendar_invitation_receipt.dart';
export 'calendar_invitation_receipt_record.dart';
export 'calendar_invitation_record.dart';
export 'calendar_invitation_recurring_occurrence_response_request.dart';
export 'calendar_invitation_recurring_occurrence_response_view.dart';
export 'calendar_invitation_response_activity_view.dart';
export 'calendar_invitation_response_attempt_record.dart';
export 'calendar_invitation_response_choice.dart';
export 'calendar_invitation_response_delivery_state.dart';
export 'calendar_invitation_response_receipt.dart';
export 'calendar_invitation_response_record.dart';
export 'calendar_invitation_response_request.dart';
export 'calendar_invitation_response_selection_evidence_record.dart';
export 'calendar_invitation_response_selection_head_record.dart';
export 'calendar_invitation_response_selection_source_pin_record.dart';
export 'calendar_invitation_response_state_record.dart';
export 'calendar_invitation_response_view.dart';
export 'calendar_invitation_source_kind.dart';
export 'calendar_invitation_source_record.dart';
export 'calendar_invitation_source_view.dart';
export 'calendar_invitation_suffix_attempt_record.dart';
export 'calendar_invitation_suffix_response_preview.dart';
export 'calendar_invitation_suffix_response_receipt.dart';
export 'calendar_invitation_suffix_response_record.dart';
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
export 'calendar_organizer_add_attempt_record.dart';
export 'calendar_organizer_add_command.dart';
export 'calendar_organizer_add_delivery_record.dart';
export 'calendar_organizer_add_receipt.dart';
export 'calendar_organizer_add_record.dart';
export 'calendar_organizer_add_status.dart';
export 'calendar_page.dart';
export 'calendar_presentation_update_request.dart';
export 'calendar_protocol_identity.dart';
export 'calendar_protocol_metadata.dart';
export 'calendar_protocol_metadata_update_request.dart';
export 'calendar_refresh_attempt_record.dart';
export 'calendar_refresh_hint.dart';
export 'calendar_refresh_page.dart';
export 'calendar_refresh_request_record.dart';
export 'calendar_refresh_resend_command.dart';
export 'calendar_refresh_resend_receipt.dart';
export 'calendar_refresh_resend_record.dart';
export 'calendar_refresh_view.dart';
export 'calendar_scheduling_attempt_record.dart';
export 'calendar_scheduling_attendee_response_record.dart';
export 'calendar_scheduling_attendee_response_view.dart';
export 'calendar_scheduling_binding_purpose.dart';
export 'calendar_scheduling_cancel_request.dart';
export 'calendar_scheduling_delivery_record.dart';
export 'calendar_scheduling_delivery_state.dart';
export 'calendar_scheduling_delivery_view.dart';
export 'calendar_scheduling_future_cancel_request.dart';
export 'calendar_scheduling_future_restore_request.dart';
export 'calendar_scheduling_instance_responses_view.dart';
export 'calendar_scheduling_meeting_record.dart';
export 'calendar_scheduling_occurrence_cancel_request.dart';
export 'calendar_scheduling_occurrence_restore_request.dart';
export 'calendar_scheduling_participation.dart';
export 'calendar_scheduling_publication_kind.dart';
export 'calendar_scheduling_publication_record.dart';
export 'calendar_scheduling_receipt.dart';
export 'calendar_scheduling_reopen_request.dart';
export 'calendar_scheduling_reply_batch_record.dart';
export 'calendar_scheduling_reply_document.dart';
export 'calendar_scheduling_reply_outcome.dart';
export 'calendar_scheduling_reply_receipt.dart';
export 'calendar_scheduling_reply_receipt_record.dart';
export 'calendar_scheduling_reply_source_record.dart';
export 'calendar_scheduling_reply_source_view.dart';
export 'calendar_scheduling_responses_view.dart';
export 'calendar_scheduling_save_request.dart';
export 'calendar_scheduling_view.dart';
export 'calendar_scope_record.dart';
export 'calendar_settings_update_request.dart';
export 'calendar_source_adoption_request.dart';
export 'calendar_subject_action.dart';
export 'calendar_subject_availability.dart';
export 'calendar_subject_change_request.dart';
export 'calendar_subject_free_busy_export_request.dart';
export 'calendar_subject_free_busy_publish_request.dart';
export 'calendar_subject_record.dart';
export 'calendar_subject_view.dart';
export 'calendar_supplemental_metadata.dart';
export 'calendar_supplemental_metadata_update_request.dart';
export 'calendar_task_assignee.dart';
export 'calendar_task_assignments_request.dart';
export 'calendar_task_content.dart';
export 'calendar_task_content_action.dart';
export 'calendar_task_content_field.dart';
export 'calendar_task_create_request.dart';
export 'calendar_task_data_record.dart';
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
export 'calendar_task_history_record.dart';
export 'calendar_task_import_baseline.dart';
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
export 'calendar_task_occurrence_record.dart';
export 'calendar_task_occurrence_timing_request.dart';
export 'calendar_task_page.dart';
export 'calendar_task_progress.dart';
export 'calendar_task_progress_action.dart';
export 'calendar_task_progress_request.dart';
export 'calendar_task_protocol_version.dart';
export 'calendar_task_receipt.dart';
export 'calendar_task_record.dart';
export 'calendar_task_replace_receipt.dart';
export 'calendar_task_replace_request.dart';
export 'calendar_task_replace_result.dart';
export 'calendar_task_source_alarm.dart';
export 'calendar_task_source_attachment.dart';
export 'calendar_task_source_category_group.dart';
export 'calendar_task_source_component.dart';
export 'calendar_task_source_duration.dart';
export 'calendar_task_source_metadata.dart';
export 'calendar_task_source_participant.dart';
export 'calendar_task_source_relationship.dart';
export 'calendar_task_source_state.dart';
export 'calendar_task_source_text.dart';
export 'calendar_task_status.dart';
export 'calendar_task_text_metadata_request.dart';
export 'calendar_task_time_kind.dart';
export 'calendar_task_timing.dart';
export 'calendar_task_update_request.dart';
export 'calendar_task_view.dart';
export 'calendar_text_parameters.dart';
export 'calendar_text_variant.dart';
export 'calendar_timezone_activation_record.dart';
export 'calendar_view.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  final Set<_is.SerializationManager> _hostProtocols = {};

  @override
  _is.ProtocolDeserialization
  get deserializationMetadata => _is.ProtocolDeserialization.cached(
    this,
    types: const [
      _is.getType<_ihv8htej.CalendarAlarmActionKind>,
      _is.getType<_ipt2851n.CalendarAlarmActionRecord>,
      _is.getType<_ivvkdcds.CalendarAlarmActionRequest>,
      _is.getType<_ixqjnkie.CalendarAlarmActionView>,
      _is.getType<_ik5ajwd4.CalendarAlarmActivityKind>,
      _is.getType<_iruhg2yq.CalendarAlarmActivityPage>,
      _is.getType<_iv448ru6.CalendarAlarmAnchor>,
      _is.getType<_iu47syqa.CalendarAlarmCreateRequest>,
      _is.getType<_irif99jb.CalendarAlarmDefinition>,
      _is.getType<_i1qnv8jf.CalendarAlarmDuration>,
      _is.getType<_i8okwxwj.CalendarAlarmFiringKind>,
      _is.getType<_ihgh57kq.CalendarAlarmFiringRecord>,
      _is.getType<_ihos0r46.CalendarAlarmFiringState>,
      _is.getType<_i7xuciin.CalendarAlarmFiringView>,
      _is.getType<_iiyuulin.CalendarAlarmParent>,
      _is.getType<_ig3zti62.CalendarAlarmParentKind>,
      _is.getType<_iid4j1lu.CalendarAlarmPlanRecord>,
      _is.getType<_irtomk7p.CalendarAlarmPlanStatus>,
      _is.getType<_iralscit.CalendarAlarmRecord>,
      _is.getType<_ig76ry9v.CalendarAlarmSourceTimings>,
      _is.getType<_im2lo7e9.CalendarAlarmUpdateRequest>,
      _is.getType<_ie7u1nxa.CalendarAlarmView>,
      _is.getType<_ic8925x9.CalendarAttendeeCounterAttemptRecord>,
      _is.getType<_ivx59syk.CalendarAttendeeCounterCommand>,
      _is.getType<_i3v7zr0g.CalendarAttendeeCounterDeclineRecord>,
      _is.getType<_ifejc2d8.CalendarAttendeeCounterRecord>,
      _is.getType<_i7dxvddy.CalendarAttendeeCounterReview>,
      _is.getType<_ietlp4q9.CalendarAttendeeCounterSource>,
      _is.getType<_ig0y3sua.CalendarAttendeeCounterView>,
      _is.getType<_iqhys38p.CalendarAttendeeRefreshAttemptRecord>,
      _is.getType<_id6m67f7.CalendarAttendeeRefreshCommand>,
      _is.getType<_ivcrs9wl.CalendarAttendeeRefreshRecord>,
      _is.getType<_iyptnwhe.CalendarAttendeeRefreshView>,
      _is.getType<_iywbqexh.CalendarAvailabilityCategoryGroup>,
      _is.getType<_iucw7bzg.CalendarAvailabilityClass>,
      _is.getType<_ifxxil5c.CalendarAvailabilityContent>,
      _is.getType<_iwwk2w9d.CalendarAvailabilityCreateRequest>,
      _is.getType<_ie9je6js.CalendarAvailabilityDataRecord>,
      _is.getType<_ipddbn84.CalendarAvailabilityExportRequest>,
      _is.getType<_incs3y0d.CalendarAvailabilityExportSelection>,
      _is.getType<_ip5gybl4.CalendarAvailabilityExtension>,
      _is.getType<_ivv22qfn.CalendarAvailabilityImportBaseline>,
      _is.getType<_i6rm14nf.CalendarAvailabilityImportRequest>,
      _is.getType<_iyvmsn4t.CalendarAvailabilityImportResult>,
      _is.getType<_i7tpo82q.CalendarAvailabilityOccurrenceChange>,
      _is.getType<_inpm99jj.CalendarAvailabilityOccurrencePreview>,
      _is.getType<_iv6wf0pl.CalendarAvailabilityOccurrenceQuery>,
      _is.getType<_i8tf9h36.CalendarAvailabilityOpening>,
      _is.getType<_id5ke9r5.CalendarAvailabilityOpeningEdits>,
      _is.getType<_ix3hb3ib.CalendarAvailabilityOpeningProtocolState>,
      _is.getType<_i5oc0nlo.CalendarAvailabilityOrganizer>,
      _is.getType<_i33h9mr5.CalendarAvailabilityOverrideProtocolState>,
      _is.getType<_ib9yzivj.CalendarAvailabilityProtocolState>,
      _is.getType<_is1luycx.CalendarAvailabilityReceipt>,
      _is.getType<_inwzhb5r.CalendarAvailabilityRecord>,
      _is.getType<_iiw2d6as.CalendarAvailabilityReplaceReceipt>,
      _is.getType<_ir631vai.CalendarAvailabilityReplaceRequest>,
      _is.getType<_itahk50i.CalendarAvailabilityReplaceResult>,
      _is.getType<_iam4llos.CalendarAvailabilitySearchMode>,
      _is.getType<_idixoqjq.CalendarAvailabilitySearchQuery>,
      _is.getType<_i99fx1rw.CalendarAvailabilitySearchView>,
      _is.getType<_i45h4t8f.CalendarAvailabilitySlot>,
      _is.getType<_i15w6qdl.CalendarAvailabilitySourceMetadata>,
      _is.getType<_iwbqbnec.CalendarAvailabilityTarget>,
      _is.getType<_itw42wa3.CalendarAvailabilityText>,
      _is.getType<_ipbm7ji7.CalendarAvailabilityTextParameters>,
      _is.getType<_igv5u6jv.CalendarAvailabilityUpdateRequest>,
      _is.getType<_izmf6fpk.CalendarAvailabilityView>,
      _is.getType<_icnza73c.CalendarCategory>,
      _is.getType<_i9j129by.CalendarCategoryFilter>,
      _is.getType<_ij7j48w5.CalendarCounterAttemptRecord>,
      _is.getType<_itcxbr5a.CalendarCounterDeclineRecord>,
      _is.getType<_if22iqdc.CalendarCounterIngressRecord>,
      _is.getType<_i4tpvr8h.CalendarCounterProposalRecord>,
      _is.getType<_i8chn2wc.CalendarCreateRequest>,
      _is.getType<_iptr9vfe.CalendarCursorRecord>,
      _is.getType<_ix6i00tg.CalendarDataRecord>,
      _is.getType<_iq7751s4.CalendarEventByDay>,
      _is.getType<_i1bb5k1r.CalendarEventCivil>,
      _is.getType<_id4cvk34.CalendarEventContent>,
      _is.getType<_ing6pwn6.CalendarEventContentAction>,
      _is.getType<_ipyf9yt3.CalendarEventContentField>,
      _is.getType<_i35m1yx0.CalendarEventCounterDecision>,
      _is.getType<_imuicpsh.CalendarEventCounterDisposition>,
      _is.getType<_i4ekuuhl.CalendarEventCounterReceipt>,
      _is.getType<_i49wseus.CalendarEventCounterView>,
      _is.getType<_i0orp171.CalendarEventCreateRequest>,
      _is.getType<_i23wc83s.CalendarEventDataRecord>,
      _is.getType<_i0bvx67a.CalendarEventDescriptiveMetadata>,
      _is.getType<_ibq0xtgn.CalendarEventDescriptiveRequest>,
      _is.getType<_idn2i48l.CalendarEventDuration>,
      _is.getType<_ifgpnp3a.CalendarEventExportRequest>,
      _is.getType<_ijug927r.CalendarEventExportSelection>,
      _is.getType<_iftiwkuj.CalendarEventFieldGroup>,
      _is.getType<_i2q54gr5.CalendarEventFrequency>,
      _is.getType<_i6xceo5e.CalendarEventFutureContentAction>,
      _is.getType<_iz0iq46x.CalendarEventFutureContentAnchor>,
      _is.getType<_iyqlyy5g.CalendarEventFutureContentChange>,
      _is.getType<_i4qtofm1.CalendarEventFutureContentRequest>,
      _is.getType<_ih1cjb2e.CalendarEventFutureContentRule>,
      _is.getType<_imbjv41e.CalendarEventFutureOverride>,
      _is.getType<_iloy79hd.CalendarEventGeographicPosition>,
      _is.getType<_iblybidp.CalendarEventImportBaseline>,
      _is.getType<_ixo47kyf.CalendarEventImportRequest>,
      _is.getType<_iduchdjm.CalendarEventImportResult>,
      _is.getType<_isyqnyev.CalendarEventOccurrence>,
      _is.getType<_icnciyzp.CalendarEventOccurrenceAction>,
      _is.getType<_i7imxrlz.CalendarEventOccurrenceChange>,
      _is.getType<_io4uvjqi.CalendarEventOccurrenceContent>,
      _is.getType<_iikl1ga8.CalendarEventOccurrenceContentChange>,
      _is.getType<_iaip8d0d.CalendarEventOccurrenceContentRequest>,
      _is.getType<_ij33d3qn.CalendarEventOccurrenceCursorState>,
      _is.getType<_i6x6hm0f.CalendarEventOccurrenceListItem>,
      _is.getType<_iayv5gu3.CalendarEventOccurrenceListQuery>,
      _is.getType<_ifm4sinz.CalendarEventOccurrencePage>,
      _is.getType<_i1a4s0rt.CalendarEventOccurrencePreview>,
      _is.getType<_im5iu6ju.CalendarEventOccurrenceProtocolVersion>,
      _is.getType<_ivs4ir3j.CalendarEventOccurrenceQuery>,
      _is.getType<_ipbrznp8.CalendarEventOrigin>,
      _is.getType<_iml0c566.CalendarEventOverrideProtocolState>,
      _is.getType<_iaayjmj1.CalendarEventPage>,
      _is.getType<_i8iqsbco.CalendarEventProtocolState>,
      _is.getType<_iblfo3t0.CalendarEventProtocolVersion>,
      _is.getType<_i500bvo7.CalendarEventReceipt>,
      _is.getType<_ilvoe14z.CalendarEventRecord>,
      _is.getType<_iqxs44bf.CalendarEventRecurrence>,
      _is.getType<_ii1x02jx.CalendarEventReplaceReceipt>,
      _is.getType<_ikx66n5r.CalendarEventReplaceRequest>,
      _is.getType<_ipzyec4h.CalendarEventReplaceResult>,
      _is.getType<_iiajf89w.CalendarEventResourceGroup>,
      _is.getType<_iovyzq1q.CalendarEventRule>,
      _is.getType<_iq1kxi25.CalendarEventSingleOverride>,
      _is.getType<_i4dai4jt.CalendarEventSourceAlarm>,
      _is.getType<_i20i9qxn.CalendarEventSourceAttachment>,
      _is.getType<_iui013s0.CalendarEventSourceCategoryGroup>,
      _is.getType<_ie9apnqv.CalendarEventSourceDuration>,
      _is.getType<_ic57ts5d.CalendarEventSourceMetadata>,
      _is.getType<_iypom7ai.CalendarEventSourceParticipant>,
      _is.getType<_iksc4ly9.CalendarEventSourceRelationship>,
      _is.getType<_iwa6orjz.CalendarEventSourceText>,
      _is.getType<_ivzxk9bc.CalendarEventStatus>,
      _is.getType<_i3kbbl30.CalendarEventStatusRequest>,
      _is.getType<_iswwug34.CalendarEventTextMetadataRequest>,
      _is.getType<_isfojy12.CalendarEventTextParameters>,
      _is.getType<_idbnuf6y.CalendarEventTimeKind>,
      _is.getType<_ieswiaty.CalendarEventTiming>,
      _is.getType<_ijijze99.CalendarEventTimingOverrides>,
      _is.getType<_iwjkdwy7.CalendarEventTransparency>,
      _is.getType<_i3ofr0ug.CalendarEventUpdateRequest>,
      _is.getType<_iqr733fy.CalendarEventView>,
      _is.getType<_ioicq9ju.CalendarException>,
      _is.getType<_i7h2f30k.CalendarFailureCode>,
      _is.getType<_i73hgz1s.CalendarFieldGroup>,
      _is.getType<_i9qlg9xh.CalendarFreeBusyAttemptRecord>,
      _is.getType<_i9q3ycvj.CalendarFreeBusyCommandReceipt>,
      _is.getType<_iz5yr1s4.CalendarFreeBusyCommandRecord>,
      _is.getType<_ia3n9q23.CalendarFreeBusyCoverage>,
      _is.getType<_iic8trbt.CalendarFreeBusyDeliveryPage>,
      _is.getType<_ioj1bdx8.CalendarFreeBusyDeliveryRecord>,
      _is.getType<_i4xvuj0s.CalendarFreeBusyDeliveryView>,
      _is.getType<_ig1fjwde.CalendarFreeBusyExchangeCursorState>,
      _is.getType<_iuvx5swm.CalendarFreeBusyIngressReceipt>,
      _is.getType<_i8hb71ml.CalendarFreeBusyIngressReceiptRecord>,
      _is.getType<_izms466b.CalendarFreeBusyKind>,
      _is.getType<_ix45g82h.CalendarFreeBusyMessagePage>,
      _is.getType<_iu6vjwqv.CalendarFreeBusyMessageView>,
      _is.getType<_ixc6x69o.CalendarFreeBusyOutgoingPage>,
      _is.getType<_ilawc3ua.CalendarFreeBusyOutgoingView>,
      _is.getType<_i82zcrxb.CalendarFreeBusyPeriod>,
      _is.getType<_i519q1rj.CalendarFreeBusyPublishRequest>,
      _is.getType<_idid5g6i.CalendarFreeBusyQuery>,
      _is.getType<_iudtc3li.CalendarFreeBusyReplyRequest>,
      _is.getType<_iimxpfz2.CalendarFreeBusyRequestHeadRecord>,
      _is.getType<_iorszrc2.CalendarFreeBusySourceRecord>,
      _is.getType<_i08sch8y.CalendarFreeBusySourceReferenceRecord>,
      _is.getType<_i3b615hg.CalendarFreeBusyView>,
      _is.getType<_ibccnfmr.CalendarIdentityRecord>,
      _is.getType<_igf45b52.CalendarImageLink>,
      _is.getType<_iw4tkvp1.CalendarIncomingPublicationAddRequest>,
      _is.getType<_iwx57dr8.CalendarIncomingPublicationApplyRequest>,
      _is.getType<_iuuwg5p1.CalendarIncomingPublicationBundleLinkView>,
      _is.getType<_i643jity.CalendarIncomingPublicationBundleSourceView>,
      _is.getType<_i81webjm.CalendarIncomingPublicationCommandReceipt>,
      _is.getType<_ifx9uy7a.CalendarIncomingPublicationComponentVersion>,
      _is.getType<_ihr6rru8.CalendarIncomingPublicationCursorState>,
      _is.getType<_i6qpukro.CalendarIncomingPublicationIngressReceipt>,
      _is.getType<_ing1vpo7.CalendarIncomingPublicationKind>,
      _is.getType<_iba1v3yx.CalendarIncomingPublicationLinkRecord>,
      _is.getType<_iojcncoe.CalendarIncomingPublicationLinkView>,
      _is.getType<_ireg3hht.CalendarIncomingPublicationOutcome>,
      _is.getType<_ipev9cub.CalendarIncomingPublicationPage>,
      _is.getType<_img1js07.CalendarIncomingPublicationQuery>,
      _is.getType<_ijdrntd4.CalendarIncomingPublicationReceiptRecord>,
      _is.getType<_ittb7kj7.CalendarIncomingPublicationRecord>,
      _is.getType<_ib91v9ex.CalendarIncomingPublicationSourceRecord>,
      _is.getType<_ikrc1px6.CalendarIncomingPublicationSourceView>,
      _is.getType<_i2n6sv2t.CalendarIncomingPublicationView>,
      _is.getType<_ie5yqb7g.CalendarInvitationAddApplyReceipt>,
      _is.getType<_ithhp3sm.CalendarInvitationAddCommand>,
      _is.getType<_i9qreb95.CalendarInvitationAddIngressReceipt>,
      _is.getType<_ittwh0ra.CalendarInvitationAddIngressRecord>,
      _is.getType<_id18bqll.CalendarInvitationAddRecord>,
      _is.getType<_ioif1psv.CalendarInvitationAddView>,
      _is.getType<_ithh9ql3.CalendarInvitationAddedOriginalRecord>,
      _is.getType<_ib1s0vrr.CalendarInvitationAdoptionReceipt>,
      _is.getType<_imimov8l.CalendarInvitationAdoptionRequest>,
      _is.getType<_i29jhvb3.CalendarInvitationApplicationRecord>,
      _is.getType<_i8svxjh1.CalendarInvitationApplicationView>,
      _is.getType<_ic2yh4ry.CalendarInvitationApplyReceipt>,
      _is.getType<_iivrx0vm.CalendarInvitationApplyRequest>,
      _is.getType<_idg5aw79.CalendarInvitationBundleApplicationView>,
      _is.getType<_iu3tvjvj.CalendarInvitationBundleComponentVersion>,
      _is.getType<_iwp546an.CalendarInvitationBundleOccurrenceResponseRequest>,
      _is.getType<_inbjcy2u.CalendarInvitationBundleOccurrenceResponseView>,
      _is.getType<_iwcng7rp.CalendarInvitationDocument>,
      _is.getType<_ibnm4ujx.CalendarInvitationLinkRecord>,
      _is.getType<_i48y6d6c.CalendarInvitationOccurrenceApplicationRecord>,
      _is.getType<_i15b7t0e.CalendarInvitationOccurrenceApplicationView>,
      _is.getType<_iyajy5op.CalendarInvitationOccurrenceApplyReceipt>,
      _is.getType<_ioottw62.CalendarInvitationOccurrenceApplyRequest>,
      _is.getType<_i98zwsq8.CalendarInvitationOutcome>,
      _is.getType<_iy372k0z.CalendarInvitationReceipt>,
      _is.getType<_i1bc5dpy.CalendarInvitationReceiptRecord>,
      _is.getType<_igigle43.CalendarInvitationRecord>,
      _is.getType<
        _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest
      >,
      _is.getType<_i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView>,
      _is.getType<_ip5pithb.CalendarInvitationResponseActivityView>,
      _is.getType<_i3vdxm7o.CalendarInvitationResponseAttemptRecord>,
      _is.getType<_il64jj9v.CalendarInvitationResponseChoice>,
      _is.getType<_iw51ozry.CalendarInvitationResponseDeliveryState>,
      _is.getType<_ig6twu0d.CalendarInvitationResponseReceipt>,
      _is.getType<_iifvkijq.CalendarInvitationResponseRecord>,
      _is.getType<_iw3qnr12.CalendarInvitationResponseRequest>,
      _is.getType<_i3ua2zys.CalendarInvitationResponseSelectionEvidenceRecord>,
      _is.getType<_ibromdzr.CalendarInvitationResponseSelectionHeadRecord>,
      _is.getType<_i61o1q8q.CalendarInvitationResponseSelectionSourcePinRecord>,
      _is.getType<_i5cgrgck.CalendarInvitationResponseStateRecord>,
      _is.getType<_irmbkh1p.CalendarInvitationResponseView>,
      _is.getType<_ilccsff7.CalendarInvitationSourceKind>,
      _is.getType<_i3yqoryt.CalendarInvitationSourceRecord>,
      _is.getType<_itix6re9.CalendarInvitationSourceView>,
      _is.getType<_ipn90kwi.CalendarInvitationSuffixAttemptRecord>,
      _is.getType<_imk05b8r.CalendarInvitationSuffixResponsePreview>,
      _is.getType<_ie21cgh4.CalendarInvitationSuffixResponseReceipt>,
      _is.getType<_ifqmsfkk.CalendarInvitationSuffixResponseRecord>,
      _is.getType<_ihpz9x52.CalendarInvitationSuffixResponseRequest>,
      _is.getType<_i3lxyy4g.CalendarInvitationSuffixResponseTarget>,
      _is.getType<_ifs5c7mj.CalendarInvitationView>,
      _is.getType<_i3iolgr8.CalendarItemCategoryGroup>,
      _is.getType<_itx19m90.CalendarItemComment>,
      _is.getType<_i12tuyl5.CalendarItemTextMetadataField>,
      _is.getType<_ikwi9ryb.CalendarItemTextMetadataPatch>,
      _is.getType<_i759fw3a.CalendarMetadataUpdateRequest>,
      _is.getType<_iq0eskk0.CalendarMutationReceipt>,
      _is.getType<_itts4qyp.CalendarNoRuleFallback>,
      _is.getType<_i9lhqlzl.CalendarOrganizerAddAttemptRecord>,
      _is.getType<_icp3yxak.CalendarOrganizerAddCommand>,
      _is.getType<_iax2n5o0.CalendarOrganizerAddDeliveryRecord>,
      _is.getType<_im1gkwhx.CalendarOrganizerAddReceipt>,
      _is.getType<_ifujyaag.CalendarOrganizerAddRecord>,
      _is.getType<_im0hjcv7.CalendarOrganizerAddStatus>,
      _is.getType<_i0jfcg0j.CalendarPage>,
      _is.getType<_i9m9yk5s.CalendarPresentationUpdateRequest>,
      _is.getType<_iyrimg3m.CalendarProtocolIdentity>,
      _is.getType<_itchuj1l.CalendarProtocolMetadata>,
      _is.getType<_iyawor89.CalendarProtocolMetadataUpdateRequest>,
      _is.getType<_ica3yhav.CalendarRefreshAttemptRecord>,
      _is.getType<_ifsfk5xq.CalendarRefreshHint>,
      _is.getType<_ij9vpzf6.CalendarRefreshPage>,
      _is.getType<_ib719dyb.CalendarRefreshRequestRecord>,
      _is.getType<_ikhx3d3p.CalendarRefreshResendCommand>,
      _is.getType<_ibfxx8fm.CalendarRefreshResendReceipt>,
      _is.getType<_ixv6dd3b.CalendarRefreshResendRecord>,
      _is.getType<_i34hhk2q.CalendarRefreshView>,
      _is.getType<_i64utb1e.CalendarSchedulingAttemptRecord>,
      _is.getType<_i577nx0c.CalendarSchedulingAttendeeResponseRecord>,
      _is.getType<_itopoldj.CalendarSchedulingAttendeeResponseView>,
      _is.getType<_igxtgzw0.CalendarSchedulingBindingPurpose>,
      _is.getType<_i4uu6f5m.CalendarSchedulingCancelRequest>,
      _is.getType<_iuidcanh.CalendarSchedulingDeliveryRecord>,
      _is.getType<_it5jr5tm.CalendarSchedulingDeliveryState>,
      _is.getType<_i63ky642.CalendarSchedulingDeliveryView>,
      _is.getType<_ihsj0hhk.CalendarSchedulingFutureCancelRequest>,
      _is.getType<_irhn2ly4.CalendarSchedulingFutureRestoreRequest>,
      _is.getType<_i8yevrne.CalendarSchedulingInstanceResponsesView>,
      _is.getType<_ihlqfuoo.CalendarSchedulingMeetingRecord>,
      _is.getType<_ia8x0otq.CalendarSchedulingOccurrenceCancelRequest>,
      _is.getType<_io2t7cny.CalendarSchedulingOccurrenceRestoreRequest>,
      _is.getType<_iot0xi24.CalendarSchedulingParticipation>,
      _is.getType<_il38fbb4.CalendarSchedulingPublicationKind>,
      _is.getType<_ivo2647b.CalendarSchedulingPublicationRecord>,
      _is.getType<_izftntkw.CalendarSchedulingReceipt>,
      _is.getType<_iv2f51nm.CalendarSchedulingReopenRequest>,
      _is.getType<_iqqo8rik.CalendarSchedulingReplyBatchRecord>,
      _is.getType<_iqen8jmy.CalendarSchedulingReplyDocument>,
      _is.getType<_ikqvfn4d.CalendarSchedulingReplyOutcome>,
      _is.getType<_iwdevo6h.CalendarSchedulingReplyReceipt>,
      _is.getType<_i0njii35.CalendarSchedulingReplyReceiptRecord>,
      _is.getType<_ia855khw.CalendarSchedulingReplySourceRecord>,
      _is.getType<_i2peuvqu.CalendarSchedulingReplySourceView>,
      _is.getType<_ixbxcx0r.CalendarSchedulingResponsesView>,
      _is.getType<_icabxeyo.CalendarSchedulingSaveRequest>,
      _is.getType<_is73suzs.CalendarSchedulingView>,
      _is.getType<_i9mvj7kq.CalendarScopeRecord>,
      _is.getType<_i66us6t1.CalendarSettingsUpdateRequest>,
      _is.getType<_i98lzah5.CalendarSourceAdoptionRequest>,
      _is.getType<_i41idnki.CalendarSubjectAction>,
      _is.getType<_imo3vsmf.CalendarSubjectAvailability>,
      _is.getType<_iuzjb8ji.CalendarSubjectChangeRequest>,
      _is.getType<_i3eqorm2.CalendarSubjectFreeBusyExportRequest>,
      _is.getType<_i63u4lba.CalendarSubjectFreeBusyPublishRequest>,
      _is.getType<_i76vfrve.CalendarSubjectRecord>,
      _is.getType<_ir7mv910.CalendarSubjectView>,
      _is.getType<_ixppc388.CalendarSupplementalMetadata>,
      _is.getType<_iqx8dg15.CalendarSupplementalMetadataUpdateRequest>,
      _is.getType<_ih5e3u6u.CalendarTaskAssignee>,
      _is.getType<_ipa1soge.CalendarTaskAssignmentsRequest>,
      _is.getType<_if7nbvl8.CalendarTaskContent>,
      _is.getType<_ihwe765g.CalendarTaskContentAction>,
      _is.getType<_i496rta0.CalendarTaskContentField>,
      _is.getType<_iipxdkwq.CalendarTaskCreateRequest>,
      _is.getType<_ic8eedzw.CalendarTaskDataRecord>,
      _is.getType<_i10340hl.CalendarTaskExportRequest>,
      _is.getType<_i71mi7ri.CalendarTaskExportSelection>,
      _is.getType<_isemqyyv.CalendarTaskFieldGroup>,
      _is.getType<_ingny0ca.CalendarTaskFutureContentAction>,
      _is.getType<_isfmshlq.CalendarTaskFutureContentAnchor>,
      _is.getType<_i3tz21th.CalendarTaskFutureContentChange>,
      _is.getType<_i7nc78ed.CalendarTaskFutureContentRequest>,
      _is.getType<_ia1d47u3.CalendarTaskFutureContentRules>,
      _is.getType<_idhalyap.CalendarTaskHistoryEntry>,
      _is.getType<_ibsdsx6x.CalendarTaskHistoryPage>,
      _is.getType<_i1vdb6de.CalendarTaskHistoryQuery>,
      _is.getType<_i6c7wo1p.CalendarTaskHistoryRecord>,
      _is.getType<_iqsm27bn.CalendarTaskImportBaseline>,
      _is.getType<_isw8fcv3.CalendarTaskImportRequest>,
      _is.getType<_izrxa9vy.CalendarTaskImportResult>,
      _is.getType<_isgg83d3.CalendarTaskOccurrence>,
      _is.getType<_irmu5f0n.CalendarTaskOccurrenceContent>,
      _is.getType<_isfljanw.CalendarTaskOccurrenceContentChange>,
      _is.getType<_iw338tmt.CalendarTaskOccurrenceContentRequest>,
      _is.getType<_i9bpqwwt.CalendarTaskOccurrenceCutoffRequest>,
      _is.getType<_id9j5e7y.CalendarTaskOccurrencePreview>,
      _is.getType<_irw24ank.CalendarTaskOccurrenceProgressRequest>,
      _is.getType<_ixy579wj.CalendarTaskOccurrenceQuery>,
      _is.getType<_i3t5ry4r.CalendarTaskOccurrenceRecord>,
      _is.getType<_ii9v7kdj.CalendarTaskOccurrenceTimingRequest>,
      _is.getType<_i276ujfk.CalendarTaskPage>,
      _is.getType<_ikcsq95s.CalendarTaskProgress>,
      _is.getType<_i6s7yrua.CalendarTaskProgressAction>,
      _is.getType<_in6zlsph.CalendarTaskProgressRequest>,
      _is.getType<_iz9t6x1i.CalendarTaskProtocolVersion>,
      _is.getType<_im9usybn.CalendarTaskReceipt>,
      _is.getType<_irbiaacf.CalendarTaskRecord>,
      _is.getType<_ib5z6spp.CalendarTaskReplaceReceipt>,
      _is.getType<_ibpx2vjc.CalendarTaskReplaceRequest>,
      _is.getType<_iyf2qeht.CalendarTaskReplaceResult>,
      _is.getType<_i00avof0.CalendarTaskSourceAlarm>,
      _is.getType<_iuzk4pe3.CalendarTaskSourceAttachment>,
      _is.getType<_iic8eifm.CalendarTaskSourceCategoryGroup>,
      _is.getType<_ivqadd6c.CalendarTaskSourceComponent>,
      _is.getType<_im8khkr9.CalendarTaskSourceDuration>,
      _is.getType<_i76q6myt.CalendarTaskSourceMetadata>,
      _is.getType<_iw6fme2j.CalendarTaskSourceParticipant>,
      _is.getType<_izyrs4yl.CalendarTaskSourceRelationship>,
      _is.getType<_it1pm24a.CalendarTaskSourceState>,
      _is.getType<_i9mnuab5.CalendarTaskSourceText>,
      _is.getType<_iiahrdev.CalendarTaskStatus>,
      _is.getType<_it8lhctx.CalendarTaskTextMetadataRequest>,
      _is.getType<_ijhc2xsq.CalendarTaskTimeKind>,
      _is.getType<_i9h8y8lg.CalendarTaskTiming>,
      _is.getType<_in7cuxyg.CalendarTaskUpdateRequest>,
      _is.getType<_ii3yrr21.CalendarTaskView>,
      _is.getType<_iffxqqc7.CalendarTextParameters>,
      _is.getType<_itcy22f3.CalendarTextVariant>,
      _is.getType<_ik4sx8xu.CalendarTimezoneActivationRecord>,
      _is.getType<_ivspd2q7.CalendarView>,
      _is.getType<_ihv8htej.CalendarAlarmActionKind?>,
      _is.getType<_ipt2851n.CalendarAlarmActionRecord?>,
      _is.getType<_ivvkdcds.CalendarAlarmActionRequest?>,
      _is.getType<_ixqjnkie.CalendarAlarmActionView?>,
      _is.getType<_ik5ajwd4.CalendarAlarmActivityKind?>,
      _is.getType<_iruhg2yq.CalendarAlarmActivityPage?>,
      _is.getType<_iv448ru6.CalendarAlarmAnchor?>,
      _is.getType<_iu47syqa.CalendarAlarmCreateRequest?>,
      _is.getType<_irif99jb.CalendarAlarmDefinition?>,
      _is.getType<_i1qnv8jf.CalendarAlarmDuration?>,
      _is.getType<_i8okwxwj.CalendarAlarmFiringKind?>,
      _is.getType<_ihgh57kq.CalendarAlarmFiringRecord?>,
      _is.getType<_ihos0r46.CalendarAlarmFiringState?>,
      _is.getType<_i7xuciin.CalendarAlarmFiringView?>,
      _is.getType<_iiyuulin.CalendarAlarmParent?>,
      _is.getType<_ig3zti62.CalendarAlarmParentKind?>,
      _is.getType<_iid4j1lu.CalendarAlarmPlanRecord?>,
      _is.getType<_irtomk7p.CalendarAlarmPlanStatus?>,
      _is.getType<_iralscit.CalendarAlarmRecord?>,
      _is.getType<_ig76ry9v.CalendarAlarmSourceTimings?>,
      _is.getType<_im2lo7e9.CalendarAlarmUpdateRequest?>,
      _is.getType<_ie7u1nxa.CalendarAlarmView?>,
      _is.getType<_ic8925x9.CalendarAttendeeCounterAttemptRecord?>,
      _is.getType<_ivx59syk.CalendarAttendeeCounterCommand?>,
      _is.getType<_i3v7zr0g.CalendarAttendeeCounterDeclineRecord?>,
      _is.getType<_ifejc2d8.CalendarAttendeeCounterRecord?>,
      _is.getType<_i7dxvddy.CalendarAttendeeCounterReview?>,
      _is.getType<_ietlp4q9.CalendarAttendeeCounterSource?>,
      _is.getType<_ig0y3sua.CalendarAttendeeCounterView?>,
      _is.getType<_iqhys38p.CalendarAttendeeRefreshAttemptRecord?>,
      _is.getType<_id6m67f7.CalendarAttendeeRefreshCommand?>,
      _is.getType<_ivcrs9wl.CalendarAttendeeRefreshRecord?>,
      _is.getType<_iyptnwhe.CalendarAttendeeRefreshView?>,
      _is.getType<_iywbqexh.CalendarAvailabilityCategoryGroup?>,
      _is.getType<_iucw7bzg.CalendarAvailabilityClass?>,
      _is.getType<_ifxxil5c.CalendarAvailabilityContent?>,
      _is.getType<_iwwk2w9d.CalendarAvailabilityCreateRequest?>,
      _is.getType<_ie9je6js.CalendarAvailabilityDataRecord?>,
      _is.getType<_ipddbn84.CalendarAvailabilityExportRequest?>,
      _is.getType<_incs3y0d.CalendarAvailabilityExportSelection?>,
      _is.getType<_ip5gybl4.CalendarAvailabilityExtension?>,
      _is.getType<_ivv22qfn.CalendarAvailabilityImportBaseline?>,
      _is.getType<_i6rm14nf.CalendarAvailabilityImportRequest?>,
      _is.getType<_iyvmsn4t.CalendarAvailabilityImportResult?>,
      _is.getType<_i7tpo82q.CalendarAvailabilityOccurrenceChange?>,
      _is.getType<_inpm99jj.CalendarAvailabilityOccurrencePreview?>,
      _is.getType<_iv6wf0pl.CalendarAvailabilityOccurrenceQuery?>,
      _is.getType<_i8tf9h36.CalendarAvailabilityOpening?>,
      _is.getType<_id5ke9r5.CalendarAvailabilityOpeningEdits?>,
      _is.getType<_ix3hb3ib.CalendarAvailabilityOpeningProtocolState?>,
      _is.getType<_i5oc0nlo.CalendarAvailabilityOrganizer?>,
      _is.getType<_i33h9mr5.CalendarAvailabilityOverrideProtocolState?>,
      _is.getType<_ib9yzivj.CalendarAvailabilityProtocolState?>,
      _is.getType<_is1luycx.CalendarAvailabilityReceipt?>,
      _is.getType<_inwzhb5r.CalendarAvailabilityRecord?>,
      _is.getType<_iiw2d6as.CalendarAvailabilityReplaceReceipt?>,
      _is.getType<_ir631vai.CalendarAvailabilityReplaceRequest?>,
      _is.getType<_itahk50i.CalendarAvailabilityReplaceResult?>,
      _is.getType<_iam4llos.CalendarAvailabilitySearchMode?>,
      _is.getType<_idixoqjq.CalendarAvailabilitySearchQuery?>,
      _is.getType<_i99fx1rw.CalendarAvailabilitySearchView?>,
      _is.getType<_i45h4t8f.CalendarAvailabilitySlot?>,
      _is.getType<_i15w6qdl.CalendarAvailabilitySourceMetadata?>,
      _is.getType<_iwbqbnec.CalendarAvailabilityTarget?>,
      _is.getType<_itw42wa3.CalendarAvailabilityText?>,
      _is.getType<_ipbm7ji7.CalendarAvailabilityTextParameters?>,
      _is.getType<_igv5u6jv.CalendarAvailabilityUpdateRequest?>,
      _is.getType<_izmf6fpk.CalendarAvailabilityView?>,
      _is.getType<_icnza73c.CalendarCategory?>,
      _is.getType<_i9j129by.CalendarCategoryFilter?>,
      _is.getType<_ij7j48w5.CalendarCounterAttemptRecord?>,
      _is.getType<_itcxbr5a.CalendarCounterDeclineRecord?>,
      _is.getType<_if22iqdc.CalendarCounterIngressRecord?>,
      _is.getType<_i4tpvr8h.CalendarCounterProposalRecord?>,
      _is.getType<_i8chn2wc.CalendarCreateRequest?>,
      _is.getType<_iptr9vfe.CalendarCursorRecord?>,
      _is.getType<_ix6i00tg.CalendarDataRecord?>,
      _is.getType<_iq7751s4.CalendarEventByDay?>,
      _is.getType<_i1bb5k1r.CalendarEventCivil?>,
      _is.getType<_id4cvk34.CalendarEventContent?>,
      _is.getType<_ing6pwn6.CalendarEventContentAction?>,
      _is.getType<_ipyf9yt3.CalendarEventContentField?>,
      _is.getType<_i35m1yx0.CalendarEventCounterDecision?>,
      _is.getType<_imuicpsh.CalendarEventCounterDisposition?>,
      _is.getType<_i4ekuuhl.CalendarEventCounterReceipt?>,
      _is.getType<_i49wseus.CalendarEventCounterView?>,
      _is.getType<_i0orp171.CalendarEventCreateRequest?>,
      _is.getType<_i23wc83s.CalendarEventDataRecord?>,
      _is.getType<_i0bvx67a.CalendarEventDescriptiveMetadata?>,
      _is.getType<_ibq0xtgn.CalendarEventDescriptiveRequest?>,
      _is.getType<_idn2i48l.CalendarEventDuration?>,
      _is.getType<_ifgpnp3a.CalendarEventExportRequest?>,
      _is.getType<_ijug927r.CalendarEventExportSelection?>,
      _is.getType<_iftiwkuj.CalendarEventFieldGroup?>,
      _is.getType<_i2q54gr5.CalendarEventFrequency?>,
      _is.getType<_i6xceo5e.CalendarEventFutureContentAction?>,
      _is.getType<_iz0iq46x.CalendarEventFutureContentAnchor?>,
      _is.getType<_iyqlyy5g.CalendarEventFutureContentChange?>,
      _is.getType<_i4qtofm1.CalendarEventFutureContentRequest?>,
      _is.getType<_ih1cjb2e.CalendarEventFutureContentRule?>,
      _is.getType<_imbjv41e.CalendarEventFutureOverride?>,
      _is.getType<_iloy79hd.CalendarEventGeographicPosition?>,
      _is.getType<_iblybidp.CalendarEventImportBaseline?>,
      _is.getType<_ixo47kyf.CalendarEventImportRequest?>,
      _is.getType<_iduchdjm.CalendarEventImportResult?>,
      _is.getType<_isyqnyev.CalendarEventOccurrence?>,
      _is.getType<_icnciyzp.CalendarEventOccurrenceAction?>,
      _is.getType<_i7imxrlz.CalendarEventOccurrenceChange?>,
      _is.getType<_io4uvjqi.CalendarEventOccurrenceContent?>,
      _is.getType<_iikl1ga8.CalendarEventOccurrenceContentChange?>,
      _is.getType<_iaip8d0d.CalendarEventOccurrenceContentRequest?>,
      _is.getType<_ij33d3qn.CalendarEventOccurrenceCursorState?>,
      _is.getType<_i6x6hm0f.CalendarEventOccurrenceListItem?>,
      _is.getType<_iayv5gu3.CalendarEventOccurrenceListQuery?>,
      _is.getType<_ifm4sinz.CalendarEventOccurrencePage?>,
      _is.getType<_i1a4s0rt.CalendarEventOccurrencePreview?>,
      _is.getType<_im5iu6ju.CalendarEventOccurrenceProtocolVersion?>,
      _is.getType<_ivs4ir3j.CalendarEventOccurrenceQuery?>,
      _is.getType<_ipbrznp8.CalendarEventOrigin?>,
      _is.getType<_iml0c566.CalendarEventOverrideProtocolState?>,
      _is.getType<_iaayjmj1.CalendarEventPage?>,
      _is.getType<_i8iqsbco.CalendarEventProtocolState?>,
      _is.getType<_iblfo3t0.CalendarEventProtocolVersion?>,
      _is.getType<_i500bvo7.CalendarEventReceipt?>,
      _is.getType<_ilvoe14z.CalendarEventRecord?>,
      _is.getType<_iqxs44bf.CalendarEventRecurrence?>,
      _is.getType<_ii1x02jx.CalendarEventReplaceReceipt?>,
      _is.getType<_ikx66n5r.CalendarEventReplaceRequest?>,
      _is.getType<_ipzyec4h.CalendarEventReplaceResult?>,
      _is.getType<_iiajf89w.CalendarEventResourceGroup?>,
      _is.getType<_iovyzq1q.CalendarEventRule?>,
      _is.getType<_iq1kxi25.CalendarEventSingleOverride?>,
      _is.getType<_i4dai4jt.CalendarEventSourceAlarm?>,
      _is.getType<_i20i9qxn.CalendarEventSourceAttachment?>,
      _is.getType<_iui013s0.CalendarEventSourceCategoryGroup?>,
      _is.getType<_ie9apnqv.CalendarEventSourceDuration?>,
      _is.getType<_ic57ts5d.CalendarEventSourceMetadata?>,
      _is.getType<_iypom7ai.CalendarEventSourceParticipant?>,
      _is.getType<_iksc4ly9.CalendarEventSourceRelationship?>,
      _is.getType<_iwa6orjz.CalendarEventSourceText?>,
      _is.getType<_ivzxk9bc.CalendarEventStatus?>,
      _is.getType<_i3kbbl30.CalendarEventStatusRequest?>,
      _is.getType<_iswwug34.CalendarEventTextMetadataRequest?>,
      _is.getType<_isfojy12.CalendarEventTextParameters?>,
      _is.getType<_idbnuf6y.CalendarEventTimeKind?>,
      _is.getType<_ieswiaty.CalendarEventTiming?>,
      _is.getType<_ijijze99.CalendarEventTimingOverrides?>,
      _is.getType<_iwjkdwy7.CalendarEventTransparency?>,
      _is.getType<_i3ofr0ug.CalendarEventUpdateRequest?>,
      _is.getType<_iqr733fy.CalendarEventView?>,
      _is.getType<_ioicq9ju.CalendarException?>,
      _is.getType<_i7h2f30k.CalendarFailureCode?>,
      _is.getType<_i73hgz1s.CalendarFieldGroup?>,
      _is.getType<_i9qlg9xh.CalendarFreeBusyAttemptRecord?>,
      _is.getType<_i9q3ycvj.CalendarFreeBusyCommandReceipt?>,
      _is.getType<_iz5yr1s4.CalendarFreeBusyCommandRecord?>,
      _is.getType<_ia3n9q23.CalendarFreeBusyCoverage?>,
      _is.getType<_iic8trbt.CalendarFreeBusyDeliveryPage?>,
      _is.getType<_ioj1bdx8.CalendarFreeBusyDeliveryRecord?>,
      _is.getType<_i4xvuj0s.CalendarFreeBusyDeliveryView?>,
      _is.getType<_ig1fjwde.CalendarFreeBusyExchangeCursorState?>,
      _is.getType<_iuvx5swm.CalendarFreeBusyIngressReceipt?>,
      _is.getType<_i8hb71ml.CalendarFreeBusyIngressReceiptRecord?>,
      _is.getType<_izms466b.CalendarFreeBusyKind?>,
      _is.getType<_ix45g82h.CalendarFreeBusyMessagePage?>,
      _is.getType<_iu6vjwqv.CalendarFreeBusyMessageView?>,
      _is.getType<_ixc6x69o.CalendarFreeBusyOutgoingPage?>,
      _is.getType<_ilawc3ua.CalendarFreeBusyOutgoingView?>,
      _is.getType<_i82zcrxb.CalendarFreeBusyPeriod?>,
      _is.getType<_i519q1rj.CalendarFreeBusyPublishRequest?>,
      _is.getType<_idid5g6i.CalendarFreeBusyQuery?>,
      _is.getType<_iudtc3li.CalendarFreeBusyReplyRequest?>,
      _is.getType<_iimxpfz2.CalendarFreeBusyRequestHeadRecord?>,
      _is.getType<_iorszrc2.CalendarFreeBusySourceRecord?>,
      _is.getType<_i08sch8y.CalendarFreeBusySourceReferenceRecord?>,
      _is.getType<_i3b615hg.CalendarFreeBusyView?>,
      _is.getType<_ibccnfmr.CalendarIdentityRecord?>,
      _is.getType<_igf45b52.CalendarImageLink?>,
      _is.getType<_iw4tkvp1.CalendarIncomingPublicationAddRequest?>,
      _is.getType<_iwx57dr8.CalendarIncomingPublicationApplyRequest?>,
      _is.getType<_iuuwg5p1.CalendarIncomingPublicationBundleLinkView?>,
      _is.getType<_i643jity.CalendarIncomingPublicationBundleSourceView?>,
      _is.getType<_i81webjm.CalendarIncomingPublicationCommandReceipt?>,
      _is.getType<_ifx9uy7a.CalendarIncomingPublicationComponentVersion?>,
      _is.getType<_ihr6rru8.CalendarIncomingPublicationCursorState?>,
      _is.getType<_i6qpukro.CalendarIncomingPublicationIngressReceipt?>,
      _is.getType<_ing1vpo7.CalendarIncomingPublicationKind?>,
      _is.getType<_iba1v3yx.CalendarIncomingPublicationLinkRecord?>,
      _is.getType<_iojcncoe.CalendarIncomingPublicationLinkView?>,
      _is.getType<_ireg3hht.CalendarIncomingPublicationOutcome?>,
      _is.getType<_ipev9cub.CalendarIncomingPublicationPage?>,
      _is.getType<_img1js07.CalendarIncomingPublicationQuery?>,
      _is.getType<_ijdrntd4.CalendarIncomingPublicationReceiptRecord?>,
      _is.getType<_ittb7kj7.CalendarIncomingPublicationRecord?>,
      _is.getType<_ib91v9ex.CalendarIncomingPublicationSourceRecord?>,
      _is.getType<_ikrc1px6.CalendarIncomingPublicationSourceView?>,
      _is.getType<_i2n6sv2t.CalendarIncomingPublicationView?>,
      _is.getType<_ie5yqb7g.CalendarInvitationAddApplyReceipt?>,
      _is.getType<_ithhp3sm.CalendarInvitationAddCommand?>,
      _is.getType<_i9qreb95.CalendarInvitationAddIngressReceipt?>,
      _is.getType<_ittwh0ra.CalendarInvitationAddIngressRecord?>,
      _is.getType<_id18bqll.CalendarInvitationAddRecord?>,
      _is.getType<_ioif1psv.CalendarInvitationAddView?>,
      _is.getType<_ithh9ql3.CalendarInvitationAddedOriginalRecord?>,
      _is.getType<_ib1s0vrr.CalendarInvitationAdoptionReceipt?>,
      _is.getType<_imimov8l.CalendarInvitationAdoptionRequest?>,
      _is.getType<_i29jhvb3.CalendarInvitationApplicationRecord?>,
      _is.getType<_i8svxjh1.CalendarInvitationApplicationView?>,
      _is.getType<_ic2yh4ry.CalendarInvitationApplyReceipt?>,
      _is.getType<_iivrx0vm.CalendarInvitationApplyRequest?>,
      _is.getType<_idg5aw79.CalendarInvitationBundleApplicationView?>,
      _is.getType<_iu3tvjvj.CalendarInvitationBundleComponentVersion?>,
      _is.getType<_iwp546an.CalendarInvitationBundleOccurrenceResponseRequest?>,
      _is.getType<_inbjcy2u.CalendarInvitationBundleOccurrenceResponseView?>,
      _is.getType<_iwcng7rp.CalendarInvitationDocument?>,
      _is.getType<_ibnm4ujx.CalendarInvitationLinkRecord?>,
      _is.getType<_i48y6d6c.CalendarInvitationOccurrenceApplicationRecord?>,
      _is.getType<_i15b7t0e.CalendarInvitationOccurrenceApplicationView?>,
      _is.getType<_iyajy5op.CalendarInvitationOccurrenceApplyReceipt?>,
      _is.getType<_ioottw62.CalendarInvitationOccurrenceApplyRequest?>,
      _is.getType<_i98zwsq8.CalendarInvitationOutcome?>,
      _is.getType<_iy372k0z.CalendarInvitationReceipt?>,
      _is.getType<_i1bc5dpy.CalendarInvitationReceiptRecord?>,
      _is.getType<_igigle43.CalendarInvitationRecord?>,
      _is.getType<
        _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest?
      >,
      _is.getType<_i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView?>,
      _is.getType<_ip5pithb.CalendarInvitationResponseActivityView?>,
      _is.getType<_i3vdxm7o.CalendarInvitationResponseAttemptRecord?>,
      _is.getType<_il64jj9v.CalendarInvitationResponseChoice?>,
      _is.getType<_iw51ozry.CalendarInvitationResponseDeliveryState?>,
      _is.getType<_ig6twu0d.CalendarInvitationResponseReceipt?>,
      _is.getType<_iifvkijq.CalendarInvitationResponseRecord?>,
      _is.getType<_iw3qnr12.CalendarInvitationResponseRequest?>,
      _is.getType<_i3ua2zys.CalendarInvitationResponseSelectionEvidenceRecord?>,
      _is.getType<_ibromdzr.CalendarInvitationResponseSelectionHeadRecord?>,
      _is.getType<
        _i61o1q8q.CalendarInvitationResponseSelectionSourcePinRecord?
      >,
      _is.getType<_i5cgrgck.CalendarInvitationResponseStateRecord?>,
      _is.getType<_irmbkh1p.CalendarInvitationResponseView?>,
      _is.getType<_ilccsff7.CalendarInvitationSourceKind?>,
      _is.getType<_i3yqoryt.CalendarInvitationSourceRecord?>,
      _is.getType<_itix6re9.CalendarInvitationSourceView?>,
      _is.getType<_ipn90kwi.CalendarInvitationSuffixAttemptRecord?>,
      _is.getType<_imk05b8r.CalendarInvitationSuffixResponsePreview?>,
      _is.getType<_ie21cgh4.CalendarInvitationSuffixResponseReceipt?>,
      _is.getType<_ifqmsfkk.CalendarInvitationSuffixResponseRecord?>,
      _is.getType<_ihpz9x52.CalendarInvitationSuffixResponseRequest?>,
      _is.getType<_i3lxyy4g.CalendarInvitationSuffixResponseTarget?>,
      _is.getType<_ifs5c7mj.CalendarInvitationView?>,
      _is.getType<_i3iolgr8.CalendarItemCategoryGroup?>,
      _is.getType<_itx19m90.CalendarItemComment?>,
      _is.getType<_i12tuyl5.CalendarItemTextMetadataField?>,
      _is.getType<_ikwi9ryb.CalendarItemTextMetadataPatch?>,
      _is.getType<_i759fw3a.CalendarMetadataUpdateRequest?>,
      _is.getType<_iq0eskk0.CalendarMutationReceipt?>,
      _is.getType<_itts4qyp.CalendarNoRuleFallback?>,
      _is.getType<_i9lhqlzl.CalendarOrganizerAddAttemptRecord?>,
      _is.getType<_icp3yxak.CalendarOrganizerAddCommand?>,
      _is.getType<_iax2n5o0.CalendarOrganizerAddDeliveryRecord?>,
      _is.getType<_im1gkwhx.CalendarOrganizerAddReceipt?>,
      _is.getType<_ifujyaag.CalendarOrganizerAddRecord?>,
      _is.getType<_im0hjcv7.CalendarOrganizerAddStatus?>,
      _is.getType<_i0jfcg0j.CalendarPage?>,
      _is.getType<_i9m9yk5s.CalendarPresentationUpdateRequest?>,
      _is.getType<_iyrimg3m.CalendarProtocolIdentity?>,
      _is.getType<_itchuj1l.CalendarProtocolMetadata?>,
      _is.getType<_iyawor89.CalendarProtocolMetadataUpdateRequest?>,
      _is.getType<_ica3yhav.CalendarRefreshAttemptRecord?>,
      _is.getType<_ifsfk5xq.CalendarRefreshHint?>,
      _is.getType<_ij9vpzf6.CalendarRefreshPage?>,
      _is.getType<_ib719dyb.CalendarRefreshRequestRecord?>,
      _is.getType<_ikhx3d3p.CalendarRefreshResendCommand?>,
      _is.getType<_ibfxx8fm.CalendarRefreshResendReceipt?>,
      _is.getType<_ixv6dd3b.CalendarRefreshResendRecord?>,
      _is.getType<_i34hhk2q.CalendarRefreshView?>,
      _is.getType<_i64utb1e.CalendarSchedulingAttemptRecord?>,
      _is.getType<_i577nx0c.CalendarSchedulingAttendeeResponseRecord?>,
      _is.getType<_itopoldj.CalendarSchedulingAttendeeResponseView?>,
      _is.getType<_igxtgzw0.CalendarSchedulingBindingPurpose?>,
      _is.getType<_i4uu6f5m.CalendarSchedulingCancelRequest?>,
      _is.getType<_iuidcanh.CalendarSchedulingDeliveryRecord?>,
      _is.getType<_it5jr5tm.CalendarSchedulingDeliveryState?>,
      _is.getType<_i63ky642.CalendarSchedulingDeliveryView?>,
      _is.getType<_ihsj0hhk.CalendarSchedulingFutureCancelRequest?>,
      _is.getType<_irhn2ly4.CalendarSchedulingFutureRestoreRequest?>,
      _is.getType<_i8yevrne.CalendarSchedulingInstanceResponsesView?>,
      _is.getType<_ihlqfuoo.CalendarSchedulingMeetingRecord?>,
      _is.getType<_ia8x0otq.CalendarSchedulingOccurrenceCancelRequest?>,
      _is.getType<_io2t7cny.CalendarSchedulingOccurrenceRestoreRequest?>,
      _is.getType<_iot0xi24.CalendarSchedulingParticipation?>,
      _is.getType<_il38fbb4.CalendarSchedulingPublicationKind?>,
      _is.getType<_ivo2647b.CalendarSchedulingPublicationRecord?>,
      _is.getType<_izftntkw.CalendarSchedulingReceipt?>,
      _is.getType<_iv2f51nm.CalendarSchedulingReopenRequest?>,
      _is.getType<_iqqo8rik.CalendarSchedulingReplyBatchRecord?>,
      _is.getType<_iqen8jmy.CalendarSchedulingReplyDocument?>,
      _is.getType<_ikqvfn4d.CalendarSchedulingReplyOutcome?>,
      _is.getType<_iwdevo6h.CalendarSchedulingReplyReceipt?>,
      _is.getType<_i0njii35.CalendarSchedulingReplyReceiptRecord?>,
      _is.getType<_ia855khw.CalendarSchedulingReplySourceRecord?>,
      _is.getType<_i2peuvqu.CalendarSchedulingReplySourceView?>,
      _is.getType<_ixbxcx0r.CalendarSchedulingResponsesView?>,
      _is.getType<_icabxeyo.CalendarSchedulingSaveRequest?>,
      _is.getType<_is73suzs.CalendarSchedulingView?>,
      _is.getType<_i9mvj7kq.CalendarScopeRecord?>,
      _is.getType<_i66us6t1.CalendarSettingsUpdateRequest?>,
      _is.getType<_i98lzah5.CalendarSourceAdoptionRequest?>,
      _is.getType<_i41idnki.CalendarSubjectAction?>,
      _is.getType<_imo3vsmf.CalendarSubjectAvailability?>,
      _is.getType<_iuzjb8ji.CalendarSubjectChangeRequest?>,
      _is.getType<_i3eqorm2.CalendarSubjectFreeBusyExportRequest?>,
      _is.getType<_i63u4lba.CalendarSubjectFreeBusyPublishRequest?>,
      _is.getType<_i76vfrve.CalendarSubjectRecord?>,
      _is.getType<_ir7mv910.CalendarSubjectView?>,
      _is.getType<_ixppc388.CalendarSupplementalMetadata?>,
      _is.getType<_iqx8dg15.CalendarSupplementalMetadataUpdateRequest?>,
      _is.getType<_ih5e3u6u.CalendarTaskAssignee?>,
      _is.getType<_ipa1soge.CalendarTaskAssignmentsRequest?>,
      _is.getType<_if7nbvl8.CalendarTaskContent?>,
      _is.getType<_ihwe765g.CalendarTaskContentAction?>,
      _is.getType<_i496rta0.CalendarTaskContentField?>,
      _is.getType<_iipxdkwq.CalendarTaskCreateRequest?>,
      _is.getType<_ic8eedzw.CalendarTaskDataRecord?>,
      _is.getType<_i10340hl.CalendarTaskExportRequest?>,
      _is.getType<_i71mi7ri.CalendarTaskExportSelection?>,
      _is.getType<_isemqyyv.CalendarTaskFieldGroup?>,
      _is.getType<_ingny0ca.CalendarTaskFutureContentAction?>,
      _is.getType<_isfmshlq.CalendarTaskFutureContentAnchor?>,
      _is.getType<_i3tz21th.CalendarTaskFutureContentChange?>,
      _is.getType<_i7nc78ed.CalendarTaskFutureContentRequest?>,
      _is.getType<_ia1d47u3.CalendarTaskFutureContentRules?>,
      _is.getType<_idhalyap.CalendarTaskHistoryEntry?>,
      _is.getType<_ibsdsx6x.CalendarTaskHistoryPage?>,
      _is.getType<_i1vdb6de.CalendarTaskHistoryQuery?>,
      _is.getType<_i6c7wo1p.CalendarTaskHistoryRecord?>,
      _is.getType<_iqsm27bn.CalendarTaskImportBaseline?>,
      _is.getType<_isw8fcv3.CalendarTaskImportRequest?>,
      _is.getType<_izrxa9vy.CalendarTaskImportResult?>,
      _is.getType<_isgg83d3.CalendarTaskOccurrence?>,
      _is.getType<_irmu5f0n.CalendarTaskOccurrenceContent?>,
      _is.getType<_isfljanw.CalendarTaskOccurrenceContentChange?>,
      _is.getType<_iw338tmt.CalendarTaskOccurrenceContentRequest?>,
      _is.getType<_i9bpqwwt.CalendarTaskOccurrenceCutoffRequest?>,
      _is.getType<_id9j5e7y.CalendarTaskOccurrencePreview?>,
      _is.getType<_irw24ank.CalendarTaskOccurrenceProgressRequest?>,
      _is.getType<_ixy579wj.CalendarTaskOccurrenceQuery?>,
      _is.getType<_i3t5ry4r.CalendarTaskOccurrenceRecord?>,
      _is.getType<_ii9v7kdj.CalendarTaskOccurrenceTimingRequest?>,
      _is.getType<_i276ujfk.CalendarTaskPage?>,
      _is.getType<_ikcsq95s.CalendarTaskProgress?>,
      _is.getType<_i6s7yrua.CalendarTaskProgressAction?>,
      _is.getType<_in6zlsph.CalendarTaskProgressRequest?>,
      _is.getType<_iz9t6x1i.CalendarTaskProtocolVersion?>,
      _is.getType<_im9usybn.CalendarTaskReceipt?>,
      _is.getType<_irbiaacf.CalendarTaskRecord?>,
      _is.getType<_ib5z6spp.CalendarTaskReplaceReceipt?>,
      _is.getType<_ibpx2vjc.CalendarTaskReplaceRequest?>,
      _is.getType<_iyf2qeht.CalendarTaskReplaceResult?>,
      _is.getType<_i00avof0.CalendarTaskSourceAlarm?>,
      _is.getType<_iuzk4pe3.CalendarTaskSourceAttachment?>,
      _is.getType<_iic8eifm.CalendarTaskSourceCategoryGroup?>,
      _is.getType<_ivqadd6c.CalendarTaskSourceComponent?>,
      _is.getType<_im8khkr9.CalendarTaskSourceDuration?>,
      _is.getType<_i76q6myt.CalendarTaskSourceMetadata?>,
      _is.getType<_iw6fme2j.CalendarTaskSourceParticipant?>,
      _is.getType<_izyrs4yl.CalendarTaskSourceRelationship?>,
      _is.getType<_it1pm24a.CalendarTaskSourceState?>,
      _is.getType<_i9mnuab5.CalendarTaskSourceText?>,
      _is.getType<_iiahrdev.CalendarTaskStatus?>,
      _is.getType<_it8lhctx.CalendarTaskTextMetadataRequest?>,
      _is.getType<_ijhc2xsq.CalendarTaskTimeKind?>,
      _is.getType<_i9h8y8lg.CalendarTaskTiming?>,
      _is.getType<_in7cuxyg.CalendarTaskUpdateRequest?>,
      _is.getType<_ii3yrr21.CalendarTaskView?>,
      _is.getType<_iffxqqc7.CalendarTextParameters?>,
      _is.getType<_itcy22f3.CalendarTextVariant?>,
      _is.getType<_ik4sx8xu.CalendarTimezoneActivationRecord?>,
      _is.getType<_ivspd2q7.CalendarView?>,
      _is.getType<List<_i7xuciin.CalendarAlarmFiringView>>,
      _is.getType<List<_ixqjnkie.CalendarAlarmActionView>>,
      _is.getType<List<_irif99jb.CalendarAlarmDefinition>>,
      _is.getType<List<_ig0y3sua.CalendarAttendeeCounterView>>,
      _is.getType<List<String>>,
      _is.getType<List<_i8tf9h36.CalendarAvailabilityOpening>>,
      _is.getType<List<String>?>,
      _is.getType<List<_ip5gybl4.CalendarAvailabilityExtension>>,
      _is.getType<List<_ip5gybl4.CalendarAvailabilityExtension>?>,
      _is.getType<List<_iywbqexh.CalendarAvailabilityCategoryGroup>>,
      _is.getType<List<_iywbqexh.CalendarAvailabilityCategoryGroup>?>,
      _is.getType<List<_itw42wa3.CalendarAvailabilityText>>,
      _is.getType<List<_itw42wa3.CalendarAvailabilityText>?>,
      _is.getType<List<_id5ke9r5.CalendarAvailabilityOpeningEdits>>,
      _is.getType<List<_id5ke9r5.CalendarAvailabilityOpeningEdits>?>,
      _is.getType<List<_incs3y0d.CalendarAvailabilityExportSelection>>,
      _is.getType<List<_is1luycx.CalendarAvailabilityReceipt>>,
      _is.getType<List<_isyqnyev.CalendarEventOccurrence>>,
      _is.getType<List<_ieswiaty.CalendarEventTiming>>,
      _is.getType<List<_ieswiaty.CalendarEventTiming>?>,
      _is.getType<List<_i33h9mr5.CalendarAvailabilityOverrideProtocolState>>,
      _is.getType<List<_i33h9mr5.CalendarAvailabilityOverrideProtocolState>?>,
      _is.getType<List<_ix3hb3ib.CalendarAvailabilityOpeningProtocolState>>,
      _is.getType<List<_iiw2d6as.CalendarAvailabilityReplaceReceipt>>,
      _is.getType<List<_iwbqbnec.CalendarAvailabilityTarget>>,
      _is.getType<List<_imo3vsmf.CalendarSubjectAvailability>>,
      _is.getType<List<_i45h4t8f.CalendarAvailabilitySlot>>,
      _is.getType<List<_iffxqqc7.CalendarTextParameters?>>,
      _is.getType<List<_iffxqqc7.CalendarTextParameters?>?>,
      _is.getType<List<_i73hgz1s.CalendarFieldGroup>>,
      _is.getType<List<_isemqyyv.CalendarTaskFieldGroup>>,
      _is.getType<List<_isemqyyv.CalendarTaskFieldGroup>?>,
      _is.getType<List<_iftiwkuj.CalendarEventFieldGroup>>,
      _is.getType<List<_iftiwkuj.CalendarEventFieldGroup>?>,
      _is.getType<List<_ih1cjb2e.CalendarEventFutureContentRule>>,
      _is.getType<List<_ih1cjb2e.CalendarEventFutureContentRule>?>,
      _is.getType<List<_iiajf89w.CalendarEventResourceGroup>>,
      _is.getType<List<_ijug927r.CalendarEventExportSelection>>,
      _is.getType<List<_iyqlyy5g.CalendarEventFutureContentChange>>,
      _is.getType<List<_i500bvo7.CalendarEventReceipt>>,
      _is.getType<List<_iz0iq46x.CalendarEventFutureContentAnchor>>,
      _is.getType<List<_iz0iq46x.CalendarEventFutureContentAnchor>?>,
      _is.getType<List<_iikl1ga8.CalendarEventOccurrenceContentChange>>,
      _is.getType<List<_i6x6hm0f.CalendarEventOccurrenceListItem>>,
      _is.getType<List<_iqr733fy.CalendarEventView>>,
      _is.getType<List<_iml0c566.CalendarEventOverrideProtocolState>>,
      _is.getType<List<_ii1x02jx.CalendarEventReplaceReceipt>>,
      _is.getType<List<_iq7751s4.CalendarEventByDay>>,
      _is.getType<List<int>>,
      _is.getType<List<_iui013s0.CalendarEventSourceCategoryGroup>>,
      _is.getType<List<_iwa6orjz.CalendarEventSourceText>>,
      _is.getType<List<_iypom7ai.CalendarEventSourceParticipant>>,
      _is.getType<List<_iypom7ai.CalendarEventSourceParticipant>?>,
      _is.getType<List<_iksc4ly9.CalendarEventSourceRelationship>>,
      _is.getType<List<_iksc4ly9.CalendarEventSourceRelationship>?>,
      _is.getType<List<_i20i9qxn.CalendarEventSourceAttachment>>,
      _is.getType<List<_i20i9qxn.CalendarEventSourceAttachment>?>,
      _is.getType<List<_i4dai4jt.CalendarEventSourceAlarm>>,
      _is.getType<List<_i4dai4jt.CalendarEventSourceAlarm>?>,
      _is.getType<List<_iiajf89w.CalendarEventResourceGroup>?>,
      _is.getType<Map<String, List<String>>>,
      _is.getType<List<_iq1kxi25.CalendarEventSingleOverride>>,
      _is.getType<List<_imbjv41e.CalendarEventFutureOverride>>,
      _is.getType<List<_im5iu6ju.CalendarEventOccurrenceProtocolVersion>>,
      _is.getType<List<_im5iu6ju.CalendarEventOccurrenceProtocolVersion>?>,
      _is.getType<List<_i3iolgr8.CalendarItemCategoryGroup>>,
      _is.getType<List<_i3iolgr8.CalendarItemCategoryGroup>?>,
      _is.getType<List<_itx19m90.CalendarItemComment>>,
      _is.getType<List<_itx19m90.CalendarItemComment>?>,
      _is.getType<List<_is.UuidValue>>,
      _is.getType<List<_i4xvuj0s.CalendarFreeBusyDeliveryView>>,
      _is.getType<List<_iu6vjwqv.CalendarFreeBusyMessageView>>,
      _is.getType<List<_ilawc3ua.CalendarFreeBusyOutgoingView>>,
      _is.getType<List<_i82zcrxb.CalendarFreeBusyPeriod>>,
      _is.getType<List<_ifx9uy7a.CalendarIncomingPublicationComponentVersion>>,
      _is.getType<List<_ifx9uy7a.CalendarIncomingPublicationComponentVersion>?>,
      _is.getType<List<_i2n6sv2t.CalendarIncomingPublicationView>>,
      _is.getType<List<_iu3tvjvj.CalendarInvitationBundleComponentVersion>>,
      _is.getType<List<_iu3tvjvj.CalendarInvitationBundleComponentVersion>?>,
      _is.getType<List<_i3lxyy4g.CalendarInvitationSuffixResponseTarget>>,
      _is.getType<List<_irmbkh1p.CalendarInvitationResponseView>>,
      _is.getType<List<_i12tuyl5.CalendarItemTextMetadataField>>,
      _is.getType<List<_i63ky642.CalendarSchedulingDeliveryView>>,
      _is.getType<List<_ivspd2q7.CalendarView>>,
      _is.getType<List<_itcy22f3.CalendarTextVariant>>,
      _is.getType<List<_i34hhk2q.CalendarRefreshView>>,
      _is.getType<List<_itopoldj.CalendarSchedulingAttendeeResponseView>>,
      _is.getType<List<_icnza73c.CalendarCategory>>,
      _is.getType<List<_igf45b52.CalendarImageLink>>,
      _is.getType<List<_ih5e3u6u.CalendarTaskAssignee>>,
      _is.getType<List<_i71mi7ri.CalendarTaskExportSelection>>,
      _is.getType<List<_i3tz21th.CalendarTaskFutureContentChange>>,
      _is.getType<List<_idhalyap.CalendarTaskHistoryEntry>>,
      _is.getType<List<_im9usybn.CalendarTaskReceipt>>,
      _is.getType<List<_isfmshlq.CalendarTaskFutureContentAnchor>>,
      _is.getType<List<_isfmshlq.CalendarTaskFutureContentAnchor>?>,
      _is.getType<List<_isfljanw.CalendarTaskOccurrenceContentChange>>,
      _is.getType<List<_isgg83d3.CalendarTaskOccurrence>>,
      _is.getType<List<_ii3yrr21.CalendarTaskView>>,
      _is.getType<List<_ib5z6spp.CalendarTaskReplaceReceipt>>,
      _is.getType<List<_iic8eifm.CalendarTaskSourceCategoryGroup>>,
      _is.getType<List<_i9mnuab5.CalendarTaskSourceText>>,
      _is.getType<List<_iw6fme2j.CalendarTaskSourceParticipant>>,
      _is.getType<List<_izyrs4yl.CalendarTaskSourceRelationship>>,
      _is.getType<List<_iuzk4pe3.CalendarTaskSourceAttachment>>,
      _is.getType<List<_i00avof0.CalendarTaskSourceAlarm>>,
      _is.getType<List<_ivqadd6c.CalendarTaskSourceComponent>>,
      _is.getType<List<_ih5e3u6u.CalendarTaskAssignee>?>,
      _is.getType<List<_izvxtiv8.CalendarAlarmView>>,
      _is.getType<List<_i6fuga80.CalendarAvailabilityView>>,
      _is.getType<List<_i3d02yxy.CalendarFieldGroup>>,
      _is.getType<List<_iwx7nyid.CalendarSubjectView>>,
      _is.getType<List<_ivnk0jd2.CalendarSchedulingReplySourceView>>,
      _is.getType<List<_in85ti94.CalendarEventCounterView>>,
      _is.getType<List<_il5gdr09.CalendarEventFieldGroup>>,
      _is.getType<List<_ib6n0eqd.CalendarInvitationAddView>>,
      _is.getType<List<_ienzv1fd.CalendarInvitationView>>,
      _is.getType<List<_ifi5u0vl.CalendarInvitationSourceView>>,
      _is.getType<List<_icy7qc8h.CalendarInvitationResponseActivityView>>,
      _is.getType<List<_ik0gz7r1.CalendarTaskFieldGroup>>,
    ],
    modules: const [
      _ik9lwgjh.Protocol.new,
      _isp.Protocol.new,
    ],
    classNames: const [
      'CalendarAlarmActionKind',
      'CalendarAlarmActionRecord',
      'CalendarAlarmActionRequest',
      'CalendarAlarmActionView',
      'CalendarAlarmActivityKind',
      'CalendarAlarmActivityPage',
      'CalendarAlarmAnchor',
      'CalendarAlarmCreateRequest',
      'CalendarAlarmDefinition',
      'CalendarAlarmDuration',
      'CalendarAlarmFiringKind',
      'CalendarAlarmFiringRecord',
      'CalendarAlarmFiringState',
      'CalendarAlarmFiringView',
      'CalendarAlarmParent',
      'CalendarAlarmParentKind',
      'CalendarAlarmPlanRecord',
      'CalendarAlarmPlanStatus',
      'CalendarAlarmRecord',
      'CalendarAlarmSourceTimings',
      'CalendarAlarmUpdateRequest',
      'CalendarAlarmView',
      'CalendarAttendeeCounterAttemptRecord',
      'CalendarAttendeeCounterCommand',
      'CalendarAttendeeCounterDeclineRecord',
      'CalendarAttendeeCounterRecord',
      'CalendarAttendeeCounterReview',
      'CalendarAttendeeCounterSource',
      'CalendarAttendeeCounterView',
      'CalendarAttendeeRefreshAttemptRecord',
      'CalendarAttendeeRefreshCommand',
      'CalendarAttendeeRefreshRecord',
      'CalendarAttendeeRefreshView',
      'CalendarAvailabilityCategoryGroup',
      'CalendarAvailabilityClass',
      'CalendarAvailabilityContent',
      'CalendarAvailabilityCreateRequest',
      'CalendarAvailabilityDataRecord',
      'CalendarAvailabilityExportRequest',
      'CalendarAvailabilityExportSelection',
      'CalendarAvailabilityExtension',
      'CalendarAvailabilityImportBaseline',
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
      'CalendarAvailabilityRecord',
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
      'CalendarCounterAttemptRecord',
      'CalendarCounterDeclineRecord',
      'CalendarCounterIngressRecord',
      'CalendarCounterProposalRecord',
      'CalendarCreateRequest',
      'CalendarCursorRecord',
      'CalendarDataRecord',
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
      'CalendarEventDataRecord',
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
      'CalendarEventFutureContentRule',
      'CalendarEventFutureOverride',
      'CalendarEventGeographicPosition',
      'CalendarEventImportBaseline',
      'CalendarEventImportRequest',
      'CalendarEventImportResult',
      'CalendarEventOccurrence',
      'CalendarEventOccurrenceAction',
      'CalendarEventOccurrenceChange',
      'CalendarEventOccurrenceContent',
      'CalendarEventOccurrenceContentChange',
      'CalendarEventOccurrenceContentRequest',
      'CalendarEventOccurrenceCursorState',
      'CalendarEventOccurrenceListItem',
      'CalendarEventOccurrenceListQuery',
      'CalendarEventOccurrencePage',
      'CalendarEventOccurrencePreview',
      'CalendarEventOccurrenceProtocolVersion',
      'CalendarEventOccurrenceQuery',
      'CalendarEventOrigin',
      'CalendarEventOverrideProtocolState',
      'CalendarEventPage',
      'CalendarEventProtocolState',
      'CalendarEventProtocolVersion',
      'CalendarEventReceipt',
      'CalendarEventRecord',
      'CalendarEventRecurrence',
      'CalendarEventReplaceReceipt',
      'CalendarEventReplaceRequest',
      'CalendarEventReplaceResult',
      'CalendarEventResourceGroup',
      'CalendarEventRule',
      'CalendarEventSingleOverride',
      'CalendarEventSourceAlarm',
      'CalendarEventSourceAttachment',
      'CalendarEventSourceCategoryGroup',
      'CalendarEventSourceDuration',
      'CalendarEventSourceMetadata',
      'CalendarEventSourceParticipant',
      'CalendarEventSourceRelationship',
      'CalendarEventSourceText',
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
      'CalendarFreeBusyAttemptRecord',
      'CalendarFreeBusyCommandReceipt',
      'CalendarFreeBusyCommandRecord',
      'CalendarFreeBusyCoverage',
      'CalendarFreeBusyDeliveryPage',
      'CalendarFreeBusyDeliveryRecord',
      'CalendarFreeBusyDeliveryView',
      'CalendarFreeBusyExchangeCursorState',
      'CalendarFreeBusyIngressReceipt',
      'CalendarFreeBusyIngressReceiptRecord',
      'CalendarFreeBusyKind',
      'CalendarFreeBusyMessagePage',
      'CalendarFreeBusyMessageView',
      'CalendarFreeBusyOutgoingPage',
      'CalendarFreeBusyOutgoingView',
      'CalendarFreeBusyPeriod',
      'CalendarFreeBusyPublishRequest',
      'CalendarFreeBusyQuery',
      'CalendarFreeBusyReplyRequest',
      'CalendarFreeBusyRequestHeadRecord',
      'CalendarFreeBusySourceRecord',
      'CalendarFreeBusySourceReferenceRecord',
      'CalendarFreeBusyView',
      'CalendarIdentityRecord',
      'CalendarImageLink',
      'CalendarIncomingPublicationAddRequest',
      'CalendarIncomingPublicationApplyRequest',
      'CalendarIncomingPublicationBundleLinkView',
      'CalendarIncomingPublicationBundleSourceView',
      'CalendarIncomingPublicationCommandReceipt',
      'CalendarIncomingPublicationComponentVersion',
      'CalendarIncomingPublicationCursorState',
      'CalendarIncomingPublicationIngressReceipt',
      'CalendarIncomingPublicationKind',
      'CalendarIncomingPublicationLinkRecord',
      'CalendarIncomingPublicationLinkView',
      'CalendarIncomingPublicationOutcome',
      'CalendarIncomingPublicationPage',
      'CalendarIncomingPublicationQuery',
      'CalendarIncomingPublicationReceiptRecord',
      'CalendarIncomingPublicationRecord',
      'CalendarIncomingPublicationSourceRecord',
      'CalendarIncomingPublicationSourceView',
      'CalendarIncomingPublicationView',
      'CalendarInvitationAddApplyReceipt',
      'CalendarInvitationAddCommand',
      'CalendarInvitationAddIngressReceipt',
      'CalendarInvitationAddIngressRecord',
      'CalendarInvitationAddRecord',
      'CalendarInvitationAddView',
      'CalendarInvitationAddedOriginalRecord',
      'CalendarInvitationAdoptionReceipt',
      'CalendarInvitationAdoptionRequest',
      'CalendarInvitationApplicationRecord',
      'CalendarInvitationApplicationView',
      'CalendarInvitationApplyReceipt',
      'CalendarInvitationApplyRequest',
      'CalendarInvitationBundleApplicationView',
      'CalendarInvitationBundleComponentVersion',
      'CalendarInvitationBundleOccurrenceResponseRequest',
      'CalendarInvitationBundleOccurrenceResponseView',
      'CalendarInvitationDocument',
      'CalendarInvitationLinkRecord',
      'CalendarInvitationOccurrenceApplicationRecord',
      'CalendarInvitationOccurrenceApplicationView',
      'CalendarInvitationOccurrenceApplyReceipt',
      'CalendarInvitationOccurrenceApplyRequest',
      'CalendarInvitationOutcome',
      'CalendarInvitationReceipt',
      'CalendarInvitationReceiptRecord',
      'CalendarInvitationRecord',
      'CalendarInvitationRecurringOccurrenceResponseRequest',
      'CalendarInvitationRecurringOccurrenceResponseView',
      'CalendarInvitationResponseActivityView',
      'CalendarInvitationResponseAttemptRecord',
      'CalendarInvitationResponseChoice',
      'CalendarInvitationResponseDeliveryState',
      'CalendarInvitationResponseReceipt',
      'CalendarInvitationResponseRecord',
      'CalendarInvitationResponseRequest',
      'CalendarInvitationResponseSelectionEvidenceRecord',
      'CalendarInvitationResponseSelectionHeadRecord',
      'CalendarInvitationResponseSelectionSourcePinRecord',
      'CalendarInvitationResponseStateRecord',
      'CalendarInvitationResponseView',
      'CalendarInvitationSourceKind',
      'CalendarInvitationSourceRecord',
      'CalendarInvitationSourceView',
      'CalendarInvitationSuffixAttemptRecord',
      'CalendarInvitationSuffixResponsePreview',
      'CalendarInvitationSuffixResponseReceipt',
      'CalendarInvitationSuffixResponseRecord',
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
      'CalendarOrganizerAddAttemptRecord',
      'CalendarOrganizerAddCommand',
      'CalendarOrganizerAddDeliveryRecord',
      'CalendarOrganizerAddReceipt',
      'CalendarOrganizerAddRecord',
      'CalendarOrganizerAddStatus',
      'CalendarPage',
      'CalendarPresentationUpdateRequest',
      'CalendarProtocolIdentity',
      'CalendarProtocolMetadata',
      'CalendarProtocolMetadataUpdateRequest',
      'CalendarRefreshAttemptRecord',
      'CalendarRefreshHint',
      'CalendarRefreshPage',
      'CalendarRefreshRequestRecord',
      'CalendarRefreshResendCommand',
      'CalendarRefreshResendReceipt',
      'CalendarRefreshResendRecord',
      'CalendarRefreshView',
      'CalendarSchedulingAttemptRecord',
      'CalendarSchedulingAttendeeResponseRecord',
      'CalendarSchedulingAttendeeResponseView',
      'CalendarSchedulingBindingPurpose',
      'CalendarSchedulingCancelRequest',
      'CalendarSchedulingDeliveryRecord',
      'CalendarSchedulingDeliveryState',
      'CalendarSchedulingDeliveryView',
      'CalendarSchedulingFutureCancelRequest',
      'CalendarSchedulingFutureRestoreRequest',
      'CalendarSchedulingInstanceResponsesView',
      'CalendarSchedulingMeetingRecord',
      'CalendarSchedulingOccurrenceCancelRequest',
      'CalendarSchedulingOccurrenceRestoreRequest',
      'CalendarSchedulingParticipation',
      'CalendarSchedulingPublicationKind',
      'CalendarSchedulingPublicationRecord',
      'CalendarSchedulingReceipt',
      'CalendarSchedulingReopenRequest',
      'CalendarSchedulingReplyBatchRecord',
      'CalendarSchedulingReplyDocument',
      'CalendarSchedulingReplyOutcome',
      'CalendarSchedulingReplyReceipt',
      'CalendarSchedulingReplyReceiptRecord',
      'CalendarSchedulingReplySourceRecord',
      'CalendarSchedulingReplySourceView',
      'CalendarSchedulingResponsesView',
      'CalendarSchedulingSaveRequest',
      'CalendarSchedulingView',
      'CalendarScopeRecord',
      'CalendarSettingsUpdateRequest',
      'CalendarSourceAdoptionRequest',
      'CalendarSubjectAction',
      'CalendarSubjectAvailability',
      'CalendarSubjectChangeRequest',
      'CalendarSubjectFreeBusyExportRequest',
      'CalendarSubjectFreeBusyPublishRequest',
      'CalendarSubjectRecord',
      'CalendarSubjectView',
      'CalendarSupplementalMetadata',
      'CalendarSupplementalMetadataUpdateRequest',
      'CalendarTaskAssignee',
      'CalendarTaskAssignmentsRequest',
      'CalendarTaskContent',
      'CalendarTaskContentAction',
      'CalendarTaskContentField',
      'CalendarTaskCreateRequest',
      'CalendarTaskDataRecord',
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
      'CalendarTaskHistoryRecord',
      'CalendarTaskImportBaseline',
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
      'CalendarTaskOccurrenceRecord',
      'CalendarTaskOccurrenceTimingRequest',
      'CalendarTaskPage',
      'CalendarTaskProgress',
      'CalendarTaskProgressAction',
      'CalendarTaskProgressRequest',
      'CalendarTaskProtocolVersion',
      'CalendarTaskReceipt',
      'CalendarTaskRecord',
      'CalendarTaskReplaceReceipt',
      'CalendarTaskReplaceRequest',
      'CalendarTaskReplaceResult',
      'CalendarTaskSourceAlarm',
      'CalendarTaskSourceAttachment',
      'CalendarTaskSourceCategoryGroup',
      'CalendarTaskSourceComponent',
      'CalendarTaskSourceDuration',
      'CalendarTaskSourceMetadata',
      'CalendarTaskSourceParticipant',
      'CalendarTaskSourceRelationship',
      'CalendarTaskSourceState',
      'CalendarTaskSourceText',
      'CalendarTaskStatus',
      'CalendarTaskTextMetadataRequest',
      'CalendarTaskTimeKind',
      'CalendarTaskTiming',
      'CalendarTaskUpdateRequest',
      'CalendarTaskView',
      'CalendarTextParameters',
      'CalendarTextVariant',
      'CalendarTimezoneActivationRecord',
      'CalendarView',
    ],
    classNamePrefix: 'serverpod_calendar.',
  );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._ik9lwgjh.Protocol().getOwnTableDefinitions(),
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'calendar_inv_response_selection_evidence',
      dartName: 'CalendarInvitationResponseSelectionEvidenceRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'headId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'digest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'byteCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'retiredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'calendar_inv_response_selection_evidence_fk_0',
          columns: ['headId'],
          referenceTable: 'calendar_inv_response_selection_head',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'inv_response_selection_evidence_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'headId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'revision',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'calendar_inv_response_selection_head',
      dartName: 'CalendarInvitationResponseSelectionHeadRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'correlationDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'masterEntryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'currentEvidenceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'inactiveAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'purgedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'calendar_inv_response_selection_head_fk_0',
          columns: ['masterEntryId'],
          referenceTable: 'serverpod_calendar_invitation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'inv_response_selection_head_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'correlationDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'inv_response_selection_head_scope',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'calendar_inv_response_selection_pin',
      dartName: 'CalendarInvitationResponseSelectionSourcePinRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'calendar_inv_response_selection_pin_fk_0',
          columns: ['evidenceId'],
          referenceTable: 'calendar_inv_response_selection_evidence',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'calendar_inv_response_selection_pin_fk_1',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_invitation_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'inv_response_selection_pin_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'evidenceId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'inv_response_selection_pin_source',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'calendar_inv_suffix_attempt',
      dartName: 'CalendarInvitationSuffixAttemptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'responseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attemptNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'leaseFence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'finishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'adapterReceipt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'calendar_inv_suffix_attempt_fk_0',
          columns: ['responseId'],
          referenceTable: 'calendar_inv_suffix_response',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'cal_inv_suffix_attempt_number',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'responseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attemptNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'calendar_inv_suffix_response',
      dartName: 'CalendarInvitationSuffixResponseRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'entryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'criteriaDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'request',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationSuffixResponseRequest',
        ),
        _isp.ColumnDefinition(
          name: 'receipt',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationSuffixResponseReceipt',
        ),
        _isp.ColumnDefinition(
          name: 'recipientAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organizerAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'authorityRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'routeRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'byteCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationResponseDeliveryState',
          columnDefault: '\'queued\'',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'leaseOwner',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseFence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resultCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'calendar_inv_suffix_response_fk_0',
          columns: ['entryId'],
          referenceTable: 'serverpod_calendar_invitation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'calendar_inv_suffix_response_fk_1',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_invitation_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'calendar_inv_suffix_response_fk_2',
          columns: ['evidenceId'],
          referenceTable: 'calendar_inv_response_selection_evidence',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'cal_inv_suffix_response_command',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_inv_suffix_response_due',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_inv_suffix_response_scope',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_alarm',
      dartName: 'CalendarAlarmRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'parentKind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarAlarmParentKind',
        ),
        _isp.ColumnDefinition(
          name: 'parentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'recipientNamespace',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'armed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'definition',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarAlarmDefinition',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_alarm_fk_0',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_alarm_private_parent_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'parentKind',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'parentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientNamespace',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_alarm_action',
      dartName: 'CalendarAlarmActionRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'alarmId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'originalKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'resetAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'acknowledgedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'dismissedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'pendingSnoozeAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'snoozeRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_alarm_action_fk_0',
          columns: ['alarmId'],
          referenceTable: 'serverpod_calendar_alarm',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_alarm_action_identity_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'alarmId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'originalKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_alarm_firing',
      dartName: 'CalendarAlarmFiringRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'alarmId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'originalKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarAlarmFiringKind',
        ),
        _isp.ColumnDefinition(
          name: 'repeatOrdinal',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'snoozeRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'dueAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarAlarmFiringState',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseOwner',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseFence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_alarm_firing_fk_0',
          columns: ['alarmId'],
          referenceTable: 'serverpod_calendar_alarm',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_alarm_firing_identity_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'alarmId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'generation',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'originalKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'kind',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'repeatOrdinal',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'snoozeRevision',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_alarm_firing_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'state',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_alarm_firing_terminal_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_alarm_plan',
      dartName: 'CalendarAlarmPlanRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'alarmId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'timingDigest',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'windowStart',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'windowEnd',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarAlarmPlanStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'dirty',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'nextScanAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'lastCompletedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseOwner',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseFence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_alarm_plan_fk_0',
          columns: ['alarmId'],
          referenceTable: 'serverpod_calendar_alarm',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_alarm_plan_alarm_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'alarmId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_alarm_plan_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextScanAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_alarm_plan_scope_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_attendee_counter',
      dartName: 'CalendarAttendeeCounterRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'entryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'actorId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceSequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceStamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'attendeeAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organizerAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'authorityRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'routeRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'timing',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarEventTiming',
        ),
        _isp.ColumnDefinition(
          name: 'comment',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationResponseDeliveryState',
          columnDefault: '\'queued\'',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'declinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resultCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_attendee_counter_fk_0',
          columns: ['entryId'],
          referenceTable: 'serverpod_calendar_invitation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_attendee_counter_fk_1',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_invitation_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_counter_command_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_counter_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_counter_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_attendee_counter_attempt',
      dartName: 'CalendarAttendeeCounterAttemptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attemptNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'submissionEligibleAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'finishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_attendee_counter_attempt_fk_0',
          columns: ['deliveryId'],
          referenceTable: 'serverpod_calendar_attendee_counter',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_counter_attempt_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attemptNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_attendee_counter_decline',
      dartName: 'CalendarAttendeeCounterDeclineRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'proposalId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ingressKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'authorityRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originRouteRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'correlationRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_attendee_counter_decline_fk_0',
          columns: ['proposalId'],
          referenceTable: 'serverpod_calendar_attendee_counter',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_counter_decline_proposal_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'proposalId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_counter_decline_ingress_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ingressKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_attendee_refresh',
      dartName: 'CalendarAttendeeRefreshRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'entryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'actorId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceSequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceStamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'attendeeAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organizerAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'authorityRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'routeRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationResponseDeliveryState',
          columnDefault: '\'queued\'',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resultCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_attendee_refresh_fk_0',
          columns: ['entryId'],
          referenceTable: 'serverpod_calendar_invitation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_attendee_refresh_fk_1',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_invitation_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_refresh_command_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_refresh_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_refresh_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_attendee_refresh_attempt',
      dartName: 'CalendarAttendeeRefreshAttemptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attemptNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'finishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_attendee_refresh_attempt_fk_0',
          columns: ['deliveryId'],
          referenceTable: 'serverpod_calendar_attendee_refresh',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_refresh_attempt_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attemptNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_availability',
      dartName: 'CalendarAvailabilityRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_availability_fk_0',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_availability_parent_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_availability_data',
      dartName: 'CalendarAvailabilityDataRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'availabilityId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'protocolUid',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'uidDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'protocolState',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarAvailabilityProtocolState?',
        ),
        _isp.ColumnDefinition(
          name: 'importBaseline',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarAvailabilityImportBaseline?',
        ),
        _isp.ColumnDefinition(
          name: 'timingOverrides',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:CalendarAvailabilityOpeningEdits>?',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarAvailabilityContent',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_availability_data_fk_0',
          columns: ['availabilityId'],
          referenceTable: 'serverpod_calendar_availability',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_availability_data_fk_1',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_availability_data_identity_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'availabilityId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_availability_data_uid_candidates',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'uidDigest',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_counter_attempt',
      dartName: 'CalendarCounterAttemptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'declineId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attemptNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'finishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_counter_attempt_fk_0',
          columns: ['declineId'],
          referenceTable: 'serverpod_calendar_counter_decline',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_counter_attempt_number_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'declineId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attemptNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_counter_decline',
      dartName: 'CalendarCounterDeclineRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'proposalId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'publicationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'organizerAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organizerAuthorityRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'attendeeAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'routeRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarSchedulingDeliveryState',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resultCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_counter_decline_fk_0',
          columns: ['proposalId'],
          referenceTable: 'serverpod_calendar_counter_proposal',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_counter_decline_fk_1',
          columns: ['publicationId'],
          referenceTable: 'serverpod_calendar_scheduling_publication',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_counter_decline_proposal_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'proposalId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_counter_decline_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_counter_ingress',
      dartName: 'CalendarCounterIngressRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'proposalId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_counter_ingress_fk_0',
          columns: ['proposalId'],
          referenceTable: 'serverpod_calendar_counter_proposal',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_counter_ingress_delivery_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_counter_ingress_proposal_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'proposalId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_counter_proposal',
      dartName: 'CalendarCounterProposalRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'meetingId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'publicationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'attendeeAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originReference',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceSequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceStamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'originalStart',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventTiming?',
        ),
        _isp.ColumnDefinition(
          name: 'timing',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarEventTiming',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'disposition',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarEventCounterDisposition',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'actorId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'commandDigest',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'decisionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'resultEventRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'resultPublicationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'declineId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_counter_proposal_fk_0',
          columns: ['meetingId'],
          referenceTable: 'serverpod_calendar_scheduling_meeting',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_counter_proposal_fk_1',
          columns: ['publicationId'],
          referenceTable: 'serverpod_calendar_scheduling_publication',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_counter_proposal_fk_2',
          columns: ['resultPublicationId'],
          referenceTable: 'serverpod_calendar_scheduling_publication',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_counter_proposal_meeting_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_counter_proposal_publication_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'publicationId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_counter_proposal_result_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'resultPublicationId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_counter_proposal_source_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'publicationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attendeeAddress',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_counter_proposal_command_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_counter_proposal_expiry_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'resolvedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_cursor',
      dartName: 'CalendarCursorRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'token',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'principalId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'policyRevision',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dataRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'afterId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'pageSize',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fieldGroups',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:CalendarFieldGroup>',
        ),
        _isp.ColumnDefinition(
          name: 'taskCalendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'taskFieldGroups',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:CalendarTaskFieldGroup>?',
        ),
        _isp.ColumnDefinition(
          name: 'eventCalendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'eventFieldGroups',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:CalendarEventFieldGroup>?',
        ),
        _isp.ColumnDefinition(
          name: 'eventOccurrenceState',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventOccurrenceCursorState?',
        ),
        _isp.ColumnDefinition(
          name: 'freeBusyExchangeState',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarFreeBusyExchangeCursorState?',
        ),
        _isp.ColumnDefinition(
          name: 'incomingPublicationState',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarIncomingPublicationCursorState?',
        ),
        _isp.ColumnDefinition(
          name: 'categoryFilter',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarCategoryFilter?',
        ),
        _isp.ColumnDefinition(
          name: 'alarmActivityId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'alarmActivityKind',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:CalendarAlarmActivityKind?',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'taskHistoryTaskId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'taskHistoryOriginalKey',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'taskHistoryAfterRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_cursor_token_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'token',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_cursor_expiry_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_data',
      dartName: 'CalendarDataRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'protocolUid',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'color',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'availabilityZoneId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'noRuleFallback',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarNoRuleFallback',
        ),
        _isp.ColumnDefinition(
          name: 'protocolMetadata',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarProtocolMetadata?',
        ),
        _isp.ColumnDefinition(
          name: 'supplementalMetadata',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarSupplementalMetadata?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_data_fk_0',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_data_protocol_uid_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'protocolUid',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_data_identity_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_event',
      dartName: 'CalendarEventRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_event_fk_0',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_event_parent_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_event_data',
      dartName: 'CalendarEventDataRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'origin',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarEventOrigin',
          columnDefault: '\'unknown\'',
        ),
        _isp.ColumnDefinition(
          name: 'protocolUid',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'uidDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'protocolState',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventProtocolState?',
        ),
        _isp.ColumnDefinition(
          name: 'importBaseline',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventImportBaseline?',
        ),
        _isp.ColumnDefinition(
          name: 'timingOverrides',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventTimingOverrides?',
        ),
        _isp.ColumnDefinition(
          name: 'futureContentRules',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:CalendarEventFutureContentRule>?',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarEventContent',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_event_data_fk_0',
          columns: ['eventId'],
          referenceTable: 'serverpod_calendar_event',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_event_data_identity_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_event_data_uid_candidates',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'uidDigest',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_fb_attempt',
      dartName: 'CalendarFreeBusyAttemptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ownerKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ordinal',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'leaseOwner',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'finishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reasonCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mimeDigest',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_attempt_fk_0',
          columns: ['deliveryId'],
          referenceTable: 'serverpod_calendar_fb_delivery',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_fb_attempt_ordinal',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'generation',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ordinal',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_attempt_owner',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_fb_command',
      dartName: 'CalendarFreeBusyCommandRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ownerKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'criteriaDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'method',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'subjectBindingRef',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'timezoneIdentity',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'calculationProfile',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'parentSettingsDigest',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'arguments',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'byteCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'receipt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'correlatableUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'scrubbedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_command_fk_0',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_fb_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_command_fk_1',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_fb_command_identity',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_command_calendar',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_command_subject_binding',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'subjectBindingRef',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_command_source',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_command_expiry',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_fb_delivery',
      dartName: 'CalendarFreeBusyDeliveryRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ownerKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'recipientAddress',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'routeRef',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'authorityRef',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'leaseOwner',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseFence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'providerReceipt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_delivery_fk_0',
          columns: ['commandId'],
          referenceTable: 'serverpod_calendar_fb_command',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_fb_delivery_command',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_delivery_due',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_delivery_owner',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_fb_ingress',
      dartName: 'CalendarFreeBusyIngressReceiptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ownerKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'namespace',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inputDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'result',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_ingress_fk_0',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_fb_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_fb_ingress_identity',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'namespace',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_ingress_source',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_ingress_expiry',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_fb_request_head',
      dartName: 'CalendarFreeBusyRequestHeadRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ownerKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'correlationDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'mailboxAddress',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'bindingRef',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'requesterAddress',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'fromUtc',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'untilUtc',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'currentSourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'replyRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'lastReplyStamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'latestCommandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'conflicted',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'purgedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_request_head_fk_0',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_fb_head_correlation',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'correlationDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_head_owner',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_head_calendar',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_fb_source',
      dartName: 'CalendarFreeBusySourceRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ownerKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'method',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'headId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'requestCommandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'byteCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'header',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'originRef',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'bindingRef',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'mailboxAddress',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceStamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'dismissedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'purgedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_source_fk_0',
          columns: ['headId'],
          referenceTable: 'serverpod_calendar_fb_request_head',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_source_fk_1',
          columns: ['requestCommandId'],
          referenceTable: 'serverpod_calendar_fb_command',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_fb_source_owner',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_source_head',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'headId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_source_request',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requestCommandId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_source_expiry',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_fb_source_ref',
      dartName: 'CalendarFreeBusySourceReferenceRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ownerKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'availabilityId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'contentDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_source_ref_fk_0',
          columns: ['commandId'],
          referenceTable: 'serverpod_calendar_fb_command',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_source_ref_fk_1',
          columns: ['eventId'],
          referenceTable: 'serverpod_calendar_event',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_source_ref_fk_2',
          columns: ['availabilityId'],
          referenceTable: 'serverpod_calendar_availability',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_fb_source_ref_fk_3',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_fb_ref_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_ref_event',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_ref_availability',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'availabilityId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_ref_calendar',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_fb_ref_owner',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_identity',
      dartName: 'CalendarIdentityRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_identity_scope_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_incoming_publication',
      dartName: 'CalendarIncomingPublicationRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'bundledPublication',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'correlationDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'uid',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organizer',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recurring',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'currentSourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarIncomingPublicationKind',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'digest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'dismissedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_correlation_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'correlationDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_recipient_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_incoming_publication_link',
      dartName: 'CalendarIncomingPublicationLinkRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'bundledPublication',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'entryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'correlationDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'creationSourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'creationActorId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'creationCommandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'creationDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'creationReceipt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedSourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'basisSourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'baselineDigest',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'lastActorId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'lastCommandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'lastCommandDigest',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'lastReceipt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_incoming_publication_link_fk_0',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_incoming_publication_link_fk_1',
          columns: ['eventId'],
          referenceTable: 'serverpod_calendar_event',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_link_entry_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_link_event_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_link_creation_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'creationCommandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_link_latest_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'lastCommandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_link_creation_source_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'creationSourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_link_accepted_source_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'acceptedSourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_link_basis_source_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'basisSourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_incoming_publication_receipt',
      dartName: 'CalendarIncomingPublicationReceiptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ingressDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'entryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarIncomingPublicationOutcome',
        ),
        _isp.ColumnDefinition(
          name: 'entryRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName:
              'serverpod_calendar_incoming_publication_receipt_fk_0',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_incoming_publication_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_receipt_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ingressDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_receipt_source_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_receipt_expiry_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_receipt_entry_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_receipt_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_incoming_publication_source',
      dartName: 'CalendarIncomingPublicationSourceRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'entryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'normalizedSource',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'byteCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'digest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'basisSourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarIncomingPublicationKind',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarIncomingPublicationOutcome',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'inactiveAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_incoming_publication_source_fk_0',
          columns: ['entryId'],
          referenceTable: 'serverpod_calendar_incoming_publication',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_source_digest_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'digest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_source_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'inactiveAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_source_basis_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'basisSourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'cal_incoming_publication_source_expiry_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'inactiveAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation',
      dartName: 'CalendarInvitationRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationSourceKind',
          columnDefault: '\'request\'',
        ),
        _isp.ColumnDefinition(
          name: 'recurring',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'correlationDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'targetKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'master\'',
        ),
        _isp.ColumnDefinition(
          name: 'originalStart',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventTiming?',
        ),
        _isp.ColumnDefinition(
          name: 'uid',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organizer',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'currentSourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'digest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'dismissedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_correlation_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'correlationDigest',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'targetKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_recipient_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_add',
      dartName: 'CalendarInvitationAddRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'linkId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'invitationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'basisSourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'basisApplicationRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'digest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originReference',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'original',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarEventTiming',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_add_fk_0',
          columns: ['linkId'],
          referenceTable: 'serverpod_calendar_invitation_link',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_add_fk_1',
          columns: ['invitationId'],
          referenceTable: 'serverpod_calendar_invitation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_add_fk_2',
          columns: ['basisSourceId'],
          referenceTable: 'serverpod_calendar_invitation_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_add_source_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'linkId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'digest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_add_recipient_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_add_retention_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'resolvedAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_add_ingress',
      dartName: 'CalendarInvitationAddIngressRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'keyDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'noticeId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'linkId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_add_ingress_fk_0',
          columns: ['noticeId'],
          referenceTable: 'serverpod_calendar_invitation_add',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_add_ingress_fk_1',
          columns: ['linkId'],
          referenceTable: 'serverpod_calendar_invitation_link',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_add_ingress_key_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'keyDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_add_ingress_link_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'linkId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'receivedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_added_original',
      dartName: 'CalendarInvitationAddedOriginalRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'linkId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'noticeId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'actorId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'criteriaDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'effectiveDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'eventRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'appliedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'absorbedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_added_original_fk_0',
          columns: ['linkId'],
          referenceTable: 'serverpod_calendar_invitation_link',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_added_original_fk_1',
          columns: ['noticeId'],
          referenceTable: 'serverpod_calendar_invitation_add',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_added_original_notice_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'noticeId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_added_original_command_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_added_original_link_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'linkId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'absorbedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_application',
      dartName: 'CalendarInvitationApplicationRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationSourceKind',
          columnDefault: '\'request\'',
        ),
        _isp.ColumnDefinition(
          name: 'targetOriginal',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventTiming?',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'linkId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'invitationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'digest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'baselineDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'creationDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'eventRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'invitationRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'appliedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'requestDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'resultId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_application_fk_0',
          columns: ['linkId'],
          referenceTable: 'serverpod_calendar_invitation_link',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_application_link_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'linkId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_link',
      dartName: 'CalendarInvitationLinkRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'bundledRequest',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'uid',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organizer',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'correlationDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'invitationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'requestDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'eventRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'invitationRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'adoptedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_link_fk_0',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_link_fk_1',
          columns: ['eventId'],
          referenceTable: 'serverpod_calendar_event',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_link_correlation_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'correlationDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_link_original_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'invitationId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_link_event_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_occurrence_application',
      dartName: 'CalendarInvitationOccurrenceApplicationRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'linkId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'stateJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'eventRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName:
              'serverpod_calendar_invitation_occurrence_application_fk_0',
          columns: ['linkId'],
          referenceTable: 'serverpod_calendar_invitation_link',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_occurrence_application_link_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'linkId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_receipt',
      dartName: 'CalendarInvitationReceiptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ingressDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'originDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationOutcome',
        ),
        _isp.ColumnDefinition(
          name: 'entryRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_receipt_fk_0',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_invitation_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_receipt_key_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ingressDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_receipt_source_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_receipt_expiry_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_response',
      dartName: 'CalendarInvitationResponseRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'stateId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'entryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'targetKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'entry\'',
        ),
        _isp.ColumnDefinition(
          name: 'responseOriginalStart',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventTiming?',
        ),
        _isp.ColumnDefinition(
          name: 'selectionEvidenceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'criteriaDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'request',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationResponseRequest',
        ),
        _isp.ColumnDefinition(
          name: 'receipt',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationResponseReceipt',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceSequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceStamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'recipientAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organizerAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'authorityRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'routeRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'choice',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationResponseChoice',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'byteCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationResponseDeliveryState',
          columnDefault: '\'queued\'',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'leaseOwner',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseFence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resultCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_response_fk_0',
          columns: ['stateId'],
          referenceTable: 'serverpod_calendar_invitation_response_state',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_response_fk_1',
          columns: ['entryId'],
          referenceTable: 'serverpod_calendar_invitation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_response_fk_2',
          columns: ['selectionEvidenceId'],
          referenceTable: 'calendar_inv_response_selection_evidence',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_response_fk_3',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_invitation_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_response_command_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_response_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_response_recipient_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'stateId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_response_attempt',
      dartName: 'CalendarInvitationResponseAttemptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'responseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attemptNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'leaseFence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'finishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'adapterReceipt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'resultCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_response_attempt_fk_0',
          columns: ['responseId'],
          referenceTable: 'serverpod_calendar_invitation_response',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_response_attempt_number_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'responseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attemptNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_response_state',
      dartName: 'CalendarInvitationResponseStateRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipientKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'entryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'targetKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'entry\'',
        ),
        _isp.ColumnDefinition(
          name: 'responseOriginalStart',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventTiming?',
        ),
        _isp.ColumnDefinition(
          name: 'recipientAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'latestResponseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'lastStamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'choice',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationResponseChoice',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceSequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceStamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationResponseDeliveryState',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_response_state_fk_0',
          columns: ['entryId'],
          referenceTable: 'serverpod_calendar_invitation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_response_state_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'targetKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_response_state_scope_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_invitation_source',
      dartName: 'CalendarInvitationSourceRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'entryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'normalizedSource',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'byteCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'digest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarInvitationOutcome',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'inactiveAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_invitation_source_fk_0',
          columns: ['entryId'],
          referenceTable: 'serverpod_calendar_invitation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_source_digest_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'digest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_invitation_source_entry_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'inactiveAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_organizer_add',
      dartName: 'CalendarOrganizerAddRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'meetingId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'basisId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'absorbedId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'absorbedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'actorId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expectedRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'eventRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'eventUpdatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'original',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarEventTiming',
        ),
        _isp.ColumnDefinition(
          name: 'originalKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'basisDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'routeDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_organizer_add_fk_0',
          columns: ['meetingId'],
          referenceTable: 'serverpod_calendar_scheduling_meeting',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_organizer_add_fk_1',
          columns: ['basisId'],
          referenceTable: 'serverpod_calendar_scheduling_publication',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_organizer_add_fk_2',
          columns: ['absorbedId'],
          referenceTable: 'serverpod_calendar_scheduling_publication',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_organizer_add_command_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_organizer_add_meeting_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'absorbedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_organizer_add_basis_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'basisId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_organizer_add_absorption_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'absorbedId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_organizer_add_attempt',
      dartName: 'CalendarOrganizerAddAttemptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attemptNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'finishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_organizer_add_attempt_fk_0',
          columns: ['deliveryId'],
          referenceTable: 'serverpod_calendar_organizer_add_delivery',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_organizer_add_attempt_number_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attemptNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_organizer_add_delivery',
      dartName: 'CalendarOrganizerAddDeliveryRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'additionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'recipientAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'routeRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarSchedulingDeliveryState',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resultCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_organizer_add_delivery_fk_0',
          columns: ['additionId'],
          referenceTable: 'serverpod_calendar_organizer_add',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_organizer_add_delivery_route_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'additionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientAddress',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_organizer_add_delivery_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_organizer_add_delivery_scope_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_refresh_attempt',
      dartName: 'CalendarRefreshAttemptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'resendId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attemptNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'finishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_refresh_attempt_fk_0',
          columns: ['resendId'],
          referenceTable: 'serverpod_calendar_refresh_resend',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_refresh_attempt_number_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'resendId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attemptNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_refresh_request',
      dartName: 'CalendarRefreshRequestRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'meetingId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'namespace',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originReference',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'attendeeAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originalStart',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventTiming?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceStamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'comments',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'dismissedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_refresh_request_fk_0',
          columns: ['meetingId'],
          referenceTable: 'serverpod_calendar_scheduling_meeting',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_refresh_request_delivery_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'namespace',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_refresh_request_review_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_refresh_request_retention_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_refresh_resend',
      dartName: 'CalendarRefreshResendRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'meetingId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'actorId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'publicationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'instancePayload',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'instancePayloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'recipientAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'routeRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarSchedulingDeliveryState',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resultCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_refresh_resend_fk_0',
          columns: ['meetingId'],
          referenceTable: 'serverpod_calendar_scheduling_meeting',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_refresh_resend_fk_1',
          columns: ['requestId'],
          referenceTable: 'serverpod_calendar_refresh_request',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_refresh_resend_fk_2',
          columns: ['publicationId'],
          referenceTable: 'serverpod_calendar_scheduling_publication',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_refresh_resend_request_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requestId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_refresh_resend_command_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_refresh_resend_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_refresh_resend_published_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'publicationId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_refresh_resend_scope_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_scheduling_attempt',
      dartName: 'CalendarSchedulingAttemptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attemptNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'leaseFence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'finishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'adapterReceipt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'resultCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_scheduling_attempt_fk_0',
          columns: ['deliveryId'],
          referenceTable: 'serverpod_calendar_scheduling_delivery',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_scheduling_attempt_number_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attemptNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_scheduling_attendee_response',
      dartName: 'CalendarSchedulingAttendeeResponseRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'meetingId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attendeeAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'targetKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'master\'',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'sourceParticipation',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:CalendarSchedulingParticipation?',
        ),
        _isp.ColumnDefinition(
          name: 'effectiveParticipation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarSchedulingParticipation',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName:
              'serverpod_calendar_scheduling_attendee_response_fk_0',
          columns: ['meetingId'],
          referenceTable: 'serverpod_calendar_scheduling_meeting',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName:
              'serverpod_calendar_scheduling_attendee_response_fk_1',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_scheduling_reply_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_response_address_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attendeeAddress',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'targetKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_response_source_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_attendee_response_scope_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_scheduling_delivery',
      dartName: 'CalendarSchedulingDeliveryRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'publicationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'recipientAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'routeRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryKey',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarSchedulingDeliveryState',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'nextAttemptAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'leaseOwner',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseToken',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'leaseFence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'leaseUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'terminalAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resultCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_scheduling_delivery_fk_0',
          columns: ['publicationId'],
          referenceTable: 'serverpod_calendar_scheduling_publication',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_scheduling_delivery_recipient_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'publicationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientAddress',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_scheduling_delivery_key_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_scheduling_delivery_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'state',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nextAttemptAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'leaseUntil',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_scheduling_delivery_scope_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'terminalAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_scheduling_meeting',
      dartName: 'CalendarSchedulingMeetingRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'purpose',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarSchedulingBindingPurpose',
          columnDefault: '\'invitation\'',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'organizerAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'authorityRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'latestPublicationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_scheduling_meeting_fk_0',
          columns: ['eventId'],
          referenceTable: 'serverpod_calendar_event',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_scheduling_meeting_event_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_scheduling_meeting_scope_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_scheduling_publication',
      dartName: 'CalendarSchedulingPublicationRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'meetingId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'method',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'protocolUid',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'snapshot',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'projection',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recipients',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'commandId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'actorId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'requestDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expectedRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'eventRevision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_scheduling_publication_fk_0',
          columns: ['meetingId'],
          referenceTable: 'serverpod_calendar_scheduling_meeting',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_scheduling_publication_generation_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'generation',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_scheduling_publication_command_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'commandId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_scheduling_publication_cleanup_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'completedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_scheduling_reply_batch',
      dartName: 'CalendarSchedulingReplyBatchRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'meetingId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'publicationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'publicationDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ingressDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'wireDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'normalizedSource',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'attendeeAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'decisionVector',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'decisionDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_scheduling_reply_batch_fk_0',
          columns: ['meetingId'],
          referenceTable: 'serverpod_calendar_scheduling_meeting',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_scheduling_reply_batch_fk_1',
          columns: ['publicationId'],
          referenceTable: 'serverpod_calendar_scheduling_publication',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_reply_batch_ingress_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ingressDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_reply_batch_scope_received_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'receivedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_reply_batch_publication_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'publicationId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_scheduling_reply_receipt',
      dartName: 'CalendarSchedulingReplyReceiptRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'meetingId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'ingressDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarSchedulingReplyOutcome',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_scheduling_reply_receipt_fk_0',
          columns: ['meetingId'],
          referenceTable: 'serverpod_calendar_scheduling_meeting',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_scheduling_reply_receipt_fk_1',
          columns: ['sourceId'],
          referenceTable: 'serverpod_calendar_scheduling_reply_source',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_reply_receipt_key_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ingressDigest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_reply_receipt_source_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_reply_receipt_scope_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'receivedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_scheduling_reply_source',
      dartName: 'CalendarSchedulingReplySourceRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'meetingId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attendeeAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'targetKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'master\'',
        ),
        _isp.ColumnDefinition(
          name: 'originalStart',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventTiming?',
        ),
        _isp.ColumnDefinition(
          name: 'targetBasisKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'master\'',
        ),
        _isp.ColumnDefinition(
          name: 'digest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'normalizedSource',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'stamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'sourceParticipation',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:CalendarSchedulingParticipation?',
        ),
        _isp.ColumnDefinition(
          name: 'effectiveParticipation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarSchedulingParticipation',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarSchedulingReplyOutcome',
        ),
        _isp.ColumnDefinition(
          name: 'publishedSequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'publishedCancelled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'inactiveAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'batchReceiptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_scheduling_reply_source_fk_0',
          columns: ['meetingId'],
          referenceTable: 'serverpod_calendar_scheduling_meeting',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_scheduling_reply_source_fk_1',
          columns: ['batchReceiptId'],
          referenceTable: 'serverpod_calendar_scheduling_reply_batch',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_reply_source_message_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'meetingId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attendeeAddress',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'digest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_reply_source_scope_inactive_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'inactiveAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_reply_source_batch_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'batchReceiptId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_scope',
      dartName: 'CalendarScopeRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'scopeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_scope_key_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scopeKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_subject',
      dartName: 'CalendarSubjectRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'namespace',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'externalId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'contributesAvailability',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_subject_fk_0',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_subject_tuple_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'namespace',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'kind',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'externalId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_task',
      dartName: 'CalendarTaskRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_task_fk_0',
          columns: ['calendarId'],
          referenceTable: 'serverpod_calendar_identity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_task_parent_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_task_data',
      dartName: 'CalendarTaskDataRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'taskId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'calendarId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'protocolUid',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'uidDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'protocolVersion',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarTaskProtocolVersion',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarTaskContent',
        ),
        _isp.ColumnDefinition(
          name: 'progress',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarTaskProgress',
        ),
        _isp.ColumnDefinition(
          name: 'assignees',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:CalendarTaskAssignee>',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'hasRecordedProgress',
          columnType: _isp.ColumnType.boolean,
          isNullable: true,
          dartType: 'bool?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceState',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarTaskSourceState?',
        ),
        _isp.ColumnDefinition(
          name: 'importBaseline',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarTaskImportBaseline?',
        ),
        _isp.ColumnDefinition(
          name: 'cancelledFrom',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarEventTiming?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_task_data_fk_0',
          columns: ['taskId'],
          referenceTable: 'serverpod_calendar_task',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_task_data_identity_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'taskId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_task_data_uid_candidates',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'calendarId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'uidDigest',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_task_history',
      dartName: 'CalendarTaskHistoryRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'taskId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'originalKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originalStart',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarEventTiming',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CalendarTaskProgressAction',
        ),
        _isp.ColumnDefinition(
          name: 'before',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarTaskProgress',
        ),
        _isp.ColumnDefinition(
          name: 'after',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarTaskProgress',
        ),
        _isp.ColumnDefinition(
          name: 'recordedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_task_history_fk_0',
          columns: ['taskId'],
          referenceTable: 'serverpod_calendar_task',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_task_history_revision_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'taskId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'revision',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'calendar_task_history_original_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'taskId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'originalKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'revision',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_task_occurrence',
      dartName: 'CalendarTaskOccurrenceRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'taskId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'originalKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originalStart',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarEventTiming',
        ),
        _isp.ColumnDefinition(
          name: 'replacementTiming',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarTaskTiming?',
        ),
        _isp.ColumnDefinition(
          name: 'futureTiming',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarTaskTiming?',
        ),
        _isp.ColumnDefinition(
          name: 'contentOverrides',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarTaskOccurrenceContent?',
        ),
        _isp.ColumnDefinition(
          name: 'futureContentRules',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarTaskFutureContentRules?',
        ),
        _isp.ColumnDefinition(
          name: 'progress',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:CalendarTaskProgress',
        ),
        _isp.ColumnDefinition(
          name: 'protocolVersion',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:CalendarTaskProtocolVersion?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'serverpod_calendar_task_occurrence_fk_0',
          columns: ['taskId'],
          referenceTable: 'serverpod_calendar_task',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'calendar_task_occurrence_identity_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'taskId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'originalKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'serverpod_calendar_timezone_activation',
      dartName: 'CalendarTimezoneActivationRecord',
      schema: 'public',
      module: 'serverpod_calendar',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'activeIanaRelease',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'activeArtifactDigest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'activeCalculationProfile',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'generation',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'mode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pendingUpgradeId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'candidateIanaRelease',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'candidateArtifactDigest',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'candidateCalculationProfile',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: false,
    ),
  ];

  void registerHostProtocol(
    String projectName,
    _is.SerializationManager protocol,
  ) {
    _hostProtocols.add(protocol);
  }

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.normalizeClassName(
        _is.ProtocolDeserialization.readClassName(data),
        prefix: 'serverpod_calendar.',
      );

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = _is.ProtocolDeserialization.normalizeClassName(
      rawDataClassName,
      prefix: 'serverpod_calendar.',
    );
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ihv8htej.CalendarAlarmActionKind) {
      return _ihv8htej.CalendarAlarmActionKind.fromJson(data) as T;
    }
    if (t == _ipt2851n.CalendarAlarmActionRecord) {
      return _ipt2851n.CalendarAlarmActionRecord.fromJson(data) as T;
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
    if (t == _ihgh57kq.CalendarAlarmFiringRecord) {
      return _ihgh57kq.CalendarAlarmFiringRecord.fromJson(data) as T;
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
    if (t == _iid4j1lu.CalendarAlarmPlanRecord) {
      return _iid4j1lu.CalendarAlarmPlanRecord.fromJson(data) as T;
    }
    if (t == _irtomk7p.CalendarAlarmPlanStatus) {
      return _irtomk7p.CalendarAlarmPlanStatus.fromJson(data) as T;
    }
    if (t == _iralscit.CalendarAlarmRecord) {
      return _iralscit.CalendarAlarmRecord.fromJson(data) as T;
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
    if (t == _ic8925x9.CalendarAttendeeCounterAttemptRecord) {
      return _ic8925x9.CalendarAttendeeCounterAttemptRecord.fromJson(data) as T;
    }
    if (t == _ivx59syk.CalendarAttendeeCounterCommand) {
      return _ivx59syk.CalendarAttendeeCounterCommand.fromJson(data) as T;
    }
    if (t == _i3v7zr0g.CalendarAttendeeCounterDeclineRecord) {
      return _i3v7zr0g.CalendarAttendeeCounterDeclineRecord.fromJson(data) as T;
    }
    if (t == _ifejc2d8.CalendarAttendeeCounterRecord) {
      return _ifejc2d8.CalendarAttendeeCounterRecord.fromJson(data) as T;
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
    if (t == _iqhys38p.CalendarAttendeeRefreshAttemptRecord) {
      return _iqhys38p.CalendarAttendeeRefreshAttemptRecord.fromJson(data) as T;
    }
    if (t == _id6m67f7.CalendarAttendeeRefreshCommand) {
      return _id6m67f7.CalendarAttendeeRefreshCommand.fromJson(data) as T;
    }
    if (t == _ivcrs9wl.CalendarAttendeeRefreshRecord) {
      return _ivcrs9wl.CalendarAttendeeRefreshRecord.fromJson(data) as T;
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
    if (t == _ie9je6js.CalendarAvailabilityDataRecord) {
      return _ie9je6js.CalendarAvailabilityDataRecord.fromJson(data) as T;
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
    if (t == _ivv22qfn.CalendarAvailabilityImportBaseline) {
      return _ivv22qfn.CalendarAvailabilityImportBaseline.fromJson(data) as T;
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
    if (t == _inwzhb5r.CalendarAvailabilityRecord) {
      return _inwzhb5r.CalendarAvailabilityRecord.fromJson(data) as T;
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
    if (t == _ij7j48w5.CalendarCounterAttemptRecord) {
      return _ij7j48w5.CalendarCounterAttemptRecord.fromJson(data) as T;
    }
    if (t == _itcxbr5a.CalendarCounterDeclineRecord) {
      return _itcxbr5a.CalendarCounterDeclineRecord.fromJson(data) as T;
    }
    if (t == _if22iqdc.CalendarCounterIngressRecord) {
      return _if22iqdc.CalendarCounterIngressRecord.fromJson(data) as T;
    }
    if (t == _i4tpvr8h.CalendarCounterProposalRecord) {
      return _i4tpvr8h.CalendarCounterProposalRecord.fromJson(data) as T;
    }
    if (t == _i8chn2wc.CalendarCreateRequest) {
      return _i8chn2wc.CalendarCreateRequest.fromJson(data) as T;
    }
    if (t == _iptr9vfe.CalendarCursorRecord) {
      return _iptr9vfe.CalendarCursorRecord.fromJson(data) as T;
    }
    if (t == _ix6i00tg.CalendarDataRecord) {
      return _ix6i00tg.CalendarDataRecord.fromJson(data) as T;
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
    if (t == _i23wc83s.CalendarEventDataRecord) {
      return _i23wc83s.CalendarEventDataRecord.fromJson(data) as T;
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
    if (t == _ih1cjb2e.CalendarEventFutureContentRule) {
      return _ih1cjb2e.CalendarEventFutureContentRule.fromJson(data) as T;
    }
    if (t == _imbjv41e.CalendarEventFutureOverride) {
      return _imbjv41e.CalendarEventFutureOverride.fromJson(data) as T;
    }
    if (t == _iloy79hd.CalendarEventGeographicPosition) {
      return _iloy79hd.CalendarEventGeographicPosition.fromJson(data) as T;
    }
    if (t == _iblybidp.CalendarEventImportBaseline) {
      return _iblybidp.CalendarEventImportBaseline.fromJson(data) as T;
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
    if (t == _ij33d3qn.CalendarEventOccurrenceCursorState) {
      return _ij33d3qn.CalendarEventOccurrenceCursorState.fromJson(data) as T;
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
    if (t == _iml0c566.CalendarEventOverrideProtocolState) {
      return _iml0c566.CalendarEventOverrideProtocolState.fromJson(data) as T;
    }
    if (t == _iaayjmj1.CalendarEventPage) {
      return _iaayjmj1.CalendarEventPage.fromJson(data) as T;
    }
    if (t == _i8iqsbco.CalendarEventProtocolState) {
      return _i8iqsbco.CalendarEventProtocolState.fromJson(data) as T;
    }
    if (t == _iblfo3t0.CalendarEventProtocolVersion) {
      return _iblfo3t0.CalendarEventProtocolVersion.fromJson(data) as T;
    }
    if (t == _i500bvo7.CalendarEventReceipt) {
      return _i500bvo7.CalendarEventReceipt.fromJson(data) as T;
    }
    if (t == _ilvoe14z.CalendarEventRecord) {
      return _ilvoe14z.CalendarEventRecord.fromJson(data) as T;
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
    if (t == _i4dai4jt.CalendarEventSourceAlarm) {
      return _i4dai4jt.CalendarEventSourceAlarm.fromJson(data) as T;
    }
    if (t == _i20i9qxn.CalendarEventSourceAttachment) {
      return _i20i9qxn.CalendarEventSourceAttachment.fromJson(data) as T;
    }
    if (t == _iui013s0.CalendarEventSourceCategoryGroup) {
      return _iui013s0.CalendarEventSourceCategoryGroup.fromJson(data) as T;
    }
    if (t == _ie9apnqv.CalendarEventSourceDuration) {
      return _ie9apnqv.CalendarEventSourceDuration.fromJson(data) as T;
    }
    if (t == _ic57ts5d.CalendarEventSourceMetadata) {
      return _ic57ts5d.CalendarEventSourceMetadata.fromJson(data) as T;
    }
    if (t == _iypom7ai.CalendarEventSourceParticipant) {
      return _iypom7ai.CalendarEventSourceParticipant.fromJson(data) as T;
    }
    if (t == _iksc4ly9.CalendarEventSourceRelationship) {
      return _iksc4ly9.CalendarEventSourceRelationship.fromJson(data) as T;
    }
    if (t == _iwa6orjz.CalendarEventSourceText) {
      return _iwa6orjz.CalendarEventSourceText.fromJson(data) as T;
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
    if (t == _i9qlg9xh.CalendarFreeBusyAttemptRecord) {
      return _i9qlg9xh.CalendarFreeBusyAttemptRecord.fromJson(data) as T;
    }
    if (t == _i9q3ycvj.CalendarFreeBusyCommandReceipt) {
      return _i9q3ycvj.CalendarFreeBusyCommandReceipt.fromJson(data) as T;
    }
    if (t == _iz5yr1s4.CalendarFreeBusyCommandRecord) {
      return _iz5yr1s4.CalendarFreeBusyCommandRecord.fromJson(data) as T;
    }
    if (t == _ia3n9q23.CalendarFreeBusyCoverage) {
      return _ia3n9q23.CalendarFreeBusyCoverage.fromJson(data) as T;
    }
    if (t == _iic8trbt.CalendarFreeBusyDeliveryPage) {
      return _iic8trbt.CalendarFreeBusyDeliveryPage.fromJson(data) as T;
    }
    if (t == _ioj1bdx8.CalendarFreeBusyDeliveryRecord) {
      return _ioj1bdx8.CalendarFreeBusyDeliveryRecord.fromJson(data) as T;
    }
    if (t == _i4xvuj0s.CalendarFreeBusyDeliveryView) {
      return _i4xvuj0s.CalendarFreeBusyDeliveryView.fromJson(data) as T;
    }
    if (t == _ig1fjwde.CalendarFreeBusyExchangeCursorState) {
      return _ig1fjwde.CalendarFreeBusyExchangeCursorState.fromJson(data) as T;
    }
    if (t == _iuvx5swm.CalendarFreeBusyIngressReceipt) {
      return _iuvx5swm.CalendarFreeBusyIngressReceipt.fromJson(data) as T;
    }
    if (t == _i8hb71ml.CalendarFreeBusyIngressReceiptRecord) {
      return _i8hb71ml.CalendarFreeBusyIngressReceiptRecord.fromJson(data) as T;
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
    if (t == _iimxpfz2.CalendarFreeBusyRequestHeadRecord) {
      return _iimxpfz2.CalendarFreeBusyRequestHeadRecord.fromJson(data) as T;
    }
    if (t == _iorszrc2.CalendarFreeBusySourceRecord) {
      return _iorszrc2.CalendarFreeBusySourceRecord.fromJson(data) as T;
    }
    if (t == _i08sch8y.CalendarFreeBusySourceReferenceRecord) {
      return _i08sch8y.CalendarFreeBusySourceReferenceRecord.fromJson(data)
          as T;
    }
    if (t == _i3b615hg.CalendarFreeBusyView) {
      return _i3b615hg.CalendarFreeBusyView.fromJson(data) as T;
    }
    if (t == _ibccnfmr.CalendarIdentityRecord) {
      return _ibccnfmr.CalendarIdentityRecord.fromJson(data) as T;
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
    if (t == _ihr6rru8.CalendarIncomingPublicationCursorState) {
      return _ihr6rru8.CalendarIncomingPublicationCursorState.fromJson(data)
          as T;
    }
    if (t == _i6qpukro.CalendarIncomingPublicationIngressReceipt) {
      return _i6qpukro.CalendarIncomingPublicationIngressReceipt.fromJson(data)
          as T;
    }
    if (t == _ing1vpo7.CalendarIncomingPublicationKind) {
      return _ing1vpo7.CalendarIncomingPublicationKind.fromJson(data) as T;
    }
    if (t == _iba1v3yx.CalendarIncomingPublicationLinkRecord) {
      return _iba1v3yx.CalendarIncomingPublicationLinkRecord.fromJson(data)
          as T;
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
    if (t == _ijdrntd4.CalendarIncomingPublicationReceiptRecord) {
      return _ijdrntd4.CalendarIncomingPublicationReceiptRecord.fromJson(data)
          as T;
    }
    if (t == _ittb7kj7.CalendarIncomingPublicationRecord) {
      return _ittb7kj7.CalendarIncomingPublicationRecord.fromJson(data) as T;
    }
    if (t == _ib91v9ex.CalendarIncomingPublicationSourceRecord) {
      return _ib91v9ex.CalendarIncomingPublicationSourceRecord.fromJson(data)
          as T;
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
    if (t == _ittwh0ra.CalendarInvitationAddIngressRecord) {
      return _ittwh0ra.CalendarInvitationAddIngressRecord.fromJson(data) as T;
    }
    if (t == _id18bqll.CalendarInvitationAddRecord) {
      return _id18bqll.CalendarInvitationAddRecord.fromJson(data) as T;
    }
    if (t == _ioif1psv.CalendarInvitationAddView) {
      return _ioif1psv.CalendarInvitationAddView.fromJson(data) as T;
    }
    if (t == _ithh9ql3.CalendarInvitationAddedOriginalRecord) {
      return _ithh9ql3.CalendarInvitationAddedOriginalRecord.fromJson(data)
          as T;
    }
    if (t == _ib1s0vrr.CalendarInvitationAdoptionReceipt) {
      return _ib1s0vrr.CalendarInvitationAdoptionReceipt.fromJson(data) as T;
    }
    if (t == _imimov8l.CalendarInvitationAdoptionRequest) {
      return _imimov8l.CalendarInvitationAdoptionRequest.fromJson(data) as T;
    }
    if (t == _i29jhvb3.CalendarInvitationApplicationRecord) {
      return _i29jhvb3.CalendarInvitationApplicationRecord.fromJson(data) as T;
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
    if (t == _ibnm4ujx.CalendarInvitationLinkRecord) {
      return _ibnm4ujx.CalendarInvitationLinkRecord.fromJson(data) as T;
    }
    if (t == _i48y6d6c.CalendarInvitationOccurrenceApplicationRecord) {
      return _i48y6d6c.CalendarInvitationOccurrenceApplicationRecord.fromJson(
        data,
      ) as T;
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
    if (t == _i1bc5dpy.CalendarInvitationReceiptRecord) {
      return _i1bc5dpy.CalendarInvitationReceiptRecord.fromJson(data) as T;
    }
    if (t == _igigle43.CalendarInvitationRecord) {
      return _igigle43.CalendarInvitationRecord.fromJson(data) as T;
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
    if (t == _i3vdxm7o.CalendarInvitationResponseAttemptRecord) {
      return _i3vdxm7o.CalendarInvitationResponseAttemptRecord.fromJson(data)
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
    if (t == _iifvkijq.CalendarInvitationResponseRecord) {
      return _iifvkijq.CalendarInvitationResponseRecord.fromJson(data) as T;
    }
    if (t == _iw3qnr12.CalendarInvitationResponseRequest) {
      return _iw3qnr12.CalendarInvitationResponseRequest.fromJson(data) as T;
    }
    if (t == _i3ua2zys.CalendarInvitationResponseSelectionEvidenceRecord) {
      return _i3ua2zys
              .CalendarInvitationResponseSelectionEvidenceRecord.fromJson(data)
          as T;
    }
    if (t == _ibromdzr.CalendarInvitationResponseSelectionHeadRecord) {
      return _ibromdzr.CalendarInvitationResponseSelectionHeadRecord.fromJson(
        data,
      ) as T;
    }
    if (t == _i61o1q8q.CalendarInvitationResponseSelectionSourcePinRecord) {
      return _i61o1q8q
              .CalendarInvitationResponseSelectionSourcePinRecord.fromJson(data)
          as T;
    }
    if (t == _i5cgrgck.CalendarInvitationResponseStateRecord) {
      return _i5cgrgck.CalendarInvitationResponseStateRecord.fromJson(data)
          as T;
    }
    if (t == _irmbkh1p.CalendarInvitationResponseView) {
      return _irmbkh1p.CalendarInvitationResponseView.fromJson(data) as T;
    }
    if (t == _ilccsff7.CalendarInvitationSourceKind) {
      return _ilccsff7.CalendarInvitationSourceKind.fromJson(data) as T;
    }
    if (t == _i3yqoryt.CalendarInvitationSourceRecord) {
      return _i3yqoryt.CalendarInvitationSourceRecord.fromJson(data) as T;
    }
    if (t == _itix6re9.CalendarInvitationSourceView) {
      return _itix6re9.CalendarInvitationSourceView.fromJson(data) as T;
    }
    if (t == _ipn90kwi.CalendarInvitationSuffixAttemptRecord) {
      return _ipn90kwi.CalendarInvitationSuffixAttemptRecord.fromJson(data)
          as T;
    }
    if (t == _imk05b8r.CalendarInvitationSuffixResponsePreview) {
      return _imk05b8r.CalendarInvitationSuffixResponsePreview.fromJson(data)
          as T;
    }
    if (t == _ie21cgh4.CalendarInvitationSuffixResponseReceipt) {
      return _ie21cgh4.CalendarInvitationSuffixResponseReceipt.fromJson(data)
          as T;
    }
    if (t == _ifqmsfkk.CalendarInvitationSuffixResponseRecord) {
      return _ifqmsfkk.CalendarInvitationSuffixResponseRecord.fromJson(data)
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
    if (t == _i9lhqlzl.CalendarOrganizerAddAttemptRecord) {
      return _i9lhqlzl.CalendarOrganizerAddAttemptRecord.fromJson(data) as T;
    }
    if (t == _icp3yxak.CalendarOrganizerAddCommand) {
      return _icp3yxak.CalendarOrganizerAddCommand.fromJson(data) as T;
    }
    if (t == _iax2n5o0.CalendarOrganizerAddDeliveryRecord) {
      return _iax2n5o0.CalendarOrganizerAddDeliveryRecord.fromJson(data) as T;
    }
    if (t == _im1gkwhx.CalendarOrganizerAddReceipt) {
      return _im1gkwhx.CalendarOrganizerAddReceipt.fromJson(data) as T;
    }
    if (t == _ifujyaag.CalendarOrganizerAddRecord) {
      return _ifujyaag.CalendarOrganizerAddRecord.fromJson(data) as T;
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
    if (t == _ica3yhav.CalendarRefreshAttemptRecord) {
      return _ica3yhav.CalendarRefreshAttemptRecord.fromJson(data) as T;
    }
    if (t == _ifsfk5xq.CalendarRefreshHint) {
      return _ifsfk5xq.CalendarRefreshHint.fromJson(data) as T;
    }
    if (t == _ij9vpzf6.CalendarRefreshPage) {
      return _ij9vpzf6.CalendarRefreshPage.fromJson(data) as T;
    }
    if (t == _ib719dyb.CalendarRefreshRequestRecord) {
      return _ib719dyb.CalendarRefreshRequestRecord.fromJson(data) as T;
    }
    if (t == _ikhx3d3p.CalendarRefreshResendCommand) {
      return _ikhx3d3p.CalendarRefreshResendCommand.fromJson(data) as T;
    }
    if (t == _ibfxx8fm.CalendarRefreshResendReceipt) {
      return _ibfxx8fm.CalendarRefreshResendReceipt.fromJson(data) as T;
    }
    if (t == _ixv6dd3b.CalendarRefreshResendRecord) {
      return _ixv6dd3b.CalendarRefreshResendRecord.fromJson(data) as T;
    }
    if (t == _i34hhk2q.CalendarRefreshView) {
      return _i34hhk2q.CalendarRefreshView.fromJson(data) as T;
    }
    if (t == _i64utb1e.CalendarSchedulingAttemptRecord) {
      return _i64utb1e.CalendarSchedulingAttemptRecord.fromJson(data) as T;
    }
    if (t == _i577nx0c.CalendarSchedulingAttendeeResponseRecord) {
      return _i577nx0c.CalendarSchedulingAttendeeResponseRecord.fromJson(data)
          as T;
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
    if (t == _iuidcanh.CalendarSchedulingDeliveryRecord) {
      return _iuidcanh.CalendarSchedulingDeliveryRecord.fromJson(data) as T;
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
    if (t == _ihlqfuoo.CalendarSchedulingMeetingRecord) {
      return _ihlqfuoo.CalendarSchedulingMeetingRecord.fromJson(data) as T;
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
    if (t == _ivo2647b.CalendarSchedulingPublicationRecord) {
      return _ivo2647b.CalendarSchedulingPublicationRecord.fromJson(data) as T;
    }
    if (t == _izftntkw.CalendarSchedulingReceipt) {
      return _izftntkw.CalendarSchedulingReceipt.fromJson(data) as T;
    }
    if (t == _iv2f51nm.CalendarSchedulingReopenRequest) {
      return _iv2f51nm.CalendarSchedulingReopenRequest.fromJson(data) as T;
    }
    if (t == _iqqo8rik.CalendarSchedulingReplyBatchRecord) {
      return _iqqo8rik.CalendarSchedulingReplyBatchRecord.fromJson(data) as T;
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
    if (t == _i0njii35.CalendarSchedulingReplyReceiptRecord) {
      return _i0njii35.CalendarSchedulingReplyReceiptRecord.fromJson(data) as T;
    }
    if (t == _ia855khw.CalendarSchedulingReplySourceRecord) {
      return _ia855khw.CalendarSchedulingReplySourceRecord.fromJson(data) as T;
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
    if (t == _i9mvj7kq.CalendarScopeRecord) {
      return _i9mvj7kq.CalendarScopeRecord.fromJson(data) as T;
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
    if (t == _i76vfrve.CalendarSubjectRecord) {
      return _i76vfrve.CalendarSubjectRecord.fromJson(data) as T;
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
    if (t == _ic8eedzw.CalendarTaskDataRecord) {
      return _ic8eedzw.CalendarTaskDataRecord.fromJson(data) as T;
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
    if (t == _i6c7wo1p.CalendarTaskHistoryRecord) {
      return _i6c7wo1p.CalendarTaskHistoryRecord.fromJson(data) as T;
    }
    if (t == _iqsm27bn.CalendarTaskImportBaseline) {
      return _iqsm27bn.CalendarTaskImportBaseline.fromJson(data) as T;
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
    if (t == _i3t5ry4r.CalendarTaskOccurrenceRecord) {
      return _i3t5ry4r.CalendarTaskOccurrenceRecord.fromJson(data) as T;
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
    if (t == _irbiaacf.CalendarTaskRecord) {
      return _irbiaacf.CalendarTaskRecord.fromJson(data) as T;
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
    if (t == _i00avof0.CalendarTaskSourceAlarm) {
      return _i00avof0.CalendarTaskSourceAlarm.fromJson(data) as T;
    }
    if (t == _iuzk4pe3.CalendarTaskSourceAttachment) {
      return _iuzk4pe3.CalendarTaskSourceAttachment.fromJson(data) as T;
    }
    if (t == _iic8eifm.CalendarTaskSourceCategoryGroup) {
      return _iic8eifm.CalendarTaskSourceCategoryGroup.fromJson(data) as T;
    }
    if (t == _ivqadd6c.CalendarTaskSourceComponent) {
      return _ivqadd6c.CalendarTaskSourceComponent.fromJson(data) as T;
    }
    if (t == _im8khkr9.CalendarTaskSourceDuration) {
      return _im8khkr9.CalendarTaskSourceDuration.fromJson(data) as T;
    }
    if (t == _i76q6myt.CalendarTaskSourceMetadata) {
      return _i76q6myt.CalendarTaskSourceMetadata.fromJson(data) as T;
    }
    if (t == _iw6fme2j.CalendarTaskSourceParticipant) {
      return _iw6fme2j.CalendarTaskSourceParticipant.fromJson(data) as T;
    }
    if (t == _izyrs4yl.CalendarTaskSourceRelationship) {
      return _izyrs4yl.CalendarTaskSourceRelationship.fromJson(data) as T;
    }
    if (t == _it1pm24a.CalendarTaskSourceState) {
      return _it1pm24a.CalendarTaskSourceState.fromJson(data) as T;
    }
    if (t == _i9mnuab5.CalendarTaskSourceText) {
      return _i9mnuab5.CalendarTaskSourceText.fromJson(data) as T;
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
    if (t == _ik4sx8xu.CalendarTimezoneActivationRecord) {
      return _ik4sx8xu.CalendarTimezoneActivationRecord.fromJson(data) as T;
    }
    if (t == _ivspd2q7.CalendarView) {
      return _ivspd2q7.CalendarView.fromJson(data) as T;
    }
    if (t == _is.getType<_ihv8htej.CalendarAlarmActionKind?>()) {
      return (data != null
              ? _ihv8htej.CalendarAlarmActionKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipt2851n.CalendarAlarmActionRecord?>()) {
      return (data != null
              ? _ipt2851n.CalendarAlarmActionRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivvkdcds.CalendarAlarmActionRequest?>()) {
      return (data != null
              ? _ivvkdcds.CalendarAlarmActionRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixqjnkie.CalendarAlarmActionView?>()) {
      return (data != null
              ? _ixqjnkie.CalendarAlarmActionView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ik5ajwd4.CalendarAlarmActivityKind?>()) {
      return (data != null
              ? _ik5ajwd4.CalendarAlarmActivityKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iruhg2yq.CalendarAlarmActivityPage?>()) {
      return (data != null
              ? _iruhg2yq.CalendarAlarmActivityPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iv448ru6.CalendarAlarmAnchor?>()) {
      return (data != null
              ? _iv448ru6.CalendarAlarmAnchor.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iu47syqa.CalendarAlarmCreateRequest?>()) {
      return (data != null
              ? _iu47syqa.CalendarAlarmCreateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irif99jb.CalendarAlarmDefinition?>()) {
      return (data != null
              ? _irif99jb.CalendarAlarmDefinition.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i1qnv8jf.CalendarAlarmDuration?>()) {
      return (data != null
              ? _i1qnv8jf.CalendarAlarmDuration.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8okwxwj.CalendarAlarmFiringKind?>()) {
      return (data != null
              ? _i8okwxwj.CalendarAlarmFiringKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihgh57kq.CalendarAlarmFiringRecord?>()) {
      return (data != null
              ? _ihgh57kq.CalendarAlarmFiringRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihos0r46.CalendarAlarmFiringState?>()) {
      return (data != null
              ? _ihos0r46.CalendarAlarmFiringState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7xuciin.CalendarAlarmFiringView?>()) {
      return (data != null
              ? _i7xuciin.CalendarAlarmFiringView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iiyuulin.CalendarAlarmParent?>()) {
      return (data != null
              ? _iiyuulin.CalendarAlarmParent.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ig3zti62.CalendarAlarmParentKind?>()) {
      return (data != null
              ? _ig3zti62.CalendarAlarmParentKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iid4j1lu.CalendarAlarmPlanRecord?>()) {
      return (data != null
              ? _iid4j1lu.CalendarAlarmPlanRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irtomk7p.CalendarAlarmPlanStatus?>()) {
      return (data != null
              ? _irtomk7p.CalendarAlarmPlanStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iralscit.CalendarAlarmRecord?>()) {
      return (data != null
              ? _iralscit.CalendarAlarmRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ig76ry9v.CalendarAlarmSourceTimings?>()) {
      return (data != null
              ? _ig76ry9v.CalendarAlarmSourceTimings.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_im2lo7e9.CalendarAlarmUpdateRequest?>()) {
      return (data != null
              ? _im2lo7e9.CalendarAlarmUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ie7u1nxa.CalendarAlarmView?>()) {
      return (data != null ? _ie7u1nxa.CalendarAlarmView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ic8925x9.CalendarAttendeeCounterAttemptRecord?>()) {
      return (data != null
              ? _ic8925x9.CalendarAttendeeCounterAttemptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivx59syk.CalendarAttendeeCounterCommand?>()) {
      return (data != null
              ? _ivx59syk.CalendarAttendeeCounterCommand.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3v7zr0g.CalendarAttendeeCounterDeclineRecord?>()) {
      return (data != null
              ? _i3v7zr0g.CalendarAttendeeCounterDeclineRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifejc2d8.CalendarAttendeeCounterRecord?>()) {
      return (data != null
              ? _ifejc2d8.CalendarAttendeeCounterRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7dxvddy.CalendarAttendeeCounterReview?>()) {
      return (data != null
              ? _i7dxvddy.CalendarAttendeeCounterReview.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ietlp4q9.CalendarAttendeeCounterSource?>()) {
      return (data != null
              ? _ietlp4q9.CalendarAttendeeCounterSource.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ig0y3sua.CalendarAttendeeCounterView?>()) {
      return (data != null
              ? _ig0y3sua.CalendarAttendeeCounterView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqhys38p.CalendarAttendeeRefreshAttemptRecord?>()) {
      return (data != null
              ? _iqhys38p.CalendarAttendeeRefreshAttemptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_id6m67f7.CalendarAttendeeRefreshCommand?>()) {
      return (data != null
              ? _id6m67f7.CalendarAttendeeRefreshCommand.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivcrs9wl.CalendarAttendeeRefreshRecord?>()) {
      return (data != null
              ? _ivcrs9wl.CalendarAttendeeRefreshRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iyptnwhe.CalendarAttendeeRefreshView?>()) {
      return (data != null
              ? _iyptnwhe.CalendarAttendeeRefreshView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iywbqexh.CalendarAvailabilityCategoryGroup?>()) {
      return (data != null
              ? _iywbqexh.CalendarAvailabilityCategoryGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iucw7bzg.CalendarAvailabilityClass?>()) {
      return (data != null
              ? _iucw7bzg.CalendarAvailabilityClass.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifxxil5c.CalendarAvailabilityContent?>()) {
      return (data != null
              ? _ifxxil5c.CalendarAvailabilityContent.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iwwk2w9d.CalendarAvailabilityCreateRequest?>()) {
      return (data != null
              ? _iwwk2w9d.CalendarAvailabilityCreateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ie9je6js.CalendarAvailabilityDataRecord?>()) {
      return (data != null
              ? _ie9je6js.CalendarAvailabilityDataRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipddbn84.CalendarAvailabilityExportRequest?>()) {
      return (data != null
              ? _ipddbn84.CalendarAvailabilityExportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_incs3y0d.CalendarAvailabilityExportSelection?>()) {
      return (data != null
              ? _incs3y0d.CalendarAvailabilityExportSelection.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ip5gybl4.CalendarAvailabilityExtension?>()) {
      return (data != null
              ? _ip5gybl4.CalendarAvailabilityExtension.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivv22qfn.CalendarAvailabilityImportBaseline?>()) {
      return (data != null
              ? _ivv22qfn.CalendarAvailabilityImportBaseline.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6rm14nf.CalendarAvailabilityImportRequest?>()) {
      return (data != null
              ? _i6rm14nf.CalendarAvailabilityImportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iyvmsn4t.CalendarAvailabilityImportResult?>()) {
      return (data != null
              ? _iyvmsn4t.CalendarAvailabilityImportResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7tpo82q.CalendarAvailabilityOccurrenceChange?>()) {
      return (data != null
              ? _i7tpo82q.CalendarAvailabilityOccurrenceChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_inpm99jj.CalendarAvailabilityOccurrencePreview?>()) {
      return (data != null
              ? _inpm99jj.CalendarAvailabilityOccurrencePreview.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iv6wf0pl.CalendarAvailabilityOccurrenceQuery?>()) {
      return (data != null
              ? _iv6wf0pl.CalendarAvailabilityOccurrenceQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8tf9h36.CalendarAvailabilityOpening?>()) {
      return (data != null
              ? _i8tf9h36.CalendarAvailabilityOpening.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_id5ke9r5.CalendarAvailabilityOpeningEdits?>()) {
      return (data != null
              ? _id5ke9r5.CalendarAvailabilityOpeningEdits.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_ix3hb3ib.CalendarAvailabilityOpeningProtocolState?>()) {
      return (data != null
              ? _ix3hb3ib.CalendarAvailabilityOpeningProtocolState.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_i5oc0nlo.CalendarAvailabilityOrganizer?>()) {
      return (data != null
              ? _i5oc0nlo.CalendarAvailabilityOrganizer.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_i33h9mr5.CalendarAvailabilityOverrideProtocolState?>()) {
      return (data != null
              ? _i33h9mr5.CalendarAvailabilityOverrideProtocolState.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_ib9yzivj.CalendarAvailabilityProtocolState?>()) {
      return (data != null
              ? _ib9yzivj.CalendarAvailabilityProtocolState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_is1luycx.CalendarAvailabilityReceipt?>()) {
      return (data != null
              ? _is1luycx.CalendarAvailabilityReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_inwzhb5r.CalendarAvailabilityRecord?>()) {
      return (data != null
              ? _inwzhb5r.CalendarAvailabilityRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iiw2d6as.CalendarAvailabilityReplaceReceipt?>()) {
      return (data != null
              ? _iiw2d6as.CalendarAvailabilityReplaceReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ir631vai.CalendarAvailabilityReplaceRequest?>()) {
      return (data != null
              ? _ir631vai.CalendarAvailabilityReplaceRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itahk50i.CalendarAvailabilityReplaceResult?>()) {
      return (data != null
              ? _itahk50i.CalendarAvailabilityReplaceResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iam4llos.CalendarAvailabilitySearchMode?>()) {
      return (data != null
              ? _iam4llos.CalendarAvailabilitySearchMode.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idixoqjq.CalendarAvailabilitySearchQuery?>()) {
      return (data != null
              ? _idixoqjq.CalendarAvailabilitySearchQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i99fx1rw.CalendarAvailabilitySearchView?>()) {
      return (data != null
              ? _i99fx1rw.CalendarAvailabilitySearchView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i45h4t8f.CalendarAvailabilitySlot?>()) {
      return (data != null
              ? _i45h4t8f.CalendarAvailabilitySlot.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i15w6qdl.CalendarAvailabilitySourceMetadata?>()) {
      return (data != null
              ? _i15w6qdl.CalendarAvailabilitySourceMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iwbqbnec.CalendarAvailabilityTarget?>()) {
      return (data != null
              ? _iwbqbnec.CalendarAvailabilityTarget.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itw42wa3.CalendarAvailabilityText?>()) {
      return (data != null
              ? _itw42wa3.CalendarAvailabilityText.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipbm7ji7.CalendarAvailabilityTextParameters?>()) {
      return (data != null
              ? _ipbm7ji7.CalendarAvailabilityTextParameters.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_igv5u6jv.CalendarAvailabilityUpdateRequest?>()) {
      return (data != null
              ? _igv5u6jv.CalendarAvailabilityUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izmf6fpk.CalendarAvailabilityView?>()) {
      return (data != null
              ? _izmf6fpk.CalendarAvailabilityView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_icnza73c.CalendarCategory?>()) {
      return (data != null ? _icnza73c.CalendarCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9j129by.CalendarCategoryFilter?>()) {
      return (data != null
              ? _i9j129by.CalendarCategoryFilter.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ij7j48w5.CalendarCounterAttemptRecord?>()) {
      return (data != null
              ? _ij7j48w5.CalendarCounterAttemptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itcxbr5a.CalendarCounterDeclineRecord?>()) {
      return (data != null
              ? _itcxbr5a.CalendarCounterDeclineRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_if22iqdc.CalendarCounterIngressRecord?>()) {
      return (data != null
              ? _if22iqdc.CalendarCounterIngressRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4tpvr8h.CalendarCounterProposalRecord?>()) {
      return (data != null
              ? _i4tpvr8h.CalendarCounterProposalRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8chn2wc.CalendarCreateRequest?>()) {
      return (data != null
              ? _i8chn2wc.CalendarCreateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iptr9vfe.CalendarCursorRecord?>()) {
      return (data != null
              ? _iptr9vfe.CalendarCursorRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ix6i00tg.CalendarDataRecord?>()) {
      return (data != null ? _ix6i00tg.CalendarDataRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq7751s4.CalendarEventByDay?>()) {
      return (data != null ? _iq7751s4.CalendarEventByDay.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1bb5k1r.CalendarEventCivil?>()) {
      return (data != null ? _i1bb5k1r.CalendarEventCivil.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_id4cvk34.CalendarEventContent?>()) {
      return (data != null
              ? _id4cvk34.CalendarEventContent.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ing6pwn6.CalendarEventContentAction?>()) {
      return (data != null
              ? _ing6pwn6.CalendarEventContentAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipyf9yt3.CalendarEventContentField?>()) {
      return (data != null
              ? _ipyf9yt3.CalendarEventContentField.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i35m1yx0.CalendarEventCounterDecision?>()) {
      return (data != null
              ? _i35m1yx0.CalendarEventCounterDecision.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_imuicpsh.CalendarEventCounterDisposition?>()) {
      return (data != null
              ? _imuicpsh.CalendarEventCounterDisposition.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4ekuuhl.CalendarEventCounterReceipt?>()) {
      return (data != null
              ? _i4ekuuhl.CalendarEventCounterReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i49wseus.CalendarEventCounterView?>()) {
      return (data != null
              ? _i49wseus.CalendarEventCounterView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i0orp171.CalendarEventCreateRequest?>()) {
      return (data != null
              ? _i0orp171.CalendarEventCreateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i23wc83s.CalendarEventDataRecord?>()) {
      return (data != null
              ? _i23wc83s.CalendarEventDataRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i0bvx67a.CalendarEventDescriptiveMetadata?>()) {
      return (data != null
              ? _i0bvx67a.CalendarEventDescriptiveMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibq0xtgn.CalendarEventDescriptiveRequest?>()) {
      return (data != null
              ? _ibq0xtgn.CalendarEventDescriptiveRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idn2i48l.CalendarEventDuration?>()) {
      return (data != null
              ? _idn2i48l.CalendarEventDuration.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifgpnp3a.CalendarEventExportRequest?>()) {
      return (data != null
              ? _ifgpnp3a.CalendarEventExportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ijug927r.CalendarEventExportSelection?>()) {
      return (data != null
              ? _ijug927r.CalendarEventExportSelection.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iftiwkuj.CalendarEventFieldGroup?>()) {
      return (data != null
              ? _iftiwkuj.CalendarEventFieldGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2q54gr5.CalendarEventFrequency?>()) {
      return (data != null
              ? _i2q54gr5.CalendarEventFrequency.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6xceo5e.CalendarEventFutureContentAction?>()) {
      return (data != null
              ? _i6xceo5e.CalendarEventFutureContentAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iz0iq46x.CalendarEventFutureContentAnchor?>()) {
      return (data != null
              ? _iz0iq46x.CalendarEventFutureContentAnchor.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iyqlyy5g.CalendarEventFutureContentChange?>()) {
      return (data != null
              ? _iyqlyy5g.CalendarEventFutureContentChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4qtofm1.CalendarEventFutureContentRequest?>()) {
      return (data != null
              ? _i4qtofm1.CalendarEventFutureContentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ih1cjb2e.CalendarEventFutureContentRule?>()) {
      return (data != null
              ? _ih1cjb2e.CalendarEventFutureContentRule.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_imbjv41e.CalendarEventFutureOverride?>()) {
      return (data != null
              ? _imbjv41e.CalendarEventFutureOverride.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iloy79hd.CalendarEventGeographicPosition?>()) {
      return (data != null
              ? _iloy79hd.CalendarEventGeographicPosition.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iblybidp.CalendarEventImportBaseline?>()) {
      return (data != null
              ? _iblybidp.CalendarEventImportBaseline.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixo47kyf.CalendarEventImportRequest?>()) {
      return (data != null
              ? _ixo47kyf.CalendarEventImportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iduchdjm.CalendarEventImportResult?>()) {
      return (data != null
              ? _iduchdjm.CalendarEventImportResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isyqnyev.CalendarEventOccurrence?>()) {
      return (data != null
              ? _isyqnyev.CalendarEventOccurrence.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_icnciyzp.CalendarEventOccurrenceAction?>()) {
      return (data != null
              ? _icnciyzp.CalendarEventOccurrenceAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7imxrlz.CalendarEventOccurrenceChange?>()) {
      return (data != null
              ? _i7imxrlz.CalendarEventOccurrenceChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_io4uvjqi.CalendarEventOccurrenceContent?>()) {
      return (data != null
              ? _io4uvjqi.CalendarEventOccurrenceContent.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iikl1ga8.CalendarEventOccurrenceContentChange?>()) {
      return (data != null
              ? _iikl1ga8.CalendarEventOccurrenceContentChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iaip8d0d.CalendarEventOccurrenceContentRequest?>()) {
      return (data != null
              ? _iaip8d0d.CalendarEventOccurrenceContentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ij33d3qn.CalendarEventOccurrenceCursorState?>()) {
      return (data != null
              ? _ij33d3qn.CalendarEventOccurrenceCursorState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6x6hm0f.CalendarEventOccurrenceListItem?>()) {
      return (data != null
              ? _i6x6hm0f.CalendarEventOccurrenceListItem.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iayv5gu3.CalendarEventOccurrenceListQuery?>()) {
      return (data != null
              ? _iayv5gu3.CalendarEventOccurrenceListQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifm4sinz.CalendarEventOccurrencePage?>()) {
      return (data != null
              ? _ifm4sinz.CalendarEventOccurrencePage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i1a4s0rt.CalendarEventOccurrencePreview?>()) {
      return (data != null
              ? _i1a4s0rt.CalendarEventOccurrencePreview.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_im5iu6ju.CalendarEventOccurrenceProtocolVersion?>()) {
      return (data != null
              ? _im5iu6ju.CalendarEventOccurrenceProtocolVersion.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivs4ir3j.CalendarEventOccurrenceQuery?>()) {
      return (data != null
              ? _ivs4ir3j.CalendarEventOccurrenceQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipbrznp8.CalendarEventOrigin?>()) {
      return (data != null
              ? _ipbrznp8.CalendarEventOrigin.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iml0c566.CalendarEventOverrideProtocolState?>()) {
      return (data != null
              ? _iml0c566.CalendarEventOverrideProtocolState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iaayjmj1.CalendarEventPage?>()) {
      return (data != null ? _iaayjmj1.CalendarEventPage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8iqsbco.CalendarEventProtocolState?>()) {
      return (data != null
              ? _i8iqsbco.CalendarEventProtocolState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iblfo3t0.CalendarEventProtocolVersion?>()) {
      return (data != null
              ? _iblfo3t0.CalendarEventProtocolVersion.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i500bvo7.CalendarEventReceipt?>()) {
      return (data != null
              ? _i500bvo7.CalendarEventReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ilvoe14z.CalendarEventRecord?>()) {
      return (data != null
              ? _ilvoe14z.CalendarEventRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqxs44bf.CalendarEventRecurrence?>()) {
      return (data != null
              ? _iqxs44bf.CalendarEventRecurrence.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ii1x02jx.CalendarEventReplaceReceipt?>()) {
      return (data != null
              ? _ii1x02jx.CalendarEventReplaceReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikx66n5r.CalendarEventReplaceRequest?>()) {
      return (data != null
              ? _ikx66n5r.CalendarEventReplaceRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipzyec4h.CalendarEventReplaceResult?>()) {
      return (data != null
              ? _ipzyec4h.CalendarEventReplaceResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iiajf89w.CalendarEventResourceGroup?>()) {
      return (data != null
              ? _iiajf89w.CalendarEventResourceGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iovyzq1q.CalendarEventRule?>()) {
      return (data != null ? _iovyzq1q.CalendarEventRule.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq1kxi25.CalendarEventSingleOverride?>()) {
      return (data != null
              ? _iq1kxi25.CalendarEventSingleOverride.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4dai4jt.CalendarEventSourceAlarm?>()) {
      return (data != null
              ? _i4dai4jt.CalendarEventSourceAlarm.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i20i9qxn.CalendarEventSourceAttachment?>()) {
      return (data != null
              ? _i20i9qxn.CalendarEventSourceAttachment.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iui013s0.CalendarEventSourceCategoryGroup?>()) {
      return (data != null
              ? _iui013s0.CalendarEventSourceCategoryGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ie9apnqv.CalendarEventSourceDuration?>()) {
      return (data != null
              ? _ie9apnqv.CalendarEventSourceDuration.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ic57ts5d.CalendarEventSourceMetadata?>()) {
      return (data != null
              ? _ic57ts5d.CalendarEventSourceMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iypom7ai.CalendarEventSourceParticipant?>()) {
      return (data != null
              ? _iypom7ai.CalendarEventSourceParticipant.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iksc4ly9.CalendarEventSourceRelationship?>()) {
      return (data != null
              ? _iksc4ly9.CalendarEventSourceRelationship.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iwa6orjz.CalendarEventSourceText?>()) {
      return (data != null
              ? _iwa6orjz.CalendarEventSourceText.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivzxk9bc.CalendarEventStatus?>()) {
      return (data != null
              ? _ivzxk9bc.CalendarEventStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3kbbl30.CalendarEventStatusRequest?>()) {
      return (data != null
              ? _i3kbbl30.CalendarEventStatusRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iswwug34.CalendarEventTextMetadataRequest?>()) {
      return (data != null
              ? _iswwug34.CalendarEventTextMetadataRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isfojy12.CalendarEventTextParameters?>()) {
      return (data != null
              ? _isfojy12.CalendarEventTextParameters.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idbnuf6y.CalendarEventTimeKind?>()) {
      return (data != null
              ? _idbnuf6y.CalendarEventTimeKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ieswiaty.CalendarEventTiming?>()) {
      return (data != null
              ? _ieswiaty.CalendarEventTiming.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ijijze99.CalendarEventTimingOverrides?>()) {
      return (data != null
              ? _ijijze99.CalendarEventTimingOverrides.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iwjkdwy7.CalendarEventTransparency?>()) {
      return (data != null
              ? _iwjkdwy7.CalendarEventTransparency.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3ofr0ug.CalendarEventUpdateRequest?>()) {
      return (data != null
              ? _i3ofr0ug.CalendarEventUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqr733fy.CalendarEventView?>()) {
      return (data != null ? _iqr733fy.CalendarEventView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ioicq9ju.CalendarException?>()) {
      return (data != null ? _ioicq9ju.CalendarException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7h2f30k.CalendarFailureCode?>()) {
      return (data != null
              ? _i7h2f30k.CalendarFailureCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i73hgz1s.CalendarFieldGroup?>()) {
      return (data != null ? _i73hgz1s.CalendarFieldGroup.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9qlg9xh.CalendarFreeBusyAttemptRecord?>()) {
      return (data != null
              ? _i9qlg9xh.CalendarFreeBusyAttemptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9q3ycvj.CalendarFreeBusyCommandReceipt?>()) {
      return (data != null
              ? _i9q3ycvj.CalendarFreeBusyCommandReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iz5yr1s4.CalendarFreeBusyCommandRecord?>()) {
      return (data != null
              ? _iz5yr1s4.CalendarFreeBusyCommandRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ia3n9q23.CalendarFreeBusyCoverage?>()) {
      return (data != null
              ? _ia3n9q23.CalendarFreeBusyCoverage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iic8trbt.CalendarFreeBusyDeliveryPage?>()) {
      return (data != null
              ? _iic8trbt.CalendarFreeBusyDeliveryPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ioj1bdx8.CalendarFreeBusyDeliveryRecord?>()) {
      return (data != null
              ? _ioj1bdx8.CalendarFreeBusyDeliveryRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4xvuj0s.CalendarFreeBusyDeliveryView?>()) {
      return (data != null
              ? _i4xvuj0s.CalendarFreeBusyDeliveryView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ig1fjwde.CalendarFreeBusyExchangeCursorState?>()) {
      return (data != null
              ? _ig1fjwde.CalendarFreeBusyExchangeCursorState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iuvx5swm.CalendarFreeBusyIngressReceipt?>()) {
      return (data != null
              ? _iuvx5swm.CalendarFreeBusyIngressReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8hb71ml.CalendarFreeBusyIngressReceiptRecord?>()) {
      return (data != null
              ? _i8hb71ml.CalendarFreeBusyIngressReceiptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izms466b.CalendarFreeBusyKind?>()) {
      return (data != null
              ? _izms466b.CalendarFreeBusyKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ix45g82h.CalendarFreeBusyMessagePage?>()) {
      return (data != null
              ? _ix45g82h.CalendarFreeBusyMessagePage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iu6vjwqv.CalendarFreeBusyMessageView?>()) {
      return (data != null
              ? _iu6vjwqv.CalendarFreeBusyMessageView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixc6x69o.CalendarFreeBusyOutgoingPage?>()) {
      return (data != null
              ? _ixc6x69o.CalendarFreeBusyOutgoingPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ilawc3ua.CalendarFreeBusyOutgoingView?>()) {
      return (data != null
              ? _ilawc3ua.CalendarFreeBusyOutgoingView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i82zcrxb.CalendarFreeBusyPeriod?>()) {
      return (data != null
              ? _i82zcrxb.CalendarFreeBusyPeriod.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i519q1rj.CalendarFreeBusyPublishRequest?>()) {
      return (data != null
              ? _i519q1rj.CalendarFreeBusyPublishRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idid5g6i.CalendarFreeBusyQuery?>()) {
      return (data != null
              ? _idid5g6i.CalendarFreeBusyQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iudtc3li.CalendarFreeBusyReplyRequest?>()) {
      return (data != null
              ? _iudtc3li.CalendarFreeBusyReplyRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iimxpfz2.CalendarFreeBusyRequestHeadRecord?>()) {
      return (data != null
              ? _iimxpfz2.CalendarFreeBusyRequestHeadRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iorszrc2.CalendarFreeBusySourceRecord?>()) {
      return (data != null
              ? _iorszrc2.CalendarFreeBusySourceRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i08sch8y.CalendarFreeBusySourceReferenceRecord?>()) {
      return (data != null
              ? _i08sch8y.CalendarFreeBusySourceReferenceRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3b615hg.CalendarFreeBusyView?>()) {
      return (data != null
              ? _i3b615hg.CalendarFreeBusyView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibccnfmr.CalendarIdentityRecord?>()) {
      return (data != null
              ? _ibccnfmr.CalendarIdentityRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_igf45b52.CalendarImageLink?>()) {
      return (data != null ? _igf45b52.CalendarImageLink.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iw4tkvp1.CalendarIncomingPublicationAddRequest?>()) {
      return (data != null
              ? _iw4tkvp1.CalendarIncomingPublicationAddRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_iwx57dr8.CalendarIncomingPublicationApplyRequest?>()) {
      return (data != null
              ? _iwx57dr8.CalendarIncomingPublicationApplyRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_iuuwg5p1.CalendarIncomingPublicationBundleLinkView?>()) {
      return (data != null
              ? _iuuwg5p1.CalendarIncomingPublicationBundleLinkView.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is.getType<_i643jity.CalendarIncomingPublicationBundleSourceView?>()) {
      return (data != null
              ? _i643jity.CalendarIncomingPublicationBundleSourceView.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is.getType<_i81webjm.CalendarIncomingPublicationCommandReceipt?>()) {
      return (data != null
              ? _i81webjm.CalendarIncomingPublicationCommandReceipt.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is.getType<_ifx9uy7a.CalendarIncomingPublicationComponentVersion?>()) {
      return (data != null
              ? _ifx9uy7a.CalendarIncomingPublicationComponentVersion.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_ihr6rru8.CalendarIncomingPublicationCursorState?>()) {
      return (data != null
              ? _ihr6rru8.CalendarIncomingPublicationCursorState.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_i6qpukro.CalendarIncomingPublicationIngressReceipt?>()) {
      return (data != null
              ? _i6qpukro.CalendarIncomingPublicationIngressReceipt.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_ing1vpo7.CalendarIncomingPublicationKind?>()) {
      return (data != null
              ? _ing1vpo7.CalendarIncomingPublicationKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iba1v3yx.CalendarIncomingPublicationLinkRecord?>()) {
      return (data != null
              ? _iba1v3yx.CalendarIncomingPublicationLinkRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iojcncoe.CalendarIncomingPublicationLinkView?>()) {
      return (data != null
              ? _iojcncoe.CalendarIncomingPublicationLinkView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ireg3hht.CalendarIncomingPublicationOutcome?>()) {
      return (data != null
              ? _ireg3hht.CalendarIncomingPublicationOutcome.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipev9cub.CalendarIncomingPublicationPage?>()) {
      return (data != null
              ? _ipev9cub.CalendarIncomingPublicationPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_img1js07.CalendarIncomingPublicationQuery?>()) {
      return (data != null
              ? _img1js07.CalendarIncomingPublicationQuery.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_ijdrntd4.CalendarIncomingPublicationReceiptRecord?>()) {
      return (data != null
              ? _ijdrntd4.CalendarIncomingPublicationReceiptRecord.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_ittb7kj7.CalendarIncomingPublicationRecord?>()) {
      return (data != null
              ? _ittb7kj7.CalendarIncomingPublicationRecord.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_ib91v9ex.CalendarIncomingPublicationSourceRecord?>()) {
      return (data != null
              ? _ib91v9ex.CalendarIncomingPublicationSourceRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikrc1px6.CalendarIncomingPublicationSourceView?>()) {
      return (data != null
              ? _ikrc1px6.CalendarIncomingPublicationSourceView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2n6sv2t.CalendarIncomingPublicationView?>()) {
      return (data != null
              ? _i2n6sv2t.CalendarIncomingPublicationView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ie5yqb7g.CalendarInvitationAddApplyReceipt?>()) {
      return (data != null
              ? _ie5yqb7g.CalendarInvitationAddApplyReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ithhp3sm.CalendarInvitationAddCommand?>()) {
      return (data != null
              ? _ithhp3sm.CalendarInvitationAddCommand.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9qreb95.CalendarInvitationAddIngressReceipt?>()) {
      return (data != null
              ? _i9qreb95.CalendarInvitationAddIngressReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ittwh0ra.CalendarInvitationAddIngressRecord?>()) {
      return (data != null
              ? _ittwh0ra.CalendarInvitationAddIngressRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_id18bqll.CalendarInvitationAddRecord?>()) {
      return (data != null
              ? _id18bqll.CalendarInvitationAddRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ioif1psv.CalendarInvitationAddView?>()) {
      return (data != null
              ? _ioif1psv.CalendarInvitationAddView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ithh9ql3.CalendarInvitationAddedOriginalRecord?>()) {
      return (data != null
              ? _ithh9ql3.CalendarInvitationAddedOriginalRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ib1s0vrr.CalendarInvitationAdoptionReceipt?>()) {
      return (data != null
              ? _ib1s0vrr.CalendarInvitationAdoptionReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_imimov8l.CalendarInvitationAdoptionRequest?>()) {
      return (data != null
              ? _imimov8l.CalendarInvitationAdoptionRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i29jhvb3.CalendarInvitationApplicationRecord?>()) {
      return (data != null
              ? _i29jhvb3.CalendarInvitationApplicationRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8svxjh1.CalendarInvitationApplicationView?>()) {
      return (data != null
              ? _i8svxjh1.CalendarInvitationApplicationView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ic2yh4ry.CalendarInvitationApplyReceipt?>()) {
      return (data != null
              ? _ic2yh4ry.CalendarInvitationApplyReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iivrx0vm.CalendarInvitationApplyRequest?>()) {
      return (data != null
              ? _iivrx0vm.CalendarInvitationApplyRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_idg5aw79.CalendarInvitationBundleApplicationView?>()) {
      return (data != null
              ? _idg5aw79.CalendarInvitationBundleApplicationView.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_iu3tvjvj.CalendarInvitationBundleComponentVersion?>()) {
      return (data != null
              ? _iu3tvjvj.CalendarInvitationBundleComponentVersion.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is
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
        _is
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
    if (t == _is.getType<_iwcng7rp.CalendarInvitationDocument?>()) {
      return (data != null
              ? _iwcng7rp.CalendarInvitationDocument.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibnm4ujx.CalendarInvitationLinkRecord?>()) {
      return (data != null
              ? _ibnm4ujx.CalendarInvitationLinkRecord.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is
            .getType<
              _i48y6d6c.CalendarInvitationOccurrenceApplicationRecord?
            >()) {
      return (data != null
              ? _i48y6d6c
                    .CalendarInvitationOccurrenceApplicationRecord.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is.getType<_i15b7t0e.CalendarInvitationOccurrenceApplicationView?>()) {
      return (data != null
              ? _i15b7t0e.CalendarInvitationOccurrenceApplicationView.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is.getType<_iyajy5op.CalendarInvitationOccurrenceApplyReceipt?>()) {
      return (data != null
              ? _iyajy5op.CalendarInvitationOccurrenceApplyReceipt.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is.getType<_ioottw62.CalendarInvitationOccurrenceApplyRequest?>()) {
      return (data != null
              ? _ioottw62.CalendarInvitationOccurrenceApplyRequest.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_i98zwsq8.CalendarInvitationOutcome?>()) {
      return (data != null
              ? _i98zwsq8.CalendarInvitationOutcome.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iy372k0z.CalendarInvitationReceipt?>()) {
      return (data != null
              ? _iy372k0z.CalendarInvitationReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i1bc5dpy.CalendarInvitationReceiptRecord?>()) {
      return (data != null
              ? _i1bc5dpy.CalendarInvitationReceiptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_igigle43.CalendarInvitationRecord?>()) {
      return (data != null
              ? _igigle43.CalendarInvitationRecord.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is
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
        _is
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
    if (t == _is.getType<_ip5pithb.CalendarInvitationResponseActivityView?>()) {
      return (data != null
              ? _ip5pithb.CalendarInvitationResponseActivityView.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_i3vdxm7o.CalendarInvitationResponseAttemptRecord?>()) {
      return (data != null
              ? _i3vdxm7o.CalendarInvitationResponseAttemptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_il64jj9v.CalendarInvitationResponseChoice?>()) {
      return (data != null
              ? _il64jj9v.CalendarInvitationResponseChoice.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_iw51ozry.CalendarInvitationResponseDeliveryState?>()) {
      return (data != null
              ? _iw51ozry.CalendarInvitationResponseDeliveryState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ig6twu0d.CalendarInvitationResponseReceipt?>()) {
      return (data != null
              ? _ig6twu0d.CalendarInvitationResponseReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iifvkijq.CalendarInvitationResponseRecord?>()) {
      return (data != null
              ? _iifvkijq.CalendarInvitationResponseRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iw3qnr12.CalendarInvitationResponseRequest?>()) {
      return (data != null
              ? _iw3qnr12.CalendarInvitationResponseRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is
            .getType<
              _i3ua2zys.CalendarInvitationResponseSelectionEvidenceRecord?
            >()) {
      return (data != null
              ? _i3ua2zys
                    .CalendarInvitationResponseSelectionEvidenceRecord.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is
            .getType<
              _ibromdzr.CalendarInvitationResponseSelectionHeadRecord?
            >()) {
      return (data != null
              ? _ibromdzr
                    .CalendarInvitationResponseSelectionHeadRecord.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is
            .getType<
              _i61o1q8q.CalendarInvitationResponseSelectionSourcePinRecord?
            >()) {
      return (data != null
              ? _i61o1q8q
                    .CalendarInvitationResponseSelectionSourcePinRecord.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_i5cgrgck.CalendarInvitationResponseStateRecord?>()) {
      return (data != null
              ? _i5cgrgck.CalendarInvitationResponseStateRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irmbkh1p.CalendarInvitationResponseView?>()) {
      return (data != null
              ? _irmbkh1p.CalendarInvitationResponseView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ilccsff7.CalendarInvitationSourceKind?>()) {
      return (data != null
              ? _ilccsff7.CalendarInvitationSourceKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3yqoryt.CalendarInvitationSourceRecord?>()) {
      return (data != null
              ? _i3yqoryt.CalendarInvitationSourceRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itix6re9.CalendarInvitationSourceView?>()) {
      return (data != null
              ? _itix6re9.CalendarInvitationSourceView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipn90kwi.CalendarInvitationSuffixAttemptRecord?>()) {
      return (data != null
              ? _ipn90kwi.CalendarInvitationSuffixAttemptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_imk05b8r.CalendarInvitationSuffixResponsePreview?>()) {
      return (data != null
              ? _imk05b8r.CalendarInvitationSuffixResponsePreview.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_ie21cgh4.CalendarInvitationSuffixResponseReceipt?>()) {
      return (data != null
              ? _ie21cgh4.CalendarInvitationSuffixResponseReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifqmsfkk.CalendarInvitationSuffixResponseRecord?>()) {
      return (data != null
              ? _ifqmsfkk.CalendarInvitationSuffixResponseRecord.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_ihpz9x52.CalendarInvitationSuffixResponseRequest?>()) {
      return (data != null
              ? _ihpz9x52.CalendarInvitationSuffixResponseRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3lxyy4g.CalendarInvitationSuffixResponseTarget?>()) {
      return (data != null
              ? _i3lxyy4g.CalendarInvitationSuffixResponseTarget.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifs5c7mj.CalendarInvitationView?>()) {
      return (data != null
              ? _ifs5c7mj.CalendarInvitationView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3iolgr8.CalendarItemCategoryGroup?>()) {
      return (data != null
              ? _i3iolgr8.CalendarItemCategoryGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itx19m90.CalendarItemComment?>()) {
      return (data != null
              ? _itx19m90.CalendarItemComment.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i12tuyl5.CalendarItemTextMetadataField?>()) {
      return (data != null
              ? _i12tuyl5.CalendarItemTextMetadataField.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikwi9ryb.CalendarItemTextMetadataPatch?>()) {
      return (data != null
              ? _ikwi9ryb.CalendarItemTextMetadataPatch.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i759fw3a.CalendarMetadataUpdateRequest?>()) {
      return (data != null
              ? _i759fw3a.CalendarMetadataUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iq0eskk0.CalendarMutationReceipt?>()) {
      return (data != null
              ? _iq0eskk0.CalendarMutationReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itts4qyp.CalendarNoRuleFallback?>()) {
      return (data != null
              ? _itts4qyp.CalendarNoRuleFallback.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9lhqlzl.CalendarOrganizerAddAttemptRecord?>()) {
      return (data != null
              ? _i9lhqlzl.CalendarOrganizerAddAttemptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_icp3yxak.CalendarOrganizerAddCommand?>()) {
      return (data != null
              ? _icp3yxak.CalendarOrganizerAddCommand.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iax2n5o0.CalendarOrganizerAddDeliveryRecord?>()) {
      return (data != null
              ? _iax2n5o0.CalendarOrganizerAddDeliveryRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_im1gkwhx.CalendarOrganizerAddReceipt?>()) {
      return (data != null
              ? _im1gkwhx.CalendarOrganizerAddReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifujyaag.CalendarOrganizerAddRecord?>()) {
      return (data != null
              ? _ifujyaag.CalendarOrganizerAddRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_im0hjcv7.CalendarOrganizerAddStatus?>()) {
      return (data != null
              ? _im0hjcv7.CalendarOrganizerAddStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i0jfcg0j.CalendarPage?>()) {
      return (data != null ? _i0jfcg0j.CalendarPage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9m9yk5s.CalendarPresentationUpdateRequest?>()) {
      return (data != null
              ? _i9m9yk5s.CalendarPresentationUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iyrimg3m.CalendarProtocolIdentity?>()) {
      return (data != null
              ? _iyrimg3m.CalendarProtocolIdentity.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itchuj1l.CalendarProtocolMetadata?>()) {
      return (data != null
              ? _itchuj1l.CalendarProtocolMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iyawor89.CalendarProtocolMetadataUpdateRequest?>()) {
      return (data != null
              ? _iyawor89.CalendarProtocolMetadataUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ica3yhav.CalendarRefreshAttemptRecord?>()) {
      return (data != null
              ? _ica3yhav.CalendarRefreshAttemptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifsfk5xq.CalendarRefreshHint?>()) {
      return (data != null
              ? _ifsfk5xq.CalendarRefreshHint.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ij9vpzf6.CalendarRefreshPage?>()) {
      return (data != null
              ? _ij9vpzf6.CalendarRefreshPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ib719dyb.CalendarRefreshRequestRecord?>()) {
      return (data != null
              ? _ib719dyb.CalendarRefreshRequestRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikhx3d3p.CalendarRefreshResendCommand?>()) {
      return (data != null
              ? _ikhx3d3p.CalendarRefreshResendCommand.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibfxx8fm.CalendarRefreshResendReceipt?>()) {
      return (data != null
              ? _ibfxx8fm.CalendarRefreshResendReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixv6dd3b.CalendarRefreshResendRecord?>()) {
      return (data != null
              ? _ixv6dd3b.CalendarRefreshResendRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i34hhk2q.CalendarRefreshView?>()) {
      return (data != null
              ? _i34hhk2q.CalendarRefreshView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i64utb1e.CalendarSchedulingAttemptRecord?>()) {
      return (data != null
              ? _i64utb1e.CalendarSchedulingAttemptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_i577nx0c.CalendarSchedulingAttendeeResponseRecord?>()) {
      return (data != null
              ? _i577nx0c.CalendarSchedulingAttendeeResponseRecord.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_itopoldj.CalendarSchedulingAttendeeResponseView?>()) {
      return (data != null
              ? _itopoldj.CalendarSchedulingAttendeeResponseView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_igxtgzw0.CalendarSchedulingBindingPurpose?>()) {
      return (data != null
              ? _igxtgzw0.CalendarSchedulingBindingPurpose.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4uu6f5m.CalendarSchedulingCancelRequest?>()) {
      return (data != null
              ? _i4uu6f5m.CalendarSchedulingCancelRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iuidcanh.CalendarSchedulingDeliveryRecord?>()) {
      return (data != null
              ? _iuidcanh.CalendarSchedulingDeliveryRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_it5jr5tm.CalendarSchedulingDeliveryState?>()) {
      return (data != null
              ? _it5jr5tm.CalendarSchedulingDeliveryState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i63ky642.CalendarSchedulingDeliveryView?>()) {
      return (data != null
              ? _i63ky642.CalendarSchedulingDeliveryView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihsj0hhk.CalendarSchedulingFutureCancelRequest?>()) {
      return (data != null
              ? _ihsj0hhk.CalendarSchedulingFutureCancelRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irhn2ly4.CalendarSchedulingFutureRestoreRequest?>()) {
      return (data != null
              ? _irhn2ly4.CalendarSchedulingFutureRestoreRequest.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_i8yevrne.CalendarSchedulingInstanceResponsesView?>()) {
      return (data != null
              ? _i8yevrne.CalendarSchedulingInstanceResponsesView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihlqfuoo.CalendarSchedulingMeetingRecord?>()) {
      return (data != null
              ? _ihlqfuoo.CalendarSchedulingMeetingRecord.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_ia8x0otq.CalendarSchedulingOccurrenceCancelRequest?>()) {
      return (data != null
              ? _ia8x0otq.CalendarSchedulingOccurrenceCancelRequest.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is.getType<_io2t7cny.CalendarSchedulingOccurrenceRestoreRequest?>()) {
      return (data != null
              ? _io2t7cny.CalendarSchedulingOccurrenceRestoreRequest.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_iot0xi24.CalendarSchedulingParticipation?>()) {
      return (data != null
              ? _iot0xi24.CalendarSchedulingParticipation.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_il38fbb4.CalendarSchedulingPublicationKind?>()) {
      return (data != null
              ? _il38fbb4.CalendarSchedulingPublicationKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivo2647b.CalendarSchedulingPublicationRecord?>()) {
      return (data != null
              ? _ivo2647b.CalendarSchedulingPublicationRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izftntkw.CalendarSchedulingReceipt?>()) {
      return (data != null
              ? _izftntkw.CalendarSchedulingReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iv2f51nm.CalendarSchedulingReopenRequest?>()) {
      return (data != null
              ? _iv2f51nm.CalendarSchedulingReopenRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqqo8rik.CalendarSchedulingReplyBatchRecord?>()) {
      return (data != null
              ? _iqqo8rik.CalendarSchedulingReplyBatchRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqen8jmy.CalendarSchedulingReplyDocument?>()) {
      return (data != null
              ? _iqen8jmy.CalendarSchedulingReplyDocument.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikqvfn4d.CalendarSchedulingReplyOutcome?>()) {
      return (data != null
              ? _ikqvfn4d.CalendarSchedulingReplyOutcome.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iwdevo6h.CalendarSchedulingReplyReceipt?>()) {
      return (data != null
              ? _iwdevo6h.CalendarSchedulingReplyReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i0njii35.CalendarSchedulingReplyReceiptRecord?>()) {
      return (data != null
              ? _i0njii35.CalendarSchedulingReplyReceiptRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ia855khw.CalendarSchedulingReplySourceRecord?>()) {
      return (data != null
              ? _ia855khw.CalendarSchedulingReplySourceRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2peuvqu.CalendarSchedulingReplySourceView?>()) {
      return (data != null
              ? _i2peuvqu.CalendarSchedulingReplySourceView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixbxcx0r.CalendarSchedulingResponsesView?>()) {
      return (data != null
              ? _ixbxcx0r.CalendarSchedulingResponsesView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_icabxeyo.CalendarSchedulingSaveRequest?>()) {
      return (data != null
              ? _icabxeyo.CalendarSchedulingSaveRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_is73suzs.CalendarSchedulingView?>()) {
      return (data != null
              ? _is73suzs.CalendarSchedulingView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9mvj7kq.CalendarScopeRecord?>()) {
      return (data != null
              ? _i9mvj7kq.CalendarScopeRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i66us6t1.CalendarSettingsUpdateRequest?>()) {
      return (data != null
              ? _i66us6t1.CalendarSettingsUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i98lzah5.CalendarSourceAdoptionRequest?>()) {
      return (data != null
              ? _i98lzah5.CalendarSourceAdoptionRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i41idnki.CalendarSubjectAction?>()) {
      return (data != null
              ? _i41idnki.CalendarSubjectAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_imo3vsmf.CalendarSubjectAvailability?>()) {
      return (data != null
              ? _imo3vsmf.CalendarSubjectAvailability.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iuzjb8ji.CalendarSubjectChangeRequest?>()) {
      return (data != null
              ? _iuzjb8ji.CalendarSubjectChangeRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3eqorm2.CalendarSubjectFreeBusyExportRequest?>()) {
      return (data != null
              ? _i3eqorm2.CalendarSubjectFreeBusyExportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i63u4lba.CalendarSubjectFreeBusyPublishRequest?>()) {
      return (data != null
              ? _i63u4lba.CalendarSubjectFreeBusyPublishRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i76vfrve.CalendarSubjectRecord?>()) {
      return (data != null
              ? _i76vfrve.CalendarSubjectRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ir7mv910.CalendarSubjectView?>()) {
      return (data != null
              ? _ir7mv910.CalendarSubjectView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixppc388.CalendarSupplementalMetadata?>()) {
      return (data != null
              ? _ixppc388.CalendarSupplementalMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is.getType<_iqx8dg15.CalendarSupplementalMetadataUpdateRequest?>()) {
      return (data != null
              ? _iqx8dg15.CalendarSupplementalMetadataUpdateRequest.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_ih5e3u6u.CalendarTaskAssignee?>()) {
      return (data != null
              ? _ih5e3u6u.CalendarTaskAssignee.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipa1soge.CalendarTaskAssignmentsRequest?>()) {
      return (data != null
              ? _ipa1soge.CalendarTaskAssignmentsRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_if7nbvl8.CalendarTaskContent?>()) {
      return (data != null
              ? _if7nbvl8.CalendarTaskContent.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihwe765g.CalendarTaskContentAction?>()) {
      return (data != null
              ? _ihwe765g.CalendarTaskContentAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i496rta0.CalendarTaskContentField?>()) {
      return (data != null
              ? _i496rta0.CalendarTaskContentField.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iipxdkwq.CalendarTaskCreateRequest?>()) {
      return (data != null
              ? _iipxdkwq.CalendarTaskCreateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ic8eedzw.CalendarTaskDataRecord?>()) {
      return (data != null
              ? _ic8eedzw.CalendarTaskDataRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i10340hl.CalendarTaskExportRequest?>()) {
      return (data != null
              ? _i10340hl.CalendarTaskExportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i71mi7ri.CalendarTaskExportSelection?>()) {
      return (data != null
              ? _i71mi7ri.CalendarTaskExportSelection.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isemqyyv.CalendarTaskFieldGroup?>()) {
      return (data != null
              ? _isemqyyv.CalendarTaskFieldGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ingny0ca.CalendarTaskFutureContentAction?>()) {
      return (data != null
              ? _ingny0ca.CalendarTaskFutureContentAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isfmshlq.CalendarTaskFutureContentAnchor?>()) {
      return (data != null
              ? _isfmshlq.CalendarTaskFutureContentAnchor.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3tz21th.CalendarTaskFutureContentChange?>()) {
      return (data != null
              ? _i3tz21th.CalendarTaskFutureContentChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7nc78ed.CalendarTaskFutureContentRequest?>()) {
      return (data != null
              ? _i7nc78ed.CalendarTaskFutureContentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ia1d47u3.CalendarTaskFutureContentRules?>()) {
      return (data != null
              ? _ia1d47u3.CalendarTaskFutureContentRules.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idhalyap.CalendarTaskHistoryEntry?>()) {
      return (data != null
              ? _idhalyap.CalendarTaskHistoryEntry.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibsdsx6x.CalendarTaskHistoryPage?>()) {
      return (data != null
              ? _ibsdsx6x.CalendarTaskHistoryPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i1vdb6de.CalendarTaskHistoryQuery?>()) {
      return (data != null
              ? _i1vdb6de.CalendarTaskHistoryQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6c7wo1p.CalendarTaskHistoryRecord?>()) {
      return (data != null
              ? _i6c7wo1p.CalendarTaskHistoryRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqsm27bn.CalendarTaskImportBaseline?>()) {
      return (data != null
              ? _iqsm27bn.CalendarTaskImportBaseline.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isw8fcv3.CalendarTaskImportRequest?>()) {
      return (data != null
              ? _isw8fcv3.CalendarTaskImportRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izrxa9vy.CalendarTaskImportResult?>()) {
      return (data != null
              ? _izrxa9vy.CalendarTaskImportResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isgg83d3.CalendarTaskOccurrence?>()) {
      return (data != null
              ? _isgg83d3.CalendarTaskOccurrence.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irmu5f0n.CalendarTaskOccurrenceContent?>()) {
      return (data != null
              ? _irmu5f0n.CalendarTaskOccurrenceContent.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isfljanw.CalendarTaskOccurrenceContentChange?>()) {
      return (data != null
              ? _isfljanw.CalendarTaskOccurrenceContentChange.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iw338tmt.CalendarTaskOccurrenceContentRequest?>()) {
      return (data != null
              ? _iw338tmt.CalendarTaskOccurrenceContentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9bpqwwt.CalendarTaskOccurrenceCutoffRequest?>()) {
      return (data != null
              ? _i9bpqwwt.CalendarTaskOccurrenceCutoffRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_id9j5e7y.CalendarTaskOccurrencePreview?>()) {
      return (data != null
              ? _id9j5e7y.CalendarTaskOccurrencePreview.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irw24ank.CalendarTaskOccurrenceProgressRequest?>()) {
      return (data != null
              ? _irw24ank.CalendarTaskOccurrenceProgressRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixy579wj.CalendarTaskOccurrenceQuery?>()) {
      return (data != null
              ? _ixy579wj.CalendarTaskOccurrenceQuery.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3t5ry4r.CalendarTaskOccurrenceRecord?>()) {
      return (data != null
              ? _i3t5ry4r.CalendarTaskOccurrenceRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ii9v7kdj.CalendarTaskOccurrenceTimingRequest?>()) {
      return (data != null
              ? _ii9v7kdj.CalendarTaskOccurrenceTimingRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i276ujfk.CalendarTaskPage?>()) {
      return (data != null ? _i276ujfk.CalendarTaskPage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikcsq95s.CalendarTaskProgress?>()) {
      return (data != null
              ? _ikcsq95s.CalendarTaskProgress.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6s7yrua.CalendarTaskProgressAction?>()) {
      return (data != null
              ? _i6s7yrua.CalendarTaskProgressAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_in6zlsph.CalendarTaskProgressRequest?>()) {
      return (data != null
              ? _in6zlsph.CalendarTaskProgressRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iz9t6x1i.CalendarTaskProtocolVersion?>()) {
      return (data != null
              ? _iz9t6x1i.CalendarTaskProtocolVersion.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_im9usybn.CalendarTaskReceipt?>()) {
      return (data != null
              ? _im9usybn.CalendarTaskReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irbiaacf.CalendarTaskRecord?>()) {
      return (data != null ? _irbiaacf.CalendarTaskRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ib5z6spp.CalendarTaskReplaceReceipt?>()) {
      return (data != null
              ? _ib5z6spp.CalendarTaskReplaceReceipt.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibpx2vjc.CalendarTaskReplaceRequest?>()) {
      return (data != null
              ? _ibpx2vjc.CalendarTaskReplaceRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iyf2qeht.CalendarTaskReplaceResult?>()) {
      return (data != null
              ? _iyf2qeht.CalendarTaskReplaceResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i00avof0.CalendarTaskSourceAlarm?>()) {
      return (data != null
              ? _i00avof0.CalendarTaskSourceAlarm.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iuzk4pe3.CalendarTaskSourceAttachment?>()) {
      return (data != null
              ? _iuzk4pe3.CalendarTaskSourceAttachment.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iic8eifm.CalendarTaskSourceCategoryGroup?>()) {
      return (data != null
              ? _iic8eifm.CalendarTaskSourceCategoryGroup.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivqadd6c.CalendarTaskSourceComponent?>()) {
      return (data != null
              ? _ivqadd6c.CalendarTaskSourceComponent.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_im8khkr9.CalendarTaskSourceDuration?>()) {
      return (data != null
              ? _im8khkr9.CalendarTaskSourceDuration.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i76q6myt.CalendarTaskSourceMetadata?>()) {
      return (data != null
              ? _i76q6myt.CalendarTaskSourceMetadata.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iw6fme2j.CalendarTaskSourceParticipant?>()) {
      return (data != null
              ? _iw6fme2j.CalendarTaskSourceParticipant.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izyrs4yl.CalendarTaskSourceRelationship?>()) {
      return (data != null
              ? _izyrs4yl.CalendarTaskSourceRelationship.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_it1pm24a.CalendarTaskSourceState?>()) {
      return (data != null
              ? _it1pm24a.CalendarTaskSourceState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9mnuab5.CalendarTaskSourceText?>()) {
      return (data != null
              ? _i9mnuab5.CalendarTaskSourceText.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iiahrdev.CalendarTaskStatus?>()) {
      return (data != null ? _iiahrdev.CalendarTaskStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_it8lhctx.CalendarTaskTextMetadataRequest?>()) {
      return (data != null
              ? _it8lhctx.CalendarTaskTextMetadataRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ijhc2xsq.CalendarTaskTimeKind?>()) {
      return (data != null
              ? _ijhc2xsq.CalendarTaskTimeKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9h8y8lg.CalendarTaskTiming?>()) {
      return (data != null ? _i9h8y8lg.CalendarTaskTiming.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_in7cuxyg.CalendarTaskUpdateRequest?>()) {
      return (data != null
              ? _in7cuxyg.CalendarTaskUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ii3yrr21.CalendarTaskView?>()) {
      return (data != null ? _ii3yrr21.CalendarTaskView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iffxqqc7.CalendarTextParameters?>()) {
      return (data != null
              ? _iffxqqc7.CalendarTextParameters.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itcy22f3.CalendarTextVariant?>()) {
      return (data != null
              ? _itcy22f3.CalendarTextVariant.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ik4sx8xu.CalendarTimezoneActivationRecord?>()) {
      return (data != null
              ? _ik4sx8xu.CalendarTimezoneActivationRecord.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivspd2q7.CalendarView?>()) {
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
    if (t == _is.getType<List<String>?>()) {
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
    if (t == _is.getType<List<_ip5gybl4.CalendarAvailabilityExtension>?>()) {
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
        _is.getType<List<_iywbqexh.CalendarAvailabilityCategoryGroup>?>()) {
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
    if (t == _is.getType<List<_itw42wa3.CalendarAvailabilityText>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) => deserialize<_itw42wa3.CalendarAvailabilityText>(e),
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
    if (t == _is.getType<List<_id5ke9r5.CalendarAvailabilityOpeningEdits>?>()) {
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
    if (t == _is.getType<List<_ieswiaty.CalendarEventTiming>?>()) {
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
        _is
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
    if (t == _is.getType<List<_iffxqqc7.CalendarTextParameters?>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) => deserialize<_iffxqqc7.CalendarTextParameters?>(e),
                    )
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
    if (t == List<_isemqyyv.CalendarTaskFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_isemqyyv.CalendarTaskFieldGroup>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_isemqyyv.CalendarTaskFieldGroup>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) => deserialize<_isemqyyv.CalendarTaskFieldGroup>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_iftiwkuj.CalendarEventFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_iftiwkuj.CalendarEventFieldGroup>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_iftiwkuj.CalendarEventFieldGroup>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) => deserialize<_iftiwkuj.CalendarEventFieldGroup>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ih1cjb2e.CalendarEventFutureContentRule>) {
      return (data as List)
              .map(
                (e) => deserialize<_ih1cjb2e.CalendarEventFutureContentRule>(e),
              )
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ih1cjb2e.CalendarEventFutureContentRule>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<_ih1cjb2e.CalendarEventFutureContentRule>(
                            e,
                          ),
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
    if (t == _is.getType<List<_iz0iq46x.CalendarEventFutureContentAnchor>?>()) {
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
    if (t == List<_i6x6hm0f.CalendarEventOccurrenceListItem>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_i6x6hm0f.CalendarEventOccurrenceListItem>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_iqr733fy.CalendarEventView>) {
      return (data as List)
              .map((e) => deserialize<_iqr733fy.CalendarEventView>(e))
              .toList()
          as T;
    }
    if (t == List<_iml0c566.CalendarEventOverrideProtocolState>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_iml0c566.CalendarEventOverrideProtocolState>(
                      e,
                    ),
              )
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
    if (t == List<_iui013s0.CalendarEventSourceCategoryGroup>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_iui013s0.CalendarEventSourceCategoryGroup>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_iwa6orjz.CalendarEventSourceText>) {
      return (data as List)
              .map((e) => deserialize<_iwa6orjz.CalendarEventSourceText>(e))
              .toList()
          as T;
    }
    if (t == List<_iypom7ai.CalendarEventSourceParticipant>) {
      return (data as List)
              .map(
                (e) => deserialize<_iypom7ai.CalendarEventSourceParticipant>(e),
              )
              .toList()
          as T;
    }
    if (t == _is.getType<List<_iypom7ai.CalendarEventSourceParticipant>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<_iypom7ai.CalendarEventSourceParticipant>(
                            e,
                          ),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_iksc4ly9.CalendarEventSourceRelationship>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_iksc4ly9.CalendarEventSourceRelationship>(e),
              )
              .toList()
          as T;
    }
    if (t == _is.getType<List<_iksc4ly9.CalendarEventSourceRelationship>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<
                            _iksc4ly9.CalendarEventSourceRelationship
                          >(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i20i9qxn.CalendarEventSourceAttachment>) {
      return (data as List)
              .map(
                (e) => deserialize<_i20i9qxn.CalendarEventSourceAttachment>(e),
              )
              .toList()
          as T;
    }
    if (t == _is.getType<List<_i20i9qxn.CalendarEventSourceAttachment>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<_i20i9qxn.CalendarEventSourceAttachment>(
                            e,
                          ),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i4dai4jt.CalendarEventSourceAlarm>) {
      return (data as List)
              .map((e) => deserialize<_i4dai4jt.CalendarEventSourceAlarm>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_i4dai4jt.CalendarEventSourceAlarm>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) => deserialize<_i4dai4jt.CalendarEventSourceAlarm>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == _is.getType<List<_iiajf89w.CalendarEventResourceGroup>?>()) {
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
    if (t == Map<String, List<String>>) {
      return (data as Map).map(
        (k, v) =>
            MapEntry(deserialize<String>(k), deserialize<List<String>>(v)),
      ) as T;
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
        _is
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
    if (t == List<_i3iolgr8.CalendarItemCategoryGroup>) {
      return (data as List)
              .map((e) => deserialize<_i3iolgr8.CalendarItemCategoryGroup>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_i3iolgr8.CalendarItemCategoryGroup>?>()) {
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
    if (t == _is.getType<List<_itx19m90.CalendarItemComment>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_itx19m90.CalendarItemComment>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_is.UuidValue>) {
      return (data as List).map((e) => deserialize<_is.UuidValue>(e)).toList()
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
        _is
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
        _is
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
    if (t == _is.getType<List<_isfmshlq.CalendarTaskFutureContentAnchor>?>()) {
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
    if (t == List<_isgg83d3.CalendarTaskOccurrence>) {
      return (data as List)
              .map((e) => deserialize<_isgg83d3.CalendarTaskOccurrence>(e))
              .toList()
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
    if (t == List<_iic8eifm.CalendarTaskSourceCategoryGroup>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_iic8eifm.CalendarTaskSourceCategoryGroup>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_i9mnuab5.CalendarTaskSourceText>) {
      return (data as List)
              .map((e) => deserialize<_i9mnuab5.CalendarTaskSourceText>(e))
              .toList()
          as T;
    }
    if (t == List<_iw6fme2j.CalendarTaskSourceParticipant>) {
      return (data as List)
              .map(
                (e) => deserialize<_iw6fme2j.CalendarTaskSourceParticipant>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_izyrs4yl.CalendarTaskSourceRelationship>) {
      return (data as List)
              .map(
                (e) => deserialize<_izyrs4yl.CalendarTaskSourceRelationship>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_iuzk4pe3.CalendarTaskSourceAttachment>) {
      return (data as List)
              .map(
                (e) => deserialize<_iuzk4pe3.CalendarTaskSourceAttachment>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_i00avof0.CalendarTaskSourceAlarm>) {
      return (data as List)
              .map((e) => deserialize<_i00avof0.CalendarTaskSourceAlarm>(e))
              .toList()
          as T;
    }
    if (t == List<_ivqadd6c.CalendarTaskSourceComponent>) {
      return (data as List)
              .map((e) => deserialize<_ivqadd6c.CalendarTaskSourceComponent>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ih5e3u6u.CalendarTaskAssignee>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ih5e3u6u.CalendarTaskAssignee>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_izvxtiv8.CalendarAlarmView>) {
      return (data as List)
              .map((e) => deserialize<_izvxtiv8.CalendarAlarmView>(e))
              .toList()
          as T;
    }
    if (t == List<_i6fuga80.CalendarAvailabilityView>) {
      return (data as List)
              .map((e) => deserialize<_i6fuga80.CalendarAvailabilityView>(e))
              .toList()
          as T;
    }
    if (t == List<_i3d02yxy.CalendarFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_i3d02yxy.CalendarFieldGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_iwx7nyid.CalendarSubjectView>) {
      return (data as List)
              .map((e) => deserialize<_iwx7nyid.CalendarSubjectView>(e))
              .toList()
          as T;
    }
    if (t == List<_ivnk0jd2.CalendarSchedulingReplySourceView>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_ivnk0jd2.CalendarSchedulingReplySourceView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_in85ti94.CalendarEventCounterView>) {
      return (data as List)
              .map((e) => deserialize<_in85ti94.CalendarEventCounterView>(e))
              .toList()
          as T;
    }
    if (t == List<_il5gdr09.CalendarEventFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_il5gdr09.CalendarEventFieldGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_ib6n0eqd.CalendarInvitationAddView>) {
      return (data as List)
              .map((e) => deserialize<_ib6n0eqd.CalendarInvitationAddView>(e))
              .toList()
          as T;
    }
    if (t == List<_ienzv1fd.CalendarInvitationView>) {
      return (data as List)
              .map((e) => deserialize<_ienzv1fd.CalendarInvitationView>(e))
              .toList()
          as T;
    }
    if (t == List<_ifi5u0vl.CalendarInvitationSourceView>) {
      return (data as List)
              .map(
                (e) => deserialize<_ifi5u0vl.CalendarInvitationSourceView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_icy7qc8h.CalendarInvitationResponseActivityView>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<
                      _icy7qc8h.CalendarInvitationResponseActivityView
                    >(e),
              )
              .toList()
          as T;
    }
    if (t == List<_ik0gz7r1.CalendarTaskFieldGroup>) {
      return (data as List)
              .map((e) => deserialize<_ik0gz7r1.CalendarTaskFieldGroup>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ihv8htej.CalendarAlarmActionKind => 'CalendarAlarmActionKind',
      _ipt2851n.CalendarAlarmActionRecord => 'CalendarAlarmActionRecord',
      _ivvkdcds.CalendarAlarmActionRequest => 'CalendarAlarmActionRequest',
      _ixqjnkie.CalendarAlarmActionView => 'CalendarAlarmActionView',
      _ik5ajwd4.CalendarAlarmActivityKind => 'CalendarAlarmActivityKind',
      _iruhg2yq.CalendarAlarmActivityPage => 'CalendarAlarmActivityPage',
      _iv448ru6.CalendarAlarmAnchor => 'CalendarAlarmAnchor',
      _iu47syqa.CalendarAlarmCreateRequest => 'CalendarAlarmCreateRequest',
      _irif99jb.CalendarAlarmDefinition => 'CalendarAlarmDefinition',
      _i1qnv8jf.CalendarAlarmDuration => 'CalendarAlarmDuration',
      _i8okwxwj.CalendarAlarmFiringKind => 'CalendarAlarmFiringKind',
      _ihgh57kq.CalendarAlarmFiringRecord => 'CalendarAlarmFiringRecord',
      _ihos0r46.CalendarAlarmFiringState => 'CalendarAlarmFiringState',
      _i7xuciin.CalendarAlarmFiringView => 'CalendarAlarmFiringView',
      _iiyuulin.CalendarAlarmParent => 'CalendarAlarmParent',
      _ig3zti62.CalendarAlarmParentKind => 'CalendarAlarmParentKind',
      _iid4j1lu.CalendarAlarmPlanRecord => 'CalendarAlarmPlanRecord',
      _irtomk7p.CalendarAlarmPlanStatus => 'CalendarAlarmPlanStatus',
      _iralscit.CalendarAlarmRecord => 'CalendarAlarmRecord',
      _ig76ry9v.CalendarAlarmSourceTimings => 'CalendarAlarmSourceTimings',
      _im2lo7e9.CalendarAlarmUpdateRequest => 'CalendarAlarmUpdateRequest',
      _ie7u1nxa.CalendarAlarmView => 'CalendarAlarmView',
      _ic8925x9.CalendarAttendeeCounterAttemptRecord =>
        'CalendarAttendeeCounterAttemptRecord',
      _ivx59syk.CalendarAttendeeCounterCommand =>
        'CalendarAttendeeCounterCommand',
      _i3v7zr0g.CalendarAttendeeCounterDeclineRecord =>
        'CalendarAttendeeCounterDeclineRecord',
      _ifejc2d8.CalendarAttendeeCounterRecord =>
        'CalendarAttendeeCounterRecord',
      _i7dxvddy.CalendarAttendeeCounterReview =>
        'CalendarAttendeeCounterReview',
      _ietlp4q9.CalendarAttendeeCounterSource =>
        'CalendarAttendeeCounterSource',
      _ig0y3sua.CalendarAttendeeCounterView => 'CalendarAttendeeCounterView',
      _iqhys38p.CalendarAttendeeRefreshAttemptRecord =>
        'CalendarAttendeeRefreshAttemptRecord',
      _id6m67f7.CalendarAttendeeRefreshCommand =>
        'CalendarAttendeeRefreshCommand',
      _ivcrs9wl.CalendarAttendeeRefreshRecord =>
        'CalendarAttendeeRefreshRecord',
      _iyptnwhe.CalendarAttendeeRefreshView => 'CalendarAttendeeRefreshView',
      _iywbqexh.CalendarAvailabilityCategoryGroup =>
        'CalendarAvailabilityCategoryGroup',
      _iucw7bzg.CalendarAvailabilityClass => 'CalendarAvailabilityClass',
      _ifxxil5c.CalendarAvailabilityContent => 'CalendarAvailabilityContent',
      _iwwk2w9d.CalendarAvailabilityCreateRequest =>
        'CalendarAvailabilityCreateRequest',
      _ie9je6js.CalendarAvailabilityDataRecord =>
        'CalendarAvailabilityDataRecord',
      _ipddbn84.CalendarAvailabilityExportRequest =>
        'CalendarAvailabilityExportRequest',
      _incs3y0d.CalendarAvailabilityExportSelection =>
        'CalendarAvailabilityExportSelection',
      _ip5gybl4.CalendarAvailabilityExtension =>
        'CalendarAvailabilityExtension',
      _ivv22qfn.CalendarAvailabilityImportBaseline =>
        'CalendarAvailabilityImportBaseline',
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
      _inwzhb5r.CalendarAvailabilityRecord => 'CalendarAvailabilityRecord',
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
      _ij7j48w5.CalendarCounterAttemptRecord => 'CalendarCounterAttemptRecord',
      _itcxbr5a.CalendarCounterDeclineRecord => 'CalendarCounterDeclineRecord',
      _if22iqdc.CalendarCounterIngressRecord => 'CalendarCounterIngressRecord',
      _i4tpvr8h.CalendarCounterProposalRecord =>
        'CalendarCounterProposalRecord',
      _i8chn2wc.CalendarCreateRequest => 'CalendarCreateRequest',
      _iptr9vfe.CalendarCursorRecord => 'CalendarCursorRecord',
      _ix6i00tg.CalendarDataRecord => 'CalendarDataRecord',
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
      _i23wc83s.CalendarEventDataRecord => 'CalendarEventDataRecord',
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
      _ih1cjb2e.CalendarEventFutureContentRule =>
        'CalendarEventFutureContentRule',
      _imbjv41e.CalendarEventFutureOverride => 'CalendarEventFutureOverride',
      _iloy79hd.CalendarEventGeographicPosition =>
        'CalendarEventGeographicPosition',
      _iblybidp.CalendarEventImportBaseline => 'CalendarEventImportBaseline',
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
      _ij33d3qn.CalendarEventOccurrenceCursorState =>
        'CalendarEventOccurrenceCursorState',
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
      _iml0c566.CalendarEventOverrideProtocolState =>
        'CalendarEventOverrideProtocolState',
      _iaayjmj1.CalendarEventPage => 'CalendarEventPage',
      _i8iqsbco.CalendarEventProtocolState => 'CalendarEventProtocolState',
      _iblfo3t0.CalendarEventProtocolVersion => 'CalendarEventProtocolVersion',
      _i500bvo7.CalendarEventReceipt => 'CalendarEventReceipt',
      _ilvoe14z.CalendarEventRecord => 'CalendarEventRecord',
      _iqxs44bf.CalendarEventRecurrence => 'CalendarEventRecurrence',
      _ii1x02jx.CalendarEventReplaceReceipt => 'CalendarEventReplaceReceipt',
      _ikx66n5r.CalendarEventReplaceRequest => 'CalendarEventReplaceRequest',
      _ipzyec4h.CalendarEventReplaceResult => 'CalendarEventReplaceResult',
      _iiajf89w.CalendarEventResourceGroup => 'CalendarEventResourceGroup',
      _iovyzq1q.CalendarEventRule => 'CalendarEventRule',
      _iq1kxi25.CalendarEventSingleOverride => 'CalendarEventSingleOverride',
      _i4dai4jt.CalendarEventSourceAlarm => 'CalendarEventSourceAlarm',
      _i20i9qxn.CalendarEventSourceAttachment =>
        'CalendarEventSourceAttachment',
      _iui013s0.CalendarEventSourceCategoryGroup =>
        'CalendarEventSourceCategoryGroup',
      _ie9apnqv.CalendarEventSourceDuration => 'CalendarEventSourceDuration',
      _ic57ts5d.CalendarEventSourceMetadata => 'CalendarEventSourceMetadata',
      _iypom7ai.CalendarEventSourceParticipant =>
        'CalendarEventSourceParticipant',
      _iksc4ly9.CalendarEventSourceRelationship =>
        'CalendarEventSourceRelationship',
      _iwa6orjz.CalendarEventSourceText => 'CalendarEventSourceText',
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
      _i9qlg9xh.CalendarFreeBusyAttemptRecord =>
        'CalendarFreeBusyAttemptRecord',
      _i9q3ycvj.CalendarFreeBusyCommandReceipt =>
        'CalendarFreeBusyCommandReceipt',
      _iz5yr1s4.CalendarFreeBusyCommandRecord =>
        'CalendarFreeBusyCommandRecord',
      _ia3n9q23.CalendarFreeBusyCoverage => 'CalendarFreeBusyCoverage',
      _iic8trbt.CalendarFreeBusyDeliveryPage => 'CalendarFreeBusyDeliveryPage',
      _ioj1bdx8.CalendarFreeBusyDeliveryRecord =>
        'CalendarFreeBusyDeliveryRecord',
      _i4xvuj0s.CalendarFreeBusyDeliveryView => 'CalendarFreeBusyDeliveryView',
      _ig1fjwde.CalendarFreeBusyExchangeCursorState =>
        'CalendarFreeBusyExchangeCursorState',
      _iuvx5swm.CalendarFreeBusyIngressReceipt =>
        'CalendarFreeBusyIngressReceipt',
      _i8hb71ml.CalendarFreeBusyIngressReceiptRecord =>
        'CalendarFreeBusyIngressReceiptRecord',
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
      _iimxpfz2.CalendarFreeBusyRequestHeadRecord =>
        'CalendarFreeBusyRequestHeadRecord',
      _iorszrc2.CalendarFreeBusySourceRecord => 'CalendarFreeBusySourceRecord',
      _i08sch8y.CalendarFreeBusySourceReferenceRecord =>
        'CalendarFreeBusySourceReferenceRecord',
      _i3b615hg.CalendarFreeBusyView => 'CalendarFreeBusyView',
      _ibccnfmr.CalendarIdentityRecord => 'CalendarIdentityRecord',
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
      _ihr6rru8.CalendarIncomingPublicationCursorState =>
        'CalendarIncomingPublicationCursorState',
      _i6qpukro.CalendarIncomingPublicationIngressReceipt =>
        'CalendarIncomingPublicationIngressReceipt',
      _ing1vpo7.CalendarIncomingPublicationKind =>
        'CalendarIncomingPublicationKind',
      _iba1v3yx.CalendarIncomingPublicationLinkRecord =>
        'CalendarIncomingPublicationLinkRecord',
      _iojcncoe.CalendarIncomingPublicationLinkView =>
        'CalendarIncomingPublicationLinkView',
      _ireg3hht.CalendarIncomingPublicationOutcome =>
        'CalendarIncomingPublicationOutcome',
      _ipev9cub.CalendarIncomingPublicationPage =>
        'CalendarIncomingPublicationPage',
      _img1js07.CalendarIncomingPublicationQuery =>
        'CalendarIncomingPublicationQuery',
      _ijdrntd4.CalendarIncomingPublicationReceiptRecord =>
        'CalendarIncomingPublicationReceiptRecord',
      _ittb7kj7.CalendarIncomingPublicationRecord =>
        'CalendarIncomingPublicationRecord',
      _ib91v9ex.CalendarIncomingPublicationSourceRecord =>
        'CalendarIncomingPublicationSourceRecord',
      _ikrc1px6.CalendarIncomingPublicationSourceView =>
        'CalendarIncomingPublicationSourceView',
      _i2n6sv2t.CalendarIncomingPublicationView =>
        'CalendarIncomingPublicationView',
      _ie5yqb7g.CalendarInvitationAddApplyReceipt =>
        'CalendarInvitationAddApplyReceipt',
      _ithhp3sm.CalendarInvitationAddCommand => 'CalendarInvitationAddCommand',
      _i9qreb95.CalendarInvitationAddIngressReceipt =>
        'CalendarInvitationAddIngressReceipt',
      _ittwh0ra.CalendarInvitationAddIngressRecord =>
        'CalendarInvitationAddIngressRecord',
      _id18bqll.CalendarInvitationAddRecord => 'CalendarInvitationAddRecord',
      _ioif1psv.CalendarInvitationAddView => 'CalendarInvitationAddView',
      _ithh9ql3.CalendarInvitationAddedOriginalRecord =>
        'CalendarInvitationAddedOriginalRecord',
      _ib1s0vrr.CalendarInvitationAdoptionReceipt =>
        'CalendarInvitationAdoptionReceipt',
      _imimov8l.CalendarInvitationAdoptionRequest =>
        'CalendarInvitationAdoptionRequest',
      _i29jhvb3.CalendarInvitationApplicationRecord =>
        'CalendarInvitationApplicationRecord',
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
      _ibnm4ujx.CalendarInvitationLinkRecord => 'CalendarInvitationLinkRecord',
      _i48y6d6c.CalendarInvitationOccurrenceApplicationRecord =>
        'CalendarInvitationOccurrenceApplicationRecord',
      _i15b7t0e.CalendarInvitationOccurrenceApplicationView =>
        'CalendarInvitationOccurrenceApplicationView',
      _iyajy5op.CalendarInvitationOccurrenceApplyReceipt =>
        'CalendarInvitationOccurrenceApplyReceipt',
      _ioottw62.CalendarInvitationOccurrenceApplyRequest =>
        'CalendarInvitationOccurrenceApplyRequest',
      _i98zwsq8.CalendarInvitationOutcome => 'CalendarInvitationOutcome',
      _iy372k0z.CalendarInvitationReceipt => 'CalendarInvitationReceipt',
      _i1bc5dpy.CalendarInvitationReceiptRecord =>
        'CalendarInvitationReceiptRecord',
      _igigle43.CalendarInvitationRecord => 'CalendarInvitationRecord',
      _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest =>
        'CalendarInvitationRecurringOccurrenceResponseRequest',
      _i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView =>
        'CalendarInvitationRecurringOccurrenceResponseView',
      _ip5pithb.CalendarInvitationResponseActivityView =>
        'CalendarInvitationResponseActivityView',
      _i3vdxm7o.CalendarInvitationResponseAttemptRecord =>
        'CalendarInvitationResponseAttemptRecord',
      _il64jj9v.CalendarInvitationResponseChoice =>
        'CalendarInvitationResponseChoice',
      _iw51ozry.CalendarInvitationResponseDeliveryState =>
        'CalendarInvitationResponseDeliveryState',
      _ig6twu0d.CalendarInvitationResponseReceipt =>
        'CalendarInvitationResponseReceipt',
      _iifvkijq.CalendarInvitationResponseRecord =>
        'CalendarInvitationResponseRecord',
      _iw3qnr12.CalendarInvitationResponseRequest =>
        'CalendarInvitationResponseRequest',
      _i3ua2zys.CalendarInvitationResponseSelectionEvidenceRecord =>
        'CalendarInvitationResponseSelectionEvidenceRecord',
      _ibromdzr.CalendarInvitationResponseSelectionHeadRecord =>
        'CalendarInvitationResponseSelectionHeadRecord',
      _i61o1q8q.CalendarInvitationResponseSelectionSourcePinRecord =>
        'CalendarInvitationResponseSelectionSourcePinRecord',
      _i5cgrgck.CalendarInvitationResponseStateRecord =>
        'CalendarInvitationResponseStateRecord',
      _irmbkh1p.CalendarInvitationResponseView =>
        'CalendarInvitationResponseView',
      _ilccsff7.CalendarInvitationSourceKind => 'CalendarInvitationSourceKind',
      _i3yqoryt.CalendarInvitationSourceRecord =>
        'CalendarInvitationSourceRecord',
      _itix6re9.CalendarInvitationSourceView => 'CalendarInvitationSourceView',
      _ipn90kwi.CalendarInvitationSuffixAttemptRecord =>
        'CalendarInvitationSuffixAttemptRecord',
      _imk05b8r.CalendarInvitationSuffixResponsePreview =>
        'CalendarInvitationSuffixResponsePreview',
      _ie21cgh4.CalendarInvitationSuffixResponseReceipt =>
        'CalendarInvitationSuffixResponseReceipt',
      _ifqmsfkk.CalendarInvitationSuffixResponseRecord =>
        'CalendarInvitationSuffixResponseRecord',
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
      _i9lhqlzl.CalendarOrganizerAddAttemptRecord =>
        'CalendarOrganizerAddAttemptRecord',
      _icp3yxak.CalendarOrganizerAddCommand => 'CalendarOrganizerAddCommand',
      _iax2n5o0.CalendarOrganizerAddDeliveryRecord =>
        'CalendarOrganizerAddDeliveryRecord',
      _im1gkwhx.CalendarOrganizerAddReceipt => 'CalendarOrganizerAddReceipt',
      _ifujyaag.CalendarOrganizerAddRecord => 'CalendarOrganizerAddRecord',
      _im0hjcv7.CalendarOrganizerAddStatus => 'CalendarOrganizerAddStatus',
      _i0jfcg0j.CalendarPage => 'CalendarPage',
      _i9m9yk5s.CalendarPresentationUpdateRequest =>
        'CalendarPresentationUpdateRequest',
      _iyrimg3m.CalendarProtocolIdentity => 'CalendarProtocolIdentity',
      _itchuj1l.CalendarProtocolMetadata => 'CalendarProtocolMetadata',
      _iyawor89.CalendarProtocolMetadataUpdateRequest =>
        'CalendarProtocolMetadataUpdateRequest',
      _ica3yhav.CalendarRefreshAttemptRecord => 'CalendarRefreshAttemptRecord',
      _ifsfk5xq.CalendarRefreshHint => 'CalendarRefreshHint',
      _ij9vpzf6.CalendarRefreshPage => 'CalendarRefreshPage',
      _ib719dyb.CalendarRefreshRequestRecord => 'CalendarRefreshRequestRecord',
      _ikhx3d3p.CalendarRefreshResendCommand => 'CalendarRefreshResendCommand',
      _ibfxx8fm.CalendarRefreshResendReceipt => 'CalendarRefreshResendReceipt',
      _ixv6dd3b.CalendarRefreshResendRecord => 'CalendarRefreshResendRecord',
      _i34hhk2q.CalendarRefreshView => 'CalendarRefreshView',
      _i64utb1e.CalendarSchedulingAttemptRecord =>
        'CalendarSchedulingAttemptRecord',
      _i577nx0c.CalendarSchedulingAttendeeResponseRecord =>
        'CalendarSchedulingAttendeeResponseRecord',
      _itopoldj.CalendarSchedulingAttendeeResponseView =>
        'CalendarSchedulingAttendeeResponseView',
      _igxtgzw0.CalendarSchedulingBindingPurpose =>
        'CalendarSchedulingBindingPurpose',
      _i4uu6f5m.CalendarSchedulingCancelRequest =>
        'CalendarSchedulingCancelRequest',
      _iuidcanh.CalendarSchedulingDeliveryRecord =>
        'CalendarSchedulingDeliveryRecord',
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
      _ihlqfuoo.CalendarSchedulingMeetingRecord =>
        'CalendarSchedulingMeetingRecord',
      _ia8x0otq.CalendarSchedulingOccurrenceCancelRequest =>
        'CalendarSchedulingOccurrenceCancelRequest',
      _io2t7cny.CalendarSchedulingOccurrenceRestoreRequest =>
        'CalendarSchedulingOccurrenceRestoreRequest',
      _iot0xi24.CalendarSchedulingParticipation =>
        'CalendarSchedulingParticipation',
      _il38fbb4.CalendarSchedulingPublicationKind =>
        'CalendarSchedulingPublicationKind',
      _ivo2647b.CalendarSchedulingPublicationRecord =>
        'CalendarSchedulingPublicationRecord',
      _izftntkw.CalendarSchedulingReceipt => 'CalendarSchedulingReceipt',
      _iv2f51nm.CalendarSchedulingReopenRequest =>
        'CalendarSchedulingReopenRequest',
      _iqqo8rik.CalendarSchedulingReplyBatchRecord =>
        'CalendarSchedulingReplyBatchRecord',
      _iqen8jmy.CalendarSchedulingReplyDocument =>
        'CalendarSchedulingReplyDocument',
      _ikqvfn4d.CalendarSchedulingReplyOutcome =>
        'CalendarSchedulingReplyOutcome',
      _iwdevo6h.CalendarSchedulingReplyReceipt =>
        'CalendarSchedulingReplyReceipt',
      _i0njii35.CalendarSchedulingReplyReceiptRecord =>
        'CalendarSchedulingReplyReceiptRecord',
      _ia855khw.CalendarSchedulingReplySourceRecord =>
        'CalendarSchedulingReplySourceRecord',
      _i2peuvqu.CalendarSchedulingReplySourceView =>
        'CalendarSchedulingReplySourceView',
      _ixbxcx0r.CalendarSchedulingResponsesView =>
        'CalendarSchedulingResponsesView',
      _icabxeyo.CalendarSchedulingSaveRequest =>
        'CalendarSchedulingSaveRequest',
      _is73suzs.CalendarSchedulingView => 'CalendarSchedulingView',
      _i9mvj7kq.CalendarScopeRecord => 'CalendarScopeRecord',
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
      _i76vfrve.CalendarSubjectRecord => 'CalendarSubjectRecord',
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
      _ic8eedzw.CalendarTaskDataRecord => 'CalendarTaskDataRecord',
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
      _i6c7wo1p.CalendarTaskHistoryRecord => 'CalendarTaskHistoryRecord',
      _iqsm27bn.CalendarTaskImportBaseline => 'CalendarTaskImportBaseline',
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
      _i3t5ry4r.CalendarTaskOccurrenceRecord => 'CalendarTaskOccurrenceRecord',
      _ii9v7kdj.CalendarTaskOccurrenceTimingRequest =>
        'CalendarTaskOccurrenceTimingRequest',
      _i276ujfk.CalendarTaskPage => 'CalendarTaskPage',
      _ikcsq95s.CalendarTaskProgress => 'CalendarTaskProgress',
      _i6s7yrua.CalendarTaskProgressAction => 'CalendarTaskProgressAction',
      _in6zlsph.CalendarTaskProgressRequest => 'CalendarTaskProgressRequest',
      _iz9t6x1i.CalendarTaskProtocolVersion => 'CalendarTaskProtocolVersion',
      _im9usybn.CalendarTaskReceipt => 'CalendarTaskReceipt',
      _irbiaacf.CalendarTaskRecord => 'CalendarTaskRecord',
      _ib5z6spp.CalendarTaskReplaceReceipt => 'CalendarTaskReplaceReceipt',
      _ibpx2vjc.CalendarTaskReplaceRequest => 'CalendarTaskReplaceRequest',
      _iyf2qeht.CalendarTaskReplaceResult => 'CalendarTaskReplaceResult',
      _i00avof0.CalendarTaskSourceAlarm => 'CalendarTaskSourceAlarm',
      _iuzk4pe3.CalendarTaskSourceAttachment => 'CalendarTaskSourceAttachment',
      _iic8eifm.CalendarTaskSourceCategoryGroup =>
        'CalendarTaskSourceCategoryGroup',
      _ivqadd6c.CalendarTaskSourceComponent => 'CalendarTaskSourceComponent',
      _im8khkr9.CalendarTaskSourceDuration => 'CalendarTaskSourceDuration',
      _i76q6myt.CalendarTaskSourceMetadata => 'CalendarTaskSourceMetadata',
      _iw6fme2j.CalendarTaskSourceParticipant =>
        'CalendarTaskSourceParticipant',
      _izyrs4yl.CalendarTaskSourceRelationship =>
        'CalendarTaskSourceRelationship',
      _it1pm24a.CalendarTaskSourceState => 'CalendarTaskSourceState',
      _i9mnuab5.CalendarTaskSourceText => 'CalendarTaskSourceText',
      _iiahrdev.CalendarTaskStatus => 'CalendarTaskStatus',
      _it8lhctx.CalendarTaskTextMetadataRequest =>
        'CalendarTaskTextMetadataRequest',
      _ijhc2xsq.CalendarTaskTimeKind => 'CalendarTaskTimeKind',
      _i9h8y8lg.CalendarTaskTiming => 'CalendarTaskTiming',
      _in7cuxyg.CalendarTaskUpdateRequest => 'CalendarTaskUpdateRequest',
      _ii3yrr21.CalendarTaskView => 'CalendarTaskView',
      _iffxqqc7.CalendarTextParameters => 'CalendarTextParameters',
      _itcy22f3.CalendarTextVariant => 'CalendarTextVariant',
      _ik4sx8xu.CalendarTimezoneActivationRecord =>
        'CalendarTimezoneActivationRecord',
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
      case _ipt2851n.CalendarAlarmActionRecord():
        return 'CalendarAlarmActionRecord';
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
      case _ihgh57kq.CalendarAlarmFiringRecord():
        return 'CalendarAlarmFiringRecord';
      case _ihos0r46.CalendarAlarmFiringState():
        return 'CalendarAlarmFiringState';
      case _i7xuciin.CalendarAlarmFiringView():
        return 'CalendarAlarmFiringView';
      case _iiyuulin.CalendarAlarmParent():
        return 'CalendarAlarmParent';
      case _ig3zti62.CalendarAlarmParentKind():
        return 'CalendarAlarmParentKind';
      case _iid4j1lu.CalendarAlarmPlanRecord():
        return 'CalendarAlarmPlanRecord';
      case _irtomk7p.CalendarAlarmPlanStatus():
        return 'CalendarAlarmPlanStatus';
      case _iralscit.CalendarAlarmRecord():
        return 'CalendarAlarmRecord';
      case _ig76ry9v.CalendarAlarmSourceTimings():
        return 'CalendarAlarmSourceTimings';
      case _im2lo7e9.CalendarAlarmUpdateRequest():
        return 'CalendarAlarmUpdateRequest';
      case _ie7u1nxa.CalendarAlarmView():
        return 'CalendarAlarmView';
      case _ic8925x9.CalendarAttendeeCounterAttemptRecord():
        return 'CalendarAttendeeCounterAttemptRecord';
      case _ivx59syk.CalendarAttendeeCounterCommand():
        return 'CalendarAttendeeCounterCommand';
      case _i3v7zr0g.CalendarAttendeeCounterDeclineRecord():
        return 'CalendarAttendeeCounterDeclineRecord';
      case _ifejc2d8.CalendarAttendeeCounterRecord():
        return 'CalendarAttendeeCounterRecord';
      case _i7dxvddy.CalendarAttendeeCounterReview():
        return 'CalendarAttendeeCounterReview';
      case _ietlp4q9.CalendarAttendeeCounterSource():
        return 'CalendarAttendeeCounterSource';
      case _ig0y3sua.CalendarAttendeeCounterView():
        return 'CalendarAttendeeCounterView';
      case _iqhys38p.CalendarAttendeeRefreshAttemptRecord():
        return 'CalendarAttendeeRefreshAttemptRecord';
      case _id6m67f7.CalendarAttendeeRefreshCommand():
        return 'CalendarAttendeeRefreshCommand';
      case _ivcrs9wl.CalendarAttendeeRefreshRecord():
        return 'CalendarAttendeeRefreshRecord';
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
      case _ie9je6js.CalendarAvailabilityDataRecord():
        return 'CalendarAvailabilityDataRecord';
      case _ipddbn84.CalendarAvailabilityExportRequest():
        return 'CalendarAvailabilityExportRequest';
      case _incs3y0d.CalendarAvailabilityExportSelection():
        return 'CalendarAvailabilityExportSelection';
      case _ip5gybl4.CalendarAvailabilityExtension():
        return 'CalendarAvailabilityExtension';
      case _ivv22qfn.CalendarAvailabilityImportBaseline():
        return 'CalendarAvailabilityImportBaseline';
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
      case _inwzhb5r.CalendarAvailabilityRecord():
        return 'CalendarAvailabilityRecord';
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
      case _ij7j48w5.CalendarCounterAttemptRecord():
        return 'CalendarCounterAttemptRecord';
      case _itcxbr5a.CalendarCounterDeclineRecord():
        return 'CalendarCounterDeclineRecord';
      case _if22iqdc.CalendarCounterIngressRecord():
        return 'CalendarCounterIngressRecord';
      case _i4tpvr8h.CalendarCounterProposalRecord():
        return 'CalendarCounterProposalRecord';
      case _i8chn2wc.CalendarCreateRequest():
        return 'CalendarCreateRequest';
      case _iptr9vfe.CalendarCursorRecord():
        return 'CalendarCursorRecord';
      case _ix6i00tg.CalendarDataRecord():
        return 'CalendarDataRecord';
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
      case _i23wc83s.CalendarEventDataRecord():
        return 'CalendarEventDataRecord';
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
      case _ih1cjb2e.CalendarEventFutureContentRule():
        return 'CalendarEventFutureContentRule';
      case _imbjv41e.CalendarEventFutureOverride():
        return 'CalendarEventFutureOverride';
      case _iloy79hd.CalendarEventGeographicPosition():
        return 'CalendarEventGeographicPosition';
      case _iblybidp.CalendarEventImportBaseline():
        return 'CalendarEventImportBaseline';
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
      case _ij33d3qn.CalendarEventOccurrenceCursorState():
        return 'CalendarEventOccurrenceCursorState';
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
      case _iml0c566.CalendarEventOverrideProtocolState():
        return 'CalendarEventOverrideProtocolState';
      case _iaayjmj1.CalendarEventPage():
        return 'CalendarEventPage';
      case _i8iqsbco.CalendarEventProtocolState():
        return 'CalendarEventProtocolState';
      case _iblfo3t0.CalendarEventProtocolVersion():
        return 'CalendarEventProtocolVersion';
      case _i500bvo7.CalendarEventReceipt():
        return 'CalendarEventReceipt';
      case _ilvoe14z.CalendarEventRecord():
        return 'CalendarEventRecord';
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
      case _i4dai4jt.CalendarEventSourceAlarm():
        return 'CalendarEventSourceAlarm';
      case _i20i9qxn.CalendarEventSourceAttachment():
        return 'CalendarEventSourceAttachment';
      case _iui013s0.CalendarEventSourceCategoryGroup():
        return 'CalendarEventSourceCategoryGroup';
      case _ie9apnqv.CalendarEventSourceDuration():
        return 'CalendarEventSourceDuration';
      case _ic57ts5d.CalendarEventSourceMetadata():
        return 'CalendarEventSourceMetadata';
      case _iypom7ai.CalendarEventSourceParticipant():
        return 'CalendarEventSourceParticipant';
      case _iksc4ly9.CalendarEventSourceRelationship():
        return 'CalendarEventSourceRelationship';
      case _iwa6orjz.CalendarEventSourceText():
        return 'CalendarEventSourceText';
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
      case _i9qlg9xh.CalendarFreeBusyAttemptRecord():
        return 'CalendarFreeBusyAttemptRecord';
      case _i9q3ycvj.CalendarFreeBusyCommandReceipt():
        return 'CalendarFreeBusyCommandReceipt';
      case _iz5yr1s4.CalendarFreeBusyCommandRecord():
        return 'CalendarFreeBusyCommandRecord';
      case _ia3n9q23.CalendarFreeBusyCoverage():
        return 'CalendarFreeBusyCoverage';
      case _iic8trbt.CalendarFreeBusyDeliveryPage():
        return 'CalendarFreeBusyDeliveryPage';
      case _ioj1bdx8.CalendarFreeBusyDeliveryRecord():
        return 'CalendarFreeBusyDeliveryRecord';
      case _i4xvuj0s.CalendarFreeBusyDeliveryView():
        return 'CalendarFreeBusyDeliveryView';
      case _ig1fjwde.CalendarFreeBusyExchangeCursorState():
        return 'CalendarFreeBusyExchangeCursorState';
      case _iuvx5swm.CalendarFreeBusyIngressReceipt():
        return 'CalendarFreeBusyIngressReceipt';
      case _i8hb71ml.CalendarFreeBusyIngressReceiptRecord():
        return 'CalendarFreeBusyIngressReceiptRecord';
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
      case _iimxpfz2.CalendarFreeBusyRequestHeadRecord():
        return 'CalendarFreeBusyRequestHeadRecord';
      case _iorszrc2.CalendarFreeBusySourceRecord():
        return 'CalendarFreeBusySourceRecord';
      case _i08sch8y.CalendarFreeBusySourceReferenceRecord():
        return 'CalendarFreeBusySourceReferenceRecord';
      case _i3b615hg.CalendarFreeBusyView():
        return 'CalendarFreeBusyView';
      case _ibccnfmr.CalendarIdentityRecord():
        return 'CalendarIdentityRecord';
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
      case _ihr6rru8.CalendarIncomingPublicationCursorState():
        return 'CalendarIncomingPublicationCursorState';
      case _i6qpukro.CalendarIncomingPublicationIngressReceipt():
        return 'CalendarIncomingPublicationIngressReceipt';
      case _ing1vpo7.CalendarIncomingPublicationKind():
        return 'CalendarIncomingPublicationKind';
      case _iba1v3yx.CalendarIncomingPublicationLinkRecord():
        return 'CalendarIncomingPublicationLinkRecord';
      case _iojcncoe.CalendarIncomingPublicationLinkView():
        return 'CalendarIncomingPublicationLinkView';
      case _ireg3hht.CalendarIncomingPublicationOutcome():
        return 'CalendarIncomingPublicationOutcome';
      case _ipev9cub.CalendarIncomingPublicationPage():
        return 'CalendarIncomingPublicationPage';
      case _img1js07.CalendarIncomingPublicationQuery():
        return 'CalendarIncomingPublicationQuery';
      case _ijdrntd4.CalendarIncomingPublicationReceiptRecord():
        return 'CalendarIncomingPublicationReceiptRecord';
      case _ittb7kj7.CalendarIncomingPublicationRecord():
        return 'CalendarIncomingPublicationRecord';
      case _ib91v9ex.CalendarIncomingPublicationSourceRecord():
        return 'CalendarIncomingPublicationSourceRecord';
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
      case _ittwh0ra.CalendarInvitationAddIngressRecord():
        return 'CalendarInvitationAddIngressRecord';
      case _id18bqll.CalendarInvitationAddRecord():
        return 'CalendarInvitationAddRecord';
      case _ioif1psv.CalendarInvitationAddView():
        return 'CalendarInvitationAddView';
      case _ithh9ql3.CalendarInvitationAddedOriginalRecord():
        return 'CalendarInvitationAddedOriginalRecord';
      case _ib1s0vrr.CalendarInvitationAdoptionReceipt():
        return 'CalendarInvitationAdoptionReceipt';
      case _imimov8l.CalendarInvitationAdoptionRequest():
        return 'CalendarInvitationAdoptionRequest';
      case _i29jhvb3.CalendarInvitationApplicationRecord():
        return 'CalendarInvitationApplicationRecord';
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
      case _ibnm4ujx.CalendarInvitationLinkRecord():
        return 'CalendarInvitationLinkRecord';
      case _i48y6d6c.CalendarInvitationOccurrenceApplicationRecord():
        return 'CalendarInvitationOccurrenceApplicationRecord';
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
      case _i1bc5dpy.CalendarInvitationReceiptRecord():
        return 'CalendarInvitationReceiptRecord';
      case _igigle43.CalendarInvitationRecord():
        return 'CalendarInvitationRecord';
      case _in08foqc.CalendarInvitationRecurringOccurrenceResponseRequest():
        return 'CalendarInvitationRecurringOccurrenceResponseRequest';
      case _i1w0hlab.CalendarInvitationRecurringOccurrenceResponseView():
        return 'CalendarInvitationRecurringOccurrenceResponseView';
      case _ip5pithb.CalendarInvitationResponseActivityView():
        return 'CalendarInvitationResponseActivityView';
      case _i3vdxm7o.CalendarInvitationResponseAttemptRecord():
        return 'CalendarInvitationResponseAttemptRecord';
      case _il64jj9v.CalendarInvitationResponseChoice():
        return 'CalendarInvitationResponseChoice';
      case _iw51ozry.CalendarInvitationResponseDeliveryState():
        return 'CalendarInvitationResponseDeliveryState';
      case _ig6twu0d.CalendarInvitationResponseReceipt():
        return 'CalendarInvitationResponseReceipt';
      case _iifvkijq.CalendarInvitationResponseRecord():
        return 'CalendarInvitationResponseRecord';
      case _iw3qnr12.CalendarInvitationResponseRequest():
        return 'CalendarInvitationResponseRequest';
      case _i3ua2zys.CalendarInvitationResponseSelectionEvidenceRecord():
        return 'CalendarInvitationResponseSelectionEvidenceRecord';
      case _ibromdzr.CalendarInvitationResponseSelectionHeadRecord():
        return 'CalendarInvitationResponseSelectionHeadRecord';
      case _i61o1q8q.CalendarInvitationResponseSelectionSourcePinRecord():
        return 'CalendarInvitationResponseSelectionSourcePinRecord';
      case _i5cgrgck.CalendarInvitationResponseStateRecord():
        return 'CalendarInvitationResponseStateRecord';
      case _irmbkh1p.CalendarInvitationResponseView():
        return 'CalendarInvitationResponseView';
      case _ilccsff7.CalendarInvitationSourceKind():
        return 'CalendarInvitationSourceKind';
      case _i3yqoryt.CalendarInvitationSourceRecord():
        return 'CalendarInvitationSourceRecord';
      case _itix6re9.CalendarInvitationSourceView():
        return 'CalendarInvitationSourceView';
      case _ipn90kwi.CalendarInvitationSuffixAttemptRecord():
        return 'CalendarInvitationSuffixAttemptRecord';
      case _imk05b8r.CalendarInvitationSuffixResponsePreview():
        return 'CalendarInvitationSuffixResponsePreview';
      case _ie21cgh4.CalendarInvitationSuffixResponseReceipt():
        return 'CalendarInvitationSuffixResponseReceipt';
      case _ifqmsfkk.CalendarInvitationSuffixResponseRecord():
        return 'CalendarInvitationSuffixResponseRecord';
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
      case _i9lhqlzl.CalendarOrganizerAddAttemptRecord():
        return 'CalendarOrganizerAddAttemptRecord';
      case _icp3yxak.CalendarOrganizerAddCommand():
        return 'CalendarOrganizerAddCommand';
      case _iax2n5o0.CalendarOrganizerAddDeliveryRecord():
        return 'CalendarOrganizerAddDeliveryRecord';
      case _im1gkwhx.CalendarOrganizerAddReceipt():
        return 'CalendarOrganizerAddReceipt';
      case _ifujyaag.CalendarOrganizerAddRecord():
        return 'CalendarOrganizerAddRecord';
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
      case _ica3yhav.CalendarRefreshAttemptRecord():
        return 'CalendarRefreshAttemptRecord';
      case _ifsfk5xq.CalendarRefreshHint():
        return 'CalendarRefreshHint';
      case _ij9vpzf6.CalendarRefreshPage():
        return 'CalendarRefreshPage';
      case _ib719dyb.CalendarRefreshRequestRecord():
        return 'CalendarRefreshRequestRecord';
      case _ikhx3d3p.CalendarRefreshResendCommand():
        return 'CalendarRefreshResendCommand';
      case _ibfxx8fm.CalendarRefreshResendReceipt():
        return 'CalendarRefreshResendReceipt';
      case _ixv6dd3b.CalendarRefreshResendRecord():
        return 'CalendarRefreshResendRecord';
      case _i34hhk2q.CalendarRefreshView():
        return 'CalendarRefreshView';
      case _i64utb1e.CalendarSchedulingAttemptRecord():
        return 'CalendarSchedulingAttemptRecord';
      case _i577nx0c.CalendarSchedulingAttendeeResponseRecord():
        return 'CalendarSchedulingAttendeeResponseRecord';
      case _itopoldj.CalendarSchedulingAttendeeResponseView():
        return 'CalendarSchedulingAttendeeResponseView';
      case _igxtgzw0.CalendarSchedulingBindingPurpose():
        return 'CalendarSchedulingBindingPurpose';
      case _i4uu6f5m.CalendarSchedulingCancelRequest():
        return 'CalendarSchedulingCancelRequest';
      case _iuidcanh.CalendarSchedulingDeliveryRecord():
        return 'CalendarSchedulingDeliveryRecord';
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
      case _ihlqfuoo.CalendarSchedulingMeetingRecord():
        return 'CalendarSchedulingMeetingRecord';
      case _ia8x0otq.CalendarSchedulingOccurrenceCancelRequest():
        return 'CalendarSchedulingOccurrenceCancelRequest';
      case _io2t7cny.CalendarSchedulingOccurrenceRestoreRequest():
        return 'CalendarSchedulingOccurrenceRestoreRequest';
      case _iot0xi24.CalendarSchedulingParticipation():
        return 'CalendarSchedulingParticipation';
      case _il38fbb4.CalendarSchedulingPublicationKind():
        return 'CalendarSchedulingPublicationKind';
      case _ivo2647b.CalendarSchedulingPublicationRecord():
        return 'CalendarSchedulingPublicationRecord';
      case _izftntkw.CalendarSchedulingReceipt():
        return 'CalendarSchedulingReceipt';
      case _iv2f51nm.CalendarSchedulingReopenRequest():
        return 'CalendarSchedulingReopenRequest';
      case _iqqo8rik.CalendarSchedulingReplyBatchRecord():
        return 'CalendarSchedulingReplyBatchRecord';
      case _iqen8jmy.CalendarSchedulingReplyDocument():
        return 'CalendarSchedulingReplyDocument';
      case _ikqvfn4d.CalendarSchedulingReplyOutcome():
        return 'CalendarSchedulingReplyOutcome';
      case _iwdevo6h.CalendarSchedulingReplyReceipt():
        return 'CalendarSchedulingReplyReceipt';
      case _i0njii35.CalendarSchedulingReplyReceiptRecord():
        return 'CalendarSchedulingReplyReceiptRecord';
      case _ia855khw.CalendarSchedulingReplySourceRecord():
        return 'CalendarSchedulingReplySourceRecord';
      case _i2peuvqu.CalendarSchedulingReplySourceView():
        return 'CalendarSchedulingReplySourceView';
      case _ixbxcx0r.CalendarSchedulingResponsesView():
        return 'CalendarSchedulingResponsesView';
      case _icabxeyo.CalendarSchedulingSaveRequest():
        return 'CalendarSchedulingSaveRequest';
      case _is73suzs.CalendarSchedulingView():
        return 'CalendarSchedulingView';
      case _i9mvj7kq.CalendarScopeRecord():
        return 'CalendarScopeRecord';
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
      case _i76vfrve.CalendarSubjectRecord():
        return 'CalendarSubjectRecord';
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
      case _ic8eedzw.CalendarTaskDataRecord():
        return 'CalendarTaskDataRecord';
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
      case _i6c7wo1p.CalendarTaskHistoryRecord():
        return 'CalendarTaskHistoryRecord';
      case _iqsm27bn.CalendarTaskImportBaseline():
        return 'CalendarTaskImportBaseline';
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
      case _i3t5ry4r.CalendarTaskOccurrenceRecord():
        return 'CalendarTaskOccurrenceRecord';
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
      case _irbiaacf.CalendarTaskRecord():
        return 'CalendarTaskRecord';
      case _ib5z6spp.CalendarTaskReplaceReceipt():
        return 'CalendarTaskReplaceReceipt';
      case _ibpx2vjc.CalendarTaskReplaceRequest():
        return 'CalendarTaskReplaceRequest';
      case _iyf2qeht.CalendarTaskReplaceResult():
        return 'CalendarTaskReplaceResult';
      case _i00avof0.CalendarTaskSourceAlarm():
        return 'CalendarTaskSourceAlarm';
      case _iuzk4pe3.CalendarTaskSourceAttachment():
        return 'CalendarTaskSourceAttachment';
      case _iic8eifm.CalendarTaskSourceCategoryGroup():
        return 'CalendarTaskSourceCategoryGroup';
      case _ivqadd6c.CalendarTaskSourceComponent():
        return 'CalendarTaskSourceComponent';
      case _im8khkr9.CalendarTaskSourceDuration():
        return 'CalendarTaskSourceDuration';
      case _i76q6myt.CalendarTaskSourceMetadata():
        return 'CalendarTaskSourceMetadata';
      case _iw6fme2j.CalendarTaskSourceParticipant():
        return 'CalendarTaskSourceParticipant';
      case _izyrs4yl.CalendarTaskSourceRelationship():
        return 'CalendarTaskSourceRelationship';
      case _it1pm24a.CalendarTaskSourceState():
        return 'CalendarTaskSourceState';
      case _i9mnuab5.CalendarTaskSourceText():
        return 'CalendarTaskSourceText';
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
      case _ik4sx8xu.CalendarTimezoneActivationRecord():
        return 'CalendarTimezoneActivationRecord';
      case _ivspd2q7.CalendarView():
        return 'CalendarView';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName == 'CalendarAlarmActionRecord') {
      return deserialize<_ipt2851n.CalendarAlarmActionRecord>(data['data']);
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
    if (dataClassName == 'CalendarAlarmFiringRecord') {
      return deserialize<_ihgh57kq.CalendarAlarmFiringRecord>(data['data']);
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
    if (dataClassName == 'CalendarAlarmPlanRecord') {
      return deserialize<_iid4j1lu.CalendarAlarmPlanRecord>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmPlanStatus') {
      return deserialize<_irtomk7p.CalendarAlarmPlanStatus>(data['data']);
    }
    if (dataClassName == 'CalendarAlarmRecord') {
      return deserialize<_iralscit.CalendarAlarmRecord>(data['data']);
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
    if (dataClassName == 'CalendarAttendeeCounterAttemptRecord') {
      return deserialize<_ic8925x9.CalendarAttendeeCounterAttemptRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAttendeeCounterCommand') {
      return deserialize<_ivx59syk.CalendarAttendeeCounterCommand>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAttendeeCounterDeclineRecord') {
      return deserialize<_i3v7zr0g.CalendarAttendeeCounterDeclineRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAttendeeCounterRecord') {
      return deserialize<_ifejc2d8.CalendarAttendeeCounterRecord>(data['data']);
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
    if (dataClassName == 'CalendarAttendeeRefreshAttemptRecord') {
      return deserialize<_iqhys38p.CalendarAttendeeRefreshAttemptRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAttendeeRefreshCommand') {
      return deserialize<_id6m67f7.CalendarAttendeeRefreshCommand>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarAttendeeRefreshRecord') {
      return deserialize<_ivcrs9wl.CalendarAttendeeRefreshRecord>(data['data']);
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
    if (dataClassName == 'CalendarAvailabilityDataRecord') {
      return deserialize<_ie9je6js.CalendarAvailabilityDataRecord>(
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
    if (dataClassName == 'CalendarAvailabilityImportBaseline') {
      return deserialize<_ivv22qfn.CalendarAvailabilityImportBaseline>(
        data['data'],
      );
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
    if (dataClassName == 'CalendarAvailabilityRecord') {
      return deserialize<_inwzhb5r.CalendarAvailabilityRecord>(data['data']);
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
    if (dataClassName == 'CalendarCounterAttemptRecord') {
      return deserialize<_ij7j48w5.CalendarCounterAttemptRecord>(data['data']);
    }
    if (dataClassName == 'CalendarCounterDeclineRecord') {
      return deserialize<_itcxbr5a.CalendarCounterDeclineRecord>(data['data']);
    }
    if (dataClassName == 'CalendarCounterIngressRecord') {
      return deserialize<_if22iqdc.CalendarCounterIngressRecord>(data['data']);
    }
    if (dataClassName == 'CalendarCounterProposalRecord') {
      return deserialize<_i4tpvr8h.CalendarCounterProposalRecord>(data['data']);
    }
    if (dataClassName == 'CalendarCreateRequest') {
      return deserialize<_i8chn2wc.CalendarCreateRequest>(data['data']);
    }
    if (dataClassName == 'CalendarCursorRecord') {
      return deserialize<_iptr9vfe.CalendarCursorRecord>(data['data']);
    }
    if (dataClassName == 'CalendarDataRecord') {
      return deserialize<_ix6i00tg.CalendarDataRecord>(data['data']);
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
    if (dataClassName == 'CalendarEventDataRecord') {
      return deserialize<_i23wc83s.CalendarEventDataRecord>(data['data']);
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
    if (dataClassName == 'CalendarEventFutureContentRule') {
      return deserialize<_ih1cjb2e.CalendarEventFutureContentRule>(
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
    if (dataClassName == 'CalendarEventImportBaseline') {
      return deserialize<_iblybidp.CalendarEventImportBaseline>(data['data']);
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
    if (dataClassName == 'CalendarEventOccurrenceCursorState') {
      return deserialize<_ij33d3qn.CalendarEventOccurrenceCursorState>(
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
    if (dataClassName == 'CalendarEventOverrideProtocolState') {
      return deserialize<_iml0c566.CalendarEventOverrideProtocolState>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventPage') {
      return deserialize<_iaayjmj1.CalendarEventPage>(data['data']);
    }
    if (dataClassName == 'CalendarEventProtocolState') {
      return deserialize<_i8iqsbco.CalendarEventProtocolState>(data['data']);
    }
    if (dataClassName == 'CalendarEventProtocolVersion') {
      return deserialize<_iblfo3t0.CalendarEventProtocolVersion>(data['data']);
    }
    if (dataClassName == 'CalendarEventReceipt') {
      return deserialize<_i500bvo7.CalendarEventReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarEventRecord') {
      return deserialize<_ilvoe14z.CalendarEventRecord>(data['data']);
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
    if (dataClassName == 'CalendarEventSourceAlarm') {
      return deserialize<_i4dai4jt.CalendarEventSourceAlarm>(data['data']);
    }
    if (dataClassName == 'CalendarEventSourceAttachment') {
      return deserialize<_i20i9qxn.CalendarEventSourceAttachment>(data['data']);
    }
    if (dataClassName == 'CalendarEventSourceCategoryGroup') {
      return deserialize<_iui013s0.CalendarEventSourceCategoryGroup>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventSourceDuration') {
      return deserialize<_ie9apnqv.CalendarEventSourceDuration>(data['data']);
    }
    if (dataClassName == 'CalendarEventSourceMetadata') {
      return deserialize<_ic57ts5d.CalendarEventSourceMetadata>(data['data']);
    }
    if (dataClassName == 'CalendarEventSourceParticipant') {
      return deserialize<_iypom7ai.CalendarEventSourceParticipant>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventSourceRelationship') {
      return deserialize<_iksc4ly9.CalendarEventSourceRelationship>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarEventSourceText') {
      return deserialize<_iwa6orjz.CalendarEventSourceText>(data['data']);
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
    if (dataClassName == 'CalendarFreeBusyAttemptRecord') {
      return deserialize<_i9qlg9xh.CalendarFreeBusyAttemptRecord>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyCommandReceipt') {
      return deserialize<_i9q3ycvj.CalendarFreeBusyCommandReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarFreeBusyCommandRecord') {
      return deserialize<_iz5yr1s4.CalendarFreeBusyCommandRecord>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyCoverage') {
      return deserialize<_ia3n9q23.CalendarFreeBusyCoverage>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyDeliveryPage') {
      return deserialize<_iic8trbt.CalendarFreeBusyDeliveryPage>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyDeliveryRecord') {
      return deserialize<_ioj1bdx8.CalendarFreeBusyDeliveryRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarFreeBusyDeliveryView') {
      return deserialize<_i4xvuj0s.CalendarFreeBusyDeliveryView>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusyExchangeCursorState') {
      return deserialize<_ig1fjwde.CalendarFreeBusyExchangeCursorState>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarFreeBusyIngressReceipt') {
      return deserialize<_iuvx5swm.CalendarFreeBusyIngressReceipt>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarFreeBusyIngressReceiptRecord') {
      return deserialize<_i8hb71ml.CalendarFreeBusyIngressReceiptRecord>(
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
    if (dataClassName == 'CalendarFreeBusyRequestHeadRecord') {
      return deserialize<_iimxpfz2.CalendarFreeBusyRequestHeadRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarFreeBusySourceRecord') {
      return deserialize<_iorszrc2.CalendarFreeBusySourceRecord>(data['data']);
    }
    if (dataClassName == 'CalendarFreeBusySourceReferenceRecord') {
      return deserialize<_i08sch8y.CalendarFreeBusySourceReferenceRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarFreeBusyView') {
      return deserialize<_i3b615hg.CalendarFreeBusyView>(data['data']);
    }
    if (dataClassName == 'CalendarIdentityRecord') {
      return deserialize<_ibccnfmr.CalendarIdentityRecord>(data['data']);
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
    if (dataClassName == 'CalendarIncomingPublicationCursorState') {
      return deserialize<_ihr6rru8.CalendarIncomingPublicationCursorState>(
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
    if (dataClassName == 'CalendarIncomingPublicationLinkRecord') {
      return deserialize<_iba1v3yx.CalendarIncomingPublicationLinkRecord>(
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
    if (dataClassName == 'CalendarIncomingPublicationReceiptRecord') {
      return deserialize<_ijdrntd4.CalendarIncomingPublicationReceiptRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationRecord') {
      return deserialize<_ittb7kj7.CalendarIncomingPublicationRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarIncomingPublicationSourceRecord') {
      return deserialize<_ib91v9ex.CalendarIncomingPublicationSourceRecord>(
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
    if (dataClassName == 'CalendarInvitationAddIngressRecord') {
      return deserialize<_ittwh0ra.CalendarInvitationAddIngressRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationAddRecord') {
      return deserialize<_id18bqll.CalendarInvitationAddRecord>(data['data']);
    }
    if (dataClassName == 'CalendarInvitationAddView') {
      return deserialize<_ioif1psv.CalendarInvitationAddView>(data['data']);
    }
    if (dataClassName == 'CalendarInvitationAddedOriginalRecord') {
      return deserialize<_ithh9ql3.CalendarInvitationAddedOriginalRecord>(
        data['data'],
      );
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
    if (dataClassName == 'CalendarInvitationApplicationRecord') {
      return deserialize<_i29jhvb3.CalendarInvitationApplicationRecord>(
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
    if (dataClassName == 'CalendarInvitationLinkRecord') {
      return deserialize<_ibnm4ujx.CalendarInvitationLinkRecord>(data['data']);
    }
    if (dataClassName == 'CalendarInvitationOccurrenceApplicationRecord') {
      return deserialize<
        _i48y6d6c.CalendarInvitationOccurrenceApplicationRecord
      >(data['data']);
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
    if (dataClassName == 'CalendarInvitationReceiptRecord') {
      return deserialize<_i1bc5dpy.CalendarInvitationReceiptRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationRecord') {
      return deserialize<_igigle43.CalendarInvitationRecord>(data['data']);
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
    if (dataClassName == 'CalendarInvitationResponseAttemptRecord') {
      return deserialize<_i3vdxm7o.CalendarInvitationResponseAttemptRecord>(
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
    if (dataClassName == 'CalendarInvitationResponseRecord') {
      return deserialize<_iifvkijq.CalendarInvitationResponseRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationResponseRequest') {
      return deserialize<_iw3qnr12.CalendarInvitationResponseRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationResponseSelectionEvidenceRecord') {
      return deserialize<
        _i3ua2zys.CalendarInvitationResponseSelectionEvidenceRecord
      >(data['data']);
    }
    if (dataClassName == 'CalendarInvitationResponseSelectionHeadRecord') {
      return deserialize<
        _ibromdzr.CalendarInvitationResponseSelectionHeadRecord
      >(data['data']);
    }
    if (dataClassName == 'CalendarInvitationResponseSelectionSourcePinRecord') {
      return deserialize<
        _i61o1q8q.CalendarInvitationResponseSelectionSourcePinRecord
      >(data['data']);
    }
    if (dataClassName == 'CalendarInvitationResponseStateRecord') {
      return deserialize<_i5cgrgck.CalendarInvitationResponseStateRecord>(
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
    if (dataClassName == 'CalendarInvitationSourceRecord') {
      return deserialize<_i3yqoryt.CalendarInvitationSourceRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarInvitationSourceView') {
      return deserialize<_itix6re9.CalendarInvitationSourceView>(data['data']);
    }
    if (dataClassName == 'CalendarInvitationSuffixAttemptRecord') {
      return deserialize<_ipn90kwi.CalendarInvitationSuffixAttemptRecord>(
        data['data'],
      );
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
    if (dataClassName == 'CalendarInvitationSuffixResponseRecord') {
      return deserialize<_ifqmsfkk.CalendarInvitationSuffixResponseRecord>(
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
    if (dataClassName == 'CalendarOrganizerAddAttemptRecord') {
      return deserialize<_i9lhqlzl.CalendarOrganizerAddAttemptRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarOrganizerAddCommand') {
      return deserialize<_icp3yxak.CalendarOrganizerAddCommand>(data['data']);
    }
    if (dataClassName == 'CalendarOrganizerAddDeliveryRecord') {
      return deserialize<_iax2n5o0.CalendarOrganizerAddDeliveryRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarOrganizerAddReceipt') {
      return deserialize<_im1gkwhx.CalendarOrganizerAddReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarOrganizerAddRecord') {
      return deserialize<_ifujyaag.CalendarOrganizerAddRecord>(data['data']);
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
    if (dataClassName == 'CalendarRefreshAttemptRecord') {
      return deserialize<_ica3yhav.CalendarRefreshAttemptRecord>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshHint') {
      return deserialize<_ifsfk5xq.CalendarRefreshHint>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshPage') {
      return deserialize<_ij9vpzf6.CalendarRefreshPage>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshRequestRecord') {
      return deserialize<_ib719dyb.CalendarRefreshRequestRecord>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshResendCommand') {
      return deserialize<_ikhx3d3p.CalendarRefreshResendCommand>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshResendReceipt') {
      return deserialize<_ibfxx8fm.CalendarRefreshResendReceipt>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshResendRecord') {
      return deserialize<_ixv6dd3b.CalendarRefreshResendRecord>(data['data']);
    }
    if (dataClassName == 'CalendarRefreshView') {
      return deserialize<_i34hhk2q.CalendarRefreshView>(data['data']);
    }
    if (dataClassName == 'CalendarSchedulingAttemptRecord') {
      return deserialize<_i64utb1e.CalendarSchedulingAttemptRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingAttendeeResponseRecord') {
      return deserialize<_i577nx0c.CalendarSchedulingAttendeeResponseRecord>(
        data['data'],
      );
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
    if (dataClassName == 'CalendarSchedulingDeliveryRecord') {
      return deserialize<_iuidcanh.CalendarSchedulingDeliveryRecord>(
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
    if (dataClassName == 'CalendarSchedulingMeetingRecord') {
      return deserialize<_ihlqfuoo.CalendarSchedulingMeetingRecord>(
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
    if (dataClassName == 'CalendarSchedulingPublicationRecord') {
      return deserialize<_ivo2647b.CalendarSchedulingPublicationRecord>(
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
    if (dataClassName == 'CalendarSchedulingReplyBatchRecord') {
      return deserialize<_iqqo8rik.CalendarSchedulingReplyBatchRecord>(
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
    if (dataClassName == 'CalendarSchedulingReplyReceiptRecord') {
      return deserialize<_i0njii35.CalendarSchedulingReplyReceiptRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarSchedulingReplySourceRecord') {
      return deserialize<_ia855khw.CalendarSchedulingReplySourceRecord>(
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
    if (dataClassName == 'CalendarScopeRecord') {
      return deserialize<_i9mvj7kq.CalendarScopeRecord>(data['data']);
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
    if (dataClassName == 'CalendarSubjectRecord') {
      return deserialize<_i76vfrve.CalendarSubjectRecord>(data['data']);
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
    if (dataClassName == 'CalendarTaskDataRecord') {
      return deserialize<_ic8eedzw.CalendarTaskDataRecord>(data['data']);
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
    if (dataClassName == 'CalendarTaskHistoryRecord') {
      return deserialize<_i6c7wo1p.CalendarTaskHistoryRecord>(data['data']);
    }
    if (dataClassName == 'CalendarTaskImportBaseline') {
      return deserialize<_iqsm27bn.CalendarTaskImportBaseline>(data['data']);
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
    if (dataClassName == 'CalendarTaskOccurrenceRecord') {
      return deserialize<_i3t5ry4r.CalendarTaskOccurrenceRecord>(data['data']);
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
    if (dataClassName == 'CalendarTaskRecord') {
      return deserialize<_irbiaacf.CalendarTaskRecord>(data['data']);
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
    if (dataClassName == 'CalendarTaskSourceAlarm') {
      return deserialize<_i00avof0.CalendarTaskSourceAlarm>(data['data']);
    }
    if (dataClassName == 'CalendarTaskSourceAttachment') {
      return deserialize<_iuzk4pe3.CalendarTaskSourceAttachment>(data['data']);
    }
    if (dataClassName == 'CalendarTaskSourceCategoryGroup') {
      return deserialize<_iic8eifm.CalendarTaskSourceCategoryGroup>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskSourceComponent') {
      return deserialize<_ivqadd6c.CalendarTaskSourceComponent>(data['data']);
    }
    if (dataClassName == 'CalendarTaskSourceDuration') {
      return deserialize<_im8khkr9.CalendarTaskSourceDuration>(data['data']);
    }
    if (dataClassName == 'CalendarTaskSourceMetadata') {
      return deserialize<_i76q6myt.CalendarTaskSourceMetadata>(data['data']);
    }
    if (dataClassName == 'CalendarTaskSourceParticipant') {
      return deserialize<_iw6fme2j.CalendarTaskSourceParticipant>(data['data']);
    }
    if (dataClassName == 'CalendarTaskSourceRelationship') {
      return deserialize<_izyrs4yl.CalendarTaskSourceRelationship>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarTaskSourceState') {
      return deserialize<_it1pm24a.CalendarTaskSourceState>(data['data']);
    }
    if (dataClassName == 'CalendarTaskSourceText') {
      return deserialize<_i9mnuab5.CalendarTaskSourceText>(data['data']);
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
    if (dataClassName == 'CalendarTimezoneActivationRecord') {
      return deserialize<_ik4sx8xu.CalendarTimezoneActivationRecord>(
        data['data'],
      );
    }
    if (dataClassName == 'CalendarView') {
      return deserialize<_ivspd2q7.CalendarView>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_notifications.')) {
      return _ik9lwgjh.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(24),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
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
          ? _is.SerializationManager.toEncodableForProtocol(wrapped)
          : _is.SerializationManager.toEncodable(wrapped);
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
        } on _is.DeserializationClassNameNotFoundException catch (_) {}
      }
    }
    return deserializeByClassName(value);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _ik9lwgjh.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ipt2851n.CalendarAlarmActionRecord:
        return _ipt2851n.CalendarAlarmActionRecord.t;
      case _ihgh57kq.CalendarAlarmFiringRecord:
        return _ihgh57kq.CalendarAlarmFiringRecord.t;
      case _iid4j1lu.CalendarAlarmPlanRecord:
        return _iid4j1lu.CalendarAlarmPlanRecord.t;
      case _iralscit.CalendarAlarmRecord:
        return _iralscit.CalendarAlarmRecord.t;
      case _ic8925x9.CalendarAttendeeCounterAttemptRecord:
        return _ic8925x9.CalendarAttendeeCounterAttemptRecord.t;
      case _i3v7zr0g.CalendarAttendeeCounterDeclineRecord:
        return _i3v7zr0g.CalendarAttendeeCounterDeclineRecord.t;
      case _ifejc2d8.CalendarAttendeeCounterRecord:
        return _ifejc2d8.CalendarAttendeeCounterRecord.t;
      case _iqhys38p.CalendarAttendeeRefreshAttemptRecord:
        return _iqhys38p.CalendarAttendeeRefreshAttemptRecord.t;
      case _ivcrs9wl.CalendarAttendeeRefreshRecord:
        return _ivcrs9wl.CalendarAttendeeRefreshRecord.t;
      case _ie9je6js.CalendarAvailabilityDataRecord:
        return _ie9je6js.CalendarAvailabilityDataRecord.t;
      case _inwzhb5r.CalendarAvailabilityRecord:
        return _inwzhb5r.CalendarAvailabilityRecord.t;
      case _ij7j48w5.CalendarCounterAttemptRecord:
        return _ij7j48w5.CalendarCounterAttemptRecord.t;
      case _itcxbr5a.CalendarCounterDeclineRecord:
        return _itcxbr5a.CalendarCounterDeclineRecord.t;
      case _if22iqdc.CalendarCounterIngressRecord:
        return _if22iqdc.CalendarCounterIngressRecord.t;
      case _i4tpvr8h.CalendarCounterProposalRecord:
        return _i4tpvr8h.CalendarCounterProposalRecord.t;
      case _iptr9vfe.CalendarCursorRecord:
        return _iptr9vfe.CalendarCursorRecord.t;
      case _ix6i00tg.CalendarDataRecord:
        return _ix6i00tg.CalendarDataRecord.t;
      case _i23wc83s.CalendarEventDataRecord:
        return _i23wc83s.CalendarEventDataRecord.t;
      case _ilvoe14z.CalendarEventRecord:
        return _ilvoe14z.CalendarEventRecord.t;
      case _i9qlg9xh.CalendarFreeBusyAttemptRecord:
        return _i9qlg9xh.CalendarFreeBusyAttemptRecord.t;
      case _iz5yr1s4.CalendarFreeBusyCommandRecord:
        return _iz5yr1s4.CalendarFreeBusyCommandRecord.t;
      case _ioj1bdx8.CalendarFreeBusyDeliveryRecord:
        return _ioj1bdx8.CalendarFreeBusyDeliveryRecord.t;
      case _i8hb71ml.CalendarFreeBusyIngressReceiptRecord:
        return _i8hb71ml.CalendarFreeBusyIngressReceiptRecord.t;
      case _iimxpfz2.CalendarFreeBusyRequestHeadRecord:
        return _iimxpfz2.CalendarFreeBusyRequestHeadRecord.t;
      case _iorszrc2.CalendarFreeBusySourceRecord:
        return _iorszrc2.CalendarFreeBusySourceRecord.t;
      case _i08sch8y.CalendarFreeBusySourceReferenceRecord:
        return _i08sch8y.CalendarFreeBusySourceReferenceRecord.t;
      case _ibccnfmr.CalendarIdentityRecord:
        return _ibccnfmr.CalendarIdentityRecord.t;
      case _iba1v3yx.CalendarIncomingPublicationLinkRecord:
        return _iba1v3yx.CalendarIncomingPublicationLinkRecord.t;
      case _ijdrntd4.CalendarIncomingPublicationReceiptRecord:
        return _ijdrntd4.CalendarIncomingPublicationReceiptRecord.t;
      case _ittb7kj7.CalendarIncomingPublicationRecord:
        return _ittb7kj7.CalendarIncomingPublicationRecord.t;
      case _ib91v9ex.CalendarIncomingPublicationSourceRecord:
        return _ib91v9ex.CalendarIncomingPublicationSourceRecord.t;
      case _ittwh0ra.CalendarInvitationAddIngressRecord:
        return _ittwh0ra.CalendarInvitationAddIngressRecord.t;
      case _id18bqll.CalendarInvitationAddRecord:
        return _id18bqll.CalendarInvitationAddRecord.t;
      case _ithh9ql3.CalendarInvitationAddedOriginalRecord:
        return _ithh9ql3.CalendarInvitationAddedOriginalRecord.t;
      case _i29jhvb3.CalendarInvitationApplicationRecord:
        return _i29jhvb3.CalendarInvitationApplicationRecord.t;
      case _ibnm4ujx.CalendarInvitationLinkRecord:
        return _ibnm4ujx.CalendarInvitationLinkRecord.t;
      case _i48y6d6c.CalendarInvitationOccurrenceApplicationRecord:
        return _i48y6d6c.CalendarInvitationOccurrenceApplicationRecord.t;
      case _i1bc5dpy.CalendarInvitationReceiptRecord:
        return _i1bc5dpy.CalendarInvitationReceiptRecord.t;
      case _igigle43.CalendarInvitationRecord:
        return _igigle43.CalendarInvitationRecord.t;
      case _i3vdxm7o.CalendarInvitationResponseAttemptRecord:
        return _i3vdxm7o.CalendarInvitationResponseAttemptRecord.t;
      case _iifvkijq.CalendarInvitationResponseRecord:
        return _iifvkijq.CalendarInvitationResponseRecord.t;
      case _i3ua2zys.CalendarInvitationResponseSelectionEvidenceRecord:
        return _i3ua2zys.CalendarInvitationResponseSelectionEvidenceRecord.t;
      case _ibromdzr.CalendarInvitationResponseSelectionHeadRecord:
        return _ibromdzr.CalendarInvitationResponseSelectionHeadRecord.t;
      case _i61o1q8q.CalendarInvitationResponseSelectionSourcePinRecord:
        return _i61o1q8q.CalendarInvitationResponseSelectionSourcePinRecord.t;
      case _i5cgrgck.CalendarInvitationResponseStateRecord:
        return _i5cgrgck.CalendarInvitationResponseStateRecord.t;
      case _i3yqoryt.CalendarInvitationSourceRecord:
        return _i3yqoryt.CalendarInvitationSourceRecord.t;
      case _ipn90kwi.CalendarInvitationSuffixAttemptRecord:
        return _ipn90kwi.CalendarInvitationSuffixAttemptRecord.t;
      case _ifqmsfkk.CalendarInvitationSuffixResponseRecord:
        return _ifqmsfkk.CalendarInvitationSuffixResponseRecord.t;
      case _i9lhqlzl.CalendarOrganizerAddAttemptRecord:
        return _i9lhqlzl.CalendarOrganizerAddAttemptRecord.t;
      case _iax2n5o0.CalendarOrganizerAddDeliveryRecord:
        return _iax2n5o0.CalendarOrganizerAddDeliveryRecord.t;
      case _ifujyaag.CalendarOrganizerAddRecord:
        return _ifujyaag.CalendarOrganizerAddRecord.t;
      case _ica3yhav.CalendarRefreshAttemptRecord:
        return _ica3yhav.CalendarRefreshAttemptRecord.t;
      case _ib719dyb.CalendarRefreshRequestRecord:
        return _ib719dyb.CalendarRefreshRequestRecord.t;
      case _ixv6dd3b.CalendarRefreshResendRecord:
        return _ixv6dd3b.CalendarRefreshResendRecord.t;
      case _i64utb1e.CalendarSchedulingAttemptRecord:
        return _i64utb1e.CalendarSchedulingAttemptRecord.t;
      case _i577nx0c.CalendarSchedulingAttendeeResponseRecord:
        return _i577nx0c.CalendarSchedulingAttendeeResponseRecord.t;
      case _iuidcanh.CalendarSchedulingDeliveryRecord:
        return _iuidcanh.CalendarSchedulingDeliveryRecord.t;
      case _ihlqfuoo.CalendarSchedulingMeetingRecord:
        return _ihlqfuoo.CalendarSchedulingMeetingRecord.t;
      case _ivo2647b.CalendarSchedulingPublicationRecord:
        return _ivo2647b.CalendarSchedulingPublicationRecord.t;
      case _iqqo8rik.CalendarSchedulingReplyBatchRecord:
        return _iqqo8rik.CalendarSchedulingReplyBatchRecord.t;
      case _i0njii35.CalendarSchedulingReplyReceiptRecord:
        return _i0njii35.CalendarSchedulingReplyReceiptRecord.t;
      case _ia855khw.CalendarSchedulingReplySourceRecord:
        return _ia855khw.CalendarSchedulingReplySourceRecord.t;
      case _i9mvj7kq.CalendarScopeRecord:
        return _i9mvj7kq.CalendarScopeRecord.t;
      case _i76vfrve.CalendarSubjectRecord:
        return _i76vfrve.CalendarSubjectRecord.t;
      case _ic8eedzw.CalendarTaskDataRecord:
        return _ic8eedzw.CalendarTaskDataRecord.t;
      case _i6c7wo1p.CalendarTaskHistoryRecord:
        return _i6c7wo1p.CalendarTaskHistoryRecord.t;
      case _i3t5ry4r.CalendarTaskOccurrenceRecord:
        return _i3t5ry4r.CalendarTaskOccurrenceRecord.t;
      case _irbiaacf.CalendarTaskRecord:
        return _irbiaacf.CalendarTaskRecord.t;
      case _ik4sx8xu.CalendarTimezoneActivationRecord:
        return _ik4sx8xu.CalendarTimezoneActivationRecord.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _ik9lwgjh.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

"""Verify task and availability timezone inventories in an isolated database."""

from base64 import b64encode
from concurrent.futures import ThreadPoolExecutor
from copy import deepcopy
from hashlib import sha256
import json
from uuid import uuid4

from timezone_activation_smoke import BASELINE, ROOT, SERVER, sql
from timezone_event_inventory_smoke import proof_cli
from timezone_scope_capture_smoke import (
    ACTIVATION, CAPTURE, INVENTORY, PREPARATION, SCOPES, lose_session,
)


WORK = "public.serverpod_calendar_timezone_source_work"
CURSORS = "public.serverpod_calendar_timezone_source_checkpoint"
SCAN = "public.serverpod_calendar_capture_timezone_sources"
CALENDARS = "public.serverpod_calendar_scan_timezone_calendars"
EVENTS = "public.serverpod_calendar_capture_timezone_events"
READ = "public.serverpod_calendar_read_timezone_task_inputs"
RECORD_RULE = "public.serverpod_calendar_record_timezone_availability_results"
AVAILABILITY_HORIZON = "public.serverpod_calendar_timezone_availability_horizon"
RECORD_AVAILABILITY_HORIZON = "public.serverpod_calendar_record_timezone_availability_horizon"
COMBINED_COVERAGE = "public.serverpod_calendar_timezone_combined_coverage"
READ_COMBINED = "public.serverpod_calendar_read_timezone_combined_coverage"
RECORD_COMBINED = "public.serverpod_calendar_record_timezone_combined_coverage"
RETAINED_EVIDENCE = "public.serverpod_calendar_timezone_retained_source_evidence"
RECORD_RETAINED = "public.serverpod_calendar_record_timezone_retained_source"
CALENDAR_AVAILABILITY = "public.serverpod_calendar_timezone_calendar_availability"
RECORD_CALENDAR_AVAILABILITY = "public.serverpod_calendar_record_timezone_calendar_availability"
GEOMETRY = "public.serverpod_calendar_timezone_availability_geometry"
TASK_HORIZON = "public.serverpod_calendar_timezone_recurring_task_horizon"
RECORD_TASK_HORIZON = "public.serverpod_calendar_record_timezone_recurring_task_horizon"
TASK_MEMBERSHIP = "public.serverpod_calendar_timezone_task_membership"
RECORD_TASK_ORIGINALS = "public.serverpod_calendar_record_timezone_task_original_results"
READ_TASK_ORIGINALS = "public.serverpod_calendar_read_timezone_task_originals"
READ_RULE = "public.serverpod_calendar_read_timezone_availability_inputs"
RECORD = "public.serverpod_calendar_record_timezone_task_results"
TIMING = "public.serverpod_calendar_timezone_task_timing"
ABORT = "public.serverpod_calendar_abort_timezone_preparation"


def verify(database):
    timezone = json.loads((ROOT / "toolchain.json").read_text(encoding="utf-8"))["timezone"]
    upgrade = str(uuid4())
    report = json.dumps({
        "current": {"iana": timezone["iana"], "sha256": timezone["tzfSha256"]},
        "candidate": {"iana": "2026f", "sha256": timezone["tzfSha256"]},
        "profile": timezone["profile"],
        "utcPadding": timezone["utcPadding"],
        "availabilityZoneImpact": {"Etc/UTC": ["unchanged"]},
    })
    calendar = "10000000-0000-4000-8000-000000000001"
    other = "10000000-0000-4000-8000-000000000002"

    def page(family, size=1):
        return f"SELECT * FROM {SCAN}('{upgrade}', 1, 10, '{family}', {size});"

    def task_inputs(kind, cursor="NULL"):
        return f"SELECT {READ}('{upgrade}', 1, 10, '{kind}', {cursor}, 1);"

    def rule_inputs(cursor=None, horizon=False):
        after = "NULL" if cursor is None else f"'{cursor}'"
        mode = ", true" if horizon else ""
        return f"SELECT {READ_RULE}('{upgrade}', 1, 10, {after}{mode});"

    sql(database, f"""
        UPDATE {ACTIVATION} SET mode = 'maintenance';
        INSERT INTO {SCOPES} (id, "scopeKey", revision)
        VALUES (10, 'synthetic-source-inventory', 9), (20, 'synthetic-other', 1);
        INSERT INTO public.serverpod_calendar_identity (id, "scopeKey", revision)
        VALUES ('{calendar}', 'synthetic-source-inventory', 1), ('{other}', 'synthetic-other', 1);
        INSERT INTO public.serverpod_calendar_data
            ("calendarId", "displayName", "availabilityZoneId", "noRuleFallback",
             "createdAt", "updatedAt")
        VALUES ('{calendar}', 'Synthetic calendar', 'Etc/UTC', 'free', now(), now());
        INSERT INTO public.serverpod_calendar_event (id, "calendarId", revision)
        VALUES ('50000000-0000-4000-8000-000000000001', '{calendar}', 1);
        INSERT INTO public.serverpod_calendar_event_data
            ("eventId", "calendarId", "protocolUid", "uidDigest", content, "createdAt", "updatedAt")
        VALUES ('50000000-0000-4000-8000-000000000001', '{calendar}', 'synthetic-booking',
            repeat('e', 64), '{{"summary":"Private booking text","status":"tentative","timing":{{
                "kind":"utc","start":{{"year":2030,"month":1,"day":4,"hour":9}},
                "duration":{{"hours":1}}
            }}}}', now(), now());
        INSERT INTO public.serverpod_calendar_task (id, "calendarId", revision, "deletedAt")
        SELECT ('20000000-0000-4000-8000-00000000000' || n)::uuid,
            CASE WHEN n = 4 THEN '{other}'::uuid ELSE '{calendar}'::uuid END,
            n, CASE WHEN n = 5 THEN now() END FROM generate_series(1,9) AS n;
        INSERT INTO public.serverpod_calendar_task_data
            ("taskId", "calendarId", "protocolUid", "uidDigest", "protocolVersion", content,
             progress, assignees, "createdAt", "updatedAt", "importBaseline")
        SELECT ('20000000-0000-4000-8000-00000000000' || n)::uuid,
            '{calendar}', 'synthetic-task-' || n, repeat('b', 64), '{{}}',
            json_build_object('summary', 'Only on the source row',
                'timing', CASE n
                    WHEN 2 THEN '{{"kind":"zoned","zoneId":"Europe/Stockholm",
                        "due":{{"year":2030,"month":1,"day":3,"hour":9}}}}'::json
                    WHEN 7 THEN '{{"kind":"date","start":{{"year":2030,"month":1,"day":3}},
                        "duration":{{"days":2}}}}'::json
                    ELSE json_build_object('kind', kind) END),
            '{{}}', '[]', now(), now(), CASE WHEN n = 2 THEN '{{}}'::json END
        FROM (VALUES (1, 'date'), (2, 'zoned'), (3, 'zoned'), (6, 'utc'), (7, 'date'), (8, 'zoned'), (9, 'utc')) AS typed(n, kind);
        INSERT INTO public.serverpod_calendar_task_history
            ("taskId", "originalKey", "originalStart", revision, action, before, after, "recordedAt")
        VALUES ('20000000-0000-4000-8000-000000000001', 'synthetic-original', '{{}}',
            1, 'complete', '{{}}', '{{}}', now());
        INSERT INTO public.serverpod_calendar_availability (id, "calendarId", revision)
        SELECT ('30000000-0000-4000-8000-00000000000' || n)::uuid,
            CASE WHEN n = 3 THEN '{other}'::uuid ELSE '{calendar}'::uuid END,
            n FROM generate_series(1,4) AS n;
        INSERT INTO public.serverpod_calendar_availability_data
            ("availabilityId", "calendarId", "protocolUid", "uidDigest", content,
             "timingOverrides", "importBaseline", "createdAt", "updatedAt")
        VALUES ('30000000-0000-4000-8000-000000000001', '{calendar}', 'synthetic-rule',
            repeat('c', 64), '{{"summary":"Private rule text","openings":[{{
                "uid":"40000000-0000-4000-8000-000000000001",
                "summary":"Private opening text",
                "timing":{{"kind":"utc","start":{{"year":2030,"month":1,"day":3}},
                    "duration":{{"hours":1}}}},
                "recurrence":{{"rule":"Synthetic recurrence input"}}
            }}]}}', '[{{}}]', '{{}}', now(), now());
        INSERT INTO public.serverpod_calendar_availability_data
            ("availabilityId", "calendarId", "protocolUid", "uidDigest", content,
             "createdAt", "updatedAt")
        SELECT '30000000-0000-4000-8000-000000000004', '{calendar}', 'synthetic-many-openings',
            repeat('d', 64), jsonb_build_object('openings', jsonb_agg(jsonb_build_object(
                'uid', '40000000-0000-4000-8000-' || lpad(n::text, 12, '0'),
                'timing', '{{"kind":"utc","start":{{"year":2030,"month":1,"day":3}},
                    "duration":{{"hours":1}}}}'::jsonb
            ) ORDER BY n)), now(), now()
        FROM generate_series(1,128) AS n;
        SELECT * FROM {CAPTURE}('{upgrade}', 1, '{timezone["iana"]}',
            '{timezone["tzfSha256"]}', {timezone["profile"]}, '2026f',
            '{timezone["tzfSha256"]}', 2);
    """)
    source_preflight = f"""
        SELECT * FROM public.serverpod_calendar_preflight_timezone_source_proofs(
            '{upgrade}', 1, 1, '{timezone["iana"]}', '{timezone["tzfSha256"]}', {timezone["profile"]},
            '2026f', '{timezone["tzfSha256"]}', {timezone["profile"]});
    """
    sql(database, source_preflight, expected_error="requires complete event, task and availability inventories")
    completed_source_pages = f"""
        UPDATE {INVENTORY} SET event_scan_complete = true WHERE upgrade_id = '{upgrade}';
        INSERT INTO {CURSORS} (upgrade_id, scope_id, family, inventory_complete)
        SELECT '{upgrade}', scope.id, family.name, true
        FROM {SCOPES} AS scope CROSS JOIN (VALUES ('task'), ('availability')) AS family(name);
    """
    empty_preflight = sql(database, f"BEGIN; {completed_source_pages} {source_preflight} ROLLBACK;").splitlines()
    assert empty_preflight[-2] == "0|{}"

    preflight_event = "50000000-0000-4000-8000-000000000001"
    preflight_work = "public.serverpod_calendar_timezone_event_work"
    recapture_event = f"""
        {completed_source_pages}
        UPDATE public.serverpod_calendar_event_data SET content = jsonb_set(content::jsonb, '{{timing}}',
            '{{"kind":"zoned","zoneId":"Europe/Stockholm",
                "start":{{"year":2030,"month":1,"day":4,"hour":9}},"duration":{{"hours":1}}}}')::json
        WHERE "eventId" = '{preflight_event}';
        INSERT INTO {preflight_work} (upgrade_id, scope_id, event_id, event_revision, required_proofs)
        VALUES ('{upgrade}', 10, '{preflight_event}', 1, ARRAY['zonedGeometry']);
    """
    event_proof_page = f"""
        SELECT public.serverpod_calendar_read_timezone_geometry_inputs('{upgrade}', 1, 10, 'zoned');
    """
    event_page = json.loads(sql(database,
        f"BEGIN; {recapture_event} {event_proof_page} ROLLBACK;").splitlines()[-2])
    event_projection = proof_cli(event_page)
    assert event_projection.returncode == 0, event_projection.stderr
    staged_event_geometry = f"""
        SELECT public.serverpod_calendar_record_timezone_geometry_results('{upgrade}', 1, 10, 'zoned', NULL, 64,
            $proof${event_projection.stdout}$proof$);
    """
    sql(database, f"BEGIN; {recapture_event} {source_preflight} ROLLBACK;",
        expected_error="requires a current supported source proof")
    carried_event_geometry = sql(database, f"""
        BEGIN; {recapture_event} {staged_event_geometry} {source_preflight} ROLLBACK;
    """).splitlines()
    assert carried_event_geometry[-2] == "1|{}"
    sql(database, f"""
        BEGIN; {recapture_event} {staged_event_geometry}
        UPDATE public.serverpod_calendar_event_data SET content =
            jsonb_set(content::jsonb, '{{timing,start,hour}}', '10')::json WHERE "eventId" = '{preflight_event}';
        {source_preflight} ROLLBACK;
    """, expected_error="requires a current supported source proof")
    changed_geometry = sql(database, f"""
        BEGIN; {recapture_event} {staged_event_geometry}
        UPDATE public.serverpod_calendar_timezone_event_geometry SET outcome = 'changed'
        WHERE upgrade_id = '{upgrade}' AND event_id = '{preflight_event}';
        {source_preflight} ROLLBACK;
    """).splitlines()
    assert changed_geometry[-2] == "1|{10}"
    sql(database, f"""
        BEGIN; {recapture_event}
        UPDATE {preflight_work} SET required_proofs = ARRAY['invalidTiming']
        WHERE upgrade_id = '{upgrade}' AND event_id = '{preflight_event}';
        {source_preflight} ROLLBACK;
    """, expected_error="has unresolved source inventory blockers")

    history_task = "20000000-0000-4000-8000-000000000008"

    def identity(day):
        return {"kind": "zoned", "zoneId": "Europe/Stockholm",
                "start": {"year": 2030, "month": 1, "day": day, "hour": 9}}

    recurrence = {
        "rule": {
            "frequency": "daily", "count": 6, "byDay": [], "byMonthDay": [],
            "byYearDay": [], "byWeekNo": [], "byMonth": [], "byHour": [],
            "byMinute": [], "bySetPosition": [],
        },
        "inclusions": [], "exclusions": [],
    }
    key = json.dumps(["zoned", "Europe/Stockholm", 2030, 1, 4, 9, 0, 0, 0],
                     separators=(",", ":"))
    sql(database, f"""
        UPDATE public.serverpod_calendar_task_data
        SET content = (content::jsonb || $content${json.dumps({
            "timing": identity(3), "recurrence": recurrence,
        })}$content$::jsonb)::json, "cancelledFrom" = $cutoff${json.dumps(identity(5))}$cutoff$::json
        WHERE "taskId" = '{history_task}';
        INSERT INTO public.serverpod_calendar_task_occurrence
            ("taskId", "originalKey", "originalStart", progress)
        VALUES ('{history_task}', $key${key}$key$, $source${json.dumps(identity(4))}$source$,
            '{{"private":"Private task progress"}}');
        INSERT INTO public.serverpod_calendar_task_history
            ("taskId", "originalKey", "originalStart", revision, action, before, after, "recordedAt")
        SELECT '{history_task}', $key${key}$key$, $source${json.dumps(identity(4))}$source$,
            n, 'complete', '{{}}', '{{"private":"Private task history"}}', now()
        FROM generate_series(1,2) AS n;
    """)
    date_task = "20000000-0000-4000-8000-000000000001"
    date_original = {"kind": "date", "start": {"year": 2030, "month": 1, "day": 4}}
    date_key = json.dumps(["date", None, 2030, 1, 4, 0, 0, 0, 0], separators=(",", ":"))
    sql(database, f"""
        UPDATE public.serverpod_calendar_task_data
        SET content = (content::jsonb || $date${json.dumps({
            "timing": {"kind": "date", "start": {"year": 2030, "month": 1, "day": 3},
                       "duration": {"days": 1}}, "recurrence": recurrence,
        })}$date$::jsonb)::json
        WHERE "taskId" = '{date_task}';
        UPDATE public.serverpod_calendar_task_history
        SET "originalKey" = $key${date_key}$key$, "originalStart" = $date${json.dumps(date_original)}$date$
        WHERE "taskId" = '{date_task}';
        INSERT INTO public.serverpod_calendar_task_occurrence
            ("taskId", "originalKey", "originalStart", "futureTiming", progress)
        VALUES ('{date_task}', $key${date_key}$key$, $date${json.dumps(date_original)}$date$,
            $future${json.dumps({**date_original, "duration": {"days": 2}})}$future$,
            '{{"private":"Private DATE task progress"}}');
    """)
    utc_task = "20000000-0000-4000-8000-000000000009"
    sql(database, f"""
        UPDATE public.serverpod_calendar_task_data
        SET content = (content::jsonb || $utc${json.dumps({
            "timing": {"kind": "utc", "start": {"year": 2030, "month": 1, "day": 3},
                       "due": {"year": 2030, "month": 1, "day": 4}},
            "recurrence": recurrence,
        })}$utc$::jsonb)::json
        WHERE "taskId" = '{utc_task}';
    """)
    date_task_read = f"SELECT {READ_TASK_ORIGINALS}('{upgrade}', 1, 10, NULL, true);"
    history_read = f"SELECT {READ_TASK_ORIGINALS}('{upgrade}', 1, 10);"
    sql(database, page("task"), expected_error="requires a completed event inventory")
    delivery_checkpoint = "public.serverpod_calendar_capture_timezone_delivery_inventory"
    checkpoint_table = "public.serverpod_calendar_timezone_delivery_checkpoint"
    delivery_work = "public.serverpod_calendar_timezone_delivery_work"

    def capture_delivery(family, revision=0, size=2):
        return f"SELECT * FROM {delivery_checkpoint}('{upgrade}', 1, 10, '{family}', {revision}, {size});"

    sql(database, capture_delivery("freeBusy"), expected_error="requires completed source inventories")
    delivery_inventory = "public.serverpod_calendar_read_timezone_delivery_inventory"

    def delivery_page(family, after="NULL", size=64, generation=1):
        return f"SELECT {delivery_inventory}('{upgrade}', {generation}, 10, '{family}', {after}, {size});"

    sql(database, delivery_page("freeBusy", generation=2), expected_error="matching closed activation gate")
    sql(database, delivery_page("freeBusy", size=65), expected_error="Invalid timezone delivery inventory parameters")
    delivery_prefix = "60000000-0000-4000-8000-00000000000"
    commands = "serverpod_calendar_fb_command"
    deliveries = "serverpod_calendar_fb_delivery"
    sql(database, f'''
        INSERT INTO public.{commands} (id, "scopeKey", "ownerKey", "commandId", "criteriaDigest",
            method, action, stamp, payload, "payloadDigest", "byteCount", generation, receipt, "createdAt", "expiresAt")
        SELECT ('61000000-0000-4000-8000-00000000000' || n)::uuid, scope,
            'Synthetic private owner', gen_random_uuid(), repeat('a',64), 'request', 'request',
            now(), 'Synthetic private wire', encode(sha256(convert_to('Synthetic private wire', 'UTF8')), 'hex'),
            22, 1, 'Synthetic private receipt', now(), now()
        FROM (VALUES (1, 'synthetic-source-inventory'), (2, 'synthetic-other')) AS inputs(n, scope);
        INSERT INTO public.{deliveries} (id, "scopeKey", "ownerKey", "commandId",
            "recipientAddress", "routeRef", generation, state, "attemptCount", "nextAttemptAt",
            "leaseUntil", "createdAt", "expiresAt", "terminalAt", "providerReceipt")
        SELECT ('{delivery_prefix}' || n)::uuid, scope, 'Synthetic private owner',
            ('61000000-0000-4000-8000-00000000000' || command)::uuid,
            'hidden@example.invalid', 'Synthetic private route', 1, state, attempts, now(),
            CASE WHEN n = 2 THEN now() - interval '1 minute' END, now(), now() + interval '1 day',
            CASE WHEN n IN (3, 5) THEN now() END, CASE WHEN n = 3 THEN 'Synthetic receipt' END
        FROM (VALUES
            (1, 'synthetic-source-inventory', 1, 'queued', 0),
            (2, 'synthetic-source-inventory', 1, 'submitting', 1),
            (3, 'synthetic-source-inventory', 1, 'accepted', 1),
            (4, 'synthetic-source-inventory', 1, 'unknown-private-state', 0),
            (5, 'synthetic-source-inventory', 1, 'uncertain', 1),
            (6, 'synthetic-source-inventory', 1, 'unavailable', 1),
            (7, 'synthetic-other', 2, 'queued', 0)
        ) AS inputs(n, scope, command, state, attempts);
    ''')
    page_json = sql(database, delivery_page("freeBusy", size=2))
    first = json.loads(page_json)
    assert first["nextAfter"] == delivery_prefix + "2"
    assert first["scopeRevision"] == 9 and first["afterDelivery"] is None
    assert [row["classification"] for row in first["items"]] == [
        "pendingRequiresProof", "claimRequiresReview",
    ]
    assert [row["hasClaim"] for row in first["items"]] == [False, True]
    assert all(len(row["inputDigest"]) == 64 for row in first["items"])
    assert "private" not in page_json.lower() and "hidden@example.invalid" not in page_json
    assert json.loads(sql(database, delivery_page("freeBusy", size=2))) == first
    rest = json.loads(sql(database, delivery_page("freeBusy", f"'{first['nextAfter']}'")))
    assert rest["nextAfter"] is None and len(rest["items"]) == 4
    assert [row["classification"] for row in rest["items"]] == [
        "terminal", "unknownState", "claimRequiresReview", "claimRequiresReview",
    ]
    assert rest["items"][0]["hasReceipt"] is True and rest["items"][1]["state"] is None
    assert rest["items"][-1]["state"] == "unavailable" and rest["items"][-1]["terminalAt"] is None
    sql(database, delivery_page("alarmFiring", f"'{first['nextAfter']}'"),
        expected_error="does not belong to this family and scope")
    sql(database, delivery_page("freeBusy", f"'{delivery_prefix}7'"),
        expected_error="does not belong to this family and scope")
    assert json.loads(sql(database, delivery_page("alarmFiring")))["items"] == []

    sql(database, f"SELECT * FROM {CALENDARS}('{upgrade}', 1, 10, $proof${report}$proof$);")
    assert sql(database, f"SELECT * FROM {EVENTS}('{upgrade}', 1, 10);") == "1|f"
    assert sql(database, f"SELECT * FROM {EVENTS}('{upgrade}', 1, 10);") == "1|t"
    sql(database, task_inputs("zoned"), expected_error="requires a completed task inventory")
    sql(database, history_read, expected_error="requires a completed task inventory")
    sql(database, rule_inputs(), expected_error="requires a completed availability inventory")
    sql(database, page("worker"), expected_error="Invalid timezone source inventory parameters")
    sql(database, f"UPDATE {INVENTORY} SET source_scanned = 65535 WHERE scope_id = 20;")
    sql(database, page("task"), expected_error="exceeded the shared row limit")
    sql(database, f"UPDATE {INVENTORY} SET source_scanned = 0 WHERE scope_id = 20;")
    lose_session(database, page("task"), committed=False, function_name=SCAN)
    assert sql(database, f"SELECT count(*) FROM {CURSORS};") == "0"
    assert sql(database, f"SELECT count(*) FROM {WORK};") == "0"
    lose_session(database, page("task"), committed=True, function_name=SCAN)
    assert sql(database, f"SELECT scanned FROM {CURSORS} WHERE family = 'task';") == "1"
    assert sql(database, page("availability", 4)) == "3|f"
    assert sql(database, page("task", 7)) == "7|f"
    assert sql(database, page("task")) == "7|t"
    assert sql(database, page("availability")) == "3|t"
    assert sql(database, page("availability")) == "3|t"
    assert sql(database, f"SELECT source_scanned FROM {INVENTORY} WHERE scope_id = 10;") == "10"
    assert sql(database, f"""
        SELECT family, source_revision, array_to_string(required_proofs, ',')
        FROM {WORK} ORDER BY family, source_id;
    """) == (
        "availability|1|availabilityGeometry,openingOverrides,retainedSource\n"
        "availability|2|missingAvailabilityData\n"
        "availability|4|availabilityGeometry\n"
        "task|1|dateTaskTiming,taskRecurrenceOrHistory\n"
        "task|2|zonedTaskTiming,retainedSource\n"
        "task|3|zonedTaskTiming\n"
        "task|7|dateTaskTiming\n"
        "task|8|zonedTaskTiming,taskRecurrenceOrHistory\n"
        "task|9|utcTaskHorizon,taskRecurrenceOrHistory"
    )
    rules = json.loads(sql(database, rule_inputs()))
    rule_id = "30000000-0000-4000-8000-000000000001"
    assert rules["nextAfter"] == rule_id
    assert rules["scopeRevision"] == 9
    assert rules["candidate"]["iana"] == "2026f"
    [rule] = rules["items"]
    assert rule["ruleId"] == rule_id and rule["ruleRevision"] == 1
    assert len(rule["inputDigest"]) == 64
    geometry = json.loads(rule["geometryJson"])
    assert geometry["hasOverrides"] is True
    assert geometry["openings"] == [{
        "uid": "40000000-0000-4000-8000-000000000001",
        "timing": {"kind": "utc", "start": {"year": 2030, "month": 1, "day": 3},
                   "duration": {"hours": 1}},
        "hasRecurrence": True,
    }]
    assert "Private" not in rule["geometryJson"]
    next_rules = json.loads(sql(database, rule_inputs(rule_id)))
    assert next_rules["nextAfter"] is None
    [many_rule] = next_rules["items"]
    assert many_rule["ruleRevision"] == 4
    many_openings = json.loads(many_rule["geometryJson"])["openings"]
    assert len(many_openings) == 128 and all(not item["hasRecurrence"] for item in many_openings)
    calendar_read = f"SELECT {READ_RULE}('{upgrade}', 1, 10, NULL, true, '{calendar}');"
    missing_page = json.loads(sql(database, calendar_read))
    missing_input = json.loads(missing_page["calendarInputJson"])
    assert missing_input["rules"] == [] and missing_input["inputBlocker"] == "unavailableRule"
    missing_report = proof_cli(missing_page, mode="--calendar-availability")
    assert missing_report.returncode == 0, missing_report.stderr
    assert json.loads(missing_report.stdout)["reason"] == "unavailableRule"
    sql(database, f"SELECT {READ_RULE}('{upgrade}', 1, 10, NULL, true, '{other}');",
        expected_error="calendar cannot be read in this scope")

    # Temporarily give the calendar exactly two readable definitions.
    calendar_rule = {
        "priority": 1, "closedKind": "busy", "summary": "Private rule text",
        "validFrom": {"kind": "utc", "start": {"year": 2030, "month": 1, "day": 3}},
        "validUntil": {"kind": "utc", "start": {"year": 2030, "month": 1, "day": 4}},
        "openings": [],
    }
    two_rules = f'''
        UPDATE public.serverpod_calendar_availability SET "deletedAt" = now()
        WHERE id = '30000000-0000-4000-8000-000000000002';
        UPDATE public.serverpod_calendar_availability_data
        SET content = $calendar_rule${json.dumps(calendar_rule)}$calendar_rule$::json,
            "timingOverrides" = NULL
        WHERE "availabilityId" = '{rule_id}';
        UPDATE public.serverpod_calendar_availability_data
        SET content = jsonb_build_object(
            'openings', jsonb_build_array(content::jsonb->'openings'->0),
            'validFrom', $rule${json.dumps(calendar_rule["validFrom"])}$rule$::jsonb,
            'validUntil', $rule${json.dumps(calendar_rule["validUntil"])}$rule$::jsonb
        )::json
        WHERE "availabilityId" = '{many_rule["ruleId"]}';
    '''
    calendar_page = json.loads(sql(database, f'''
        BEGIN;
        {two_rules}
        {calendar_read}
        ROLLBACK;
    ''').splitlines()[-2])
    coverage_input = json.loads(calendar_page["calendarInputJson"])
    assert coverage_input["calendarId"] == calendar and len(coverage_input["rules"]) == 2
    assert coverage_input["rules"][0]["priority"] == 1
    assert "Private rule text" not in calendar_page["calendarInputJson"]
    coverage_report = proof_cli(calendar_page, mode="--calendar-availability")
    assert coverage_report.returncode == 0, coverage_report.stderr
    coverage = json.loads(coverage_report.stdout)
    assert coverage["outcome"] == "unchanged"
    assert coverage["partition"]["current"] == coverage["partition"]["candidate"]
    assert coverage["partition"]["current"]["intervals"] == 3
    assert coverage["inputDigest"] == calendar_page["inputDigest"]
    def submit_calendar(report):
        return f"""SELECT * FROM {RECORD_CALENDAR_AVAILABILITY}(
            '{upgrade}', 1, 10, '{calendar}', $coverage${json.dumps(report)}$coverage$);"""

    calendar_stmt = submit_calendar(coverage)
    positive = sql(database, f"BEGIN; {two_rules} {calendar_stmt} {calendar_stmt} ROLLBACK;")
    assert positive.splitlines()[-3:-1] == ["1", "0"]
    bad_outcome = deepcopy(coverage)
    bad_outcome["outcome"] = "changed"
    sql(database, f"BEGIN; {two_rules} {submit_calendar(bad_outcome)} ROLLBACK;",
        expected_error="Inconsistent calendar availability outcome")
    sql(database, calendar_stmt, expected_error="does not match the current page")
    missing_stmt = submit_calendar(json.loads(missing_report.stdout))
    lose_session(database, missing_stmt, committed=False, function_name=RECORD_CALENDAR_AVAILABILITY)
    assert sql(database, f"SELECT count(*) FROM {CALENDAR_AVAILABILITY};") == "0"
    lose_session(database, missing_stmt, committed=True, function_name=RECORD_CALENDAR_AVAILABILITY)
    assert sql(database, missing_stmt) == "0"

    combined_read = f"SELECT {READ_COMBINED}('{upgrade}', 1, 10, '{calendar}');"
    blocked_pair = json.loads(sql(database, combined_read))
    blocked_result = proof_cli(blocked_pair, mode="--calendar-coverage")
    assert blocked_result.returncode == 0, blocked_result.stderr
    combined_blocker = json.loads(blocked_result.stdout)
    assert combined_blocker["blockedFamily"] == "availability"
    assert combined_blocker["reason"] == "unavailableRule" and "partition" not in combined_blocker
    paired = json.loads(sql(database, f"BEGIN; {two_rules} {combined_read} ROLLBACK;").splitlines()[-2])
    assert "Private" not in paired["bookings"]["calendarInputJson"]
    assert "Private" not in paired["availability"]["calendarInputJson"]
    result = proof_cli(paired, mode="--calendar-coverage")
    assert result.returncode == 0, result.stderr
    combined = json.loads(result.stdout)
    assert combined["bookingInputDigest"] == paired["bookings"]["inputDigest"]
    assert combined["availabilityInputDigest"] == paired["availability"]["inputDigest"]
    assert combined["partition"]["current"] == combined["partition"]["candidate"]
    assert combined["partition"]["current"]["intervals"] == 5
    assert combined["changedBookingEvents"] == [] and combined["outcome"] == "unchanged"
    def submit_combined(report):
        return f'''
            SELECT * FROM {RECORD_COMBINED}(
                '{upgrade}', 1, 10, '{calendar}', $coverage${json.dumps(report)}$coverage$
            );
        '''

    statement = submit_combined(combined)
    result = sql(database, f"BEGIN; {two_rules} {statement} {statement} ROLLBACK;")
    assert result.splitlines()[-3:-1] == ["1", "0"]
    bad_combined = deepcopy(combined)
    bad_combined["partition"]["current"]["intervals"] = 30260
    sql(database, f"BEGIN; {two_rules} {submit_combined(bad_combined)} ROLLBACK;",
        expected_error="exceeds its interval limit")
    sql(database, statement, expected_error="does not match the current page")
    mismatched = deepcopy(paired)
    mismatched["bookings"]["scopeRevision"] += 1
    result = proof_cli(mismatched, mode="--calendar-coverage")
    assert result.returncode != 0 and "do not share one captured identity" in result.stderr
    blocked_stmt = submit_combined(combined_blocker)
    lose_session(database, blocked_stmt, committed=False, function_name=RECORD_COMBINED)
    assert sql(database, f"SELECT count(*) FROM {COMBINED_COVERAGE};") == "0"
    lose_session(database, blocked_stmt, committed=True, function_name=RECORD_COMBINED)
    assert sql(database, blocked_stmt) == "0"


    reset_coverage = f"DELETE FROM {COMBINED_COVERAGE} WHERE upgrade_id = '{upgrade}';"
    overlap_result = proof_cli(paired["bookings"], mode="--calendar-booking-overlaps")
    assert overlap_result.returncode == 0, overlap_result.stderr
    overlap_report = json.loads(overlap_result.stdout)
    assert overlap_report["outcome"] == "unchanged"
    overlap_stmt = f"""
        SELECT public.serverpod_calendar_record_timezone_booking_overlap(
            '{upgrade}', 1, 10, '{calendar}', $overlap${json.dumps(overlap_report)}$overlap$);
    """
    review_read = f"SELECT public.serverpod_calendar_read_timezone_booking_review('{upgrade}', 1, 10, '{calendar}');"
    sql(database, f"BEGIN; {reset_coverage} {two_rules} {statement} {review_read} ROLLBACK;",
        expected_error="requires both coverage and overlap evidence")
    unchanged_review = json.loads(sql(database,
        f"BEGIN; {reset_coverage} {two_rules} {statement} {overlap_stmt} {review_read} ROLLBACK;").splitlines()[-2])
    assert unchanged_review["changed"] is False
    [fixture_booking] = json.loads(paired["bookings"]["calendarInputJson"])["events"]
    changed_occupancy = dict(combined, changedBookingEvents=[fixture_booking["eventId"]])
    changed_setup = f"{reset_coverage} {two_rules} {submit_combined(changed_occupancy)} {overlap_stmt}"
    changed_review = json.loads(sql(database, f"BEGIN; {changed_setup} {review_read} ROLLBACK;").splitlines()[-2])
    assert changed_review["changed"] is True
    assert changed_review["reviewDigest"] != unchanged_review["reviewDigest"]
    assert changed_review["overlapReportDigest"] == unchanged_review["overlapReportDigest"]

    review_recorder = "public.serverpod_calendar_record_timezone_booking_review"

    def record_review(digest=changed_review["reviewDigest"], group_size=1, approved=True, audit="test-review"):
        return f"""
            SELECT * FROM {review_recorder}('{upgrade}', 1, 10, '{calendar}', '{digest}',
                repeat('a',64), repeat('b',64), {group_size}, {str(approved).lower()}, '{audit}');
        """

    recorded = sql(database, f"BEGIN; {changed_setup} {record_review()} {record_review()} ROLLBACK;")
    assert recorded.splitlines()[-3:-1] == ["1", "0"]
    sql(database, f"BEGIN; {changed_setup} {record_review(group_size=2)} ROLLBACK;",
        expected_error="requires group-wide evidence")
    sql(database, f"BEGIN; {changed_setup} {record_review(digest=unchanged_review['reviewDigest'])} ROLLBACK;",
        expected_error="does not match changed evidence")
    sql(database, f"BEGIN; {changed_setup} {record_review(approved=False)} {record_review()} ROLLBACK;",
        expected_error="conflicts with the recorded decision")

    def booking_preflight(context=None):
        return f"""
            SELECT * FROM public.serverpod_calendar_preflight_timezone_booking_review(
                '{upgrade}', 1, 1, '{timezone["iana"]}', '{timezone["tzfSha256"]}', {timezone["profile"]},
                '2026f', '{timezone["tzfSha256"]}', {timezone["profile"]}, $ctx${json.dumps(context or {})}$ctx$
            );
        """

    scan_other = f"""
        UPDATE public.serverpod_calendar_identity SET "deletedAt" = now() WHERE id = '{other}';
        SELECT * FROM {CALENDARS}('{upgrade}', 1, 20, $proof${report}$proof$);
    """
    context = {calendar: {"groupingDigest": "a" * 64, "policyDigest": "b" * 64, "groupSize": 1}}
    activation_review = booking_preflight(context)
    sql(database, f"BEGIN; {changed_setup} {scan_other} {activation_review} ROLLBACK;",
        expected_error="requires a current affirmative host decision")
    sql(database, f"BEGIN; {changed_setup} {scan_other} {record_review(approved=False)} {activation_review} ROLLBACK;",
        expected_error="requires a current affirmative host decision")
    success = sql(database, f"BEGIN; {changed_setup} {scan_other} {record_review()} {activation_review} ROLLBACK;")
    assert success.splitlines()[-2] == "1|{10}"
    unknown_host = booking_preflight()
    stale_policy = booking_preflight({calendar: dict(context[calendar], policyDigest="c" * 64)})
    stale_group = booking_preflight({calendar: dict(context[calendar], groupSize=2)})
    for rejected_context in [unknown_host, stale_policy, stale_group]:
        sql(database, f"BEGIN; {changed_setup} {scan_other} {record_review()} {rejected_context} ROLLBACK;",
            expected_error="host policy or grouping changed")
    sql(database, f"BEGIN; {changed_setup} {record_review()} {activation_review} ROLLBACK;",
        expected_error="requires a completed calendar inventory")
    unchanged_setup = f"{reset_coverage} {two_rules} {statement} {overlap_stmt}"
    unchanged_result = sql(database, f"BEGIN; {unchanged_setup} {scan_other} {booking_preflight()} ROLLBACK;")
    assert unchanged_result.splitlines()[-2] == "0|{}"
    sql(database, f"BEGIN; {unchanged_setup} {scan_other} {activation_review} ROLLBACK;",
        expected_error="context contains unreviewed calendars")

    group_source = f"""
        {changed_setup}
        INSERT INTO public.serverpod_calendar_data (
            "calendarId", "displayName", "availabilityZoneId", "noRuleFallback", "createdAt", "updatedAt"
        ) VALUES ('{other}', 'Synthetic second resource calendar', 'Etc/UTC', 'free', '2020-01-01', '2020-01-01');
        UPDATE public.serverpod_calendar_availability SET "deletedAt" = '2020-01-01' WHERE "calendarId" = '{other}';
        INSERT INTO public.serverpod_calendar_event (id, "calendarId", revision)
        VALUES ('50000000-0000-4000-8000-000000000022', '{other}', 1);
        INSERT INTO public.serverpod_calendar_event_data (
            "eventId", "calendarId", "protocolUid", "uidDigest", content, "createdAt", "updatedAt"
        ) SELECT '50000000-0000-4000-8000-000000000022', '{other}', 'synthetic-group-peer',
            repeat('f',64), content, '2020-01-01', '2020-01-01'
        FROM public.serverpod_calendar_event_data WHERE "eventId" = '{fixture_booking["eventId"]}';
        SELECT * FROM {CALENDARS}('{upgrade}', 1, 20, $proof${report}$proof$);
        SELECT * FROM {EVENTS}('{upgrade}', 1, 20);
        SELECT * FROM {EVENTS}('{upgrade}', 1, 20);
        SELECT * FROM {SCAN}('{upgrade}', 1, 20, 'availability');
        SELECT * FROM {SCAN}('{upgrade}', 1, 20, 'availability');
    """
    group_peer = json.loads(sql(database, f"""
        BEGIN; {group_source}
        SELECT {READ_COMBINED}('{upgrade}', 1, 20, '{other}');
        ROLLBACK;
    """).splitlines()[-2])
    peer_coverage = proof_cli(group_peer, mode="--calendar-coverage")
    peer_overlap = proof_cli(group_peer["bookings"], mode="--calendar-booking-overlaps")
    assert peer_coverage.returncode == peer_overlap.returncode == 0, (peer_coverage.stderr, peer_overlap.stderr)
    assert json.loads(peer_coverage.stdout)["outcome"] == "unchanged"
    group_setup = group_source + f"""
        SELECT {RECORD_COMBINED}('{upgrade}', 1, 20, '{other}', $peer${peer_coverage.stdout}$peer$);
        SELECT public.serverpod_calendar_record_timezone_booking_overlap(
            '{upgrade}', 1, 20, '{other}', $peer${peer_overlap.stdout}$peer$);
    """
    group_reader = "public.serverpod_calendar_read_timezone_booking_group"
    group_recorder = "public.serverpod_calendar_record_timezone_booking_group"
    group_table = "public.serverpod_calendar_timezone_booking_group_review"
    membership = [{"scopeId": 10, "calendarId": calendar}, {"scopeId": 20, "calendarId": other}]
    frozen_policy = "b" * 64
    grouping_key = "a" * 64

    def group_arguments(members=membership, policy=frozen_policy):
        return f"""
            '{upgrade}', 1, 1, '{timezone["iana"]}', '{timezone["tzfSha256"]}', {timezone["profile"]},
            '2026f', '{timezone["tzfSha256"]}', {timezone["profile"]},
            '{grouping_key}', '{policy}', $members${json.dumps(members)}$members$
        """

    group_capture = json.loads(sql(database,
        f"BEGIN; {group_setup} SELECT {group_reader}({group_arguments()}); ROLLBACK;").splitlines()[-2])
    assert "private" not in group_capture["groupInputJson"].lower()
    group_projection = proof_cli(group_capture, mode="--resource-booking-overlaps")
    assert group_projection.returncode == 0, group_projection.stderr
    group_report = json.loads(group_projection.stdout)
    assert group_report["outcome"] == "unchanged" and group_report["currentSummary"]["pairs"] == 1
    assert group_report["changedCalendars"] == []
    sql(database, f"BEGIN; {group_setup} SELECT {group_reader}({group_arguments(membership[:1])}); ROLLBACK;",
        expected_error="Invalid timezone booking group size")
    sql(database, f"BEGIN; {group_setup} SELECT {group_reader}({group_arguments([membership[0], membership[0]])}); ROLLBACK;",
        expected_error="Duplicate timezone booking group calendar")

    def record_group(proof=group_report, approved=True):
        return f"""
            SELECT * FROM {group_recorder}({group_arguments()},
                $group${json.dumps(proof)}$group$, {str(approved).lower()}, 'test-group-review');
        """

    def group_preflight(groups=None, policy=frozen_policy):
        current = {calendar: {"groupingDigest": grouping_key, "policyDigest": frozen_policy, "groupSize": 2}}
        if groups is None:
            groups = {grouping_key: {"policyDigest": policy, "members": membership}}
        return booking_preflight(current).replace(
            "$ctx$\n", f"$ctx$, $groups${json.dumps(groups)}$groups$\n")

    sql(database, f"BEGIN; {group_setup} {group_preflight()} ROLLBACK;",
        expected_error="requires a current affirmative group decision")
    sql(database, f"BEGIN; {group_setup} {record_group(approved=False)} {group_preflight()} ROLLBACK;",
        expected_error="requires a current affirmative group decision")
    sql(database, f"BEGIN; {group_setup} {record_group()} {group_preflight(policy='e' * 64)} ROLLBACK;",
        expected_error="requires a current affirmative group decision")
    sql(database, f"BEGIN; {group_setup} {record_group()} {group_preflight(groups={})} ROLLBACK;",
        expected_error="requires exact staged group coverage")
    approved_group = sql(database,
        f"BEGIN; {group_setup} {record_group()} {record_group()} {group_preflight()} ROLLBACK;").splitlines()
    assert approved_group[-4:-1] == ["1", "0", "1|{10}"]
    changed_group = dict(group_report, outcome="changed", changedCalendars=[calendar, other],
                         candidateSummary=dict(group_report["candidateSummary"], digest="e" * 64))
    changed_group_plan = sql(database,
        f"BEGIN; {group_setup} {record_group(changed_group)} {group_preflight()} ROLLBACK;").splitlines()
    assert changed_group_plan[-2] == "1|{10,20}"
    assert sql(database, f"""
        BEGIN; {group_setup} {record_group()}
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM {group_table};
        ROLLBACK;
    """).splitlines()[-2] == "0"


    review_table = "public.serverpod_calendar_timezone_booking_review"
    lose_session(database, changed_setup + record_review(), committed=False, function_name=review_recorder)
    assert sql(database, f"SELECT count(*) FROM {review_table};") == "0"
    assert sql(database, f"""
        BEGIN; {changed_setup} {record_review()}
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM {review_table};
        SELECT count(*) FROM public.serverpod_calendar_timezone_booking_overlap;
        ROLLBACK;
    """).splitlines()[-3:-1] == ["0", "0"]

    retained_status = f"SELECT * FROM public.serverpod_calendar_timezone_retained_source_status('{upgrade}', 1, 10);"
    assert sql(database, retained_status) == "availability|1|0|0|1\nevent|0|0|0|0\ntask|1|0|0|1"
    retained_read = f"SELECT public.serverpod_calendar_read_timezone_retained_source('{upgrade}', 1, 10, 'availability', '{rule_id}');"
    synthetic_baseline = {"profile": "obsolete", "canonicalValue": "Synthetic private baseline"}
    retained_page = json.loads(sql(database, f'''
        BEGIN;
        {two_rules}
        UPDATE public.serverpod_calendar_availability_data
        SET "importBaseline" = $baseline${json.dumps(synthetic_baseline)}$baseline$::json
        WHERE "availabilityId" = '{rule_id}';
        {retained_read}
        ROLLBACK;
    ''').splitlines()[-2])
    result = proof_cli(retained_page, retained_source=True)
    assert result.returncode == 0, result.stderr
    retained = json.loads(result.stdout)
    assert retained["outcome"] == "blocked" and retained["reason"] == "baselineProfileMismatch"
    assert retained["inputDigest"] == retained_page["inputDigest"]
    assert retained["sourceId"] == rule_id and retained["sourceRevision"] == 1
    assert "Synthetic private baseline" not in result.stdout and "Private rule text" not in result.stdout
    malformed_page = json.loads(sql(database,
        f"BEGIN; {two_rules} {retained_read} ROLLBACK;").splitlines()[-2])
    result = proof_cli(malformed_page, retained_source=True)
    assert result.returncode == 0, result.stderr
    malformed = json.loads(result.stdout)
    assert malformed["reason"] == "invalidRetainedSource"
    assert malformed["inputDigest"] == malformed_page["inputDigest"]
    stale_capture = deepcopy(retained_page)
    stale_capture["snapshotJson"] += " "
    result = proof_cli(stale_capture, retained_source=True)
    assert result.returncode != 0 and not result.stdout
    sql(database, retained_read.replace(rule_id, many_rule["ruleId"]),
        expected_error="does not belong to the retained source inventory")
    stale_row = f"UPDATE public.serverpod_calendar_availability SET revision = 99 WHERE id = '{rule_id}';"
    sql(database, f"BEGIN; {stale_row} {retained_read} ROLLBACK;",
        expected_error="revision changed or could not be read")

    def submit_retained(value):
        return f'''
            SELECT * FROM {RECORD_RETAINED}(
                '{upgrade}', 1, 10, 'availability', '{rule_id}', $retained${json.dumps(value)}$retained$
            );
        '''

    # Build the simplest canonical availability baseline with no openings.
    clean_content = {"closedKind": "unavailable", "comments": [], "openings": [], "priority": 0}
    clean_protocol = {"openings": [], "stamp": "2030-01-03T00:00:00.000Z"}
    canonical = json.dumps({
        "content": clean_content, "edits": [], "protocol": clean_protocol, "uid": "synthetic-rule",
    }, sort_keys=True, separators=(",", ":"))
    clean_baseline = {
        "profile": f"availability-source-v1/iana-{timezone['iana']}/timezone-0.11.2/bounded-1970-2100/profile-2",
        "canonicalValue": canonical,
    }
    clean_setup = f'''
        UPDATE public.serverpod_calendar_availability_data
        SET content = $data${json.dumps(clean_content)}$data$::json,
            "timingOverrides" = NULL,
            "protocolState" = $protocol${json.dumps(clean_protocol)}$protocol$::json,
            "importBaseline" = $baseline${json.dumps(clean_baseline)}$baseline$::json
        WHERE "availabilityId" = '{rule_id}';
    '''
    clean_page = json.loads(sql(database,
        f"BEGIN; {clean_setup} {retained_read} ROLLBACK;").splitlines()[-2])
    result = proof_cli(clean_page, retained_source=True)
    assert result.returncode == 0, result.stderr
    equivalent = json.loads(result.stdout)
    assert equivalent["outcome"] == "equivalent", equivalent
    assert equivalent["baselineDigest"] == sha256(canonical.encode()).hexdigest()
    assert canonical not in result.stdout
    good_retained = submit_retained(equivalent)
    saves = sql(database, f"BEGIN; {clean_setup} {good_retained} {good_retained} ROLLBACK;")
    assert saves.splitlines()[-3:-1] == ["1", "0"]
    bad_evidence = deepcopy(equivalent)
    bad_evidence["baselineDigest"] = "0" * 64
    sql(database, f"BEGIN; {clean_setup} {submit_retained(bad_evidence)} ROLLBACK;",
        expected_error="baseline digest does not match")
    bad_evidence = {**equivalent, "snapshotJson": "Synthetic private text"}
    sql(database, f"BEGIN; {clean_setup} {submit_retained(bad_evidence)} ROLLBACK;",
        expected_error="Unexpected fields in retained source evidence")
    sql(database, good_retained, expected_error="does not match the current capture")


    # Exercise the installed build as candidate using the same bytes and
    # swapped release labels. The candidate must parse the unchanged value
    # under its own profile, while reporting the captured old profile.
    candidate_page = deepcopy(clean_page)
    candidate_page["currentArtifact"], candidate_page["candidateArtifact"] = (
        candidate_page["candidateArtifact"], candidate_page["currentArtifact"])
    candidate_snapshot = json.loads(candidate_page["snapshotJson"])
    candidate_snapshot["row"]["importBaseline"]["profile"] = clean_baseline["profile"].replace(
        f"/iana-{timezone['iana']}/", "/iana-2026f/")
    candidate_page["snapshotJson"] = json.dumps(candidate_snapshot)
    candidate_page["inputDigest"] = sha256(candidate_page["snapshotJson"].encode()).hexdigest()
    candidate_result = proof_cli(
        candidate_page, retained_source=True, mode="--candidate", swap_artifact_labels=True)
    assert candidate_result.returncode == 0, candidate_result.stderr
    checked_baseline = json.loads(candidate_result.stdout)
    assert checked_baseline["outcome"] == "equivalent", checked_baseline
    assert checked_baseline["validatedArtifact"] == "candidate"
    assert checked_baseline["baselineProfile"] == candidate_snapshot["row"]["importBaseline"]["profile"]
    assert checked_baseline["candidateBaselineProfile"] == clean_baseline["profile"]
    assert checked_baseline["baselineDigest"] == equivalent["baselineDigest"]
    wrong_candidate = proof_cli(clean_page, retained_source=True, mode="--candidate")
    assert wrong_candidate.returncode != 0

    # Synthetic candidate report binds the original direction for SQL admission.
    stage_report = {
        **equivalent, "validatedArtifact": "candidate",
        "candidateBaselineProfile": checked_baseline["baselineProfile"],
    }
    stage_table = "public.serverpod_calendar_timezone_baseline_stage"

    def stage_baselines(*reports):
        return f"SELECT * FROM public.serverpod_calendar_stage_timezone_baselines('{upgrade}', 1, 10, $stages${json.dumps(reports)}$stages$);"

    stage_stmt = stage_baselines(stage_report)
    sql(database, f"BEGIN; {clean_setup} {stage_stmt} ROLLBACK;",
        expected_error="requires matching equivalent retained evidence")
    sql(database, f"BEGIN; {clean_setup} {good_retained} {stage_baselines(equivalent)} ROLLBACK;",
        expected_error="requires matching candidate evidence")
    sql(database, stage_baselines(stage_report, stage_report), expected_error="Invalid timezone baseline staging page")
    sql(database, f"BEGIN; {clean_setup} {good_retained} {stale_row} {stage_stmt} ROLLBACK;",
        expected_error="revision changed or could not be read")
    staged = sql(database, f'''
        BEGIN; {clean_setup} {good_retained} {stage_stmt} {stage_stmt}
        SELECT old_profile, new_profile, rewrite_bytes = octet_length(data."importBaseline"::text),
            (data."importBaseline"->>'profile') = old_profile
        FROM {stage_table}
        JOIN public.serverpod_calendar_availability_data AS data ON data."availabilityId" = source_id;
        ROLLBACK;
    ''').splitlines()
    assert staged[-4:-2] == ["1", "1"]
    assert staged[-2] == f"{clean_baseline['profile']}|{stage_report['candidateBaselineProfile']}|t|t"

    same_release = {**stage_report, "candidateArtifact": {"iana": timezone["iana"], "sha256": "a" * 64},
                    "candidateBaselineProfile": clean_baseline["profile"]}
    same_release_result = sql(database, f'''
        BEGIN; {clean_setup}
        UPDATE {ACTIVATION} SET "candidateIanaRelease" = '{timezone["iana"]}',
            "candidateArtifactDigest" = repeat('a',64) WHERE id = 1;
        {submit_retained({key: value for key, value in same_release.items()
                           if key not in {"validatedArtifact", "candidateBaselineProfile"}})}
        {stage_baselines(same_release)}
        SELECT rewrite_bytes, baseline_bytes > 0 FROM {stage_table};
        ROLLBACK;
    ''')
    assert same_release_result.splitlines()[-2] == "0|t"


    def fill_staging_budget(row_count, bytes_per_row):
        return f'''
            INSERT INTO {RETAINED_EVIDENCE} (
                upgrade_id, scope_id, family, source_id, source_revision, input_digest,
                baseline_profile, baseline_digest, outcome
            )
            SELECT '{upgrade}', 10, 'event', gen_random_uuid(), 1, decode(repeat('a',64),'hex'),
                'old', decode(repeat('b',64),'hex'), 'equivalent'
            FROM generate_series(1, {row_count});
            INSERT INTO {stage_table} (
                upgrade_id, scope_id, family, source_id, scope_revision, source_revision,
                input_digest, baseline_digest, old_profile, new_profile, baseline_bytes
            )
            SELECT upgrade_id, scope_id, family, source_id, 9, source_revision,
                input_digest, baseline_digest, 'old', 'new', {bytes_per_row}
            FROM {RETAINED_EVIDENCE} WHERE family = 'event';
        '''

    for row_count, bytes_per_row in [(256, 1), (1, 33554432)]:
        filled = fill_staging_budget(row_count, bytes_per_row)
        sql(database, f"BEGIN; {clean_setup} {good_retained} {filled} {stage_stmt} ROLLBACK;",
            expected_error="exceeds the upgrade budget")
    assert sql(database, f"SELECT count(*) FROM {stage_table};") == "0"

    staged_abort = sql(database, f'''
        BEGIN; {clean_setup} {good_retained} {stage_stmt}
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM {stage_table};
        ROLLBACK;
    ''')
    assert staged_abort.splitlines()[-2] == "0"


    stage_status = f"SELECT * FROM public.serverpod_calendar_timezone_baseline_stage_status('{upgrade}', 1, 10);"
    assert sql(database, stage_status) == "2|0|0|2|0|0|f"
    partly_staged = sql(database,
        f"BEGIN; {clean_setup} {good_retained} {stage_stmt} {stage_status} ROLLBACK;").splitlines()[-2]
    totals = partly_staged.split("|")
    assert totals[:5] == ["2", "1", "0", "1", "1"] and int(totals[5]) > 0 and totals[6] == "f"

    # This fixture scope has one additional retained task requirement.
    # Drop that requirement within this transaction to exercise full coverage.
    only_one_required = f'''
        UPDATE public.serverpod_calendar_timezone_source_work
        SET required_proofs = array_remove(required_proofs, 'retainedSource')
        WHERE upgrade_id = '{upgrade}' AND scope_id = 10 AND family = 'task';
    '''
    complete = sql(database,
        f"BEGIN; {clean_setup} {good_retained} {stage_stmt} {only_one_required} {stage_status} ROLLBACK;")
    assert complete.splitlines()[-2] == f"1|1|0|0|1|{totals[5]}|t"
    sql(database, f'''
        BEGIN; {clean_setup} {good_retained} {stage_stmt}
        UPDATE public.serverpod_calendar_availability_data
        SET "importBaseline" = ("importBaseline"::text || ' ')::json WHERE "availabilityId" = '{rule_id}';
        {stage_status} ROLLBACK;
    ''', expected_error="staging byte count changed")
    sql(database, f"BEGIN; {clean_setup} {good_retained} {stage_stmt} {stale_row} {stage_status} ROLLBACK;",
        expected_error="revision changed or could not be read")

    baseline_preflight = f"""
        SELECT * FROM public.serverpod_calendar_preflight_timezone_baseline_activation(
            '{upgrade}', 1, 1, '{timezone["iana"]}', '{timezone["tzfSha256"]}', {timezone["profile"]},
            '2026f', '{timezone["tzfSha256"]}', {timezone["profile"]}
        );
    """
    sql(database, baseline_preflight, expected_error="requires complete staging for every scope")
    sql(database, f"BEGIN; {clean_setup} {good_retained} {stage_stmt} {only_one_required} {baseline_preflight} ROLLBACK;",
        expected_error="requires completed source inventories")
    scan_empty_scope = f"""
        SELECT * FROM {CALENDARS}('{upgrade}', 1, 20, $proof${report}$proof$);
        SELECT * FROM {EVENTS}('{upgrade}', 1, 20);
        SELECT * FROM {EVENTS}('{upgrade}', 1, 20);
        SELECT * FROM {SCAN}('{upgrade}', 1, 20, 'task');
        SELECT * FROM {SCAN}('{upgrade}', 1, 20, 'availability');
        SELECT * FROM {SCAN}('{upgrade}', 1, 20, 'task');
        SELECT * FROM {SCAN}('{upgrade}', 1, 20, 'availability');
    """
    rendered_bytes = f"""
        SELECT octet_length(jsonb_set(data."importBaseline"::jsonb, '{{profile}}',
            to_jsonb(stage.new_profile), false)::text)
        FROM public.serverpod_calendar_availability_data AS data
        JOIN {stage_table} AS stage ON stage.source_id = data."availabilityId"
        WHERE stage.upgrade_id = '{upgrade}';
    """
    activation_totals = sql(database, f"""
        BEGIN; {clean_setup} {good_retained} {stage_stmt} {only_one_required} {scan_empty_scope}
        {baseline_preflight} {rendered_bytes} ROLLBACK;
    """).splitlines()
    assert activation_totals[-3] == f"1|1|{activation_totals[-2]}"
    baseline_writer = "public.serverpod_calendar_apply_timezone_baselines"
    baseline_setup = clean_setup + good_retained + stage_stmt + only_one_required + scan_empty_scope
    exact_baseline_plan = activation_totals[-2]
    baseline_row = f"""
        SELECT to_jsonb(data) - 'importBaseline', data."importBaseline"::jsonb
        FROM public.serverpod_calendar_availability_data AS data
        JOIN {stage_table} AS stage ON stage.source_id = data."availabilityId"
        WHERE stage.upgrade_id = '{upgrade}';
    """
    exact_baseline = sql(database, f"""
        BEGIN; {baseline_setup} {baseline_row}
        SELECT {baseline_writer}('{upgrade}', 1, 1, {exact_baseline_plan});
        {baseline_row} ROLLBACK;
    """).splitlines()
    assert exact_baseline[-3] == "{10}"
    old_values = [json.loads(part) for part in exact_baseline[-4].split("|", 1)]
    new_values = [json.loads(part) for part in exact_baseline[-2].split("|", 1)]
    assert old_values[0] == new_values[0]
    assert new_values[1] == dict(old_values[1], profile=stage_report["candidateBaselineProfile"])
    failed_baseline = sql(database, f"""
        BEGIN; {baseline_setup}
        DO $rollback$
        BEGIN
            BEGIN
                PERFORM {baseline_writer}('{upgrade}', 1, 1, {exact_baseline_plan} + 1);
                RAISE EXCEPTION 'Fixture expected baseline plan mismatch';
            EXCEPTION WHEN raise_exception THEN
                IF SQLERRM <> 'Timezone baseline writes did not match their activation plan' THEN RAISE; END IF;
            END;
        END;
        $rollback$;
        {baseline_row} ROLLBACK;
    """).splitlines()
    assert failed_baseline[-2] == exact_baseline[-4]
    sql(database, f"""
        BEGIN; {clean_setup} {good_retained} {stage_stmt} {only_one_required}
        UPDATE {SCOPES} SET revision = revision + 1 WHERE id = 20;
        {baseline_preflight} ROLLBACK;
    """, expected_error="scope set or revision changed")

    current_retained = json.loads(sql(database, retained_read))
    blocked_source = proof_cli(current_retained, retained_source=True)
    assert blocked_source.returncode == 0, blocked_source.stderr
    blocked_report = json.loads(blocked_source.stdout)
    assert blocked_report["outcome"] == "blocked"
    retained_stmt = submit_retained(blocked_report)
    lose_session(database, retained_stmt, committed=False, function_name=RECORD_RETAINED)
    assert sql(database, f"SELECT count(*) FROM {RETAINED_EVIDENCE};") == "0"
    lose_session(database, retained_stmt, committed=True, function_name=RECORD_RETAINED)
    assert sql(database, retained_stmt) == "0"
    assert sql(database, f"SELECT outcome || '|' || reason FROM {RETAINED_EVIDENCE};") == (
        "blocked|" + blocked_report["reason"]
    )
    assert sql(database, retained_status) == "availability|1|0|1|0\nevent|0|0|0|0\ntask|1|0|0|1"
    different_reason = {**blocked_report, "reason": "baselineLimit"}
    sql(database, submit_retained(different_reason), expected_error="conflicts with its recorded result")

    sql(database, f"BEGIN; UPDATE {INVENTORY} SET calendar_scanned = 65535 WHERE scope_id = 20;"
        f" {capture_delivery('freeBusy')} ROLLBACK;", expected_error="exceeded the shared row limit")
    assert sql(database, f"SELECT count(*) FROM {checkpoint_table};") == "0"
    initial_delivery_page = capture_delivery("freeBusy")
    lose_session(database, initial_delivery_page, committed=False, function_name=delivery_checkpoint)
    assert sql(database, f"SELECT count(*) FROM {delivery_work};") == "0"
    assert sql(database, f"SELECT count(*) FROM {checkpoint_table};") == "0"
    lose_session(database, initial_delivery_page, committed=True, function_name=delivery_checkpoint)
    assert sql(database, initial_delivery_page) == "1|2|2|f"
    sql(database, capture_delivery("freeBusy", size=3), expected_error="retry changed the page size")
    next_delivery_page = capture_delivery("freeBusy", revision=1)
    with ThreadPoolExecutor(max_workers=2) as pool:
        results = list(pool.map(lambda _: sql(database, next_delivery_page), range(2)))
    assert results == ["2|4|3|f", "2|4|3|f"]
    sql(database, initial_delivery_page, expected_error="checkpoint revision does not match")
    assert sql(database, capture_delivery("freeBusy", revision=2)) == "3|6|5|t"
    assert sql(database, capture_delivery("freeBusy", revision=3)) == "3|6|5|t"
    alarm_firing = "64000000-0000-4000-8000-000000000001"
    alarm_id = "64000000-0000-4000-8000-000000000002"
    alarm_setup = f'''
        INSERT INTO public.serverpod_calendar_alarm
            (id, "scopeKey", "calendarId", "parentKind", "parentId", "recipientNamespace", "recipientKey",
             revision, armed, generation, definition, "createdAt", "updatedAt")
        VALUES ('{alarm_id}', 'synthetic-source-inventory', '{calendar}', 'event',
            '50000000-0000-4000-8000-000000000001', 'synthetic-private-namespace', 'synthetic-private-recipient',
            1, true, 2, '{{"relativeDuration":{{"sign":-1,"minutes":10}},"anchor":"start"}}', now(), now());
        INSERT INTO public.serverpod_calendar_alarm_plan
            (id, "alarmId", "scopeKey", generation, "timingDigest", status, dirty, "nextScanAt")
        VALUES ('64000000-0000-4000-8000-000000000003', '{alarm_id}', 'synthetic-source-inventory',
            2, repeat('a',64), 'ready', false, now());
        INSERT INTO public.serverpod_calendar_alarm_firing
            (id, "alarmId", generation, "originalKey", kind, "repeatOrdinal", "dueAt", "expiresAt",
             "nextAttemptAt", "createdAt", "updatedAt")
        VALUES ('{alarm_firing}', '{alarm_id}', 2, 'synthetic-private-original', 'automatic', 0,
            '2030-01-04 08:50:00', '2030-01-04 09:00:00', '2030-01-04 08:50:00', now(), now());
    '''
    alarm_read = f'''
        SELECT public.serverpod_calendar_read_timezone_alarm_firing_evidence(
            '{upgrade}', 1, 10, '{alarm_firing}'
        );
    '''
    alarm_checkpoint = capture_delivery("alarmFiring")

    def alarm_evidence(extra="", before_checkpoint=""):
        result = sql(database,
            f"BEGIN; {alarm_setup} {before_checkpoint} {alarm_checkpoint} {extra} {alarm_read} ROLLBACK;")
        assert "synthetic-private" not in result
        return json.loads(result.splitlines()[-2])

    sql(database, f"BEGIN; {alarm_setup} {alarm_read} ROLLBACK;",
        expected_error="requires captured unresolved work in a completed inventory")
    alarm_report = alarm_evidence()
    assert alarm_report["timingRequirement"] == "relativeTriggerProofRequired"
    assert alarm_report["transportRequirement"] == "noLocalHandoffEvidence" and alarm_report["siblingCount"] == 0
    assert len(alarm_report["firingInputDigest"]) == len(alarm_report["planInputDigest"]) == 64
    old_accepted = f'''
        INSERT INTO public.serverpod_calendar_alarm_firing
            ("alarmId", generation, "originalKey", kind, "repeatOrdinal", "dueAt", "expiresAt",
             state, "acceptedAt", "terminalAt", "nextAttemptAt", "createdAt", "updatedAt")
        VALUES ('{alarm_id}', 1, 'synthetic-private-original', 'automatic', 0,
            '2030-01-04 08:50:00', '2030-01-04 09:00:00', 'accepted',
            now(), now(), now(), now(), now());
    '''
    alarm_history = alarm_evidence(old_accepted)
    assert alarm_history["timingRequirement"] == "relativeTriggerProofRequired"
    assert alarm_history["transportRequirement"] == "requiresReview" and alarm_history["acceptedSiblingCount"] == 1
    assert alarm_history["historyDigest"] != alarm_report["historyDigest"]
    prior_claim = alarm_evidence(before_checkpoint=f'''
        UPDATE public.serverpod_calendar_alarm_firing SET "leaseFence" = 1 WHERE id = '{alarm_firing}';
    ''')
    assert prior_claim["transportRequirement"] == "requiresReview" and prior_claim["siblingCount"] == 0

    staged_snooze = f'''
        UPDATE public.serverpod_calendar_alarm_firing SET kind = 'snooze', "snoozeRevision" = 1
        WHERE id = '{alarm_firing}';
    '''
    assert alarm_evidence(staged_snooze)["timingRequirement"] == "personalActionReviewRequired"
    current_snooze = f'''
        INSERT INTO public.serverpod_calendar_alarm_action
            ("alarmId", "originalKey", revision, "pendingSnoozeAt", "snoozeRevision", "createdAt", "updatedAt")
        VALUES ('{alarm_id}', 'synthetic-private-original', 1, '2030-01-04 08:50:00', 1, now(), now());
    '''
    snooze_report = alarm_evidence(staged_snooze + current_snooze)
    assert snooze_report["timingRequirement"] == "fixedSnoozeProofRequired"
    assert len(snooze_report["actionInputDigest"]) == 64
    assert alarm_evidence("UPDATE public.serverpod_calendar_alarm_plan SET dirty = true;")[
        "timingRequirement"] == "planReviewRequired"
    sql(database, f"""BEGIN; {alarm_setup} {alarm_checkpoint}
        UPDATE public.serverpod_calendar_alarm_firing SET "attemptCount" = 1
        WHERE id = '{alarm_firing}'; {alarm_read} ROLLBACK;
        """, expected_error="observation changed")

    fixed_alarm_read = f'''
        SELECT public.serverpod_calendar_read_timezone_fixed_alarm_inputs(
            '{upgrade}', 1, 10, '{alarm_firing}'
        );
    '''
    absolute_alarm = f'''
        UPDATE public.serverpod_calendar_alarm
        SET definition = '{{"absoluteUtc":"2030-01-04T08:40:00.000Z",
            "repeat":1,"repeatInterval":{{"sign":1,"minutes":10}}}}'
        WHERE id = '{alarm_id}';
        UPDATE public.serverpod_calendar_alarm_firing SET "originalKey" = 'item', "repeatOrdinal" = 1
        WHERE id = '{alarm_firing}';
    '''

    def fixed_alarm_capture(setup):
        result = sql(database, f"BEGIN; {alarm_setup} {alarm_checkpoint} {setup} {fixed_alarm_read} ROLLBACK;")
        return json.loads(result.splitlines()[-2])

    def fixed_alarm_proof(page):
        result = proof_cli(page, mode="--fixed-alarm")
        assert result.returncode == 0, result.stderr
        assert "synthetic-private" not in result.stdout and "2030-01-04" not in result.stdout
        report = json.loads(result.stdout)
        assert report["fixedAlarmInputDigest"] == page["fixedAlarmInputDigest"]
        return report

    sql(database, f"BEGIN; {alarm_setup} {alarm_checkpoint} {fixed_alarm_read} ROLLBACK;",
        expected_error="requires a captured absolute firing or current snooze")
    absolute_capture = fixed_alarm_capture(absolute_alarm)
    absolute_report = fixed_alarm_proof(absolute_capture)
    assert absolute_report["outcome"] == "fixedTimingMatches"
    mismatch_ordinal = f'''
        UPDATE public.serverpod_calendar_alarm_firing SET "repeatOrdinal" = 0 WHERE id = '{alarm_firing}';
    '''
    assert fixed_alarm_proof(fixed_alarm_capture(absolute_alarm + mismatch_ordinal))["reason"] == "absoluteTriggerMismatch"
    assert fixed_alarm_proof(fixed_alarm_capture(staged_snooze + current_snooze))["outcome"] == "fixedTimingMatches"
    tampered_fixed_alarm = {**absolute_capture, "fixedAlarmInputDigest": "0" * 64}
    invalid_capture = proof_cli(tampered_fixed_alarm, mode="--fixed-alarm")
    assert invalid_capture.returncode != 0 and "input digest mismatch" in invalid_capture.stderr


    fixed_alarm_recorder = "public.serverpod_calendar_record_timezone_fixed_alarm"
    fixed_alarm_table = "public.serverpod_calendar_timezone_fixed_alarm_evidence"

    def record_fixed_alarm(report):
        return f"SELECT * FROM {fixed_alarm_recorder}('{upgrade}', 1, 10, '{alarm_firing}', $fixed${json.dumps(report)}$fixed$);"

    fixed_stmt = record_fixed_alarm(absolute_report)
    fixed_setup = f"{alarm_setup} {alarm_checkpoint} {absolute_alarm}"
    sql(database, f"BEGIN; {fixed_setup} {mismatch_ordinal} {fixed_stmt} ROLLBACK;",
        expected_error="does not match the current capture")
    wrong_fixed_report = record_fixed_alarm({**absolute_report, "payload": "synthetic-private"})
    sql(database, f"BEGIN; {fixed_setup} {wrong_fixed_report} ROLLBACK;", expected_error="Invalid fixed alarm match")
    lose_session(database, f"{fixed_setup} {fixed_stmt}", committed=False, function_name=fixed_alarm_recorder)
    assert sql(database, f"SELECT count(*) FROM {fixed_alarm_table};") == "0"
    fixed_save = sql(database, f'''
        BEGIN; {fixed_setup} {fixed_stmt} {fixed_stmt}
        SELECT outcome FROM {fixed_alarm_table};
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM {fixed_alarm_table};
        ROLLBACK;
    ''').splitlines()
    assert fixed_save[-6:-3] == ["1", "0", "fixedTimingMatches"]
    assert fixed_save[-2] == "0"

    relative_alarm_read = f'''
        SELECT public.serverpod_calendar_read_timezone_relative_alarm_inputs(
            '{upgrade}', 1, 10, '{alarm_firing}'
        );
    '''
    relative_event = f'''
        UPDATE public.serverpod_calendar_alarm_plan
        SET "timingDigest" = '384b95c40cc8a6866f8d9f5c4e51db8e617852fe8bdb521fe46fd9e87e72add2'
        WHERE "alarmId" = '{alarm_id}';
        UPDATE public.serverpod_calendar_alarm_firing SET "originalKey" = '["utc",null,2030,1,4,9,0,0,0]'
        WHERE id = '{alarm_firing}';
    '''
    relative_task = f'''
        UPDATE public.serverpod_calendar_alarm
        SET "parentKind" = 'task', "parentId" = '20000000-0000-4000-8000-000000000002',
            definition = '{{"relativeDuration":{{"sign":-1,"minutes":10}},"anchor":"end"}}'
        WHERE id = '{alarm_id}';
        UPDATE public.serverpod_calendar_alarm_plan
        SET "timingDigest" = 'e6c79a307281c8dbf291bcb82d85f6c4e54549342fabf52a573db86832f81325'
        WHERE "alarmId" = '{alarm_id}';
        UPDATE public.serverpod_calendar_alarm_firing SET "originalKey" = 'item',
            "dueAt" = '2030-01-03 07:50:00', "expiresAt" = '2030-01-03 08:00:00'
        WHERE id = '{alarm_firing}';
    '''

    def relative_alarm_capture(setup):
        output = sql(database,
            f"BEGIN; {alarm_setup} {setup} {alarm_checkpoint} {relative_alarm_read} ROLLBACK;")
        return json.loads(output.splitlines()[-2])

    def relative_alarm_proof(page, *, candidate=False):
        result = proof_cli(page, mode="--relative-alarm-candidate" if candidate else "--relative-alarm",
            swap_artifact_labels=candidate)
        assert result.returncode == 0, result.stderr
        assert "Private booking text" not in result.stdout and "Only on the source row" not in result.stdout
        report = json.loads(result.stdout)
        assert report["relativeAlarmInputDigest"] == page["relativeAlarmInputDigest"]
        return report

    relative_page = relative_alarm_capture(relative_event)
    assert relative_alarm_proof(relative_page)["outcome"] == "timingMatches"
    assert relative_alarm_proof(relative_alarm_capture(relative_task))["reason"] == "unsupportedRelativeParent"
    explicit_task_start = """
        UPDATE public.serverpod_calendar_task_data
        SET content = jsonb_set(content::jsonb, '{timing,start}', '{"year":2030,"month":1,"day":3,"hour":8}')::json
        WHERE "taskId" = '20000000-0000-4000-8000-000000000002';
    """
    task_relative_page = relative_alarm_capture(relative_task + explicit_task_start)
    task_relative_report = relative_alarm_proof(task_relative_page)
    assert task_relative_report["outcome"] == "timingMatches", task_relative_report
    assert relative_alarm_proof(relative_alarm_capture(""))["reason"] == "planTimingChanged"
    wrong_due = f'''
        UPDATE public.serverpod_calendar_alarm_firing SET "dueAt" = '2030-01-04 08:51:00'
        WHERE id = '{alarm_firing}';
    '''
    retained_mismatch = relative_alarm_capture(relative_event + wrong_due)
    assert relative_alarm_proof(retained_mismatch)["reason"] == "retainedDueMismatch"
    wrong_build = proof_cli(relative_page, mode="--relative-alarm-candidate")
    assert wrong_build.returncode != 0 and "Candidate artifact must match" in wrong_build.stderr

    # Synthetic label reversal exercises candidate mode with the installed build.
    # The altered retained deadline checks the changed-result classification.
    swapped_alarm = json.loads(retained_mismatch["relativeAlarmInputJson"])
    alarm_facts = swapped_alarm["firingEvidence"]
    alarm_facts["currentArtifact"], alarm_facts["candidateArtifact"] = (
        alarm_facts["candidateArtifact"], alarm_facts["currentArtifact"])
    candidate_json = json.dumps(swapped_alarm)
    candidate_alarm_page = {"relativeAlarmInputJson": candidate_json,
        "relativeAlarmInputDigest": sha256(candidate_json.encode()).hexdigest()}
    changed_alarm = relative_alarm_proof(candidate_alarm_page, candidate=True)
    assert changed_alarm["outcome"] == "timingChanged" and changed_alarm["validatedArtifact"] == "candidate"

    recurring_task = f'''
        UPDATE public.serverpod_calendar_task_data
        SET content = jsonb_set(content::jsonb, '{{recurrence}}',
            '{{"rule":{{"frequency":"daily","count":2,"byDay":[],"byMonthDay":[],"byYearDay":[],
                "byWeekNo":[],"byMonth":[],"byHour":[],"byMinute":[],"bySetPosition":[]}},
                "inclusions":[],"exclusions":[]}}')::json
        WHERE "taskId" = '20000000-0000-4000-8000-000000000002';
        UPDATE public.serverpod_calendar_alarm_plan
        SET "timingDigest" = '5807799611305cd7406e47ed802aabbe6a1d2305790700d89ffbb3e4e665df03'
        WHERE "alarmId" = '{alarm_id}';
        UPDATE public.serverpod_calendar_alarm_firing
        SET "originalKey" = '["zoned","Europe/Stockholm",2030,1,4,8,0,0,0]',
            "dueAt" = '2030-01-04 07:50:00', "expiresAt" = '2030-01-04 08:00:00'
        WHERE id = '{alarm_firing}';
    '''
    task_series_setup = relative_task + explicit_task_start + recurring_task
    task_series_report = relative_alarm_proof(relative_alarm_capture(task_series_setup))
    assert task_series_report["outcome"] == "timingMatches", task_series_report
    cutoff_task = f'''
        UPDATE public.serverpod_calendar_task_data
        SET "cancelledFrom" = '{{"kind":"zoned","zoneId":"Europe/Stockholm",
            "start":{{"year":2030,"month":1,"day":4,"hour":8}}}}'
        WHERE "taskId" = '20000000-0000-4000-8000-000000000002';
        UPDATE public.serverpod_calendar_alarm_plan
        SET "timingDigest" = '509c28951b013d1cd4a3a7d8416deafac4e865be4a6126986d8b7d0313140ae3'
        WHERE "alarmId" = '{alarm_id}';
    '''
    cutoff_report = relative_alarm_proof(relative_alarm_capture(task_series_setup + cutoff_task))
    assert cutoff_report["reason"] == "retainedFiringNotProjected", cutoff_report

    task_occurrence_edit = f'''
        INSERT INTO public.serverpod_calendar_task_occurrence
            ("taskId", "originalKey", "originalStart", "replacementTiming", progress)
        VALUES ('20000000-0000-4000-8000-000000000002', '["zoned","Europe/Stockholm",2030,1,4,8,0,0,0]',
            '{{"kind":"zoned","zoneId":"Europe/Stockholm","start":{{"year":2030,"month":1,"day":4,"hour":8}}}}',
            '{{"kind":"zoned","zoneId":"Europe/Stockholm","start":{{"year":2030,"month":1,"day":4,"hour":10}},
                "due":{{"year":2030,"month":1,"day":4,"hour":11}}}}', '{{}}');
        UPDATE public.serverpod_calendar_alarm_plan
        SET "timingDigest" = 'bcb944e75dc96a5fb9cb6431af6ea239ae67a630cd414030cc3607dff7467793' WHERE "alarmId" = '{alarm_id}';
        UPDATE public.serverpod_calendar_alarm_firing
        SET "dueAt" = '2030-01-04 09:50:00', "expiresAt" = '2030-01-04 10:00:00'
        WHERE id = '{alarm_firing}';
    '''
    edited_task_setup = task_series_setup + task_occurrence_edit
    edited_task_report = relative_alarm_proof(relative_alarm_capture(edited_task_setup))
    assert edited_task_report["outcome"] == "timingMatches", edited_task_report
    completed_edit = """
        UPDATE public.serverpod_calendar_task_occurrence SET progress = '{"status":"completed"}'
        WHERE "taskId" = '20000000-0000-4000-8000-000000000002';
    """
    assert relative_alarm_proof(relative_alarm_capture(edited_task_setup + completed_edit))["reason"] == "parentInactive"
    bad_occurrence_key = """
        UPDATE public.serverpod_calendar_task_occurrence SET "originalKey" = 'different-original'
        WHERE "taskId" = '20000000-0000-4000-8000-000000000002';
    """
    assert relative_alarm_proof(relative_alarm_capture(edited_task_setup + bad_occurrence_key))["reason"] == "invalidRelativeAlarm"

    recurring_event = f'''
        UPDATE public.serverpod_calendar_event_data
        SET content = jsonb_set(content::jsonb, '{{recurrence}}',
            '{{"rule":{{"frequency":"daily","count":2,"byDay":[],"byMonthDay":[],"byYearDay":[],"byWeekNo":[],"byMonth":[],"byHour":[],"byMinute":[],"bySetPosition":[]}},"inclusions":[],"exclusions":[]}}')::json
        WHERE "eventId" = '50000000-0000-4000-8000-000000000001';
        UPDATE public.serverpod_calendar_alarm_plan
        SET "timingDigest" = '418cd65c7f001f16ea42b3ca5a3097d637064fefe6fa2acd7c18f7a3c190cbc2'
        WHERE "alarmId" = '{alarm_id}';
    '''

    def recurring_occurrence(day):
        return f'''
            UPDATE public.serverpod_calendar_alarm_firing
            SET "originalKey" = '["utc",null,2030,1,{day},9,0,0,0]',
                "dueAt" = '2030-01-0{day} 08:50:00', "expiresAt" = '2030-01-0{day} 09:00:00'
            WHERE id = '{alarm_firing}';
        '''

    recurring_setup = recurring_event + recurring_occurrence(5)
    recurring_page = relative_alarm_capture(recurring_setup)
    recurring_report = relative_alarm_proof(recurring_page)
    assert recurring_report["outcome"] == "timingMatches", recurring_report
    missing_original = relative_alarm_proof(relative_alarm_capture(recurring_event + recurring_occurrence(6)))
    assert missing_original["reason"] == "retainedFiringNotProjected", missing_original

    relative_alarm_recorder = "public.serverpod_calendar_record_timezone_relative_alarm"
    relative_alarm_table = "public.serverpod_calendar_timezone_relative_alarm_evidence"

    def record_relative_alarm(current, candidate):
        return (
            f"SELECT * FROM {relative_alarm_recorder}('{upgrade}', 1, 10, '{alarm_firing}', "
            f"$current${json.dumps(current)}$current$, $candidate${json.dumps(candidate)}$candidate$);"
        )

    # The recorder fixture supplies a synthetic candidate result for the same capture.
    candidate_match = {**recurring_report, "validatedArtifact": "candidate"}
    recurring_stmt = record_relative_alarm(recurring_report, candidate_match)
    recurring_transaction = f"{alarm_setup} {recurring_setup} {alarm_checkpoint}"
    sql(database, f"BEGIN; {recurring_transaction} {record_relative_alarm(recurring_report, recurring_report)} ROLLBACK;",
        expected_error="does not match the capture and artifact side")
    sql(database, f'''
        BEGIN; {recurring_transaction}
        UPDATE public.serverpod_calendar_alarm_firing SET "originalKey" = 'different-original'
        WHERE id = '{alarm_firing}';
        {recurring_stmt} ROLLBACK;
    ''', expected_error="does not match the capture and artifact side")
    recorded_changed = record_relative_alarm(recurring_report, {**candidate_match, "outcome": "timingChanged"})
    changed_save = sql(database, f'''
        BEGIN; {recurring_transaction} {recorded_changed}
        SELECT outcome FROM {relative_alarm_table};
        ROLLBACK;
    ''').splitlines()
    assert changed_save[-3:-1] == ["1", "changed"]
    saved_relative = sql(database, f'''
        BEGIN; {recurring_transaction} {recurring_stmt} {recurring_stmt}
        SELECT outcome FROM {relative_alarm_table};
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM {relative_alarm_table};
        ROLLBACK;
    ''').splitlines()
    assert saved_relative[-6:-3] == ["1", "0", "unchanged"]
    assert saved_relative[-2] == "0"

    alarm_plan_id = "64000000-0000-4000-8000-000000000003"
    plan_checkpoint = capture_delivery("alarmPlan")
    plan_read = f'''
        SELECT public.serverpod_calendar_read_timezone_alarm_plan_evidence(
            '{upgrade}', 1, 10, '{alarm_plan_id}'
        );
    '''
    sql(database, f"BEGIN; {alarm_setup} {alarm_checkpoint} {plan_read} ROLLBACK;",
        expected_error="requires captured work in a completed inventory")
    sql(database, f"BEGIN; {alarm_setup} {plan_checkpoint} {plan_read} ROLLBACK;",
        expected_error="requires a completed alarm firing inventory")

    ready_plan = f'''
        UPDATE public.serverpod_calendar_alarm_plan
        SET "windowStart" = '2030-01-03 00:00:00', "windowEnd" = '2030-02-02 00:00:00',
            "nextScanAt" = '2030-01-04 00:00:00', "leaseFence" = 3
        WHERE id = '{alarm_plan_id}';
    '''

    def alarm_plan_evidence(setup, extra="", firing_scan=alarm_checkpoint):
        report = sql(database, f"BEGIN; {setup} {firing_scan} {plan_checkpoint} {extra} {plan_read} ROLLBACK;")
        assert "synthetic-private" not in report and "2030-01-04" not in report
        return json.loads(report.splitlines()[-2])

    ready_evidence = alarm_plan_evidence(alarm_setup + ready_plan)
    assert ready_evidence["rebuildRequirement"] == "candidatePlanProofRequired", ready_evidence
    assert (ready_evidence["pendingFiringCount"], ready_evidence["capturedFiringCount"],
            ready_evidence["recordedFiringProofCount"]) == (1, 1, 0)
    assert all(len(ready_evidence[key]) == 64 for key in ["planInputDigest", "alarmInputDigest", "pendingFiringDigest"])
    assert alarm_plan_evidence(alarm_setup)["rebuildRequirement"] == "planRebuildRequired"
    incomplete_plan = alarm_plan_evidence(alarm_setup + ready_plan,
        f"DELETE FROM {delivery_work} WHERE family = 'alarmFiring';")
    assert incomplete_plan["rebuildRequirement"] == "missingFiringInventory"
    fixed_plan = alarm_plan_evidence(fixed_setup, fixed_stmt, firing_scan="")
    assert fixed_plan["recordedFiringProofCount"] == 1
    assert fixed_plan["rebuildRequirement"] == "planRebuildRequired"
    sql(database, f'''
        BEGIN; {alarm_setup} {alarm_checkpoint} {plan_checkpoint}
        UPDATE public.serverpod_calendar_alarm_plan SET "leaseFence" = 1 WHERE id = '{alarm_plan_id}';
        {plan_read} ROLLBACK;
    ''', expected_error="Captured alarm plan observation changed")

    plan_inputs_read = f'''
        SELECT public.serverpod_calendar_read_timezone_alarm_plan_inputs(
            '{upgrade}', 1, 10, '{alarm_plan_id}'
        );
    '''

    def capture_plan_inputs(setup):
        output = sql(database,
            f"BEGIN; {setup} {alarm_checkpoint} {plan_checkpoint} {plan_inputs_read} ROLLBACK;")
        return json.loads(output.splitlines()[-2])

    def projected_alarm_plan(page, *, candidate=False):
        result = proof_cli(page, mode="--alarm-plan-candidate" if candidate else "--alarm-plan",
            swap_artifact_labels=candidate)
        assert result.returncode == 0, result.stderr
        assert "Private booking text" not in result.stdout and "2030-01-04" not in result.stdout
        report = json.loads(result.stdout)
        assert report["alarmPlanInputDigest"] == page["alarmPlanInputDigest"]
        return report

    sql(database, f"BEGIN; {alarm_setup} {alarm_checkpoint} {plan_checkpoint} {plan_inputs_read} ROLLBACK;",
        expected_error="requires a captured ready plan")
    projected_page = capture_plan_inputs(alarm_setup + ready_plan + recurring_setup)
    old_plan = projected_alarm_plan(projected_page)
    assert old_plan["outcome"] == "projected" and old_plan["projectedCount"] == 2, old_plan
    assert old_plan["validatedArtifact"] == "current" and len(old_plan["projectionDigest"]) == 64
    stale_plan_report = projected_alarm_plan(capture_plan_inputs(alarm_setup + ready_plan))
    assert stale_plan_report["reason"] == "planTimingChanged"

    # Exercise exact candidate-build selection using synthetic reversed labels.
    reversed_plan = json.loads(projected_page["alarmPlanInputJson"])
    plan_facts = reversed_plan["planEvidence"]
    plan_facts["currentArtifact"], plan_facts["candidateArtifact"] = (
        plan_facts["candidateArtifact"], plan_facts["currentArtifact"])
    candidate_plan_json = json.dumps(reversed_plan)
    candidate_plan_page = {"alarmPlanInputJson": candidate_plan_json,
        "alarmPlanInputDigest": sha256(candidate_plan_json.encode()).hexdigest()}
    new_plan = projected_alarm_plan(candidate_plan_page, candidate=True)
    assert new_plan["validatedArtifact"] == "candidate"
    assert new_plan["projectionDigest"] == old_plan["projectionDigest"]
    wrong_plan_build = proof_cli(projected_page, mode="--alarm-plan-candidate")
    assert wrong_plan_build.returncode != 0 and "Candidate artifact must match" in wrong_plan_build.stderr

    alarm_plan_recorder = "public.serverpod_calendar_record_timezone_alarm_plan"
    alarm_plan_table = "public.serverpod_calendar_timezone_alarm_plan_projection"
    projected_setup = f"{alarm_setup} {ready_plan} {recurring_setup} {alarm_checkpoint} {plan_checkpoint}"

    def record_alarm_plan(current, candidate):
        return (
            f"SELECT * FROM {alarm_plan_recorder}('{upgrade}', 1, 10, '{alarm_plan_id}', "
            f"$current${json.dumps(current)}$current$, $candidate${json.dumps(candidate)}$candidate$);"
        )

    candidate_projection = {**old_plan, "validatedArtifact": "candidate"}
    plan_stmt = record_alarm_plan(old_plan, candidate_projection)
    bad_candidate_count = record_alarm_plan(old_plan, {**candidate_projection, "projectedCount": 1})
    sql(database, f"BEGIN; {projected_setup} {bad_candidate_count} ROLLBACK;",
        expected_error="counts disagree for the same digest")
    sql(database, f'''
        BEGIN; {projected_setup}
        UPDATE public.serverpod_calendar_alarm_plan SET "windowEnd" = "windowEnd" + interval '1 hour'
        WHERE id = '{alarm_plan_id}';
        {plan_stmt} ROLLBACK;
    ''', expected_error="does not match the capture and artifact side")
    different_plan = record_alarm_plan(old_plan, {**candidate_projection, "projectionDigest": "b" * 64})
    changed_projection = sql(database,
        f"BEGIN; {projected_setup} {different_plan} SELECT outcome FROM {alarm_plan_table}; ROLLBACK;")
    assert changed_projection.splitlines()[-3:-1] == ["1", "changed"]
    saved_projection = sql(database, f'''
        BEGIN; {projected_setup} {plan_stmt} {plan_stmt}
        SELECT outcome FROM {alarm_plan_table};
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM {alarm_plan_table};
        ROLLBACK;
    ''').splitlines()
    assert saved_projection[-6:-3] == ["1", "0", "unchanged"]
    assert saved_projection[-2] == "0"

    alarm_carry_reader = "public.serverpod_calendar_read_timezone_alarm_carry_forward"
    alarm_activation_preflight = "public.serverpod_calendar_preflight_timezone_alarm_carry_forward"

    def read_alarm_carry(audits, rebuild=False):
        approval = ", repeat('d', 64)" if rebuild else ""
        return (f"SELECT {alarm_carry_reader}('{upgrade}', 1, 10, '{alarm_plan_id}', "
                f"$audits${json.dumps(audits)}$audits${approval});")

    def alarm_activation(authority):
        return f"""
            SELECT {alarm_activation_preflight}('{upgrade}', 1, 1, '{timezone["iana"]}',
                '{timezone["tzfSha256"]}', {timezone["profile"]}, '2026f',
                '{timezone["tzfSha256"]}', {timezone["profile"]}, $auth${json.dumps(authority)}$auth$);
        """

    snooze_for_carry = f"""
        UPDATE public.serverpod_calendar_alarm_firing SET kind = 'snooze', "snoozeRevision" = 1,
            "dueAt" = '2030-01-05 08:55:00', "nextAttemptAt" = '2030-01-05 08:55:00'
        WHERE id = '{alarm_firing}';
        INSERT INTO public.serverpod_calendar_alarm_action
            (id, "alarmId", "originalKey", "pendingSnoozeAt", "snoozeRevision", revision, "createdAt", "updatedAt")
        SELECT '64000000-0000-4000-8000-000000000006', "alarmId", "originalKey", "dueAt", 1, 1,
            '2030-01-01', '2030-01-01'
        FROM public.serverpod_calendar_alarm_firing WHERE id = '{alarm_firing}';
    """
    empty_alarm_scope = f"""
        INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
        VALUES ('{upgrade}', 20, 'alarmPlan', true), ('{upgrade}', 20, 'alarmFiring', true);
    """
    for scenario in ["relative", "snooze", "empty"]:
        modifications = {
            "relative": "",
            "snooze": snooze_for_carry,
            "empty": f"DELETE FROM public.serverpod_calendar_alarm_firing WHERE id = '{alarm_firing}';",
        }[scenario]
        carry_setup = (alarm_setup + ready_plan + recurring_setup + modifications
                       + alarm_checkpoint + plan_checkpoint)
        if scenario != "empty":
            proof_reader = relative_alarm_read if scenario == "relative" else fixed_alarm_read
            firing_capture = json.loads(sql(database,
                f"BEGIN; {carry_setup} {proof_reader} ROLLBACK;").splitlines()[-2])
            if scenario == "relative":
                firing_report = relative_alarm_proof(firing_capture)
                carry_setup += record_relative_alarm(firing_report, dict(firing_report, validatedArtifact="candidate"))
            else:
                carry_setup += record_fixed_alarm(fixed_alarm_proof(firing_capture))

        # Record the plan after its pending firing proofs, which are part of
        # the plan binding.
        plan_capture = json.loads(sql(database,
            f"BEGIN; {carry_setup} {plan_inputs_read} ROLLBACK;").splitlines()[-2])
        carry_plan = projected_alarm_plan(plan_capture)
        audits = {} if scenario == "empty" else {alarm_firing: "a" * 64}
        carry_reader = read_alarm_carry(audits)
        sql(database, f"BEGIN; {carry_setup} {carry_reader} ROLLBACK;",
            expected_error="requires current unchanged plan proof")
        carried = carry_setup + record_alarm_plan(carry_plan, dict(carry_plan, validatedArtifact="candidate"))
        checked_carry = json.loads(sql(database, f"BEGIN; {carried} {carry_reader} ROLLBACK;").splitlines()[-2])
        assert len(checked_carry["firings"]) == len(audits)
        assert "synthetic-private" not in json.dumps(checked_carry)
        authority = {alarm_plan_id: {"hostAuthorityDigest": "b" * 64,
                                    "carryForwardDigest": checked_carry["carryForwardDigest"], "handoffAudits": audits}}
        activation_check = alarm_activation(authority)
        sql(database, f"BEGIN; {carried} {activation_check} ROLLBACK;",
            expected_error="requires complete plan and firing inventories")
        amounts = json.loads(sql(database, f"""
            BEGIN; {carried} {empty_alarm_scope} {activation_check} ROLLBACK;
        """).splitlines()[-2])
        assert amounts == {"checkedPlans": 1, "checkedFirings": len(audits), "writeRows": 0, "rewriteBytes": 0}
        sql(database, f"""
            BEGIN; {carried} {empty_alarm_scope} {alarm_activation({})} ROLLBACK;
        """, expected_error="requires exact coordinated plan authority")
        if scenario != "empty":
            sql(database, f"BEGIN; {carried} {read_alarm_carry({})} ROLLBACK;",
                expected_error="requires an exact no-handoff audit")
            changed_audit = {alarm_plan_id: dict(authority[alarm_plan_id], handoffAudits={alarm_firing: "c" * 64})}
            sql(database, f"""
                BEGIN; {carried} {empty_alarm_scope} {alarm_activation(changed_audit)} ROLLBACK;
            """, expected_error="requires current coordinated plan authority")

        changed_plan = carry_setup + record_alarm_plan(
            carry_plan, dict(carry_plan, validatedArtifact="candidate", projectionDigest="c" * 64))
        rebuild_reader = read_alarm_carry(audits, rebuild=True)
        if scenario == "snooze":
            sql(database, f"BEGIN; {changed_plan} {rebuild_reader} ROLLBACK;",
                expected_error="cannot replace a pending fixed firing or snooze")
            continue
        planned_rebuild = json.loads(sql(database,
            f"BEGIN; {changed_plan} {rebuild_reader} ROLLBACK;").splitlines()[-2])
        assert planned_rebuild["alarmGeneration"] == 2 and planned_rebuild["planFence"] == 3
        assert planned_rebuild["changedProjection"]["candidate"]["projectionDigest"] == "c" * 64
        rebuild_authority = {alarm_plan_id: dict(
            authority[alarm_plan_id],
            carryForwardDigest=planned_rebuild["carryForwardDigest"], rebuildApprovalDigest="d" * 64
        )}
        rebuild_call = alarm_activation(rebuild_authority)
        rebuild_expression = rebuild_call.strip().removeprefix("SELECT ").removesuffix(";")
        checked_rebuild = json.loads(sql(database, f"""
            BEGIN; {changed_plan} {empty_alarm_scope} {rebuild_call} ROLLBACK;
        """).splitlines()[-2])
        assert checked_rebuild["writeRows"] == 2 + len(audits)
        assert checked_rebuild["rewriteBytes"] > 0 and checked_rebuild["changedScopes"] == [10]

        alarm_rebuild_writer = "public.serverpod_calendar_apply_timezone_alarm_rebuilds"
        read_alarm_rows = f"""
            SELECT alarm.generation, plan.generation, plan.dirty, plan."leaseFence"
            FROM public.serverpod_calendar_alarm AS alarm
            JOIN public.serverpod_calendar_alarm_plan AS plan ON plan."alarmId" = alarm.id
            WHERE alarm.id = '{alarm_id}';
            SELECT string_agg(state || '|' || coalesce(reason, '') || '|' || "leaseFence"::text, ',')
            FROM public.serverpod_calendar_alarm_firing WHERE "alarmId" = '{alarm_id}';
        """
        applied_rebuild = sql(database, f"""
            BEGIN; {changed_plan} {empty_alarm_scope}
            SELECT {alarm_rebuild_writer}('{upgrade}', 1, {rebuild_expression});
            {read_alarm_rows} ROLLBACK;
        """).splitlines()
        assert applied_rebuild[-3] == "3|3|t|4"
        assert applied_rebuild[-2] == ("suppressed|timezoneRebuild|1" if audits else "")
        failed_rebuild = sql(database, f"""
            BEGIN; {changed_plan} {empty_alarm_scope}
            DO $rollback$
            DECLARE planned jsonb := {rebuild_expression};
            BEGIN
                BEGIN
                    PERFORM {alarm_rebuild_writer}('{upgrade}', 1,
                        jsonb_set(planned, '{{rebuilds,0,planFence}}', '4'::jsonb));
                    RAISE EXCEPTION 'Fixture expected alarm rebuild plan mismatch';
                EXCEPTION WHEN raise_exception THEN
                    IF SQLERRM <> 'Alarm rebuild plan write did not match its plan' THEN RAISE; END IF;
                END;
            END;
            $rollback$;
            {read_alarm_rows} ROLLBACK;
        """).splitlines()
        assert failed_rebuild[-3] == "2|2|f|3"
        assert failed_rebuild[-2] == ("pending||0" if audits else "")

    assert sql(database, capture_delivery("alarmFiring")) == "1|0|0|t"
    assert sql(database, capture_delivery("alarmFiring")) == "1|0|0|t"
    assert sql(database, f"SELECT classification FROM {delivery_work} ORDER BY delivery_id;") == (
        "pendingRequiresProof\nclaimRequiresReview\nunknownState\nclaimRequiresReview\nclaimRequiresReview"
    )
    assert sql(database, f"SELECT encode(input_digest, 'hex') FROM {delivery_work} ORDER BY delivery_id LIMIT 1;") == (
        first["items"][0]["inputDigest"]
    )

    def freebusy_evidence(suffix):
        return f"SELECT public.serverpod_calendar_read_timezone_freebusy_delivery_evidence('{upgrade}', 1, 10, '{delivery_prefix}{suffix}');"

    unattempted = json.loads(sql(database, freebusy_evidence(1)))
    assert unattempted["sourceRequirement"] == "sourceAndRouteProofRequired"
    assert unattempted["transportRequirement"] == "unattempted" and unattempted["observedAttempts"] == 0
    assert unattempted["deliveryInputDigest"] == first["items"][0]["inputDigest"]

    data_free_id = delivery_prefix + "1"
    data_free_command = "61000000-0000-4000-8000-000000000001"
    data_free_source = "64000000-0000-4000-8000-000000000004"
    data_free_head = "64000000-0000-4000-8000-000000000005"
    data_read = f"""
        SELECT public.serverpod_calendar_read_timezone_freebusy_data_free('{upgrade}', 1, 10, '{data_free_id}');
    """
    data_setup = f"""
        UPDATE public.{commands} SET "calendarId" = '{calendar}', arguments = '{{}}',
            "expiresAt" = '2099-12-30 00:00:00' WHERE id = '{data_free_command}';
        UPDATE public.{deliveries} SET "authorityRef" = 'Synthetic private authority'
        WHERE id = '{data_free_id}';
    """
    refusal_setup = f"""
        INSERT INTO public.serverpod_calendar_fb_request_head
            (id, "scopeKey", "ownerKey", "correlationDigest", "calendarId", "bindingRef",
             "requesterAddress", "currentSourceId", "latestCommandId", "sourceRevision",
             "replyRevision", "createdAt", "updatedAt", "expiresAt")
        VALUES ('{data_free_head}', 'synthetic-source-inventory', 'Synthetic private owner',
            repeat('a',64), '{calendar}', 'Synthetic private authority', 'hidden@example.invalid',
            '{data_free_source}', '{data_free_command}', 1, 1, '2030-01-03', '2030-01-03', '2099-12-30 00:00:00');
        INSERT INTO public.serverpod_calendar_fb_source
            (id, "scopeKey", "ownerKey", method, "headId", "payloadDigest", "byteCount",
             payload, "sourceStamp", "receivedAt", "expiresAt")
        VALUES ('{data_free_source}', 'synthetic-source-inventory', 'Synthetic private owner',
            'request', '{data_free_head}', encode(sha256(convert_to('synthetic request', 'UTF8')), 'hex'),
            17, 'synthetic request', '2030-01-03', '2030-01-03', '2099-12-30 00:00:00');
        UPDATE public.{commands} SET method = 'reply', action = 'refuse', "sourceId" = '{data_free_source}'
        WHERE id = '{data_free_command}';
    """
    for action, extra in [("request", ""), ("refuse", refusal_setup)]:
        readback = sql(database, f"BEGIN; {data_setup} {extra} {data_read} ROLLBACK;").splitlines()[-2]
        data = json.loads(readback)
        assert data["action"] == action and "private" not in readback.lower()
        current_proof = {"artifact": data["currentArtifact"], "profile": data["profile"], "inputDigest": data["inputDigest"]}
        candidate_proof = dict(current_proof, artifact=data["candidateArtifact"])

        def data_stage(candidate=candidate_proof):
            return f"""
                SELECT * FROM public.serverpod_calendar_stage_timezone_freebusy_data_free(
                    '{upgrade}', 1, 10, '{data_free_id}',
                    $old${json.dumps(current_proof)}$old$, $new${json.dumps(candidate)}$new$, repeat('a',64));
            """

        data_check = f"""
            SELECT public.serverpod_calendar_check_timezone_freebusy_data_free(
                '{upgrade}', 1, 10, '{data_free_id}', repeat('a',64));
        """
        # Stage and replay within the same fixture transaction. A refusal
        # binds the original head and source timestamps as well.
        staged = sql(database, f"BEGIN; {data_setup} {extra} {data_stage()} {data_stage()} ROLLBACK;")
        assert staged.splitlines()[-3:-1] == [data["inputDigest"]] * 2
        sql(database, f"BEGIN; {data_setup} {extra} {data_stage(current_proof)} ROLLBACK;",
            expected_error="requires both exact artifact reports")
        sql(database, f"""
            BEGIN; {data_setup} {extra} {data_stage()}
            UPDATE public.{deliveries} SET "routeRef" = 'changed-route' WHERE id = '{data_free_id}';
            {data_check} ROLLBACK;
        """, expected_error="requires a current disposition and authority")

        if action == "request":
            other_inventory = f"""
                UPDATE public.{deliveries} SET state = 'withdrawn', "terminalAt" = '2020-01-03',
                    "leaseUntil" = NULL, "leaseOwner" = NULL, "leaseToken" = NULL
                WHERE "commandId" = '{data_free_command}' AND id <> '{data_free_id}';
                DELETE FROM public.{deliveries} WHERE id = '{delivery_prefix}7';
                INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
                VALUES ('{upgrade}', 20, 'freeBusy', true);
                DELETE FROM {delivery_work} WHERE upgrade_id = '{upgrade}' AND family = 'freeBusy'
                    AND delivery_id <> '{data_free_id}';
                UPDATE {checkpoint_table} SET review_required = 1
                WHERE upgrade_id = '{upgrade}' AND scope_id = 10 AND family = 'freeBusy';
            """
            # The positive synthetic inventory contains only this pending request.
            builds = dict(timezone, occurrenceIdentity="a" * 64)
            old_build = {"iana": builds["iana"], "sha256": builds["tzfSha256"], "profile": builds["profile"],
                         "occurrenceIdentity": builds["occurrenceIdentity"]}
            new_build = dict(old_build, iana="2026f", occurrenceIdentity="b" * 64)

            def data_preflight(authority):
                return f"""
                    SELECT public.serverpod_calendar_preflight_timezone_freebusy_command_bindings(
                        '{upgrade}', 1, 1, $old${json.dumps(old_build)}$old$,
                        $new${json.dumps(new_build)}$new$, '{{}}', $auth${json.dumps(authority)}$auth$);
                """

            preflight = data_preflight({data_free_id: "a" * 64})
            account = sql(database,
                f"BEGIN; {data_setup} {data_stage()} {other_inventory} {preflight} ROLLBACK;").splitlines()[-2]
            assert json.loads(account) == {"writeRows": 0, "rewriteBytes": 0, "changedScopes": [], "commandRewrites": []}
            sql(database, f"BEGIN; {data_setup} {data_stage()} {other_inventory} {data_preflight({})} ROLLBACK;",
                expected_error="Invalid data-free authority digest")
            added = data_preflight({data_free_id: "a" * 64, "extra": "a" * 64})
            sql(database, f"BEGIN; {data_setup} {data_stage()} {other_inventory} {added} ROLLBACK;",
                expected_error="requires exact staged data-free coverage")

        if action == "refuse":
            sql(database, f"""
                BEGIN; {data_setup} {extra}
                UPDATE public.serverpod_calendar_fb_request_head SET conflicted = true WHERE id = '{data_free_head}';
                {data_read} ROLLBACK;
            """, expected_error="requires the current request head")
    sql(database, f"""
        BEGIN; {data_setup}
        UPDATE public.{commands} SET "timezoneIdentity" = repeat('a',64) WHERE id = '{data_free_command}';
        {data_read} ROLLBACK;
    """, expected_error="without snapshot state")
    sql(database, f"""
        BEGIN; {data_setup}
        UPDATE public.{commands} SET "expiresAt" = now() WHERE id = '{data_free_command}';
        {data_read} ROLLBACK;
    """, expected_error="requires time remaining")

    snapshot_action = f"UPDATE public.{commands} SET action = 'share' WHERE id = '61000000-0000-4000-8000-000000000001';"
    snapshot_result = sql(database, f"BEGIN; {snapshot_action} {freebusy_evidence(1)} ROLLBACK;").splitlines()[-2]
    assert json.loads(snapshot_result)["sourceRequirement"] == "snapshotProofRequired"
    sql(database, freebusy_evidence(3), expected_error="requires captured unresolved work")
    attempt_rows = f'''
        INSERT INTO public.serverpod_calendar_fb_attempt
            ("scopeKey", "ownerKey", "deliveryId", generation, ordinal, "leaseOwner",
             "startedAt", "finishedAt", outcome, "payloadDigest", "mimeDigest")
        SELECT d."scopeKey", d."ownerKey", d.id, d.generation, ordinal, gen_random_uuid(), now(), now(),
            'uncertain', c."payloadDigest", 'Synthetic private MIME marker'
        FROM public.{deliveries} AS d
        JOIN public.{commands} AS c ON c.id = d."commandId"
        CROSS JOIN generate_series(1,63) AS sizes(ordinal)
        WHERE d.id = '{delivery_prefix}2';
    '''
    add_first = attempt_rows.replace("generate_series(1,63)", "generate_series(1,1)")
    result = sql(database, f"BEGIN; {add_first} {freebusy_evidence(2)} ROLLBACK;").splitlines()[-2]
    uncertain = json.loads(result)
    assert uncertain["transportRequirement"] == "requiresReview"
    assert uncertain["observedAttempts"] == uncertain["matchingAttempts"] == 1
    assert "private" not in result.lower()
    over_budget = attempt_rows.replace("generate_series(1,63)", "generate_series(1,65)")
    result = sql(database, f"BEGIN; {over_budget} {freebusy_evidence(2)} ROLLBACK;").splitlines()[-2]
    limited = json.loads(result)
    assert limited["transportRequirement"] == "attemptLimit" and limited["attemptDigest"] is None
    drift = f'''UPDATE public.{deliveries} SET "attemptCount" = 2 WHERE id = '{delivery_prefix}1';'''
    sql(database, f"BEGIN; {drift} {freebusy_evidence(1)} ROLLBACK;",
        expected_error="Captured free/busy delivery observation changed")


    acceptance_delivery = delivery_prefix + "2"
    acceptance_attempt = "69000000-0000-4000-8000-000000000001"
    acceptance_owner = "69000000-0000-4000-8000-000000000002"
    acceptance_table = "public.serverpod_calendar_timezone_freebusy_acceptance"
    acceptance_stage = "public.serverpod_calendar_stage_timezone_freebusy_acceptance"
    acceptance_args = f"'{upgrade}', 1, 10, '{acceptance_delivery}'"
    acceptance_read = f"SELECT public.serverpod_calendar_read_timezone_freebusy_acceptance({acceptance_args});"
    acceptance_setup = f"""
        UPDATE public.{deliveries} SET "leaseOwner" = '{acceptance_owner}',
            "leaseToken" = '69000000-0000-4000-8000-000000000003', "leaseFence" = 1,
            "leaseUntil" = '2020-01-03', "authorityRef" = 'synthetic coordinated authority'
        WHERE id = '{acceptance_delivery}';
        INSERT INTO public.serverpod_calendar_fb_attempt
            (id, "scopeKey", "ownerKey", "deliveryId", generation, ordinal, "leaseOwner",
             "startedAt", "payloadDigest", "mimeDigest")
        SELECT '{acceptance_attempt}', d."scopeKey", d."ownerKey", d.id, d.generation, 1,
            d."leaseOwner", '2020-01-02', c."payloadDigest", repeat('a',64)
        FROM public.{deliveries} AS d
        JOIN public.{commands} AS c ON c.id = d."commandId" WHERE d.id = '{acceptance_delivery}';
        UPDATE {delivery_work}
        SET input_digest = decode(
            {delivery_inventory}('{upgrade}', 1, 10, 'freeBusy', NULL, 1, '{acceptance_delivery}')
                #>> '{{items,0,inputDigest}}', 'hex')
        WHERE upgrade_id = '{upgrade}' AND delivery_id = '{acceptance_delivery}' AND family = 'freeBusy';
    """
    capture = json.loads(sql(database,
        f"BEGIN; {acceptance_setup} {acceptance_read} ROLLBACK;").splitlines()[-2])
    assert capture["attemptId"] == acceptance_attempt and capture["leaseFence"] == 1
    assert "private" not in json.dumps(capture).lower() and "example.invalid" not in json.dumps(capture)
    accepted = {key: capture[key] for key in ["inputDigest", "attemptId", "leaseFence", "payloadDigest", "routeDigest"]}
    accepted["outcome"] = "accepted"

    def stage_acceptance(report=accepted, audit="a", receipt="synthetic-receipt"):
        return f"""
            SELECT * FROM {acceptance_stage}({acceptance_args},
                $audit${json.dumps(report)}$audit$, repeat('{audit}',64), '{receipt}');
        """

    check_acceptance = f"""
        SELECT public.serverpod_calendar_check_timezone_freebusy_acceptance({acceptance_args}, repeat('a',64));
    """
    stage = stage_acceptance()
    replayed = sql(database, f"BEGIN; {acceptance_setup} {stage} {stage} {check_acceptance} ROLLBACK;").splitlines()
    assert replayed[-4:-2] == [capture["inputDigest"]] * 2
    assert json.loads(replayed[-2])["receiptBytes"] == len("synthetic-receipt")
    for field in ["routeDigest", "payloadDigest", "inputDigest", "attemptId"]:
        sql(database, f"BEGIN; {acceptance_setup} {stage_acceptance(dict(accepted, **{field: 'wrong'}))} ROLLBACK;",
            expected_error="audit does not match the captured attempt")
    sql(database, f"BEGIN; {acceptance_setup} {stage} {stage_acceptance(audit='b')} ROLLBACK;",
        expected_error="conflicts with the recorded disposition")
    sql(database, f"BEGIN; {acceptance_setup} {stage} {stage_acceptance(receipt='another')} ROLLBACK;",
        expected_error="conflicts with the recorded disposition")
    sql(database, f"BEGIN; {acceptance_setup.replace('2020-01-03', '2099-01-03')} {acceptance_read} ROLLBACK;",
        expected_error="requires a drained claim")
    sql(database, f"""
        BEGIN; {acceptance_setup} {stage}
        UPDATE public.{deliveries} SET "routeRef" = 'changed-route' WHERE id = '{acceptance_delivery}';
        {check_acceptance} ROLLBACK;
    """, expected_error="requires a current disposition and transport audit")
    sql(database, f"""
        BEGIN; {acceptance_setup}
        UPDATE public.serverpod_calendar_fb_attempt SET outcome = 'permanentFailure', "finishedAt" = '2020-01-03'
        WHERE id = '{acceptance_attempt}';
        {acceptance_read} ROLLBACK;
    """, expected_error="requires the exact interrupted latest attempt")

    sql(database, f"""
        BEGIN; {acceptance_setup} {stage}
        UPDATE public.{commands} SET method = 'reply'
        WHERE id = '61000000-0000-4000-8000-000000000001';
        {check_acceptance} ROLLBACK;
    """, expected_error="requires a current disposition and transport audit")
    lose_session(database, acceptance_setup + stage, committed=False, function_name=acceptance_stage)
    assert sql(database, f"SELECT count(*) FROM {acceptance_table};") == "0"
    cleaned = sql(database, f"""
        BEGIN; {acceptance_setup} {stage}
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM {acceptance_table}; ROLLBACK;
    """)
    assert cleaned.splitlines()[-2] == "0"


    acceptance_preflight = "public.serverpod_calendar_preflight_timezone_freebusy_acceptance"

    def acceptance_plan(audits):
        return f"""
            SELECT * FROM {acceptance_preflight}('{upgrade}', 1, 1, '{timezone["iana"]}',
                '{timezone["tzfSha256"]}', {timezone["profile"]}, '2026f',
                '{timezone["tzfSha256"]}', {timezone["profile"]}, $audit${json.dumps(audits)}$audit$);
        """

    checked_plan = acceptance_plan({acceptance_delivery: "a" * 64})
    consistent_siblings = f"""
        UPDATE public.{deliveries} SET state = 'accepted' WHERE id = '{delivery_prefix}5';
    """
    closes_command = f"""
        UPDATE public.{deliveries} SET state = 'withdrawn', "terminalAt" = '2020-01-03',
            "leaseOwner" = NULL, "leaseToken" = NULL, "leaseUntil" = NULL
        WHERE "commandId" = '61000000-0000-4000-8000-000000000001' AND id <> '{acceptance_delivery}';
    """
    sql(database, f"BEGIN; {acceptance_setup} {stage} {checked_plan} ROLLBACK;",
        expected_error="found inconsistent command siblings")
    still_open = json.loads(sql(database,
        f"BEGIN; {acceptance_setup} {stage} {consistent_siblings} {checked_plan} ROLLBACK;").splitlines()[-2])
    assert still_open["writeRows"] == 1 and still_open["changedScopes"] == [10]
    assert still_open["acceptedDeliveries"][0]["deliveryId"] == acceptance_delivery
    assert still_open["terminalCommands"] == []
    last = json.loads(sql(database,
        f"BEGIN; {acceptance_setup} {stage} {closes_command} {checked_plan} ROLLBACK;").splitlines()[-2])
    assert last["writeRows"] == 2 and last["rewriteBytes"] > still_open["rewriteBytes"]
    assert last["terminalCommands"] == [{"scopeId": 10, "commandId": "61000000-0000-4000-8000-000000000001"}]
    sql(database, f"""
        BEGIN; {acceptance_setup} {stage} {consistent_siblings}
        {acceptance_plan({})} ROLLBACK;
    """, expected_error="Invalid free/busy transport audit digest")
    sql(database, f"""
        BEGIN; {acceptance_setup} {stage} {consistent_siblings}
        {acceptance_plan({acceptance_delivery: "a" * 64, "extra": "b" * 64})} ROLLBACK;
    """, expected_error="requires exact staged delivery coverage")


    nonacceptance_reader = "public.serverpod_calendar_read_timezone_freebusy_nonacceptance"
    nonacceptance_stage = "public.serverpod_calendar_stage_timezone_freebusy_nonacceptance"
    nonacceptance_check = "public.serverpod_calendar_check_timezone_freebusy_nonacceptance"
    nonacceptance_table = "public.serverpod_calendar_timezone_freebusy_nonacceptance"
    prior_attempt = "69000000-0000-4000-8000-000000000004"
    recapture_attempt = f"""
        UPDATE {delivery_work}
        SET input_digest = decode(
            {delivery_inventory}('{upgrade}', 1, 10, 'freeBusy', NULL, 1, '{acceptance_delivery}')
                #>> '{{items,0,inputDigest}}', 'hex')
        WHERE upgrade_id = '{upgrade}' AND delivery_id = '{acceptance_delivery}' AND family = 'freeBusy';
    """
    exact_retry = acceptance_setup + f"""
        UPDATE public.serverpod_calendar_fb_attempt SET ordinal = 2 WHERE id = '{acceptance_attempt}';
        INSERT INTO public.serverpod_calendar_fb_attempt
            (id, "scopeKey", "ownerKey", "deliveryId", generation, ordinal, "leaseOwner",
             "startedAt", "finishedAt", outcome, "payloadDigest")
        SELECT '{prior_attempt}', "scopeKey", "ownerKey", "deliveryId", generation, 1, "leaseOwner",
            '2019-12-30', '2019-12-31', 'uncertain', "payloadDigest"
        FROM public.serverpod_calendar_fb_attempt WHERE id = '{acceptance_attempt}';
        UPDATE public.{deliveries} SET "leaseFence" = 2, "attemptCount" = 2,
            "expiresAt" = '2099-12-30' WHERE id = '{acceptance_delivery}';
        UPDATE public.{commands} SET "expiresAt" = '2099-12-30'
        WHERE id = '61000000-0000-4000-8000-000000000001';
        {recapture_attempt}
    """
    retry_read = f"SELECT {nonacceptance_reader}({acceptance_args}, 8);"
    retry_binding = json.loads(sql(database,
        f"BEGIN; {exact_retry} {retry_read} ROLLBACK;").splitlines()[-2])
    assert retry_binding["attemptIds"] == [prior_attempt, acceptance_attempt]
    assert retry_binding["resetLease"] is True
    verified = {
        "inputDigest": retry_binding["inputDigest"],
        "outcomes": {prior_attempt: "notAccepted", acceptance_attempt: "notAccepted"},
    }

    def stage_retry(report=verified, audit="a"):
        return f"""
            SELECT * FROM {nonacceptance_stage}({acceptance_args}, 8,
                $audit${json.dumps(report)}$audit$, repeat('{audit}',64));
        """

    retry_check = f"SELECT {nonacceptance_check}({acceptance_args}, 8, repeat('a',64));"
    retry = stage_retry()
    retry_result = sql(database,
        f"BEGIN; {exact_retry} {retry} {retry} {retry_check} ROLLBACK;").splitlines()
    assert retry_result[-4:-2] == [retry_binding["inputDigest"]] * 2
    accounting = json.loads(retry_result[-2])
    assert accounting["writeRows"] == 1 and accounting["rewriteBytes"] > 0
    for outcomes in [
        {prior_attempt: "notAccepted"},
        dict(verified["outcomes"], **{acceptance_attempt: "unknown"}),
        dict(verified["outcomes"], extra="notAccepted"),
    ]:
        sql(database, f"BEGIN; {exact_retry} {stage_retry(dict(verified, outcomes=outcomes))} ROLLBACK;",
            expected_error="must cover every exact attempt")
    sql(database, f"BEGIN; {exact_retry} {retry} {stage_retry(audit='b')} ROLLBACK;",
        expected_error="conflicts with the recorded audit")
    sql(database, f"BEGIN; {exact_retry} {retry_read.replace(', 8)', ', 2)')} ROLLBACK;",
        expected_error="requires remaining retry attempts")
    sql(database, f"""
        BEGIN; {exact_retry}
        UPDATE public.{commands} SET "expiresAt" = now() WHERE id = '61000000-0000-4000-8000-000000000001';
        {retry_read} ROLLBACK;
    """, expected_error="requires an eligible retry window")
    sql(database, f"""
        BEGIN; {exact_retry} {retry}
        UPDATE public.{deliveries} SET "routeRef" = 'changed-route' WHERE id = '{acceptance_delivery}';
        {retry_check} ROLLBACK;
    """, expected_error="requires a current transport audit")

    queued_retry = exact_retry + f"""
        UPDATE public.{deliveries} SET state = 'queued',
            "leaseOwner" = NULL, "leaseToken" = NULL, "leaseUntil" = NULL WHERE id = '{acceptance_delivery}';
        UPDATE public.serverpod_calendar_fb_attempt SET outcome = 'uncertain', "finishedAt" = '2020-01-03'
        WHERE id = '{acceptance_attempt}';
        {recapture_attempt}
    """
    already_queued = json.loads(sql(database,
        f"BEGIN; {queued_retry} {retry_read} ROLLBACK;").splitlines()[-2])
    queued_stage = stage_retry(dict(verified, inputDigest=already_queued["inputDigest"]))
    queued_plan = json.loads(sql(database,
        f"BEGIN; {queued_retry} {queued_stage} {retry_check} ROLLBACK;").splitlines()[-2])
    assert queued_plan["writeRows"] == 0 and queued_plan["rewriteBytes"] == 0

    sql(database, f"BEGIN; {acceptance_setup} {stage} {retry_read} ROLLBACK;",
        expected_error="conflicts with a staged acceptance")
    exact_accept = json.loads(sql(database,
        f"BEGIN; {exact_retry} {acceptance_read} ROLLBACK;").splitlines()[-2])
    exact_report = {key: exact_accept[key] for key in ["inputDigest", "attemptId", "leaseFence", "payloadDigest", "routeDigest"]}
    sql(database, f"BEGIN; {exact_retry} {retry} {stage_acceptance(dict(exact_report, outcome='accepted'))} ROLLBACK;",
        expected_error="conflicts with staged non-acceptance")
    lose_session(database, exact_retry + retry, committed=False, function_name=nonacceptance_stage)
    assert sql(database, f"SELECT count(*) FROM {nonacceptance_table};") == "0"
    cleaned = sql(database, f"""
        BEGIN; {exact_retry} {retry}
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM {nonacceptance_table}; ROLLBACK;
    """)
    assert cleaned.splitlines()[-2] == "0"


    retry_source = f"""
        UPDATE public.{commands} SET "calendarId" = '{calendar}', arguments = '{{}}'
        WHERE id = '61000000-0000-4000-8000-000000000001';
    """
    approved_retry_setup = exact_retry + retry_source
    source_audit = json.loads(sql(database,
        f"BEGIN; {approved_retry_setup} {retry_read} ROLLBACK;").splitlines()[-2])
    source_stage = stage_retry(dict(verified, inputDigest=source_audit["inputDigest"]))
    audited_source_read = f"""
        SELECT public.serverpod_calendar_read_timezone_freebusy_data_free(
            {acceptance_args}, 8, repeat('a',64));
    """
    sql(database, f"BEGIN; {approved_retry_setup} {audited_source_read} ROLLBACK;",
        expected_error="requires a current transport audit")
    audited = json.loads(sql(database,
        f"BEGIN; {approved_retry_setup} {source_stage} {audited_source_read} ROLLBACK;").splitlines()[-2])
    assert audited["retryInputDigest"] == source_audit["inputDigest"]
    assert audited["action"] == "request"
    current_data_free = {"artifact": audited["currentArtifact"], "profile": audited["profile"],
                         "inputDigest": audited["inputDigest"]}
    target_data_free = dict(current_data_free, artifact=audited["candidateArtifact"])
    staged_retry_source = f"""
        SELECT * FROM public.serverpod_calendar_stage_timezone_freebusy_data_free(
            {acceptance_args}, $old${json.dumps(current_data_free)}$old$,
            $new${json.dumps(target_data_free)}$new$, repeat('b',64), 8, repeat('a',64));
    """
    checked_retry_source = f"""
        SELECT public.serverpod_calendar_check_timezone_freebusy_data_free(
            {acceptance_args}, repeat('b',64), 8, repeat('a',64));
    """
    staged_source = sql(database, f"""
        BEGIN; {approved_retry_setup} {source_stage} {staged_retry_source}
        {checked_retry_source} ROLLBACK;
    """).splitlines()
    assert staged_source[-3] == audited["inputDigest"]
    sql(database, f"""
        BEGIN; {approved_retry_setup} {source_stage} {staged_retry_source}
        {checked_retry_source.replace("repeat('a',64)", "repeat('c',64)")} ROLLBACK;
    """, expected_error="requires a current transport audit")
    sql(database, f"""
        BEGIN; {approved_retry_setup} {source_stage}
        UPDATE public.{deliveries} SET "routeRef" = 'changed-route' WHERE id = '{acceptance_delivery}';
        {audited_source_read} ROLLBACK;
    """, expected_error="requires a current transport audit")


    def terminalize_freebusy_siblings(command_id, *keep_ids):
        kept = ", ".join(f"'{delivery_id}'" for delivery_id in keep_ids)
        return f"""
            UPDATE public.{deliveries} SET state = 'withdrawn', "terminalAt" = '2020-01-03',
                "leaseUntil" = NULL, "leaseOwner" = NULL, "leaseToken" = NULL
            WHERE "commandId" = '{command_id}' AND id NOT IN ({kept});
        """

    data_retry_inventory = f"""
        DELETE FROM public.{deliveries} WHERE id = '{delivery_prefix}7';
        INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
        VALUES ('{upgrade}', 20, 'freeBusy', true);
        DELETE FROM {delivery_work} WHERE upgrade_id = '{upgrade}' AND family = 'freeBusy'
            AND delivery_id <> '{acceptance_delivery}';
        UPDATE {checkpoint_table} SET review_required = 1
        WHERE upgrade_id = '{upgrade}' AND scope_id = 10 AND family = 'freeBusy';
    """
    data_only_inventory = data_retry_inventory + terminalize_freebusy_siblings(data_free_command, acceptance_delivery)
    old_retry_build = {"iana": timezone["iana"], "sha256": timezone["tzfSha256"], "profile": timezone["profile"]}
    candidate_retry_build = dict(old_retry_build, iana="2026f")

    def retry_activation(retry_audits):
        return f"""
            SELECT public.serverpod_calendar_preflight_timezone_freebusy_command_bindings(
                '{upgrade}', 1, 1, $old${json.dumps(old_retry_build)}$old$,
                $new${json.dumps(candidate_retry_build)}$new$, '{{}}',
                $authority${json.dumps({acceptance_delivery: "b" * 64})}$authority$,
                $retry${json.dumps(retry_audits)}$retry$);
        """

    retry_audits = {acceptance_delivery: {"retryLimit": 8, "auditDigest": "a" * 64}}
    activated = json.loads(sql(database, f"""
        BEGIN; {approved_retry_setup} {source_stage} {staged_retry_source}
        {data_only_inventory} {retry_activation(retry_audits)} ROLLBACK;
    """).splitlines()[-2])
    assert activated["writeRows"] == 1 and activated["changedScopes"] == [10]
    assert activated["commandRewrites"] == [] and activated["retryRewrites"][0]["deliveryId"] == acceptance_delivery
    sql(database, f"""
        BEGIN; {approved_retry_setup} {source_stage} {staged_retry_source}
        {data_only_inventory} {retry_activation({})} ROLLBACK;
    """, expected_error="requires an unattempted delivery")
    sql(database, f"""
        BEGIN; {approved_retry_setup} {source_stage} {staged_retry_source}
        {data_only_inventory} {retry_activation(dict(retry_audits, extra=retry_audits[acceptance_delivery]))} ROLLBACK;
    """, expected_error="requires exact staged retry coverage")

    snapshot_read = f'''
        SELECT public.serverpod_calendar_read_timezone_freebusy_snapshot_inputs(
            '{upgrade}', 1, 10, '{delivery_prefix}1'
        );
    '''
    sql(database, snapshot_read, expected_error="does not have a captured snapshot command")

    def snapshot_setup(tentative_end):
        payload = "\r\n".join([
            "BEGIN:VCALENDAR", "VERSION:2.0", "PRODID:-//Synthetic//Snapshot//EN",
            "METHOD:REPLY", "BEGIN:VFREEBUSY", "UID:hidden-synthetic-snapshot",
            "DTSTAMP:20300103T000000Z", "DTSTART:20300103T000000Z", "DTEND:20300105T000000Z",
            "ORGANIZER:mailto:synthetic-organizer@example.invalid",
            "ATTENDEE:mailto:synthetic-attendee@example.invalid",
            "FREEBUSY;FBTYPE=BUSY:20300103T000000Z/20300104T000000Z",
            f"FREEBUSY;FBTYPE=BUSY-TENTATIVE:20300104T090000Z/{tentative_end}",
            "END:VFREEBUSY", "END:VCALENDAR", "",
        ])
        payload_bytes = payload.encode()
        wire = b64encode(payload_bytes).decode()
        return f'''
            UPDATE public.{commands}
            SET action = 'share', method = 'reply', "calendarId" = '{calendar}',
                payload = convert_from(decode('{wire}', 'base64'), 'UTF8'),
                "payloadDigest" = '{sha256(payload_bytes).hexdigest()}'
            WHERE id = '61000000-0000-4000-8000-000000000001';
        '''
    def snapshot_capture(tentative_end):
        setup = snapshot_setup(tentative_end)
        return json.loads(sql(database,
            f"BEGIN; {two_rules} {setup} {snapshot_read} ROLLBACK;").splitlines()[-2])

    snapshot_page = snapshot_capture("20300104T100000Z")
    snapshot_result = proof_cli(snapshot_page, mode="--freebusy-snapshot")
    assert snapshot_result.returncode == 0, snapshot_result.stderr
    snapshot_report = json.loads(snapshot_result.stdout)
    assert snapshot_report["outcome"] == "unchanged", snapshot_report
    assert snapshot_report["partition"]["current"] == snapshot_report["partition"]["candidate"]
    assert snapshot_report["partition"]["current"]["intervals"] == 2
    assert snapshot_report["bookingInputDigest"] == paired["bookings"]["inputDigest"]
    assert snapshot_report["payloadDigest"] == snapshot_page["payloadDigest"]
    assert "hidden-synthetic-snapshot" not in snapshot_result.stdout
    assert "example.invalid" not in snapshot_result.stdout
    stale_snapshot_result = proof_cli(snapshot_capture("20300104T110000Z"), mode="--freebusy-snapshot")
    assert stale_snapshot_result.returncode == 0, stale_snapshot_result.stderr
    stale_snapshot = json.loads(stale_snapshot_result.stdout)
    assert stale_snapshot["reason"] == "storedSnapshotMismatch" and "partition" not in stale_snapshot
    changed_payload = {**snapshot_page, "payload": snapshot_page["payload"] + " "}
    rejected = proof_cli(changed_payload, mode="--freebusy-snapshot")
    assert rejected.returncode != 0 and not rejected.stdout


    snapshot_recorder = "public.serverpod_calendar_record_timezone_freebusy_snapshot"
    snapshot_evidence_table = "public.serverpod_calendar_timezone_freebusy_snapshot_evidence"

    def record_snapshot(report):
        return f'''
            SELECT * FROM {snapshot_recorder}(
                '{upgrade}', 1, 10, '{delivery_prefix}1', $report${json.dumps(report)}$report$
            );
        '''

    good_snapshot_setup = snapshot_setup("20300104T100000Z")
    snapshot_stmt = record_snapshot(snapshot_report)
    wrong_partition = deepcopy(snapshot_report)
    wrong_partition["partition"]["candidate"]["intervals"] = 1001
    sql(database, f"BEGIN; {two_rules} {good_snapshot_setup} {record_snapshot(wrong_partition)} ROLLBACK;",
        expected_error="exceeds its interval limit")
    sql(database, f"BEGIN; {two_rules} {snapshot_setup('20300104T110000Z')} {snapshot_stmt} ROLLBACK;",
        expected_error="does not match the current capture")
    blocker_statement = record_snapshot(stale_snapshot)
    blocked_save = sql(database,
        f"BEGIN; {two_rules} {snapshot_setup('20300104T110000Z')} {blocker_statement} {blocker_statement} ROLLBACK;")
    assert blocked_save.splitlines()[-3:-1] == ["1", "0"]

    organizer_delivery = "63000000-0000-4000-8000-000000000001"
    organizer_publication = "63000000-0000-4000-8000-000000000002"
    organizer_meeting = "63000000-0000-4000-8000-000000000003"
    organizer_setup = f'''
        INSERT INTO public.serverpod_calendar_scheduling_meeting
            (id, "scopeKey", "calendarId", "eventId", "organizerAddress", "authorityRef",
             revision, generation, "createdAt", "updatedAt")
        VALUES ('{organizer_meeting}', 'synthetic-source-inventory', '{calendar}',
            '50000000-0000-4000-8000-000000000001', 'synthetic-organizer@example.test',
            'synthetic-private-authority', 1, 1, now(), now());
        INSERT INTO public.serverpod_calendar_scheduling_publication
            (id, "scopeKey", "meetingId", generation, method, "protocolUid", sequence, stamp,
             snapshot, projection, payload, "payloadDigest", recipients, "commandId", "actorId",
             "requestDigest", "expectedRevision", "eventRevision", "createdAt", "expiresAt", outcome)
        VALUES ('{organizer_publication}', 'synthetic-source-inventory', '{organizer_meeting}', 1, 'REQUEST',
            'synthetic-private-uid', 1, now(), 'synthetic-private-snapshot', 'synthetic-private-projection',
            'synthetic-private-wire', encode(sha256(convert_to('synthetic-private-wire', 'UTF8')), 'hex'),
            '["synthetic-recipient@example.test"]', gen_random_uuid(), 'synthetic-private-actor',
            repeat('a',64), 1, 1, now(), now() + interval '1 day', 'pending');
        UPDATE public.serverpod_calendar_scheduling_meeting
        SET "latestPublicationId" = '{organizer_publication}' WHERE id = '{organizer_meeting}';
        INSERT INTO public.serverpod_calendar_scheduling_delivery
            (id, "scopeKey", "publicationId", "recipientAddress", "routeRef", "nextAttemptAt")
        VALUES ('{organizer_delivery}', 'synthetic-source-inventory', '{organizer_publication}',
            'synthetic-recipient@example.test', 'synthetic-private-route', now());
    '''
    organizer_read = f'''
        SELECT public.serverpod_calendar_read_timezone_organizer_delivery_evidence(
            '{upgrade}', 1, 10, '{organizer_delivery}'
        );
    '''
    organizer_capture = capture_delivery("organizerScheduling")
    organizer_attempt = f'''
        INSERT INTO public.serverpod_calendar_scheduling_attempt
            ("deliveryId", "attemptNumber", "leaseToken", "leaseFence", "startedAt", outcome, "adapterReceipt")
        VALUES ('{organizer_delivery}', 1, gen_random_uuid(), 1, now(), 'uncertain', 'synthetic-private-receipt');
    '''

    def organizer_evidence(extra=""):
        result = sql(database, f"BEGIN; {organizer_setup} {organizer_capture} {extra} {organizer_read} ROLLBACK;")
        assert "synthetic-private" not in result and "@example.test" not in result
        return json.loads(result.splitlines()[-2])

    sql(database, f"BEGIN; {organizer_setup} {organizer_read} ROLLBACK;",
        expected_error="requires captured unresolved work in a completed inventory")
    organizer_clean = organizer_evidence()
    assert organizer_clean["sourceRequirement"] == "publicationProjectionRequired"
    assert organizer_clean["transportRequirement"] == "unattempted" and organizer_clean["observedAttempts"] == 0
    organizer_review = organizer_evidence(organizer_attempt)
    assert organizer_review["transportRequirement"] == "requiresReview" and organizer_review["observedAttempts"] == 1
    assert organizer_review["attemptDigest"] != organizer_clean["attemptDigest"]
    # Each separate setup generates its own delivery key.
    assert len(organizer_review["commandInputDigest"]) == 64
    organizer_invalid = organizer_evidence(f"""
        UPDATE public.serverpod_calendar_scheduling_publication
        SET payload = 'edited-synthetic-wire' WHERE id = '{organizer_publication}';
    """)
    assert organizer_invalid["sourceRequirement"] == "publicationUnavailable"
    assert organizer_invalid["commandInputDigest"] is None
    sql(database, f"""BEGIN; {organizer_setup} {organizer_capture}
        UPDATE public.serverpod_calendar_scheduling_delivery SET "attemptCount" = 1
        WHERE id = '{organizer_delivery}'; {organizer_read} ROLLBACK;
        """, expected_error="observation changed")

    organizer_wire_read = f'''
        SELECT public.serverpod_calendar_read_timezone_organizer_wire(
            '{upgrade}', 1, 10, '{organizer_delivery}'
        );
    '''
    organizer_wire = "\r\n".join([
        "BEGIN:VCALENDAR", "VERSION:2.0", "PRODID:-//Synthetic timezone fixture//EN", "METHOD:REQUEST",
        "BEGIN:VTIMEZONE", "TZID:UTC", "BEGIN:STANDARD", "DTSTART:19000101T000000",
        "TZOFFSETFROM:+0000", "TZOFFSETTO:+0000", "END:STANDARD", "END:VTIMEZONE",
        "BEGIN:VEVENT", "UID:synthetic-private-uid", "DTSTAMP:20300103T090000Z",
        "DTSTART;TZID=UTC:20300104T090000", "SUMMARY:Synthetic private wire summary",
        "ORGANIZER:mailto:synthetic-organizer@example.test",
        "ATTENDEE:mailto:synthetic-recipient@example.test", "END:VEVENT", "END:VCALENDAR", "",
    ])


    def organizer_wire_setup(payload, uid="synthetic-private-uid"):
        payload_bytes = payload.encode()
        digest = sha256(payload_bytes).hexdigest()
        return f'''
            {organizer_setup} {organizer_capture}
            UPDATE public.serverpod_calendar_scheduling_publication
            SET payload = convert_from(decode('{payload_bytes.hex()}', 'hex'), 'UTF8'), "payloadDigest" = '{digest}', "protocolUid" = '{uid}'
            WHERE id = '{organizer_publication}';
        '''

    def captured_organizer_wire(payload, uid="synthetic-private-uid"):
        result = sql(database, f"BEGIN; {organizer_wire_setup(payload, uid)} {organizer_wire_read} ROLLBACK;")
        return json.loads(result.splitlines()[-2])

    wire_page = captured_organizer_wire(organizer_wire)
    assert "Synthetic private wire summary" in wire_page["wireInputJson"]
    wire_proof = proof_cli(wire_page, mode="--organizer-wire")
    assert wire_proof.returncode == 0, wire_proof.stderr
    wire_result = json.loads(wire_proof.stdout)
    assert wire_result["outcome"] == "wireEquivalent" and wire_result["zoneCount"] == 1, wire_result
    assert wire_result["wireInputDigest"] == wire_page["wireInputDigest"]
    assert "private" not in wire_proof.stdout and "@example.test" not in wire_proof.stdout and '"UTC"' not in wire_proof.stdout

    tampered_wire = {**wire_page, "wireInputDigest": "0" * 64}
    bad_capture = proof_cli(tampered_wire, mode="--organizer-wire")
    assert bad_capture.returncode != 0 and "input digest mismatch" in bad_capture.stderr
    bad_uid = proof_cli(captured_organizer_wire(organizer_wire, "other-uid"), mode="--organizer-wire")
    assert bad_uid.returncode == 0, bad_uid.stderr
    assert json.loads(bad_uid.stdout)["reason"] == "publicationIdentityMismatch"
    invalid_wire = proof_cli(captured_organizer_wire("not an iCalendar packet"), mode="--organizer-wire")
    assert invalid_wire.returncode == 0, invalid_wire.stderr
    assert json.loads(invalid_wire.stdout)["reason"] == "invalidPublicationWire"

    organizer_checkpoint_read = f'''
        SELECT public.serverpod_calendar_read_timezone_organizer_checkpoint(
            '{upgrade}', 1, 10, '{organizer_delivery}'
        );
    '''
    checkpoint_capture = sql(database,
        f"BEGIN; {organizer_wire_setup(organizer_wire)} {organizer_checkpoint_read} ROLLBACK;")
    checkpoint_page = json.loads(checkpoint_capture.splitlines()[-2])
    private_checkpoint = json.loads(checkpoint_page["checkpointInputJson"])
    assert private_checkpoint["publication"]["stamp"].endswith("Z")
    assert private_checkpoint["publication"]["payload"] == organizer_wire
    bad_checkpoint = proof_cli(checkpoint_page, mode="--organizer-checkpoint")
    assert bad_checkpoint.returncode == 0, bad_checkpoint.stderr
    checkpoint_result = json.loads(bad_checkpoint.stdout)
    assert checkpoint_result["outcome"] == "blocked"
    assert checkpoint_result["reason"] == "invalidRetainedCheckpoint"
    assert checkpoint_result["checkpointInputDigest"] == checkpoint_page["checkpointInputDigest"]
    assert "private" not in bad_checkpoint.stdout and "@example.test" not in bad_checkpoint.stdout

    assert checkpoint_result["validatedArtifact"] == "current"
    wrong_candidate_build = proof_cli(checkpoint_page, mode="--organizer-checkpoint-candidate")
    assert wrong_candidate_build.returncode != 0
    assert "Candidate artifact must match the proof tool build" in wrong_candidate_build.stderr

    # These synthetic manifests share identical bytes. Swap their release
    # labels so the installed build exercises the candidate validation path.
    swapped_checkpoint = deepcopy(private_checkpoint)
    checkpoint_evidence = swapped_checkpoint["deliveryEvidence"]
    checkpoint_evidence["currentArtifact"], checkpoint_evidence["candidateArtifact"] = (
        checkpoint_evidence["candidateArtifact"], checkpoint_evidence["currentArtifact"])
    swapped_input = json.dumps(swapped_checkpoint)
    swapped_page = {
        "checkpointInputJson": swapped_input,
        "checkpointInputDigest": sha256(swapped_input.encode()).hexdigest(),
    }
    candidate_checkpoint = proof_cli(
        swapped_page, mode="--organizer-checkpoint-candidate", swap_artifact_labels=True)
    assert candidate_checkpoint.returncode == 0, candidate_checkpoint.stderr
    candidate_result = json.loads(candidate_checkpoint.stdout)
    assert candidate_result["validatedArtifact"] == "candidate"
    assert candidate_result["reason"] == "invalidRetainedCheckpoint"
    assert candidate_result["checkpointInputDigest"] == swapped_page["checkpointInputDigest"]
    wrong_current_build = proof_cli(swapped_page, mode="--organizer-checkpoint", swap_artifact_labels=True)
    assert wrong_current_build.returncode != 0
    assert "Current artifact must match the proof tool build" in wrong_current_build.stderr

    refs_read = f'''
        SELECT public.serverpod_calendar_read_timezone_freebusy_source_refs(
            '{upgrade}', 1, 10, '{delivery_prefix}1'
        );
    '''

    def capture_refs(setup):
        return json.loads(sql(database,
            f"BEGIN; {good_snapshot_setup} {setup} {refs_read} ROLLBACK;").splitlines()[-2])

    missing_refs = proof_cli(capture_refs(two_rules), mode="--freebusy-source-refs")
    assert missing_refs.returncode == 0, missing_refs.stderr
    assert json.loads(missing_refs.stdout)["reason"] == "sourceSetChanged"

    # The digest below comes from the native encoder for the fixture's UTC event.
    event_digest = "972437d9851003f1fc0c993c44aa4c7d4a74933dfced41c4cff870fc300598e9"
    event_id = "50000000-0000-4000-8000-000000000001"
    only_event = f'''
        UPDATE public.serverpod_calendar_availability SET "deletedAt" = now()
        WHERE "calendarId" = '{calendar}';
        INSERT INTO public.serverpod_calendar_fb_source_ref
            ("scopeKey", "ownerKey", "commandId", "sourceKey", "eventId", revision, "contentDigest")
        VALUES ('synthetic-source-inventory', 'Synthetic private owner',
            '61000000-0000-4000-8000-000000000001', 'event:{event_id}', '{event_id}', 1, '{event_digest}');
    '''
    matched_page = capture_refs(only_event)
    proved_refs = proof_cli(matched_page, mode="--freebusy-source-refs")
    assert proved_refs.returncode == 0, proved_refs.stderr
    matched_refs = json.loads(proved_refs.stdout)
    assert matched_refs["outcome"] == "matched", matched_refs
    assert matched_refs["verifiedSources"] == 1
    assert matched_refs["sourceInputDigest"] == matched_page["sourceInputDigest"]
    assert "private" not in proved_refs.stdout.lower() and event_digest not in proved_refs.stdout

    changed_content = f'''
        UPDATE public.serverpod_calendar_event_data
        SET content = jsonb_set(content::jsonb, '{{summary}}', '"Edited synthetic text"'::jsonb)::json
        WHERE "eventId" = '{event_id}';
    '''
    mismatched_refs = proof_cli(capture_refs(only_event + changed_content), mode="--freebusy-source-refs")
    assert mismatched_refs.returncode == 0, mismatched_refs.stderr
    changed_refs = json.loads(mismatched_refs.stdout)
    assert changed_refs["reason"] == "sourceContentChanged", changed_refs
    assert changed_refs["blockedSource"] == event_id and changed_refs["blockedFamily"] == "event"
    assert changed_refs["bookingInputDigest"] == matched_refs["bookingInputDigest"]

    refs_recorder = "public.serverpod_calendar_record_timezone_freebusy_source_refs"
    refs_evidence_table = "public.serverpod_calendar_timezone_freebusy_source_ref_evidence"

    def record_refs(report):
        return f"SELECT * FROM {refs_recorder}('{upgrade}', 1, 10, '{delivery_prefix}1', $report${json.dumps(report)}$report$);"

    matched_stmt = record_refs(matched_refs)
    blocked_refs_stmt = record_refs(changed_refs)
    sql(database, f"BEGIN; {good_snapshot_setup} {only_event} {changed_content} {matched_stmt} ROLLBACK;",
        expected_error="does not match the current capture")
    wrong_count = {**matched_refs, "verifiedSources": 2}
    unknown_source = {**changed_refs, "blockedSource": calendar}
    sql(database, f"BEGIN; {good_snapshot_setup} {only_event} {record_refs(wrong_count)} ROLLBACK;",
        expected_error="Invalid free/busy source reference match")
    sql(database, f"BEGIN; {good_snapshot_setup} {only_event} {changed_content} {record_refs(unknown_source)} ROLLBACK;",
        expected_error="Invalid free/busy source reference blocker")
    matched_save = sql(database,
        f"BEGIN; {good_snapshot_setup} {only_event} {matched_stmt} {matched_stmt} ROLLBACK;")
    assert matched_save.splitlines()[-3:-1] == ["1", "0"]
    blocked_refs_save = sql(database,
        f"BEGIN; {good_snapshot_setup} {only_event} {changed_content} {blocked_refs_stmt} ROLLBACK;")
    assert blocked_refs_save.splitlines()[-2] == "1"
    assert sql(database, f"SELECT count(*) FROM {refs_evidence_table};") == "0"


    carry_forward = f"""
        SELECT public.serverpod_calendar_read_timezone_freebusy_carry_forward(
            '{upgrade}', 1, 10, '{delivery_prefix}1');
    """
    carry_delivery_id = delivery_prefix + "1"
    carry_command_id = "61000000-0000-4000-8000-000000000001"
    carry_source_id = "64000000-0000-4000-8000-000000000001"

    def carry_setup(action):
        method = "PUBLISH" if action == "publish" else "REPLY"
        lines = [
            "BEGIN:VCALENDAR", "VERSION:2.0", "PRODID:-//Synthetic//Snapshot//EN",
            f"METHOD:{method}", "BEGIN:VFREEBUSY", "UID:hidden-synthetic-snapshot",
            "DTSTAMP:20300103T000000Z", "DTSTART:20300103T000000Z", "DTEND:20300105T000000Z",
            "ORGANIZER:mailto:synthetic-organizer@example.invalid",
        ]
        if action == "share":
            lines.append("ATTENDEE:mailto:synthetic-attendee@example.invalid")
        lines.extend(["FREEBUSY;FBTYPE=BUSY-TENTATIVE:20300104T090000Z/20300104T100000Z",
                      "END:VFREEBUSY", "END:VCALENDAR", ""])
        payload = "\r\n".join(lines).encode()
        wire = b64encode(payload).decode()
        source = ""
        if action == "share":
            source = f"""
                INSERT INTO public.serverpod_calendar_fb_source
                    (id, "scopeKey", "ownerKey", method, "payloadDigest", "byteCount",
                    payload, "sourceStamp", "receivedAt", "expiresAt")
                VALUES ('{carry_source_id}', 'synthetic-source-inventory', 'Synthetic private owner',
                    'request', encode(sha256(convert_to('synthetic-retained-request', 'UTF8')), 'hex'), 26,
                    'synthetic-retained-request', now(), now(), now() + interval '1 day');
            """
        source_id = "NULL" if action == "publish" else f"'{carry_source_id}'"
        return f"""
            {only_event} {source}
            UPDATE public.{commands} SET action = '{action}', method = '{method.lower()}',
                "calendarId" = '{calendar}', "sourceId" = {source_id}, "expiresAt" = '2099-12-30 00:00:00',
                "timezoneIdentity" = repeat('a',64), "calculationProfile" = 1, arguments = '{{}}',
                payload = convert_from(decode('{wire}', 'base64'), 'UTF8'),
                "payloadDigest" = '{sha256(payload).hexdigest()}'
            WHERE id = '{carry_command_id}';
            UPDATE public.{deliveries} SET "authorityRef" = 'Synthetic private authority'
            WHERE id = '{carry_delivery_id}';
        """

    for action in ["publish", "share"]:
        setup = carry_setup(action)
        snapshot_capture = json.loads(sql(database,
            f"BEGIN; {setup} {snapshot_read} ROLLBACK;").splitlines()[-2])
        source_capture = json.loads(sql(database,
            f"BEGIN; {setup} {refs_read} ROLLBACK;").splitlines()[-2])
        snapshot_check = proof_cli(snapshot_capture, mode="--freebusy-snapshot")
        source_check = proof_cli(source_capture, mode="--freebusy-source-refs")
        assert snapshot_check.returncode == source_check.returncode == 0, (snapshot_check.stderr, source_check.stderr)
        snapshot_proof = json.loads(snapshot_check.stdout)
        source_proof = json.loads(source_check.stdout)
        assert snapshot_proof["outcome"] == "unchanged", snapshot_proof
        assert source_proof["outcome"] == "matched", source_proof
        proofs = record_snapshot(snapshot_proof) + record_refs(source_proof)
        sql(database, f"BEGIN; {setup} {carry_forward} ROLLBACK;",
            expected_error="requires equivalent snapshot and matched source proofs")
        replay = sql(database, f"BEGIN; {setup} {proofs} {carry_forward} {carry_forward} ROLLBACK;").splitlines()
        carry = json.loads(replay[-2])
        assert carry == json.loads(replay[-3]) and carry["action"] == action
        assert len(carry["carryForwardDigest"]) == 64 and "private" not in replay[-2].lower()
        assert "example.invalid" not in replay[-2]
        changed_route = f"""
            UPDATE public.{deliveries} SET "routeRef" = 'changed-route' WHERE id = '{carry_delivery_id}';
        """
        changed = json.loads(sql(database,
            f"BEGIN; {setup} {proofs} {changed_route} {carry_forward} ROLLBACK;").splitlines()[-2])
        assert carry["routeBindingDigest"] != changed["routeBindingDigest"]
        assert carry["carryForwardDigest"] != changed["carryForwardDigest"]

        if action == "publish":
            snapshot_retry_setup = setup + exact_retry
            snapshot_retry_audit = json.loads(sql(database,
                f"BEGIN; {snapshot_retry_setup} {retry_read} ROLLBACK;").splitlines()[-2])
            snapshot_transport = stage_retry(dict(verified, inputDigest=snapshot_retry_audit["inputDigest"]))
            retry_snapshot = json.loads(sql(database, f"""
                BEGIN; {snapshot_retry_setup}
                {snapshot_read.replace(carry_delivery_id, acceptance_delivery)} ROLLBACK;
            """).splitlines()[-2])
            retry_refs = json.loads(sql(database, f"""
                BEGIN; {snapshot_retry_setup}
                {refs_read.replace(carry_delivery_id, acceptance_delivery)} ROLLBACK;
            """).splitlines()[-2])
            old_coverage = proof_cli(retry_snapshot, mode="--freebusy-snapshot")
            old_refs = proof_cli(retry_refs, mode="--freebusy-source-refs")
            assert old_coverage.returncode == old_refs.returncode == 0
            coverage_proof = json.loads(old_coverage.stdout)
            retry_source_proof = json.loads(old_refs.stdout)
            proofs_for_retry = (
                record_snapshot(coverage_proof).replace(carry_delivery_id, acceptance_delivery)
                + record_refs(retry_source_proof).replace(carry_delivery_id, acceptance_delivery)
            )
            requested_snapshot_retry = f"""
                SELECT public.serverpod_calendar_read_timezone_freebusy_carry_forward(
                    {acceptance_args}, 8, repeat('a',64));
            """
            sql(database, f"BEGIN; {snapshot_retry_setup} {requested_snapshot_retry} ROLLBACK;",
                expected_error="requires a current transport audit")
            history = json.loads(sql(database, f"""
                BEGIN; {snapshot_retry_setup} {snapshot_transport} {proofs_for_retry}
                {requested_snapshot_retry} ROLLBACK;
            """).splitlines()[-2])
            assert history["retryInputDigest"] == snapshot_retry_audit["inputDigest"]
            assert history["action"] == "publish" and history["deliveryId"] == acceptance_delivery
            sql(database, f"""
                BEGIN; {snapshot_retry_setup} {snapshot_transport} {proofs_for_retry}
                UPDATE public.{deliveries} SET "routeRef" = 'changed-route' WHERE id = '{acceptance_delivery}';
                {requested_snapshot_retry} ROLLBACK;
            """, expected_error="requires a current transport audit")

        if action == "publish":

            snapshot_retry_siblings = f"""
                UPDATE public.{deliveries} SET state = 'withdrawn', "terminalAt" = '2020-01-03',
                    "leaseUntil" = NULL, "leaseOwner" = NULL, "leaseToken" = NULL
                WHERE "commandId" = '{carry_command_id}' AND id <> '{acceptance_delivery}';
            """
            snapshot_authorizations = {acceptance_delivery: {
                "carryForwardDigest": history["carryForwardDigest"], "hostAuthorityDigest": "b" * 64,
                "retryLimit": 8, "retryAuditDigest": "a" * 64,
            }}
            saved_build = dict(old_retry_build, occurrenceIdentity="a" * 64)
            target_build = dict(candidate_retry_build, occurrenceIdentity="b" * 64)
            stage_retry_snapshot = f"""
                SELECT public.serverpod_calendar_stage_timezone_freebusy_command_binding(
                    '{upgrade}', 1, 10, '{carry_command_id}', $old${json.dumps(saved_build)}$old$,
                    $new${json.dumps(target_build)}$new$, $deliveries${json.dumps(snapshot_authorizations)}$deliveries$);
            """

            def snapshot_activation(retries):
                return f"""
                    SELECT public.serverpod_calendar_preflight_timezone_freebusy_command_bindings(
                        '{upgrade}', 1, 1, $old${json.dumps(saved_build)}$old$,
                        $new${json.dumps(target_build)}$new$,
                        $commands${json.dumps({carry_command_id: snapshot_authorizations})}$commands$,
                        '{{}}', $retry${json.dumps(retries)}$retry$);
                """

            staged_snapshot_setup = (snapshot_retry_setup + snapshot_transport + proofs_for_retry
                                     + snapshot_retry_siblings + stage_retry_snapshot + data_retry_inventory)
            snapshot_cost = json.loads(sql(database, f"""
                BEGIN; {staged_snapshot_setup} {snapshot_activation(retry_audits)} ROLLBACK;
            """).splitlines()[-2])
            assert snapshot_cost["writeRows"] == 2 and snapshot_cost["rewriteBytes"] > 64
            assert snapshot_cost["changedScopes"] == [10]
            assert snapshot_cost["commandRewrites"][0]["commandId"] == carry_command_id
            assert snapshot_cost["retryRewrites"][0]["deliveryId"] == acceptance_delivery
            sql(database, f"""
                BEGIN; {staged_snapshot_setup} {snapshot_activation({})} ROLLBACK;
            """, expected_error="requires the exact snapshot retry audit")

            old_build = {"iana": timezone["iana"], "sha256": timezone["tzfSha256"],
                         "profile": timezone["profile"], "occurrenceIdentity": "a" * 64}
            candidate_build = dict(old_build, iana="2026f", occurrenceIdentity="b" * 64)
            authorized = {carry_delivery_id: {"carryForwardDigest": carry["carryForwardDigest"],
                                              "hostAuthorityDigest": "c" * 64}}
            binding_table = "public.serverpod_calendar_timezone_freebusy_command_binding"
            binding_stage = "public.serverpod_calendar_stage_timezone_freebusy_command_binding"
            binding_check = "public.serverpod_calendar_check_timezone_freebusy_command_binding"

            def binding_call(function, current=old_build, candidate=candidate_build, siblings=authorized):
                return f"""
                    SELECT * FROM {function}('{upgrade}', 1, 10, '{carry_command_id}',
                        $old${json.dumps(current)}$old$, $new${json.dumps(candidate)}$new$,
                        $siblings${json.dumps(siblings)}$siblings$
                    );
                """

            staged = binding_call(binding_stage)
            checked = binding_call(binding_check)
            sql(database, f"BEGIN; {setup} {proofs} {staged} ROLLBACK;",
                expected_error="requires authority for every pending sibling")
            other_siblings = ", ".join(f"'{delivery_prefix}{suffix}'" for suffix in [2, 4, 5, 6])
            separate_siblings = f"""
                WITH replacement AS (
                    INSERT INTO public.{commands} ("scopeKey", "ownerKey", "commandId", "criteriaDigest",
                        method, action, stamp, "payloadDigest", "byteCount",
                        generation, receipt, "createdAt", "expiresAt")
                    SELECT "scopeKey", "ownerKey", gen_random_uuid(), "criteriaDigest",
                        'request', 'request', stamp, "payloadDigest", 0,
                        generation, receipt, "createdAt", "expiresAt"
                    FROM public.{commands} WHERE id = '{carry_command_id}'
                    RETURNING id
                )
                UPDATE public.{deliveries} SET "commandId" = replacement.id FROM replacement
                WHERE public.{deliveries}.id IN ({other_siblings});
            """
            isolated = setup + proofs + separate_siblings
            sql(database, f"BEGIN; {isolated} {checked} ROLLBACK;",
                expected_error="requires an exact current stage")
            sql(database, f"BEGIN; {isolated} {binding_call(binding_stage, candidate=dict(candidate_build, iana='2026g'))} ROLLBACK;",
                expected_error="requires the exact pending artifacts")
            sql(database, f"BEGIN; {isolated} {binding_call(binding_stage, current=dict(old_build, occurrenceIdentity='d' * 64))} ROLLBACK;",
                expected_error="requires the current command and saved identity")
            sql(database, f"BEGIN; {isolated} {binding_call(binding_stage, siblings=dict(authorized, extra=authorized[carry_delivery_id]))} ROLLBACK;",
                expected_error="requires exact pending sibling coverage")
            identity_query = f"""SELECT "timezoneIdentity" FROM public.{commands} WHERE id = '{carry_command_id}';"""
            binding_result = sql(database,
                f"BEGIN; {isolated} {staged} {staged} {checked} {identity_query} ROLLBACK;").splitlines()
            first_stage, retry_stage, confirmed_stage = (json.loads(value) for value in binding_result[-5:-2])
            assert first_stage == retry_stage == confirmed_stage
            assert first_stage["writeRows"] == 1 and first_stage["rewriteBytes"] == 64
            assert first_stage["pendingCount"] == 1 and binding_result[-2] == "a" * 64
            different_target = dict(candidate_build, occurrenceIdentity="d" * 64)
            sql(database, f"BEGIN; {isolated} {staged} {binding_call(binding_stage, candidate=different_target)} ROLLBACK;",
                expected_error="conflicts with the recorded stage")
            sql(database, f"BEGIN; {isolated} {staged} {binding_call(binding_check, candidate=different_target)} ROLLBACK;",
                expected_error="requires an exact current stage")
            sql(database, f"BEGIN; {isolated} {staged} {changed_route} {checked} ROLLBACK;",
                expected_error="sibling evidence changed")
            lose_session(database, isolated + staged, committed=False, function_name=binding_stage)
            assert sql(database, f"SELECT count(*) FROM {binding_table};") == "0"
            cleaned = sql(database, f"""
                BEGIN; {isolated} {staged}
                SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
                SELECT count(*) FROM {binding_table}; ROLLBACK;
            """)
            assert cleaned.splitlines()[-2] == "0"


            preflight_function = "public.serverpod_calendar_preflight_timezone_freebusy_command_bindings"

            def preflight(authority):
                return f"""
                    SELECT * FROM {preflight_function}('{upgrade}', 1, 1,
                        $old${json.dumps(old_build)}$old$, $new${json.dumps(candidate_build)}$new$,
                        $approved${json.dumps(authority)}$approved$);
                """

            mixed_setup = setup + acceptance_setup + proofs + terminalize_freebusy_siblings(
                carry_command_id, carry_delivery_id, acceptance_delivery)
            mixed_capture = json.loads(sql(database,
                f"BEGIN; {mixed_setup} {acceptance_read} ROLLBACK;").splitlines()[-2])
            mixed_report = {key: mixed_capture[key] for key in accepted if key != "outcome"}
            mixed_acceptance = stage_acceptance(dict(mixed_report, outcome="accepted"))
            mixed_authority = authorized | {acceptance_delivery: {"acceptanceAuditDigest": "a" * 64}}
            mixed_binding = binding_call(binding_stage, siblings=mixed_authority)
            mixed_inventory = data_retry_inventory.replace(
                f"delivery_id <> '{acceptance_delivery}'",
                f"delivery_id NOT IN ('{acceptance_delivery}', '{carry_delivery_id}')").replace(
                "review_required = 1", "review_required = 2")

            def mixed_preflight(authority, audits, retries=None):
                return f"""
                    SELECT * FROM {preflight_function}('{upgrade}', 1, 1,
                        $old${json.dumps(old_build)}$old$, $new${json.dumps(candidate_build)}$new$,
                        $approved${json.dumps(authority)}$approved$, '{{}}',
                        $retry${json.dumps(retries or {})}$retry$, $audits${json.dumps(audits)}$audits$);
                """

            staged_mixed = mixed_setup + mixed_acceptance + mixed_inventory + mixed_binding
            mixed_call = mixed_preflight({carry_command_id: mixed_authority}, {acceptance_delivery: "a" * 64})
            mixed_plan = json.loads(sql(database,
                f"BEGIN; {staged_mixed} {mixed_call} ROLLBACK;").splitlines()[-2])
            assert mixed_plan["writeRows"] == 2 and mixed_plan["changedScopes"] == [10]
            assert mixed_plan["terminalCommands"] == []
            assert mixed_plan["acceptedDeliveries"][0]["deliveryId"] == acceptance_delivery
            assert mixed_plan["commandRewrites"][0]["commandId"] == carry_command_id
            sql(database, f"BEGIN; {staged_mixed} {mixed_preflight({carry_command_id: mixed_authority}, {})} ROLLBACK;",
                expected_error="Invalid free/busy transport audit digest")
            sql(database, f"""
                BEGIN; {staged_mixed}
                {mixed_preflight({carry_command_id: authorized}, {acceptance_delivery: "a" * 64})} ROLLBACK;
            """, expected_error="unresolved or unstaged delivery work")
            sql(database, f"""
                BEGIN; {staged_mixed}
                UPDATE public.{deliveries} SET state = 'queued', "terminalAt" = NULL
                WHERE id = '{delivery_prefix}4';
                {mixed_call} ROLLBACK;
            """, expected_error="incomplete or inconsistent command siblings")

            terminal_setup = (setup + acceptance_setup + mixed_acceptance + data_retry_inventory
                              + terminalize_freebusy_siblings(carry_command_id, acceptance_delivery))
            terminal_call = mixed_preflight({}, {acceptance_delivery: "a" * 64})
            terminal_plan = json.loads(sql(database,
                f"BEGIN; {terminal_setup} {terminal_call} ROLLBACK;").splitlines()[-2])
            assert terminal_plan["writeRows"] == 2 and terminal_plan["commandRewrites"] == []
            assert terminal_plan["terminalCommands"] == [{"scopeId": 10, "commandId": carry_command_id}]

            def read_two_sibling_states():
                return f"""
                    SELECT d.state, d."providerReceipt", d."attemptCount", d."leaseFence", c."timezoneIdentity"
                    FROM public.{deliveries} AS d JOIN public.{commands} AS c ON c.id = d."commandId"
                    WHERE d.id IN ('{acceptance_delivery}', '{carry_delivery_id}') ORDER BY d.id;
                """

            preflight_expression = mixed_call.strip().removeprefix("SELECT * FROM ").removesuffix(";")
            apply = "public.serverpod_calendar_apply_timezone_freebusy_plan"
            result = sql(database, f"""
                BEGIN; {staged_mixed}
                SELECT {apply}('{upgrade}', 1, {preflight_expression});
                {read_two_sibling_states()} ROLLBACK;
            """).splitlines()
            assert result[-3:-1] == [
                f"queued||0|0|{'b' * 64}", f"accepted|synthetic-receipt|1|1|{'b' * 64}"]
            after_failure = sql(database, f"""
                BEGIN; {staged_mixed}
                DO $rollback$
                DECLARE
                    checked_plan jsonb := {preflight_expression};
                BEGIN
                    BEGIN
                        PERFORM {apply}('{upgrade}', 1, jsonb_set(
                            checked_plan, '{{commandRewrites,0,targetIdentity}}', to_jsonb(repeat('c', 64))
                        ));
                        RAISE EXCEPTION 'Fixture expected a later command write to fail';
                    EXCEPTION WHEN raise_exception THEN
                        IF SQLERRM <> 'Free/busy command identity write did not match its plan' THEN RAISE; END IF;
                    END;
                END;
                $rollback$;
                {read_two_sibling_states()} ROLLBACK;
            """).splitlines()
            assert after_failure[-3:-1] == [
                f"queued||0|0|{'a' * 64}", f"submitting||1|1|{'a' * 64}"]

            retry_expression = snapshot_activation(retry_audits).strip().removeprefix("SELECT ").removesuffix(";")
            retry_applied = sql(database, f"""
                BEGIN; {staged_snapshot_setup}
                SELECT {apply}('{upgrade}', 1, {retry_expression});
                SELECT state, "attemptCount", "leaseFence", "leaseUntil" IS NULL
                FROM public.{deliveries} WHERE id = '{acceptance_delivery}';
                ROLLBACK;
            """).splitlines()
            assert retry_applied[-2] == "queued|2|2|t"

            second_attempt = "69000000-0000-4000-8000-000000000005"
            second_submission = f"""
                UPDATE public.{deliveries} SET state = 'submitting', "attemptCount" = 1
                WHERE id = '{carry_delivery_id}';
                UPDATE {delivery_work} SET classification = 'claimRequiresReview'
                WHERE upgrade_id = '{upgrade}' AND delivery_id = '{carry_delivery_id}' AND family = 'freeBusy';
            """ + acceptance_setup.replace(acceptance_attempt, second_attempt).replace(
                acceptance_delivery, carry_delivery_id)
            pair_setup = mixed_setup + second_submission + mixed_inventory + mixed_acceptance
            second_capture = json.loads(sql(database,
                f"BEGIN; {pair_setup} {acceptance_read.replace(acceptance_delivery, carry_delivery_id)} ROLLBACK;"
            ).splitlines()[-2])
            second_report = {key: second_capture[key] for key in accepted if key != "outcome"}
            second_acceptance = stage_acceptance(dict(second_report, outcome="accepted"), audit="b").replace(
                acceptance_delivery, carry_delivery_id)
            pair_call = mixed_preflight({}, {acceptance_delivery: "a" * 64, carry_delivery_id: "b" * 64})
            pair_plan = json.loads(sql(database,
                f"BEGIN; {pair_setup} {second_acceptance} {pair_call} ROLLBACK;").splitlines()[-2])
            assert pair_plan["writeRows"] == 3 and pair_plan["changedScopes"] == [10]
            assert len(pair_plan["acceptedDeliveries"]) == 2 and pair_plan["terminalCommands"] == [
                {"scopeId": 10, "commandId": carry_command_id}]

            retry_pair_setup = (snapshot_retry_setup + snapshot_transport + proofs_for_retry
                                + terminalize_freebusy_siblings(carry_command_id, carry_delivery_id, acceptance_delivery)
                                + second_submission + mixed_inventory)
            retry_pair_capture = json.loads(sql(database,
                f"BEGIN; {retry_pair_setup} {acceptance_read.replace(acceptance_delivery, carry_delivery_id)} ROLLBACK;"
            ).splitlines()[-2])
            retry_pair_report = {key: retry_pair_capture[key] for key in accepted if key != "outcome"}
            retry_pair_acceptance = stage_acceptance(dict(retry_pair_report, outcome="accepted"), audit="b").replace(
                acceptance_delivery, carry_delivery_id)
            retry_pair_authority = snapshot_authorizations | {carry_delivery_id: {"acceptanceAuditDigest": "b" * 64}}
            retry_pair_binding = binding_call(binding_stage, siblings=retry_pair_authority)
            retry_pair_expression = mixed_preflight(
                {carry_command_id: retry_pair_authority}, {carry_delivery_id: "b" * 64}, retry_audits
            ).strip().removeprefix("SELECT * FROM ").removesuffix(";")
            retry_pair_applied = sql(database, f"""
                BEGIN; {retry_pair_setup} {retry_pair_acceptance} {retry_pair_binding}
                SELECT {apply}('{upgrade}', 1, {retry_pair_expression});
                {read_two_sibling_states()} ROLLBACK;
            """).splitlines()
            assert retry_pair_applied[-3:-1] == [
                f"accepted|synthetic-receipt|1|1|{'b' * 64}", f"queued||2|2|{'b' * 64}"]

            candidate_partition = dict(snapshot_proof["partition"]["candidate"], digest="e" * 64)
            changed_snapshot = dict(snapshot_proof, outcome="changed", partition={
                "current": snapshot_proof["partition"]["current"], "candidate": candidate_partition,
            })
            changed_proofs = record_snapshot(changed_snapshot) + record_refs(source_proof)
            withdrawal_setup = setup + acceptance_setup + changed_proofs + terminalize_freebusy_siblings(
                carry_command_id, carry_delivery_id, acceptance_delivery)
            withdrawal_audit = "d" * 64
            withdrawal_read = f"""
                SELECT public.serverpod_calendar_read_timezone_freebusy_carry_forward(
                    '{upgrade}', 1, 10, '{carry_delivery_id}', NULL, NULL, '{withdrawal_audit}');
            """
            sql(database, f"BEGIN; {mixed_setup} {withdrawal_read} ROLLBACK;",
                expected_error="requires changed snapshot and matched source proofs")
            withdrawn = json.loads(sql(database,
                f"BEGIN; {withdrawal_setup} {withdrawal_read} ROLLBACK;").splitlines()[-2])
            withdrawal_authority = {
                "carryForwardDigest": withdrawn["carryForwardDigest"], "hostAuthorityDigest": "c" * 64,
                "withdrawalAuditDigest": withdrawal_audit,
            }
            mixed_withdrawal_auth = {carry_delivery_id: withdrawal_authority,
                                     acceptance_delivery: {"acceptanceAuditDigest": "a" * 64}}
            withdraw_binding = binding_call(binding_stage, siblings=mixed_withdrawal_auth)
            mixed_withdrawal = withdrawal_setup + mixed_acceptance + mixed_inventory + withdraw_binding
            withdraw_call = mixed_preflight({carry_command_id: mixed_withdrawal_auth}, {acceptance_delivery: "a" * 64})
            account_withdrawal = json.loads(sql(database, f"""
                BEGIN; {mixed_withdrawal} {withdraw_call} ROLLBACK;
            """).splitlines()[-2])
            assert account_withdrawal["writeRows"] == 4 and account_withdrawal["changedScopes"] == [10]
            assert account_withdrawal["commandRewrites"] == []
            assert account_withdrawal["terminalCommands"] == [{"scopeId": 10, "commandId": carry_command_id}]
            assert account_withdrawal["withdrawals"][0]["deliveryId"] == carry_delivery_id
            sql(database, f"""
                BEGIN; {mixed_withdrawal}
                UPDATE public.{deliveries} SET "routeRef" = 'changed-route' WHERE id = '{carry_delivery_id}';
                {withdraw_call} ROLLBACK;
            """, expected_error="sibling evidence changed")
            sql(database, f"BEGIN; {withdrawal_setup} {mixed_inventory} {withdraw_binding} ROLLBACK;",
                expected_error="requires a current disposition and transport audit")

            audit_table = "public.serverpod_calendar_timezone_freebusy_withdrawal_audit"
            withdrawal_expression = withdraw_call.strip().removeprefix("SELECT * FROM ").removesuffix(";")
            result_withdrawal = sql(database, f"""
                BEGIN; {mixed_withdrawal}
                SELECT {apply}('{upgrade}', 1, {withdrawal_expression});
                {read_two_sibling_states()}
                SELECT reason FROM {audit_table};
                SELECT "terminalAt" IS NOT NULL FROM public.{commands} WHERE id = '{carry_command_id}';
                ROLLBACK;
            """).splitlines()
            assert result_withdrawal[-5:-1] == [
                f"withdrawn||0|0|{'a' * 64}", f"accepted|synthetic-receipt|1|1|{'a' * 64}",
                "timezoneSnapshotChanged", "t"]
            failed_withdrawal = sql(database, f"""
                BEGIN; {mixed_withdrawal}
                DO $rollback$
                DECLARE checked_plan jsonb := {withdrawal_expression};
                BEGIN
                    BEGIN
                        PERFORM {apply}('{upgrade}', 1, jsonb_set(
                            checked_plan, '{{terminalCommands,0,commandId}}', to_jsonb(gen_random_uuid())
                        ));
                        RAISE EXCEPTION 'Fixture expected a later command write to fail';
                    EXCEPTION WHEN raise_exception THEN
                        IF SQLERRM <> 'Free/busy terminal command write did not match its plan' THEN RAISE; END IF;
                    END;
                END;
                $rollback$;
                {read_two_sibling_states()}
                SELECT count(*) FROM {audit_table};
                ROLLBACK;
            """).splitlines()
            assert failed_withdrawal[-4:-1] == [
                f"queued||0|0|{'a' * 64}", f"submitting||1|1|{'a' * 64}", "0"]

            terminal_expression = terminal_call.strip().removeprefix("SELECT * FROM ").removesuffix(";")
            terminal_applied = sql(database, f"""
                BEGIN; {terminal_setup}
                SELECT {apply}('{upgrade}', 1, {terminal_expression});
                SELECT "terminalAt" IS NOT NULL, "timezoneIdentity" FROM public.{commands} WHERE id = '{carry_command_id}';
                ROLLBACK;
            """).splitlines()
            assert terminal_applied[-2] == f"t|{'a' * 64}"

            preflight_call = preflight({carry_command_id: authorized})
            sql(database, f"BEGIN; {isolated} {staged} {preflight_call} ROLLBACK;",
                expected_error="requires complete delivery inventory")
            # Scope 20 has no eligible free/busy work in this synthetic activation.
            # Remove fixture-only rows from the inventory for the positive case.
            empty_other_scope = f"""
                DELETE FROM public.{deliveries} WHERE id = '{delivery_prefix}7';
                INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
                VALUES ('{upgrade}', 20, 'freeBusy', true);
            """
            sql(database, f"BEGIN; {isolated} {staged} {empty_other_scope} {preflight_call} ROLLBACK;",
                expected_error="unresolved or unstaged delivery work")
            complete_freebusy_inventory = f"""
                {empty_other_scope}
                DELETE FROM {delivery_work}
                WHERE upgrade_id = '{upgrade}' AND scope_id = 10 AND family = 'freeBusy'
                    AND delivery_id <> '{carry_delivery_id}';
                UPDATE {checkpoint_table} SET review_required = 1
                WHERE upgrade_id = '{upgrade}' AND scope_id = 10 AND family = 'freeBusy';
            """
            sql(database, f"BEGIN; {isolated} {complete_freebusy_inventory} {preflight_call} ROLLBACK;",
                expected_error="unresolved or unstaged delivery work")
            preflight_result = sql(database,
                f"BEGIN; {isolated} {staged} {complete_freebusy_inventory} {preflight_call} {identity_query} ROLLBACK;").splitlines()
            account = json.loads(preflight_result[-3])
            assert account == {
                "writeRows": 1, "rewriteBytes": 64, "changedScopes": [10],
                "commandRewrites": [{"scopeId": 10, "commandId": carry_command_id,
                                     "oldIdentity": "a" * 64, "targetIdentity": "b" * 64}],
            }
            assert preflight_result[-2] == "a" * 64
            sql(database, f"""
                BEGIN; {isolated} {staged} {complete_freebusy_inventory}
                {preflight(dict([(carry_command_id, authorized), ('extra', authorized)]))} ROLLBACK;
            """, expected_error="requires exact staged command coverage")
            sql(database, f"""
                BEGIN; {isolated} {staged} {complete_freebusy_inventory} {changed_route}
                {preflight_call} ROLLBACK;
            """, expected_error="sibling evidence changed")

            new_attempt = add_first.replace(delivery_prefix + "2", carry_delivery_id)
            sql(database, f"BEGIN; {setup} {new_attempt} {carry_forward} ROLLBACK;",
                expected_error="requires an unattempted delivery")
            sql(database, f"""BEGIN; {setup}
                UPDATE public.{commands} SET "expiresAt" = now() WHERE id = '{carry_command_id}';
                {carry_forward} ROLLBACK;
            """, expected_error="requires time remaining")
            sql(database, f"""BEGIN; {setup} {proofs}
                UPDATE public.serverpod_calendar_event SET revision = revision + 1 WHERE id = '{event_id}';
                {carry_forward} ROLLBACK;
            """, expected_error="requires complete current snapshot and source inputs")

    tampered_page = deepcopy(calendar_page)
    tampered_page["inputDigest"] = "0" * 64
    tampered_report = proof_cli(tampered_page, mode="--calendar-availability")
    assert tampered_report.returncode != 0 and "digest does not match" in tampered_report.stderr

    def submit_availability(report):
        cursor = "NULL" if report["afterRule"] is None else f"'{report['afterRule']}'"
        return f"""SELECT * FROM {RECORD_RULE}('{upgrade}', 1, 10,
            {cursor}, $geometry${json.dumps(report)}$geometry$);"""

    def submit_availability_horizon(report):
        cursor = "NULL" if report["afterRule"] is None else f"'{report['afterRule']}'"
        return f"""SELECT * FROM {RECORD_AVAILABILITY_HORIZON}('{upgrade}', 1, 10,
            {cursor}, $horizon${json.dumps(report)}$horizon$);"""

    horizon_query = rule_inputs(rule_id, horizon=True)
    horizon_overrides_query = rule_inputs(horizon=True)
    overrides_page = json.loads(sql(database, horizon_overrides_query))
    result = proof_cli(overrides_page, mode="--availability-horizon")
    assert result.returncode == 0, result.stderr
    override_report = json.loads(result.stdout)
    [entry] = override_report["entries"]
    assert entry["outcome"] == "blocked" and entry["reason"] == "invalidOpeningOverrides"
    assert sql(database, submit_availability_horizon(override_report)) == "1"
    assert sql(database, submit_availability_horizon(override_report)) == "0"

    # Use the same captured revision to exercise the stored timing boundary.
    # Restore the synthetic payload before testing the ordinary geometry recorder.
    availability_id = many_rule["ruleId"]
    rule_data = "public.serverpod_calendar_availability_data"
    original_geometry = sql(database, f'''
        SELECT content FROM {rule_data} WHERE "availabilityId" = '{availability_id}';
    ''')
    def utc_original(day, hour=0):
        return {"kind": "utc", "start": {"year": 2030, "month": 1, "day": day, "hour": hour}}

    opening_edits = [{
        "openingUid": many_openings[0]["uid"],
        "overrides": {
            "singles": [
                {"originalStart": utc_original(5), "cancelled": True},
                {"originalStart": utc_original(6), "cancelled": False,
                 "replacement": {**utc_original(6, 4), "duration": {"hours": 3}}},
            ],
            "future": [
                {"originalStart": utc_original(4),
                 "replacement": {**utc_original(4, 2), "duration": {"hours": 2}}},
            ],
        },
    }]
    try:
        sql(database, f'''
            UPDATE {rule_data}
            SET content = jsonb_set(content::jsonb, '{{openings,0,recurrence}}',
                $recurrence${json.dumps(recurrence)}$recurrence$::jsonb)::json,
                "timingOverrides" = $edits${json.dumps(opening_edits)}$edits$::json
            WHERE "availabilityId" = '{availability_id}';
        ''')
        horizon_page = json.loads(sql(database, horizon_query))
        [horizon_rule] = horizon_page["items"]
        assert horizon_rule["inputDigest"] != many_rule["inputDigest"]
        horizon_input = json.loads(horizon_rule["geometryJson"])
        assert horizon_input["proofKind"] == "availabilityHorizonCoverage"
        assert horizon_input["openings"][0]["recurrence"] == recurrence
        assert horizon_input["openingEdits"][0]["singles"][0]["cancelled"] is True
        assert horizon_input["openingEdits"][0]["future"][0]["replacement"]["start"]["hour"] == 2
        assert "Private" not in horizon_rule["geometryJson"]
        result = proof_cli(horizon_page, mode="--availability-horizon")
        assert result.returncode == 0, result.stderr
        horizon_report = json.loads(result.stdout)
        [entry] = horizon_report["entries"]
        assert entry["outcome"] == "unchanged"
        assert entry["envelope"]["outcome"] == "unchanged"
        assert entry["horizon"]["current"]["occurrences"] == 133
        assert entry["horizon"]["current"] == entry["horizon"]["candidate"]
        assert entry["inputDigest"] == horizon_rule["inputDigest"]
        bad_count = deepcopy(horizon_report)
        bad_count["entries"][0]["horizon"]["addedOriginals"] = 1
        sql(database, submit_availability_horizon(bad_count), expected_error="Inconsistent availability horizon change counts")
        bad_envelope = deepcopy(horizon_report)
        bad_envelope["entries"][0]["envelope"]["outcome"] = "changed"
        sql(database, submit_availability_horizon(bad_envelope), expected_error="Invalid availability horizon envelope")
        bad_coverage = deepcopy(horizon_report)
        bad_coverage["entries"][0]["openingCoverage"]["current"]["intervals"] = 134
        sql(database, submit_availability_horizon(bad_coverage), expected_error="Inconsistent availability opening coverage summary")
        missing_coverage = deepcopy(horizon_report)
        del missing_coverage["entries"][0]["openingCoverage"]
        sql(database, submit_availability_horizon(missing_coverage), expected_error="Invalid availability opening coverage summary")
        horizon_stmt = submit_availability_horizon(horizon_report)
        lose_session(database, horizon_stmt, committed=False, function_name=RECORD_AVAILABILITY_HORIZON)
        assert sql(database, f"SELECT count(*) FROM {AVAILABILITY_HORIZON};") == "1"
        lose_session(database, horizon_stmt, committed=True, function_name=RECORD_AVAILABILITY_HORIZON)
        assert sql(database, horizon_stmt) == "0"
        assert sql(database, f"SELECT count(*) FROM {AVAILABILITY_HORIZON};") == "2"
        def projected(uid, day, start, end):
            original = f"2030-01-{day:02d}"
            return [
                json.dumps([uid, f"{original}T00:00:00"], separators=(",", ":")),
                f"{original}T{start:02d}:00:00.000Z",
                f"{original}T{end:02d}:00:00.000Z",
            ]

        expected_spans = [
            projected(many_openings[0]["uid"], day, start, end)
            for day, start, end in [(3, 0, 1), (4, 2, 4), (5, 2, 4), (6, 4, 7), (7, 2, 4), (8, 2, 4)]
        ] + [projected(opening["uid"], 3, 0, 1) for opening in many_openings[1:]]
        assert entry["horizon"]["current"]["spanDigest"] == sha256(
            json.dumps(expected_spans, separators=(",", ":")).encode()
        ).hexdigest()

        coverage_spans = [row[1:] for row in expected_spans[:6] if "2030-01-05" not in row[1]]
        coverage_summary = {
            "intervals": 5,
            "digest": sha256(json.dumps(coverage_spans, separators=(",", ":")).encode()).hexdigest(),
        }
        assert entry["openingCoverage"] == {
            "current": coverage_summary, "candidate": coverage_summary, "outcome": "unchanged",
        }

        unsafe_edits = deepcopy(opening_edits)
        unsafe_edits[0]["overrides"]["singles"][0]["contentOverrides"] = {
            "summary": "Private override text",
        }
        sql(database, f'''
            UPDATE {rule_data} SET "timingOverrides" = $edits${json.dumps(unsafe_edits)}$edits$::json
            WHERE "availabilityId" = '{availability_id}';
        ''')
        unsafe_page = json.loads(sql(database, horizon_query))
        [unsafe_rule] = unsafe_page["items"]
        assert "Private override text" not in unsafe_rule["geometryJson"]
        assert json.loads(unsafe_rule["geometryJson"])["openingEdits"][0]["singles"][0]["hasDependentContent"]
        blocked_result = proof_cli(unsafe_page, mode="--availability-horizon")
        assert blocked_result.returncode == 0, blocked_result.stderr
        [blocked_entry] = json.loads(blocked_result.stdout)["entries"]
        assert blocked_entry["reason"] == "invalidOpeningOverrides"
        tampered = deepcopy(horizon_report)
        tampered["entries"][0]["inputDigest"] = unsafe_rule["inputDigest"]
        sql(database, submit_availability_horizon(tampered), expected_error="requires an opening overrides blocker")
        wrong_artifact = deepcopy(horizon_page)
        wrong_artifact["candidate"]["iana"] = "2026g"
        result = proof_cli(wrong_artifact, mode="--availability-horizon")
        assert result.returncode != 0 and "artifacts do not match" in result.stderr
    finally:
        sql(database, f'''
            UPDATE {rule_data}
            SET content = $original${original_geometry}$original$::json, "timingOverrides" = NULL
            WHERE "availabilityId" = '{availability_id}';
        ''')
    sql(database, horizon_stmt, expected_error="Availability horizon input changed")

    availability_reports = []
    for input_page, expected in ((rules, "blocked"), (next_rules, "unchanged")):
        result = proof_cli(input_page, mode="--availability")
        if result.returncode:
            raise RuntimeError(result.stderr)
        report = json.loads(result.stdout)
        availability_reports.append(report)
        [entry] = report["entries"]
        assert entry["outcome"] == expected
        if expected == "blocked":
            assert entry["reason"] == "openingOverrides" and "openings" not in entry
        else:
            assert entry["ruleRevision"] == 4 and entry["inputDigest"] == many_rule["inputDigest"]
            assert len(entry["openings"]) == 128
            assert entry["openings"][-1] == {
                "uid": "40000000-0000-4000-8000-000000000128",
                "geometry": {
                    "current": {"status": "projected", "start": "2030-01-03T00:00:00.000Z",
                                "endExclusive": "2030-01-03T01:00:00.000Z"},
                    "candidate": {"status": "projected", "start": "2030-01-03T00:00:00.000Z",
                                  "endExclusive": "2030-01-03T01:00:00.000Z"},
                    "outcome": "unchanged",
                },
            }
    blocked, projected = availability_reports
    blocked_stmt = submit_availability(blocked)
    lose_session(database, blocked_stmt, committed=False, function_name=RECORD_RULE)
    assert sql(database, f"SELECT count(*) FROM {GEOMETRY};") == "0"
    lose_session(database, blocked_stmt, committed=True, function_name=RECORD_RULE)
    assert sql(database, blocked_stmt) == "0"
    bypass = deepcopy(blocked)
    bypass["entries"][0]["reason"] = "invalidAvailabilityGeometry"
    sql(database, submit_availability(bypass), expected_error="Invalid timezone availability proof blocker")
    bad_result = deepcopy(projected)
    bad_result["entries"][0]["outcome"] = "changed"
    sql(database, submit_availability(bad_result), expected_error="Inconsistent timezone availability proof outcome")
    missed = deepcopy(projected)
    missed["entries"][0]["openings"].pop()
    sql(database, submit_availability(missed), expected_error="Incomplete timezone availability opening proof")
    reordered = deepcopy(projected)
    openings = reordered["entries"][0]["openings"]
    openings[0], openings[1] = openings[1], openings[0]
    sql(database, submit_availability(reordered), expected_error="Invalid timezone availability opening proof")
    stale = deepcopy(projected)
    stale["candidate"]["sha256"] = "0" * 64
    sql(database, submit_availability(stale), expected_error="does not match the current page")
    stale = deepcopy(projected)
    stale["entries"][0]["inputDigest"] = "0" * 64
    sql(database, submit_availability(stale), expected_error="proof input changed")
    projected_stmt = submit_availability(projected)
    assert sql(database, projected_stmt) == "1"
    assert sql(database, projected_stmt) == "0"
    conflict = deepcopy(projected)
    conflict["entries"][0]["openings"][0]["geometry"]["candidate"]["start"] = "2030-01-03T00:01:00.000Z"
    conflict["entries"][0]["openings"][0]["geometry"]["outcome"] = "changed"
    conflict["entries"][0]["outcome"] = "changed"
    sql(database, submit_availability(conflict), expected_error="conflicts with its recorded result")
    assert sql(database, f"""
        SELECT outcome, coalesce(jsonb_array_length(evidence->'openings'), 0)
        FROM {GEOMETRY} ORDER BY rule_id;
    """) == "blocked|0\nunchanged|128"
    assert json.loads(sql(database, rule_inputs(many_rule["ruleId"])))["items"] == []
    sql(database, rule_inputs("30000000-0000-4000-8000-000000000003"),
        expected_error="cursor does not belong")
    sql(database, f"""
        BEGIN;
        UPDATE public.serverpod_calendar_availability SET revision = 99
        WHERE id = '{rule_id}';
        {rule_inputs()}
        ROLLBACK;
    """, expected_error="rule or parent changed")
    assert sql(database, f"""
        SELECT EXISTS (
            SELECT FROM pg_proc AS routine CROSS JOIN LATERAL aclexplode(routine.proacl)
            WHERE routine.oid = '{READ}(uuid,bigint,bigint,text,uuid,integer)'::regprocedure
                AND grantee = 0 AND privilege_type = 'EXECUTE'
        );
    """) == "f"
    date = json.loads(sql(database, task_inputs("date")))
    assert [item["taskRevision"] for item in date["items"]] == [7]
    first = json.loads(sql(database, task_inputs("zoned")))
    assert first["nextAfter"] == "20000000-0000-4000-8000-000000000002"
    assert first["scopeRevision"] == 9
    assert first["items"] == [{
        "taskId": first["nextAfter"],
        "taskRevision": 2,
        "timingJson": first["items"][0]["timingJson"],
        "inputDigest": first["items"][0]["inputDigest"],
    }]
    assert len(first["items"][0]["inputDigest"]) == 64
    assert json.loads(first["items"][0]["timingJson"]) == {
        "kind": "zoned", "zoneId": "Europe/Stockholm",
        "due": {"year": 2030, "month": 1, "day": 3, "hour": 9},
    }
    second = json.loads(sql(database, task_inputs("zoned", f"'{first['nextAfter']}'")))
    assert second["nextAfter"] is None
    assert second["items"][0]["taskRevision"] == 3
    assert second["items"][0]["inputDigest"] != first["items"][0]["inputDigest"]
    sql(database, task_inputs("date", f"'{first['nextAfter']}'"),
        expected_error="cursor does not belong")
    sql(database, f"""
        BEGIN;
        UPDATE public.serverpod_calendar_task SET revision = 99
        WHERE id = '{first["nextAfter"]}';
        {task_inputs("zoned")}
        ROLLBACK;
    """, expected_error="task or parent changed")
    def record(report, *, expected_error=None):
        cursor = "NULL" if report["afterTask"] is None else f"'{report['afterTask']}'"
        return sql(database, f"""
            SELECT {RECORD}('{upgrade}', 1, 10, '{report["timingKind"]}',
                {cursor}, 1, $report${json.dumps(report)}$report$);
        """, expected_error=expected_error)

    reports = []
    for input_page in (date, first, second):
        result = proof_cli(input_page, mode="--tasks")
        if result.returncode:
            raise RuntimeError(result.stderr)
        proved = json.loads(result.stdout)
        reports.append(proved)
        assert record(proved) == "1"
        assert record(proved) == "0"
    assert reports[0]["entries"][0]["milestones"]["candidate"] == {
        "status": "civil", "start": "2030-01-03", "due": "2030-01-05",
    }
    assert reports[1]["entries"][0]["milestones"]["candidate"] == {
        "status": "projected", "due": "2030-01-03T08:00:00.000Z",
    }
    assert reports[2]["entries"][0]["reason"] == "invalidZonedTiming"
    rejected = proof_cli(first, use_candidate=False, mode="--tasks")
    assert rejected.returncode != 0 and not rejected.stdout
    assert "artifacts do not match the page" in rejected.stderr
    altered = {**first, "items": [{**first["items"][0], "timingJson": "{}"}]}
    rejected = proof_cli(altered, mode="--tasks")
    assert rejected.returncode != 0 and not rejected.stdout
    assert "digest does not match" in rejected.stderr
    stale = {**reports[1], "entries": [{**reports[1]["entries"][0], "inputDigest": "0" * 64}]}
    record(stale, expected_error="proof input changed")
    date_task_page = json.loads(sql(database, date_task_read))
    assert date_task_page["proofKind"] == "recurringTaskHorizon"
    assert date_task_page["nextAfter"] == date_task
    [date_task_item] = date_task_page["items"]
    assert date_task_item["taskId"] == date_task
    assert "Private DATE task progress" not in date_task_item["recurrenceJson"]
    date_task_proof = proof_cli(date_task_page, mode="--task-horizon")
    if date_task_proof.returncode:
        raise RuntimeError(date_task_proof.stderr)
    date_page_report = json.loads(date_task_proof.stdout)
    [date_task_report] = date_page_report["entries"]
    assert date_task_report["outcome"] == "unchanged"
    assert date_task_report["horizon"]["current"] == date_task_report["horizon"]["candidate"]
    assert date_task_report["horizon"]["current"]["occurrences"] == 6
    assert len(date_task_report["horizon"]["current"]["milestoneDigest"]) == 64

    def record_task_horizon(report=date_page_report):
        cursor = "NULL" if report["afterTask"] is None else f"'{report['afterTask']}'"
        return f"SELECT * FROM {RECORD_TASK_HORIZON}('{upgrade}', 1, 10, {cursor}, $report${json.dumps(report)}$report$);"

    inconsistent = deepcopy(date_page_report)
    inconsistent["entries"][0]["horizon"]["candidate"]["milestoneDigest"] = "0" * 64
    sql(database, record_task_horizon(inconsistent), expected_error="recurring task horizon summaries must match")
    stale_date = deepcopy(date_page_report)
    stale_date["entries"][0]["inputDigest"] = "0" * 64
    sql(database, record_task_horizon(stale_date), expected_error="Recurring task horizon input changed")
    sql(database, f"BEGIN; {record_task_horizon()} ROLLBACK;")
    lose_session(database, record_task_horizon(), committed=False, function_name=RECORD_TASK_HORIZON)
    assert sql(database, f"SELECT count(*) FROM {TASK_HORIZON};") == "0"
    lose_session(database, record_task_horizon(), committed=True, function_name=RECORD_TASK_HORIZON)
    assert sql(database, record_task_horizon()) == "0"

    for after_task, expected, next_after in (
        (date_task, history_task, history_task), (history_task, utc_task, None),
    ):
        timed_page = json.loads(sql(database,
            f"SELECT {READ_TASK_ORIGINALS}('{upgrade}', 1, 10, '{after_task}', true);"))
        assert timed_page["nextAfter"] == next_after
        timed_result = proof_cli(timed_page, mode="--task-horizon")
        if timed_result.returncode:
            raise RuntimeError(timed_result.stderr)
        timed_report = json.loads(timed_result.stdout)
        [entry] = timed_report["entries"]
        assert entry["taskId"] == expected and entry["outcome"] == "unchanged"
        assert entry["horizon"]["current"] == entry["horizon"]["candidate"]
        assert entry["horizon"]["current"]["occurrences"] == 6
        if expected == history_task:
            changed = deepcopy(timed_report)
            changed_entry = changed["entries"][0]
            changed_entry["horizon"]["candidate"]["milestoneDigest"] = "0" * 64
            changed_entry["horizon"]["changedMilestones"] = 1
            changed_entry["outcome"] = "changed"
            sql(database, f"BEGIN; {record_task_horizon(changed)} ROLLBACK;")
        assert sql(database, record_task_horizon(timed_report)) == "1"
        assert sql(database, record_task_horizon(timed_report)) == "0"

    history_page = json.loads(sql(database, history_read))
    [task_entry] = history_page["items"]
    assert task_entry["taskId"] == history_task and task_entry["taskRevision"] == 8
    raw = json.loads(task_entry["recurrenceJson"])
    assert "Private task" not in task_entry["recurrenceJson"]
    assert [row["family"] for row in raw["dependencies"]] == ["cutoff", "history", "history", "occurrence"]
    proved = proof_cli(history_page, mode="--task-originals")
    if proved.returncode:
        raise RuntimeError(proved.stderr)
    history_report = json.loads(proved.stdout)
    [proof] = history_report["entries"]
    assert proof["outcome"] == "unchanged" and proof["inputDigest"] == task_entry["inputDigest"]
    assert [row["instant"] for row in proof["membership"]["candidate"]["originals"]] == [
        "2030-01-05T08:00:00.000Z", "2030-01-04T08:00:00.000Z",
    ]
    def record_history(report=history_report):
        return f"SELECT * FROM {RECORD_TASK_ORIGINALS}('{upgrade}', 1, 10, NULL, $report${json.dumps(report)}$report$);"

    shifted = deepcopy(history_report)
    shifted["entries"][0]["membership"]["candidate"]["originals"].reverse()
    sql(database, record_history(shifted), expected_error="Invalid recurring task membership proof")
    stale_history = deepcopy(history_report)
    stale_history["entries"][0]["taskRevision"] = 7
    sql(database, record_history(stale_history), expected_error="membership input changed")
    lose_session(database, record_history(), committed=False, function_name=RECORD_TASK_ORIGINALS)
    assert sql(database, f"SELECT count(*) FROM {TASK_MEMBERSHIP};") == "0"
    lose_session(database, record_history(), committed=True, function_name=RECORD_TASK_ORIGINALS)
    assert sql(database, record_history()) == "0"
    shifted = deepcopy(history_report)
    shifted["entries"][0]["membership"]["candidate"]["originals"][0]["instant"] = "2030-01-05T08:01:00.000Z"
    shifted["entries"][0]["outcome"] = "changed"
    sql(database, record_history(shifted), expected_error="conflicts with its recorded result")
    broken = deepcopy(history_page)
    raw["dependencies"][1]["key"] = "mismatched-history-key"
    altered = json.dumps(raw)
    broken["items"][0].update(recurrenceJson=altered, inputDigest=sha256(altered.encode()).hexdigest())
    rejected = proof_cli(broken, mode="--task-originals")
    if rejected.returncode:
        raise RuntimeError(rejected.stderr)
    [blocker] = json.loads(rejected.stdout)["entries"]
    assert blocker["outcome"] == "blocked" and blocker["reason"] == "invalidRecurringTaskInput"
    sql(database, f"""
        INSERT INTO public.serverpod_calendar_task_history
            ("taskId", "originalKey", "originalStart", revision, action, before, after, "recordedAt")
        SELECT '{history_task}', $key${key}$key$, $source${json.dumps(identity(4))}$source$,
            n, 'complete', '{{}}', '{{}}', now()
        FROM generate_series(3,257) AS n;
    """)
    [limited] = json.loads(sql(database, history_read))["items"]
    assert json.loads(limited["recurrenceJson"]) == {"overLimit": True}
    sql(database, record_history(), expected_error="membership input changed")
    assert sql(database, f"SELECT count(*) FROM {TIMING} WHERE outcome = 'blocked';") == "1"
    lose_session(database, f"{two_rules} {good_snapshot_setup} {snapshot_stmt}",
        committed=False, function_name=snapshot_recorder)
    assert sql(database, f"SELECT count(*) FROM {snapshot_evidence_table};") == "0"
    lose_session(database, f"{two_rules} {good_snapshot_setup} {snapshot_stmt}",
        committed=True, function_name=snapshot_recorder)
    assert sql(database, snapshot_stmt) == "0"
    assert sql(database, f"SELECT outcome FROM {snapshot_evidence_table};") == "unchanged"

    missing_refs_stmt = record_refs(json.loads(missing_refs.stdout))
    lose_session(database, missing_refs_stmt, committed=False, function_name=refs_recorder)
    assert sql(database, f"SELECT count(*) FROM {refs_evidence_table};") == "0"
    lose_session(database, missing_refs_stmt, committed=True, function_name=refs_recorder)
    assert sql(database, missing_refs_stmt) == "0"
    assert sql(database, f"SELECT outcome FROM {refs_evidence_table};") == "blocked"
    assert sql(database, f"SELECT state FROM public.{deliveries} WHERE id = '{delivery_prefix}1';") == "queued"


    # Record against a committed capture so process-loss retries see the same inputs.
    sql(database, f"BEGIN; {organizer_wire_setup(organizer_wire)} COMMIT;")
    organizer_record = "public.serverpod_calendar_record_timezone_organizer_wire"
    organizer_evidence_table = "public.serverpod_calendar_timezone_organizer_wire_evidence"

    def record_organizer_wire(report):
        return f"SELECT * FROM {organizer_record}('{upgrade}', 1, 10, '{organizer_delivery}', $report${json.dumps(report)}$report$);"

    captured_wire = json.loads(sql(database, organizer_wire_read))
    parsed_wire = proof_cli(captured_wire, mode="--organizer-wire")
    assert parsed_wire.returncode == 0, parsed_wire.stderr
    organizer_report = json.loads(parsed_wire.stdout)
    assert organizer_report["outcome"] == "wireEquivalent"
    organizer_stmt = record_organizer_wire(organizer_report)
    sql(database, record_organizer_wire({**organizer_report, "zoneCount": 65}),
        expected_error="zone count exceeds its bound")
    sql(database, record_organizer_wire({**organizer_report, "payload": "private text"}),
        expected_error="Invalid organizer wire zone count")
    sql(database, f"BEGIN; {organizer_attempt} {organizer_stmt} ROLLBACK;",
        expected_error="does not match the current capture")
    lose_session(database, organizer_stmt, committed=False, function_name=organizer_record)
    assert sql(database, f"SELECT count(*) FROM {organizer_evidence_table};") == "0"
    lose_session(database, organizer_stmt, committed=True, function_name=organizer_record)
    assert sql(database, organizer_stmt) == "0"
    assert sql(database, f"SELECT outcome FROM {organizer_evidence_table};") == "wireEquivalent"
    sql(database, record_organizer_wire({**organizer_report, "zoneCount": 0}),
        expected_error="conflicts with its recorded result")
    assert sql(database, f"SELECT state FROM public.serverpod_calendar_scheduling_delivery WHERE id = '{organizer_delivery}';") == "pending"


    checkpoint_recorder = "public.serverpod_calendar_record_timezone_organizer_checkpoints"
    checkpoint_evidence_table = "public.serverpod_calendar_timezone_organizer_checkpoint_evidence"

    def record_organizer_checkpoints(current, candidate):
        return (
            f"SELECT * FROM {checkpoint_recorder}('{upgrade}', 1, 10, '{organizer_delivery}', "
            f"$current${json.dumps(current)}$current$, $candidate${json.dumps(candidate)}$candidate$);"
        )

    current_checkpoint = proof_cli(json.loads(sql(database, organizer_checkpoint_read)), mode="--organizer-checkpoint")
    assert current_checkpoint.returncode == 0, current_checkpoint.stderr
    old_report = json.loads(current_checkpoint.stdout)
    assert old_report["outcome"] == "blocked"
    # Synthetic candidate input exercises persistence and validation separately
    # from the candidate CLI fixture's build-identity check.
    candidate_report = {**old_report, "validatedArtifact": "candidate"}
    paired_stmt = record_organizer_checkpoints(old_report, candidate_report)
    sql(database, record_organizer_checkpoints(old_report, old_report),
        expected_error="does not match the capture and artifact side")
    sql(database, record_organizer_checkpoints(
        old_report, {**candidate_report, "checkpointInputDigest": "0" * 64}),
        expected_error="does not match the capture and artifact side")

    current_valid = {key: value for key, value in old_report.items() if key != "reason"}
    current_valid.update(outcome="checkpointValid", publicationKind="request")
    candidate_valid = {**current_valid, "validatedArtifact": "candidate"}
    sql(database, record_organizer_checkpoints(current_valid, {**candidate_valid, "publicationKind": "seriesCancel"}),
        expected_error="differs between artifacts")
    valid_pair = record_organizer_checkpoints(current_valid, candidate_valid)
    positive_result = sql(database, f"BEGIN; {valid_pair} SELECT outcome FROM {checkpoint_evidence_table}; ROLLBACK;")
    assert positive_result.splitlines()[-3:-1] == ["1", "pairedValid"]


    carry_forward = f"""
        SELECT public.serverpod_calendar_read_timezone_organizer_carry_forward(
            '{upgrade}', 1, 10, '{organizer_delivery}'
        );
    """
    sql(database, carry_forward, expected_error="requires current equivalent wire and paired checkpoint proofs")
    carry_result = sql(database, f"BEGIN; {valid_pair} {carry_forward} {carry_forward} ROLLBACK;").splitlines()
    carry = json.loads(carry_result[-2])
    assert carry == json.loads(carry_result[-3])
    assert carry["method"] == "REQUEST" and carry["eventRevision"] == 1
    assert carry["deliveryId"] == organizer_delivery and len(carry["carryForwardDigest"]) == 64
    assert "synthetic-private" not in json.dumps(carry) and "@example.test" not in json.dumps(carry)
    sql(database, f"BEGIN; {valid_pair} {organizer_attempt} {carry_forward} ROLLBACK;",
        expected_error="requires an unattempted delivery")
    sql(database, f"""
        BEGIN; {valid_pair}
        UPDATE public.serverpod_calendar_scheduling_delivery
        SET "nextAttemptAt" = (SELECT "expiresAt" FROM public.serverpod_calendar_scheduling_publication
            WHERE id = '{organizer_publication}') WHERE id = '{organizer_delivery}';
        {carry_forward} ROLLBACK;
    """, expected_error="requires a delivery with time remaining")
    sql(database, f"""
        BEGIN; {valid_pair}
        UPDATE public.serverpod_calendar_scheduling_delivery SET "routeRef" = 'changed-route'
        WHERE id = '{organizer_delivery}';
        {carry_forward} ROLLBACK;
    """, expected_error="requires current equivalent wire and paired checkpoint proofs")
    sql(database, f"""
        BEGIN; {valid_pair}
        UPDATE public.serverpod_calendar_event SET "deletedAt" = now() WHERE id = '{carry["eventId"]}';
        {carry_forward} ROLLBACK;
    """, expected_error="requires an unclaimed delivery and current source")


    stage_recorder = "public.serverpod_calendar_stage_timezone_organizer_carry_forward"
    stage_check = "public.serverpod_calendar_check_timezone_organizer_carry_forward"
    stage_table = "public.serverpod_calendar_timezone_organizer_carry_forward"
    carry_args = f"'{upgrade}', 1, 10, '{organizer_delivery}'"

    def stage_carry(reviewed=carry["carryForwardDigest"], authority="a"):
        return f"SELECT * FROM {stage_recorder}({carry_args}, '{reviewed}', repeat('{authority}', 64));"

    def check_carry(authority="a"):
        return f"SELECT {stage_check}({carry_args}, repeat('{authority}', 64));"

    sql(database, f"BEGIN; {valid_pair} {check_carry()} ROLLBACK;",
        expected_error="requires a current disposition and authority binding")
    sql(database, f"BEGIN; {valid_pair} {stage_carry(reviewed='b' * 64)} ROLLBACK;",
        expected_error="reviewed evidence changed")
    staged_result = sql(database, f"BEGIN; {valid_pair} {stage_carry()} {stage_carry()} ROLLBACK;")
    assert staged_result.splitlines()[-3:-1] == ["1", "0"]
    sql(database, f"BEGIN; {valid_pair} {stage_carry()} {stage_carry(authority='b')} ROLLBACK;",
        expected_error="conflicts with the recorded disposition")
    sql(database, f"BEGIN; {valid_pair} {stage_carry()} {check_carry(authority='b')} ROLLBACK;",
        expected_error="requires a current disposition and authority binding")
    sql(database, f"""
        BEGIN; {valid_pair} {stage_carry()}
        UPDATE public.serverpod_calendar_event SET revision = revision + 1 WHERE id = '{carry["eventId"]}';
        {check_carry()} ROLLBACK;
    """, expected_error="requires a current disposition and authority binding")
    delivery_row = f"""
        SELECT to_jsonb(delivery) FROM public.serverpod_calendar_scheduling_delivery AS delivery
        WHERE id = '{organizer_delivery}';
    """
    before = sql(database, delivery_row)
    checked = sql(database, f"BEGIN; {valid_pair} {stage_carry()} {check_carry()} {delivery_row} ROLLBACK;")
    assert json.loads(checked.splitlines()[-2]) == json.loads(before)

    organizer_preflight = "public.serverpod_calendar_preflight_timezone_organizer_carry_forward"
    complete_other_organizer_scope = f"""
        INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
        VALUES ('{upgrade}', 20, 'organizerScheduling', true);
    """

    def organizer_activation(authority):
        return f"""
            SELECT {organizer_preflight}('{upgrade}', 1, 1, '{timezone["iana"]}',
                '{timezone["tzfSha256"]}', {timezone["profile"]}, '2026f',
                '{timezone["tzfSha256"]}', {timezone["profile"]}, $auth${json.dumps(authority)}$auth$);
        """

    organizer_plan = organizer_activation({organizer_delivery: "a" * 64})
    organizer_staged = valid_pair + stage_carry()
    organizer_checked = organizer_staged + complete_other_organizer_scope
    sql(database, f"BEGIN; {organizer_staged} {organizer_plan} ROLLBACK;",
        expected_error="requires complete delivery inventory")
    sql(database, f"BEGIN; {valid_pair} {complete_other_organizer_scope} {organizer_plan} ROLLBACK;",
        expected_error="requires a current disposition and authority binding")
    sql(database, f"BEGIN; {organizer_checked} {organizer_activation({})} ROLLBACK;",
        expected_error="requires exact staged delivery coverage")
    sql(database, f"""
        BEGIN; {organizer_checked}
        {organizer_activation({organizer_delivery: "a" * 64, "extra": "b" * 64})} ROLLBACK;
    """, expected_error="requires exact staged delivery coverage")
    sql(database, f"""
        BEGIN; {organizer_checked} {organizer_attempt} {organizer_plan} ROLLBACK;
    """, expected_error="requires an unattempted delivery")
    sql(database, f"""
        BEGIN; {organizer_checked}
        UPDATE {delivery_work} SET classification = 'claimRequiresReview'
        WHERE upgrade_id = '{upgrade}' AND delivery_id = '{organizer_delivery}' AND family = 'organizerScheduling';
        {organizer_plan} ROLLBACK;
    """, expected_error="has unresolved transport or delivery state")
    organizer_final = sql(database,
        f"BEGIN; {organizer_checked} {organizer_plan} {organizer_plan} {delivery_row} ROLLBACK;").splitlines()
    assert organizer_final[-4:-2] == ["1", "1"]
    assert json.loads(organizer_final[-2]) == json.loads(before)

    transport_reader = "public.serverpod_calendar_read_timezone_organizer_transport"
    transport_stage = "public.serverpod_calendar_stage_timezone_organizer_transport"
    organizer_writer = "public.serverpod_calendar_apply_timezone_organizer_plan"
    transport_planner = "public.serverpod_calendar_plan_timezone_organizer_activation"
    acceptance_audit = "public.serverpod_calendar_timezone_organizer_acceptance_audit"
    retry_delivery = organizer_delivery
    accepted_delivery = "65000000-0000-4000-8000-000000000075"
    acceptance_attempt = "65000000-0000-4000-8000-000000000076"
    retry_attempt = "65000000-0000-4000-8000-000000000077"
    organizer_d = "public.serverpod_calendar_scheduling_delivery"
    organizer_p = "public.serverpod_calendar_scheduling_publication"
    organizer_a = "public.serverpod_calendar_scheduling_attempt"
    interrupted_setup = f"""
        DELETE FROM {organizer_evidence_table} WHERE upgrade_id = '{upgrade}';
        DELETE FROM {delivery_work} WHERE upgrade_id = '{upgrade}' AND family = 'organizerScheduling';
        DELETE FROM {checkpoint_table} WHERE upgrade_id = '{upgrade}' AND family = 'organizerScheduling';
        UPDATE {organizer_p} SET recipients = '["synthetic-recipient@example.test","verified-recipient@example.test"]'
        WHERE id = '{organizer_publication}';
        INSERT INTO {organizer_d} (id, "scopeKey", "publicationId", "recipientAddress", "routeRef", "deliveryKey", "nextAttemptAt")
        SELECT '{accepted_delivery}', "scopeKey", "publicationId", 'verified-recipient@example.test',
            'synthetic-verified-route', '65000000-0000-4000-8000-000000000079', '2020-01-03'
        FROM {organizer_d} WHERE id = '{retry_delivery}';
        UPDATE {organizer_d} SET state = 'claimed', "attemptCount" = 1, "leaseFence" = 1,
            "leaseOwner" = '65000000-0000-4000-8000-000000000070',
            "leaseToken" = id, "leaseUntil" = '2020-01-03'
        WHERE id IN ('{retry_delivery}', '{accepted_delivery}');
        INSERT INTO {organizer_a} (id, "deliveryId", "attemptNumber", "leaseToken", "leaseFence", "startedAt", outcome)
        SELECT item.attempt_id, item.delivery_id, 1, item.delivery_id, 1, '2020-01-02', 'started'
        FROM (VALUES ('{retry_attempt}'::uuid, '{retry_delivery}'::uuid),
                     ('{acceptance_attempt}'::uuid, '{accepted_delivery}'::uuid)) AS item(attempt_id, delivery_id);
        {organizer_capture}
        {complete_other_organizer_scope}
    """

    def transport_input(delivery_id):
        return f"SELECT * FROM {transport_reader}('{upgrade}', 1, 10, '{delivery_id}');"

    def stage_transport(delivery_id, report, audit, arguments):
        return (f"SELECT * FROM {transport_stage}('{upgrade}', 1, 10, '{delivery_id}', "
                f"$report${json.dumps(report)}$report$, repeat('{audit}', 64), {arguments});")

    accepted_input = json.loads(sql(database,
        f"BEGIN; {interrupted_setup} {transport_input(accepted_delivery)} ROLLBACK;").splitlines()[-2])
    retry_input = json.loads(sql(database,
        f"BEGIN; {interrupted_setup} {transport_input(retry_delivery)} ROLLBACK;").splitlines()[-2])
    assert accepted_input["attemptId"] == acceptance_attempt and retry_input["attemptIds"] == [retry_attempt]
    assert "private" not in json.dumps(accepted_input)
    accept_report = {"disposition": "accepted", "inputDigest": accepted_input["inputDigest"], "attemptId": acceptance_attempt}
    retry_report = {"disposition": "retry", "inputDigest": retry_input["inputDigest"],
                    "outcomes": {retry_attempt: "notAccepted"}}
    accept_stage = stage_transport(accepted_delivery, accept_report, "a", "'synthetic-verified-receipt'")
    retry_stage = stage_transport(retry_delivery, retry_report, "b", "NULL, 8")
    sql(database, f"BEGIN; {interrupted_setup} {stage_transport(retry_delivery, dict(retry_report, outcomes={}), 'b', 'NULL, 8')} ROLLBACK;",
        expected_error="does not match the captured attempts")
    sql(database, f"BEGIN; {interrupted_setup} {stage_transport(retry_delivery, retry_report, 'b', 'NULL, 1')} ROLLBACK;",
        expected_error="requires remaining attempts and time")
    conflicting = stage_transport(accepted_delivery, dict(accept_report, attemptId=retry_attempt), "a", "'synthetic-verified-receipt'")
    sql(database, f"BEGIN; {interrupted_setup} {conflicting} ROLLBACK;",
        expected_error="does not match the captured attempts")
    sql(database, f"BEGIN; {interrupted_setup} {accept_stage} {accept_stage.replace('synthetic-verified-receipt', 'other-receipt')} ROLLBACK;",
        expected_error="conflicts with the recorded disposition")

    retry_wire = proof_cli(json.loads(sql(database,
        f"BEGIN; {interrupted_setup} {organizer_wire_read} ROLLBACK;").splitlines()[-2]), mode="--organizer-wire")
    assert retry_wire.returncode == 0, retry_wire.stderr
    retry_wire_sql = record_organizer_wire(json.loads(retry_wire.stdout))
    retry_checkpoint = proof_cli(json.loads(sql(database,
        f"BEGIN; {interrupted_setup} {organizer_checkpoint_read} ROLLBACK;").splitlines()[-2]), mode="--organizer-checkpoint")
    assert retry_checkpoint.returncode == 0, retry_checkpoint.stderr
    retry_report_valid = {key: value for key, value in json.loads(retry_checkpoint.stdout).items() if key != "reason"}
    retry_report_valid.update(outcome="checkpointValid", publicationKind="request")
    retry_checkpoints = record_organizer_checkpoints(retry_report_valid, dict(retry_report_valid, validatedArtifact="candidate"))
    retry_read = carry_forward.replace(f"'{retry_delivery}'", f"'{retry_delivery}', 8, repeat('b', 64)")
    reviewed_retry = json.loads(sql(database, f"""
        BEGIN; {interrupted_setup} {retry_stage} {retry_wire_sql} {retry_checkpoints} {retry_read} ROLLBACK;
    """).splitlines()[-2])
    stage_retry_source = stage_carry(reviewed=reviewed_retry["carryForwardDigest"], authority="c").replace(
        "repeat('c', 64));", "repeat('c', 64), 8, repeat('b', 64));")
    activation_input = {
        accepted_delivery: {"auditDigest": "a" * 64},
        retry_delivery: {"auditDigest": "b" * 64, "authorityDigest": "c" * 64, "retryLimit": 8},
    }

    def plan_transport(authority):
        return organizer_activation(authority).replace(organizer_preflight, transport_planner).strip()

    mixed_transport = interrupted_setup + accept_stage + retry_stage + retry_wire_sql + retry_checkpoints + stage_retry_source
    planned = plan_transport(activation_input)
    accounts = json.loads(sql(database, f"BEGIN; {mixed_transport} {planned} ROLLBACK;").splitlines()[-2])
    assert accounts["writeRows"] == 3 and accounts["changedScopes"] == [10] and accounts["aggregates"] == []
    sql(database, f"""
        BEGIN; {mixed_transport}
        UPDATE {organizer_d} SET "routeRef" = 'changed-route' WHERE id = '{accepted_delivery}';
        {planned} ROLLBACK;
    """, expected_error="requires an exact current audited disposition")
    expression = planned.removeprefix("SELECT ").removesuffix(";")
    observed_organizer = f"""
        SELECT state, "attemptCount", "leaseFence", "leaseUntil" IS NULL FROM {organizer_d}
        WHERE id IN ('{accepted_delivery}', '{retry_delivery}') ORDER BY state;
        SELECT outcome, "completedAt" IS NULL FROM {organizer_p} WHERE id = '{organizer_publication}';
        SELECT count(*) FROM {acceptance_audit} WHERE delivery_id = '{accepted_delivery}';
        SELECT count(*) FROM {organizer_a} WHERE id IN ('{retry_attempt}', '{acceptance_attempt}') AND outcome = 'started';
    """
    applied = sql(database, f"""
        BEGIN; {mixed_transport}
        SELECT {organizer_writer}('{upgrade}', 1, {expression});
        {observed_organizer}
        ROLLBACK;
    """).splitlines()
    assert applied[-6:-1] == ["accepted|1|1|t", "pending|1|1|t", "pending|t", "1", "2"]

    accepted_retry_report = {"disposition": "accepted", "inputDigest": retry_input["inputDigest"], "attemptId": retry_attempt}
    both_setup = interrupted_setup + accept_stage + stage_transport(retry_delivery, accepted_retry_report, "b", "'second-receipt'")
    both = plan_transport({accepted_delivery: {"auditDigest": "a" * 64}, retry_delivery: {"auditDigest": "b" * 64}})
    both_expression = both.removeprefix("SELECT ").removesuffix(";")
    fully_accepted = json.loads(sql(database, f"BEGIN; {both_setup} {both} ROLLBACK;").splitlines()[-2])
    assert fully_accepted["writeRows"] == 5 and fully_accepted["aggregates"] == [
        {"publicationId": organizer_publication, "outcome": "accepted"}]
    assert sql(database, f"""
        BEGIN; {both_setup}
        SELECT {organizer_writer}('{upgrade}', 1, {both_expression});
        SELECT outcome, "completedAt" IS NOT NULL FROM {organizer_p} WHERE id = '{organizer_publication}';
        ROLLBACK;
    """).splitlines()[-2] == "accepted|t"
    failed_organizer = sql(database, f"""
        BEGIN; {both_setup}
        DO $rollback$
        DECLARE plan jsonb := {both_expression};
        BEGIN
            BEGIN
                PERFORM {organizer_writer}('{upgrade}', 1, jsonb_set(plan, '{{aggregates,0,outcome}}', '"partial"'));
                RAISE EXCEPTION 'Fixture expected a later organizer write to fail';
            EXCEPTION WHEN raise_exception THEN
                IF SQLERRM <> 'Organizer aggregate write did not match its plan' THEN RAISE; END IF;
            END;
        END;
        $rollback$;
        {observed_organizer}
        ROLLBACK;
    """).splitlines()
    assert failed_organizer[-6:-1] == ["claimed|1|1|f", "claimed|1|1|f", "pending|t", "0", "2"]
    assert sql(database, f"""
        BEGIN; {both_setup}
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM public.serverpod_calendar_timezone_organizer_transport;
        ROLLBACK;
    """).splitlines()[-2] == "0"


    # Positively changed evidence uses a synthetic result in this SQL fixture.
    # The independent artifact rehearsal exercises the current-build comparator.
    withdraw_audit = "public.serverpod_calendar_timezone_organizer_withdrawal_audit"
    withdraw_args = f"'{upgrade}', 1, 10, '{retry_delivery}'"
    withdrawal_read = f"""
        SELECT public.serverpod_calendar_read_timezone_organizer_withdrawal({withdraw_args}, repeat('d', 64));
    """
    withdrawal_setup = interrupted_setup.replace(
        f"WHERE id IN ('{retry_delivery}', '{accepted_delivery}');", f"WHERE id = '{accepted_delivery}';"
    ).replace(
        f"FROM (VALUES ('{retry_attempt}'::uuid, '{retry_delivery}'::uuid),\n                     ('{acceptance_attempt}'::uuid, '{accepted_delivery}'::uuid))",
        f"FROM (VALUES ('{acceptance_attempt}'::uuid, '{accepted_delivery}'::uuid))"
    )
    changed_capture = json.loads(sql(database,
        f"BEGIN; {withdrawal_setup} {organizer_wire_read} ROLLBACK;").splitlines()[-2])
    comparison = proof_cli(changed_capture, mode="--organizer-wire")
    assert comparison.returncode == 0, comparison.stderr
    unchanged_wire = json.loads(comparison.stdout)
    changed_wire = dict(unchanged_wire, outcome="wireChanged")
    record_changed = record_organizer_wire(changed_wire)
    sql(database, f"BEGIN; {withdrawal_setup} {record_organizer_wire(unchanged_wire)} {withdrawal_read} ROLLBACK;",
        expected_error="requires current positive changed wire proof")
    sql(database, f"BEGIN; {withdrawal_setup} {record_organizer_wire(dict(changed_wire, zoneCount=0))} ROLLBACK;",
        expected_error="changed wire proof requires a named zone")
    sql(database, f"BEGIN; {interrupted_setup} {withdrawal_read} ROLLBACK;",
        expected_error="requires a never-attempted delivery")
    sql(database, f"""
        BEGIN; {withdrawal_setup} {record_changed}
        UPDATE {organizer_p} SET recipients = '["synthetic-recipient@example.test","verified-recipient@example.test","missing@example.test"]'
        WHERE id = '{organizer_publication}';
        {withdrawal_read}
        ROLLBACK;
    """, expected_error="requires current positive changed wire proof")
    reviewed = json.loads(sql(database,
        f"BEGIN; {withdrawal_setup} {record_changed} {withdrawal_read} ROLLBACK;").splitlines()[-2])
    assert reviewed["disposition"] == "withdrawChangedWire" and len(reviewed["rosterDigest"]) == 64
    assert "private" not in json.dumps(reviewed) and "@example.test" not in json.dumps(reviewed)

    stage_withdraw = f"""
        SELECT public.serverpod_calendar_stage_timezone_organizer_withdrawal(
            {withdraw_args}, '{reviewed["inputDigest"]}', repeat('e', 64), repeat('d', 64)
        );
    """
    # Recapture the acceptance audit with the other delivery never claimed.
    accepting = json.loads(sql(database, f"""
        BEGIN; {withdrawal_setup} {transport_input(accepted_delivery)} ROLLBACK;
    """).splitlines()[-2])
    stage_accepted_sibling = stage_transport(
        accepted_delivery, dict(accept_report, inputDigest=accepting["inputDigest"]),
        "a", "'synthetic-verified-receipt'"
    )
    approved_withdrawal = {
        retry_delivery: {"withdrawalAuditDigest": "d" * 64, "authorityDigest": "e" * 64},
        accepted_delivery: {"auditDigest": "a" * 64},
    }
    withdrawal_plan = plan_transport(approved_withdrawal)
    withdrawal_case = withdrawal_setup + record_changed + stage_accepted_sibling
    sql(database, f"BEGIN; {withdrawal_case} {withdrawal_plan} ROLLBACK;",
        expected_error="requires a current disposition and authority binding")
    ready_withdrawal = withdrawal_case + stage_withdraw
    sql(database, f"""
        BEGIN; {ready_withdrawal}
        UPDATE {organizer_d} SET "routeRef" = 'changed-sibling-route' WHERE id = '{accepted_delivery}';
        {withdrawal_plan} ROLLBACK;
    """, expected_error="requires a current disposition and authority binding")
    sql(database, f"""
        BEGIN; {ready_withdrawal}
        UPDATE {organizer_d} SET "leaseFence" = 1 WHERE id = '{retry_delivery}';
        {withdrawal_plan} ROLLBACK;
    """, expected_error="Captured organizer delivery observation changed")
    staged_withdrawals = sql(database,
        f"BEGIN; {withdrawal_case} {stage_withdraw} {stage_withdraw} {withdrawal_plan} ROLLBACK;").splitlines()
    assert staged_withdrawals[-4:-2] == ["1", "0"]
    withdraw_plan = json.loads(staged_withdrawals[-2])
    assert withdraw_plan["writeRows"] == 5 and withdraw_plan["changedScopes"] == [10]
    assert withdraw_plan["aggregates"] == [{"publicationId": organizer_publication, "outcome": "partial"}]
    withdrawal_expression = withdrawal_plan.removeprefix("SELECT ").removesuffix(";")
    withdraw_state = f"""
        SELECT state, "attemptCount", "leaseFence" FROM {organizer_d}
        WHERE id IN ('{retry_delivery}', '{accepted_delivery}') ORDER BY state;
        SELECT outcome, "completedAt" IS NOT NULL, "payloadDigest" = '{unchanged_wire["payloadDigest"]}'
        FROM {organizer_p} WHERE id = '{organizer_publication}';
        SELECT count(*) FROM {withdraw_audit} WHERE delivery_id = '{retry_delivery}';
        SELECT count(*) FROM {acceptance_audit} WHERE delivery_id = '{accepted_delivery}';
        SELECT count(*) FROM {organizer_a} WHERE id = '{acceptance_attempt}' AND outcome = 'started';
    """
    withdraw_applied = sql(database, f"""
        BEGIN; {ready_withdrawal}
        SELECT {organizer_writer}('{upgrade}', 1, {withdrawal_expression});
        {withdraw_state}
        ROLLBACK;
    """).splitlines()
    assert withdraw_applied[-7:-1] == ["accepted|1|1", "superseded|0|0", "partial|t|t", "1", "1", "1"]
    withdraw_rollback = sql(database, f"""
        BEGIN; {ready_withdrawal}
        DO $rollback$
        DECLARE plan jsonb := {withdrawal_expression};
        BEGIN
            BEGIN
                PERFORM {organizer_writer}('{upgrade}', 1, jsonb_set(plan, '{{aggregates,0,outcome}}', '"accepted"'));
                RAISE EXCEPTION 'Fixture expected a later organizer write to fail';
            EXCEPTION WHEN raise_exception THEN
                IF SQLERRM <> 'Organizer aggregate write did not match its plan' THEN RAISE; END IF;
            END;
        END;
        $rollback$;
        {withdraw_state}
        ROLLBACK;
    """).splitlines()
    assert withdraw_rollback[-7:-1] == ["claimed|1|1", "pending|0|0", "pending|f|t", "0", "0", "1"]


    # The fixture records coordinated host decisions with synthetic digests.
    resend = "66000000-0000-4000-8000-000000000001"
    request = "66000000-0000-4000-8000-000000000002"
    refresh_delivery = "public.serverpod_calendar_refresh_resend"
    refresh_request = "public.serverpod_calendar_refresh_request"
    refresh_attempt = "public.serverpod_calendar_refresh_attempt"
    refresh_args = f"'{upgrade}', 1, 10, '{resend}'"
    refresh_setup = f"""
        INSERT INTO {refresh_request} (id, "scopeKey", "meetingId", namespace, "deliveryKey", "originReference",
            "sourceDigest", "attendeeAddress", "sourceStamp", comments, "receivedAt", "expiresAt")
        VALUES ('{request}', 'synthetic-source-inventory', '{organizer_meeting}', 'synthetic', 'verified-key',
            'synthetic-private-origin', repeat('a',64), 'synthetic-recipient@example.test',
            now(), '[]', now(), now() + interval '1 day');
        INSERT INTO {refresh_delivery} (id, "scopeKey", "meetingId", "requestId", "commandId", "actorId",
            "publicationId", generation, "payloadDigest", "recipientAddress", "routeRef", "createdAt",
            "expiresAt", "nextAttemptAt")
        SELECT '{resend}', "scopeKey", "meetingId", '{request}', gen_random_uuid(), 'synthetic-private-actor',
            id, generation, "payloadDigest", 'synthetic-recipient@example.test', 'synthetic-private-route',
            now(), now() + interval '1 day', now()
        FROM {organizer_p} WHERE id = '{organizer_publication}';
        {capture_delivery("organizerRefresh")}
        INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
        VALUES ('{upgrade}', 20, 'organizerRefresh', true);
    """
    refresh_read = f"SELECT public.serverpod_calendar_read_timezone_organizer_refresh({refresh_args});"
    # Preserve exact time-bound row digests across each stage/plan transaction.
    sql(database, f"BEGIN; {refresh_setup} COMMIT;")
    refresh_page = json.loads(sql(database, refresh_read))
    refresh_facts = json.loads(refresh_page["factsJson"])
    assert refresh_facts["detached"] is False
    assert "private" not in refresh_page["factsJson"] and "@example.test" not in refresh_page["factsJson"]
    verified_wire = proof_cli(refresh_page, mode="--organizer-refresh-wire")
    assert verified_wire.returncode == 0, verified_wire.stderr
    keep_wire = json.loads(verified_wire.stdout)
    assert keep_wire["outcome"] == "wireEquivalent"
    refresh_input = refresh_page["inputDigest"]

    def refresh_worker_proof(side, authority):
        return f"""
            SELECT public.serverpod_calendar_record_timezone_organizer_refresh_source(
                {refresh_args}, '{side}', '{refresh_input}', repeat('{authority}', 64));
        """

    def stage_refresh(wire, handoff="NULL"):
        return f"""
            SELECT public.serverpod_calendar_stage_timezone_organizer_refresh(
                {refresh_args}, $wire${json.dumps(wire)}$wire$, repeat('c', 64), {handoff});
        """

    def refresh_plan(authority):
        return f"""
            SELECT public.serverpod_calendar_plan_timezone_organizer_refresh_activation(
                '{upgrade}', 1, $authority${json.dumps({resend: authority})}$authority$);
        """.strip()

    refresh_current = refresh_worker_proof("current", "a")
    refresh_candidate = refresh_worker_proof("candidate", "b")
    stage_keep = stage_refresh(keep_wire)
    keep_authority = {
        "authorityDigest": "c" * 64, "currentAuthorityDigest": "a" * 64, "candidateAuthorityDigest": "b" * 64,
    }
    sql(database, f"BEGIN; {refresh_current} {stage_keep} ROLLBACK;",
        expected_error="requires current coordinated worker proofs")
    sql(database, f"BEGIN; {refresh_current} {refresh_candidate} {stage_keep} "
        f"{refresh_plan(dict(keep_authority, candidateAuthorityDigest='d' * 64))} ROLLBACK;",
        expected_error="requires the exact current stage and coordinated authority")
    keep_result = sql(database,
        f"BEGIN; {refresh_current} {refresh_candidate} {stage_keep} {stage_keep} {refresh_plan(keep_authority)} ROLLBACK;"
    ).splitlines()
    assert keep_result[-4:-2] == ["1", "0"]
    assert json.loads(keep_result[-2])["writeRows"] == 0
    sql(database, f"""
        BEGIN; {refresh_current} {refresh_candidate} {stage_keep}
        UPDATE {refresh_delivery} SET "routeRef" = 'changed-route' WHERE id = '{resend}';
        {refresh_plan(keep_authority)}
        ROLLBACK;
    """, expected_error="requires the exact current stage and coordinated authority")
    sql(database, f"""
        BEGIN;
        INSERT INTO {refresh_attempt} ("resendId", "attemptNumber", "leaseToken", "startedAt", outcome)
        VALUES ('{resend}', 1, gen_random_uuid(), now(), 'uncertain');
        {refresh_read}
        ROLLBACK;
    """, expected_error="requires a current never-attempted resend")
    # Use a synthetic changed result to test activation independently of the
    # already-tested native artifact proof tool.
    stage_withdraw_refresh = stage_refresh(dict(keep_wire, outcome="wireChanged"), "repeat('d', 64)")
    withdrawal_authority = {"authorityDigest": "c" * 64, "currentAuthorityDigest": "a" * 64, "handoffAudit": "d" * 64}
    planned_refresh = refresh_plan(withdrawal_authority)
    write_refresh = planned_refresh.removeprefix("SELECT ").removesuffix(";")
    refresh_observation = f"""
        SELECT state, "attemptCount", "terminalAt" IS NOT NULL FROM {refresh_delivery} WHERE id = '{resend}';
        SELECT count(*) FROM public.serverpod_calendar_timezone_organizer_refresh_audit WHERE delivery_id = '{resend}';
    """
    ready_refresh = refresh_current + stage_withdraw_refresh
    observed_refresh = sql(database, f"""
        BEGIN; {ready_refresh}
        SELECT public.serverpod_calendar_apply_timezone_organizer_refresh_plan('{upgrade}', 1, {write_refresh});
        {refresh_observation}
        ROLLBACK;
    """).splitlines()
    assert observed_refresh[-3:-1] == ["superseded|0|t", "1"]
    assert sql(database, refresh_observation).splitlines() == ["pending|0|f", "0"]
    sql(database, f"""
        BEGIN; {ready_refresh}
        SELECT public.serverpod_calendar_apply_timezone_organizer_refresh_plan(
            '{upgrade}', 1, jsonb_set({write_refresh}, '{{writeRows}}', '1'));
        ROLLBACK;
    """, expected_error="Organizer REFRESH writes differ from their activation plan")
    sql(database, f"""
        BEGIN;
        DELETE FROM {delivery_work} WHERE upgrade_id = '{upgrade}' AND family = 'organizerRefresh';
        DELETE FROM {checkpoint_table} WHERE upgrade_id = '{upgrade}' AND family = 'organizerRefresh';
        DELETE FROM {refresh_delivery} WHERE id = '{resend}';
        DELETE FROM {refresh_request} WHERE id = '{request}';
        COMMIT;
    """)


    # The SQL fixture supplies exact synthetic worker proofs. The native
    # integration suites exercise the method-specific workers separately.
    add_id = "67000000-0000-4000-8000-000000000001"
    add_delivery = "67000000-0000-4000-8000-000000000002"
    proposal = "67000000-0000-4000-8000-000000000003"
    decline = "67000000-0000-4000-8000-000000000004"
    event_id = "50000000-0000-4000-8000-000000000001"
    followup_setup = f"""
        UPDATE public.serverpod_calendar_event_data SET "protocolUid" =
            (SELECT "protocolUid" FROM {organizer_p} WHERE id = '{organizer_publication}')
        WHERE "eventId" = '{event_id}';
        INSERT INTO public.serverpod_calendar_organizer_add (id, "scopeKey", "meetingId", "basisId", generation,
            "commandId", "actorId", "expectedRevision", "eventRevision", "eventUpdatedAt",
            original, "originalKey", sequence, stamp, payload, "payloadDigest", "basisDigest", "routeDigest", "createdAt", "expiresAt")
        VALUES ('{add_id}', 'synthetic-source-inventory', '{organizer_meeting}', '{organizer_publication}', 1,
            '{add_id}', 'synthetic-private-actor', 1, 2, '2026-01-01',
            '{{"kind":"zoned","zoneId":"Europe/Stockholm","start":{{"year":2030,"month":1,"day":3,"hour":9}}}}',
            'synthetic-private-original', 2, '2026-01-01', 'synthetic-private-add',
            encode(sha256(convert_to('synthetic-private-add', 'UTF8')), 'hex'), repeat('e', 64), repeat('f', 64),
            '2026-01-01', '2099-01-01');
        INSERT INTO public.serverpod_calendar_organizer_add_delivery (id, "scopeKey", "additionId", "recipientAddress",
            "routeRef", "nextAttemptAt", "expiresAt")
        VALUES ('{add_delivery}', 'synthetic-source-inventory', '{add_id}', 'synthetic-recipient@example.test',
            'synthetic-private-add-route', '2026-01-01', '2099-01-01');
        INSERT INTO public.serverpod_calendar_counter_proposal (id, "scopeKey", "meetingId", "publicationId", generation,
            "attendeeAddress", "originReference", source, "sourceDigest", "sourceStamp", timing, "receivedAt", "expiresAt",
            disposition, "resolvedAt", "declineId")
        VALUES ('{proposal}', 'synthetic-source-inventory', '{organizer_meeting}', '{organizer_publication}', 1,
            'synthetic-recipient@example.test', 'synthetic-private-origin', 'synthetic-private-counter',
            repeat('a',64), '2026-01-01', '{{"kind":"utc","start":{{"year":2030,"month":1,"day":3,"hour":9}}}}',
            '2026-01-01', '2099-01-01', 'declined', '2026-01-01', '{decline}');
        INSERT INTO public.serverpod_calendar_counter_decline (id, "scopeKey", "proposalId", "publicationId", generation,
            "organizerAddress", "organizerAuthorityRef", "attendeeAddress", "routeRef", payload, "payloadDigest",
            stamp, "createdAt", "expiresAt", "nextAttemptAt")
        VALUES ('{decline}', 'synthetic-source-inventory', '{proposal}', '{organizer_publication}', 1,
            'synthetic-organizer@example.test', 'synthetic-private-authority', 'synthetic-recipient@example.test',
            'synthetic-private-counter-route', 'synthetic-private-decline',
            encode(sha256(convert_to('synthetic-private-decline', 'UTF8')), 'hex'),
            '2026-01-01', '2026-01-01', '2099-01-01', '2026-01-01');
        {capture_delivery("organizerAdd")}
        {capture_delivery("organizerCounterDecline")}
        INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
        VALUES ('{upgrade}', 20, 'organizerAdd', true), ('{upgrade}', 20, 'organizerCounterDecline', true);
    """

    def followup_args(family, delivery):
        return f"'{upgrade}', 1, 10, '{family}', '{delivery}'"

    def read_followup(family, delivery):
        return f"SELECT public.serverpod_calendar_read_timezone_organizer_followup({followup_args(family, delivery)});"

    add_read = read_followup("organizerAdd", add_delivery)
    decline_read = read_followup("organizerCounterDecline", decline)
    captures = sql(database, f"BEGIN; {followup_setup} {add_read} {decline_read} ROLLBACK;").splitlines()
    add_page, decline_page = map(json.loads, captures[-3:-1])
    assert add_page["facts"]["submissionId"] == add_id and add_page["facts"]["zones"] == ["Europe/Stockholm"]
    assert decline_page["facts"]["submissionId"] == organizer_publication and decline_page["facts"]["zones"] == []
    assert decline_page["wires"][-1] == "synthetic-private-counter"
    assert all("private" not in json.dumps(page["facts"]) for page in [add_page, decline_page])

    def followup_proof(family, delivery, page, phase, projection, authority):
        return f"""
            SELECT public.serverpod_calendar_record_timezone_followup_proof(
                {followup_args(family, delivery)}, '{phase}', '{page["inputDigest"]}',
                repeat('{projection}', 64), repeat('{authority}', 64));
        """

    add_current = followup_proof("organizerAdd", add_delivery, add_page, "current", "a", "c")
    add_candidate = followup_proof("organizerAdd", add_delivery, add_page, "candidate", "a", "d")
    add_changed = followup_proof("organizerAdd", add_delivery, add_page, "candidate", "f", "d")
    decline_current = followup_proof("organizerCounterDecline", decline, decline_page, "current", "b", "c")
    decline_candidate = followup_proof("organizerCounterDecline", decline, decline_page, "candidate", "b", "d")
    authority = {"currentAuthorityDigest": "c" * 64, "candidateAuthorityDigest": "d" * 64}
    followups = {
        "organizerAdd": {add_delivery: authority},
        "organizerCounterDecline": {decline: authority},
    }

    def check_followups(entries):
        return f"""
            SELECT public.serverpod_calendar_check_timezone_followups(
                '{upgrade}', 1, $authorities${json.dumps(entries)}$authorities$, ARRAY['organizerAdd', 'organizerCounterDecline']);
        """

    followup_check = check_followups(followups)
    staged = add_current + add_candidate + decline_current + decline_candidate
    sql(database, f"BEGIN; {followup_setup} {staged} {add_current} {followup_check} ROLLBACK;")
    sql(database, f"BEGIN; {followup_setup} {add_current} {add_changed} {decline_current} {decline_candidate} {followup_check} ROLLBACK;",
        expected_error="require equivalent artifact projections and current coordinated authority")
    sql(database, f"BEGIN; {followup_setup} {staged} {check_followups({})} ROLLBACK;",
        expected_error="require a disposition for each unattempted delivery")
    sql(database, f"""
        BEGIN; {followup_setup} {staged}
        UPDATE public.serverpod_calendar_organizer_add_delivery SET "routeRef" = 'changed-route' WHERE id = '{add_delivery}';
        {followup_check} ROLLBACK;
    """, expected_error="require equivalent artifact projections and current coordinated authority")
    sql(database, f"""
        BEGIN; {followup_setup}
        UPDATE {organizer_p} SET recipients = '["synthetic-recipient@example.test","missing@example.test"]'
        WHERE id = '{organizer_publication}';
        {add_read} ROLLBACK;
    """, expected_error="requires its complete pinned roster")
    sql(database, f"""
        BEGIN; {followup_setup}
        UPDATE public.serverpod_calendar_counter_proposal SET disposition = 'pending' WHERE id = '{proposal}';
        {decline_read} ROLLBACK;
    """, expected_error="requires an unchanged never-claimed packet and empty attempt history")
    sql(database, f"""
        BEGIN; {followup_setup}
        INSERT INTO public.serverpod_calendar_counter_attempt ("declineId", "attemptNumber", "leaseToken", "startedAt", outcome)
        VALUES ('{decline}', 1, gen_random_uuid(), now(), 'uncertain');
        {decline_read} ROLLBACK;
    """, expected_error="requires an unchanged never-claimed packet and empty attempt history")
    observed_followups = sql(database, f"""
        BEGIN; {followup_setup} {staged} {followup_check}
        SELECT state, "attemptCount", "terminalAt" IS NULL FROM public.serverpod_calendar_organizer_add_delivery WHERE id = '{add_delivery}';
        SELECT state, "attemptCount", "terminalAt" IS NULL FROM public.serverpod_calendar_counter_decline WHERE id = '{decline}';
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM public.serverpod_calendar_timezone_followup_proof;
        ROLLBACK;
    """).splitlines()
    assert observed_followups[-5:-3] == ["pending|0|t", "pending|0|t"]
    assert observed_followups[-2] == "0"


    # Capture ordinary personal responses and bind all selected recurring
    # pins. The fixture injects paired owner proof digests, independently
    # of the live attendee worker tests.
    reply = "68000000-0000-4000-8000-000000000001"
    personal = "68000000-0000-4000-8000-000000000002"
    invitation = "68000000-0000-4000-8000-000000000003"
    invitation_source = "68000000-0000-4000-8000-000000000004"
    head = "68000000-0000-4000-8000-000000000005"
    selection = "68000000-0000-4000-8000-000000000006"
    response_table = "public.serverpod_calendar_invitation_response"
    response_state = "public.serverpod_calendar_invitation_response_state"
    response_setup = f"""
        INSERT INTO public.serverpod_calendar_invitation (id, "scopeKey", "recipientKey", "correlationDigest",
            "targetKey", uid, organizer, revision, "currentSourceId", sequence, stamp, digest, "createdAt", "updatedAt")
        VALUES ('{invitation}', 'synthetic-source-inventory', 'synthetic-private-recipient', repeat('a',64),
            'master', 'synthetic-private-uid', 'mailto:organizer@example.test', 1, '{invitation_source}',
            0, '2026-01-01', repeat('b', 64), '2026-01-01', '2026-01-01');
        INSERT INTO public.serverpod_calendar_invitation_source
            (id, "entryId", "normalizedSource", "byteCount", digest, sequence, stamp, outcome, "receivedAt")
        VALUES ('{invitation_source}', '{invitation}', 'synthetic-private-request', octet_length('synthetic-private-request'),
            repeat('b',64), 0, '2026-01-01', 'selected', '2026-01-01');
        INSERT INTO {response_state}
            (id, "scopeKey", "recipientKey", "entryId", "recipientAddress", revision, "latestResponseId", "lastStamp",
             choice, "sourceId", "sourceRevision", "sourceDigest", "sourceSequence", "sourceStamp", outcome, "createdAt", "updatedAt")
        VALUES ('{personal}', 'synthetic-source-inventory', 'synthetic-private-recipient', '{invitation}',
            'mailto:attendee@example.test', 1, '{reply}', '2026-01-02', 'accepted', '{invitation_source}',
            1, repeat('b',64), 0, '2026-01-01', 'queued', '2026-01-02', '2026-01-02');
        INSERT INTO {response_table}
            (id, "scopeKey", "recipientKey", "stateId", "entryId", "commandId", "criteriaDigest", request, receipt,
             "sourceId", "sourceRevision", "sourceDigest", "sourceSequence", "sourceStamp", "recipientAddress",
             "organizerAddress", "authorityRef", "routeRef", generation, choice, stamp, payload, "payloadDigest", "byteCount",
             "createdAt", "expiresAt", "nextAttemptAt")
        VALUES ('{reply}', 'synthetic-source-inventory', 'synthetic-private-recipient', '{personal}', '{invitation}',
            '{reply}', repeat('c',64), '{{}}', '{{}}', '{invitation_source}', 1, repeat('b',64), 0, '2026-01-01',
            'mailto:attendee@example.test', 'mailto:organizer@example.test', 'synthetic-private-authority', 'synthetic-private-route',
            1, 'accepted', '2026-01-02', 'synthetic-private-reply',
            encode(sha256(convert_to('synthetic-private-reply', 'UTF8')), 'hex'), octet_length('synthetic-private-reply'),
            '2026-01-02', '2099-01-01', '2026-01-02');
        {capture_delivery("attendeeResponse")}
        INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
        VALUES ('{upgrade}', 20, 'attendeeResponse', true);
    """
    recurring_setup = f"""
        INSERT INTO public.calendar_inv_response_selection_head
            (id, "scopeKey", "recipientKey", "correlationDigest", "masterEntryId", revision,
             "currentEvidenceId", state, "createdAt", "updatedAt")
        VALUES ('{head}', 'synthetic-source-inventory', 'synthetic-private-recipient', repeat('a',64),
            '{invitation}', 1, '{selection}', 'active', '2026-01-01', '2026-01-01');
        INSERT INTO public.calendar_inv_response_selection_evidence (id,"headId",revision,"evidenceJson",digest,"byteCount","createdAt")
        VALUES ('{selection}', '{head}', 1, '{{}}', repeat('d',64), 2, '2026-01-01');
        INSERT INTO public.calendar_inv_response_selection_pin (id, "evidenceId", "sourceId")
        VALUES ('68000000-0000-4000-8000-000000000007', '{selection}', '{invitation_source}');
        UPDATE {response_table} SET "selectionEvidenceId" = '{selection}',
            "responseOriginalStart" = '{{"kind":"zoned","zoneId":"Europe/Stockholm","start":{{"year":2030,"month":1,"day":3,"hour":9}}}}'
        WHERE id = '{reply}';
    """
    response_read = f"""
        SELECT public.serverpod_calendar_read_timezone_attendee_response('{upgrade}', 1, 10, '{reply}');
    """
    response_page = json.loads(sql(database, f"BEGIN; {response_setup} {response_read} ROLLBACK;").splitlines()[-2])
    recurring_page = json.loads(sql(database,
        f"BEGIN; {response_setup} {recurring_setup} {response_read} ROLLBACK;").splitlines()[-2])
    assert response_page["facts"]["zones"] == []
    assert recurring_page["facts"]["zones"] == ["Europe/Stockholm"]
    assert recurring_page["wires"] == response_page["wires"]
    assert recurring_page["inputDigest"] != response_page["inputDigest"]
    assert "private" not in json.dumps(recurring_page["facts"])

    def check_replies(current="c", candidate="d"):
        approval = {reply: {"currentAuthorityDigest": current * 64, "candidateAuthorityDigest": candidate * 64}}
        return f"""
            SELECT public.serverpod_calendar_check_timezone_followups(
                '{upgrade}', 1, $authorities${json.dumps({"attendeeResponse": approval})}$authorities$, ARRAY['attendeeResponse']);
        """

    keep_reply = check_replies()
    for fixture, captured_reply in [(response_setup, response_page), (response_setup + recurring_setup, recurring_page)]:
        current_reply = followup_proof("attendeeResponse", reply, captured_reply, "current", "a", "c")
        candidate_reply = followup_proof("attendeeResponse", reply, captured_reply, "candidate", "a", "d")
        sql(database, f"BEGIN; {fixture} {current_reply} {keep_reply} ROLLBACK;",
            expected_error="require equivalent artifact projections and current coordinated authority")
        reality = sql(database, f"""
            BEGIN; {fixture} {current_reply} {candidate_reply} {keep_reply}
            SELECT reply.state, reply."attemptCount", reply."leaseFence", personal.revision
            FROM {response_table} AS reply JOIN {response_state} AS personal ON personal.id = reply."stateId"
            WHERE reply.id = '{reply}';
            ROLLBACK;
        """).splitlines()
        assert reality[-2] == "queued|0|0|1"
        sql(database, f"""
            BEGIN; {fixture} {current_reply} {candidate_reply}
            UPDATE {response_table} SET "routeRef" = 'changed-route' WHERE id = '{reply}';
            {keep_reply} ROLLBACK;
        """, expected_error="require equivalent artifact projections and current coordinated authority")

    sql(database, f"""
        BEGIN; {response_setup}
        UPDATE {response_state} SET revision = 2 WHERE id = '{personal}';
        {response_read} ROLLBACK;
    """, expected_error="requires the current personal state, pinned source and empty attempt history")
    sql(database, f"""
        BEGIN; {response_setup}
        UPDATE {response_state} SET "recipientKey" = 'different-recipient' WHERE id = '{personal}';
        {response_read} ROLLBACK;
    """, expected_error="requires the current personal state, pinned source and empty attempt history")
    sql(database, f"""
        BEGIN; {response_setup} {recurring_setup}
        DELETE FROM public.calendar_inv_response_selection_pin WHERE "evidenceId" = '{selection}';
        {response_read} ROLLBACK;
    """, expected_error="lost its membership source pin")
    sql(database, f"""
        BEGIN; {response_setup}
        UPDATE {response_table} SET "leaseFence" = 1 WHERE id = '{reply}';
        {response_read} ROLLBACK;
    """, expected_error="requires the current never-attempted delivery observation")


    suffix = "69000000-0000-4000-8000-000000000001"
    suffix_table = "public.calendar_inv_suffix_response"
    suffix_setup = f"""
        UPDATE public.serverpod_calendar_invitation SET recurring = true, kind = 'requestBundle' WHERE id = '{invitation}';
        INSERT INTO {suffix_table} (id, "scopeKey", "recipientKey", "entryId", "sourceId",
            "commandId", "criteriaDigest", request, receipt, "recipientAddress", "organizerAddress", "authorityRef", "routeRef",
            payload, "payloadDigest", "byteCount", "expiresAt", "nextAttemptAt")
        SELECT '{suffix}', "scopeKey", "recipientKey", "entryId", "sourceId", '{suffix}', "criteriaDigest", '{{}}',
            jsonb_build_object('targets', (
                SELECT jsonb_agg(jsonb_build_object('originalStart',
                    jsonb_build_object('kind', 'date', 'start', jsonb_build_object('year', 2030, 'month', 1, 'day', day)),
                    'revision', 1, 'choice', 'accepted', 'stamp', '2026-01-02T00:00:00Z') ORDER BY day)
                FROM generate_series(3, 4) AS days(day)
            )), "recipientAddress", "organizerAddress", "authorityRef", "routeRef", payload, "payloadDigest", "byteCount",
            "expiresAt", "nextAttemptAt" FROM {response_table} WHERE id = '{reply}';
        INSERT INTO {response_state}
            (id, "scopeKey", "recipientKey", "entryId", "targetKey", "responseOriginalStart", "recipientAddress", revision,
             "latestResponseId", "lastStamp", choice, "sourceId", "sourceRevision", "sourceDigest", "sourceSequence",
             "sourceStamp", outcome, "createdAt", "updatedAt")
        SELECT ('69000000-0000-4000-8000-00000000000' || day)::uuid, state."scopeKey", state."recipientKey", state."entryId",
            'synthetic-suffix-' || day,
            jsonb_build_object('kind', 'date', 'start', jsonb_build_object('year', 2030, 'month', 1, 'day', day)),
            state."recipientAddress", 1, '{suffix}', state."lastStamp", state.choice, state."sourceId", state."sourceRevision",
            state."sourceDigest", state."sourceSequence", state."sourceStamp", 'queued', state."createdAt", state."updatedAt"
        FROM {response_state} AS state CROSS JOIN generate_series(3, 4) AS days(day) WHERE state.id = '{personal}';
        {capture_delivery("attendeeSuffixResponse")}
        INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
        VALUES ('{upgrade}', 20, 'attendeeSuffixResponse', true);
    """
    suffix_selection = recurring_setup + f"""
        UPDATE public.serverpod_calendar_invitation SET kind = 'request' WHERE id = '{invitation}';
        UPDATE {suffix_table} SET "evidenceId" = '{selection}' WHERE id = '{suffix}';
        UPDATE {response_state} SET "sourceDigest" = repeat('d', 64) WHERE "latestResponseId" = '{suffix}';
    """
    suffix_read = f"""
        SELECT public.serverpod_calendar_read_timezone_attendee_response('{upgrade}', 1, 10, '{suffix}', true);
    """
    suffix_approval = {"attendeeSuffixResponse": {suffix: {
        "currentAuthorityDigest": "c" * 64, "candidateAuthorityDigest": "d" * 64,
    }}}
    suffix_check = f"""
        SELECT public.serverpod_calendar_check_timezone_followups(
            '{upgrade}', 1, $authorities${json.dumps(suffix_approval)}$authorities$, ARRAY['attendeeSuffixResponse']);
    """
    for fixture in (response_setup + suffix_setup, response_setup + suffix_setup + suffix_selection):
        suffix_capture = json.loads(sql(database, f"BEGIN; {fixture} {suffix_read} ROLLBACK;").splitlines()[-2])
        assert suffix_capture["facts"]["family"] == "attendeeSuffixResponse"
        current_suffix = followup_proof("attendeeSuffixResponse", suffix, suffix_capture, "current", "a", "c")
        candidate_suffix = followup_proof("attendeeSuffixResponse", suffix, suffix_capture, "candidate", "a", "d")
        staged_suffix = current_suffix + candidate_suffix
        observed_suffix = sql(database, f"""
            BEGIN; {fixture} {staged_suffix} {suffix_check}
            SELECT state, "attemptCount", "leaseFence" FROM {suffix_table} WHERE id = '{suffix}';
            SELECT count(*) FROM {response_state} WHERE "latestResponseId" = '{suffix}' AND revision = 1;
            ROLLBACK;
        """).splitlines()
        assert observed_suffix[-3:-1] == ["queued|0|0", "2"]
        sql(database, f"""
            BEGIN; {fixture} {staged_suffix}
            UPDATE {response_state} SET revision = 2 WHERE "targetKey" = 'synthetic-suffix-4';
            {suffix_check} ROLLBACK;
        """, expected_error="requires every exact current target revision")
        sql(database, f"""
            BEGIN; {fixture} {staged_suffix}
            UPDATE {suffix_table} SET "routeRef" = 'changed-route' WHERE id = '{suffix}';
            {suffix_check} ROLLBACK;
        """, expected_error="require equivalent artifact projections and current coordinated authority")
    sql(database, f"""
        BEGIN; {response_setup} {suffix_setup} {suffix_selection}
        DELETE FROM public.calendar_inv_response_selection_pin WHERE "evidenceId" = '{selection}';
        {suffix_read} ROLLBACK;
    """, expected_error="lost its membership source pin")
    sql(database, f"""
        BEGIN; {response_setup} {suffix_setup}
        UPDATE {suffix_table} SET "leaseFence" = 1 WHERE id = '{suffix}';
        {suffix_read} ROLLBACK;
    """, expected_error="requires the current never-attempted delivery observation")


    # Capture both attendee methods and require a current-side recheck in the
    # transaction that will activate the candidate artifact.
    attendee_refresh = "68000000-0000-4000-8000-000000000011"
    attendee_counter = "68000000-0000-4000-8000-000000000012"
    attendee_routes = [
        ("attendeeRefresh", attendee_refresh, "refresh"),
        ("attendeeCounter", attendee_counter, "counter"),
    ]
    attendee_setup = response_setup
    for family, delivery_id, method in attendee_routes:
        extra_columns = ", timing" if method == "counter" else ""
        extra_values = """ , '{"kind":"zoned","zoneId":"Europe/Stockholm"}' """ if method == "counter" else ""
        attendee_setup += f"""
            INSERT INTO public.serverpod_calendar_attendee_{method}
                (id, "scopeKey", "recipientKey", "entryId", "commandId", "actorId",
                 "sourceId", "sourceRevision", "sourceDigest", "sourceSequence", "sourceStamp",
                 "attendeeAddress", "organizerAddress", "authorityRef", "routeRef",
                 payload, "payloadDigest", stamp, "createdAt", "expiresAt", "nextAttemptAt"{extra_columns})
            VALUES ('{delivery_id}', 'synthetic-source-inventory', 'synthetic-private-recipient',
                '{invitation}', '{delivery_id}', 'synthetic-private-actor',
                '{invitation_source}', 1, repeat('b', 64), 0, '2026-01-01',
                'mailto:attendee@example.test', 'mailto:organizer@example.test',
                'synthetic-private-authority', 'synthetic-private-route', 'synthetic-{method}',
                encode(sha256(convert_to('synthetic-{method}', 'UTF8')), 'hex'),
                '2026-01-02', '2026-01-02', '2099-01-01', '2026-01-02'{extra_values});
            {capture_delivery(family)}
            INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
            VALUES ('{upgrade}', 20, '{family}', true);
        """

    def attendee_read(family, delivery_id):
        return f"""
            SELECT public.serverpod_calendar_read_timezone_attendee_followup(
                '{upgrade}', 1, 10, '{delivery_id}', '{family}');
        """

    attendee_authority = {"currentAuthorityDigest": "c" * 64, "candidateAuthorityDigest": "d" * 64}
    attendee_approvals = {family: {delivery_id: attendee_authority} for family, delivery_id, _ in attendee_routes}
    attendee_check = f"""
        SELECT public.serverpod_calendar_check_timezone_followups(
            '{upgrade}', 1, $authorities${json.dumps(attendee_approvals)}$authorities$,
            ARRAY['attendeeRefresh', 'attendeeCounter']);
    """
    for original_setup in ("", f"""
        UPDATE public.serverpod_calendar_invitation SET recurring = true, "targetKey" = 'synthetic-original',
            "originalStart" = '{{"kind":"zoned","zoneId":"Europe/Stockholm"}}'
        WHERE id = '{invitation}';
    """):
        fixture = attendee_setup + original_setup
        current_proofs, candidate_proofs = [], []
        for family, delivery_id, method in attendee_routes:
            read = attendee_read(family, delivery_id)
            captured = json.loads(sql(database, f"BEGIN; {fixture} {read} ROLLBACK;").splitlines()[-2])
            assert captured["facts"]["family"] == family
            assert captured["facts"]["sourceId"] == invitation_source
            assert captured["facts"]["zones"] == (
                ["Europe/Stockholm"] if method == "counter" or original_setup else []
            )
            assert captured["wires"] == ["synthetic-private-request", f"synthetic-{method}"]
            assert "synthetic-private-route" not in json.dumps(captured["facts"])
            current_proofs.append(followup_proof(family, delivery_id, captured, "current", "a", "c"))
            candidate_proofs.append(followup_proof(family, delivery_id, captured, "candidate", "a", "d"))
        current_checks = "".join(current_proofs)
        proofs = current_checks + "".join(candidate_proofs)
        verify_rows = "".join(f"""
            SELECT state, "attemptCount", "leaseToken" IS NULL, "terminalAt" IS NULL
            FROM public.serverpod_calendar_attendee_{method} WHERE id = '{delivery_id}';
        """ for _, delivery_id, method in attendee_routes)
        observed_attendee = sql(database, f"""
            BEGIN; {fixture} {proofs} {attendee_check} {verify_rows} ROLLBACK;
        """).splitlines()
        assert observed_attendee[-3:-1] == ["queued|0|t|t", "queued|0|t|t"]
        old_transaction = """
            UPDATE public.serverpod_calendar_timezone_followup_proof
            SET current_check_transaction = '3'::xid8 WHERE family = 'attendeeRefresh' AND side = 'current';
        """
        sql(database, f"BEGIN; {fixture} {proofs} {old_transaction} {attendee_check} ROLLBACK;",
            expected_error="require equivalent artifact projections and current coordinated authority")
        sql(database, f"BEGIN; {fixture} {proofs} {old_transaction} {current_checks} {attendee_check} ROLLBACK;")
        sql(database, f"""
            BEGIN; {fixture} {proofs}
            UPDATE public.serverpod_calendar_attendee_counter SET "routeRef" = 'changed-route' WHERE id = '{attendee_counter}';
            {attendee_check} ROLLBACK;
        """, expected_error="require equivalent artifact projections and current coordinated authority")

    sql(database, f"""
        BEGIN; {attendee_setup}
        UPDATE public.serverpod_calendar_invitation_source SET digest = repeat('d', 64) WHERE id = '{invitation_source}';
        {attendee_read("attendeeRefresh", attendee_refresh)} ROLLBACK;
    """, expected_error="requires its exact current pinned invitation source")
    sql(database, f"""
        BEGIN; {attendee_setup}
        INSERT INTO public.serverpod_calendar_attendee_refresh_attempt
            ("deliveryId", "attemptNumber", "leaseToken", "startedAt", outcome)
        VALUES ('{attendee_refresh}', 1, gen_random_uuid(), now(), 'uncertain');
        {attendee_read("attendeeRefresh", attendee_refresh)} ROLLBACK;
    """, expected_error="requires an exact pending packet and empty attempt history")



    # Withdraw each family only after fresh current proof, independent
    # candidate change, and exact no-handoff evidence. Check retained rows
    # and response state before rolling back the transaction.
    def exercise_followup_withdrawal(fixture, cases):
        current_checks, changed_checks, equal_checks = "", "", ""
        decisions = {}
        reads = ""
        expected_rows = []
        expected_writes = 0
        for family, delivery_id, table, capture, personal_count in cases:
            current_checks += followup_proof(family, delivery_id, capture, "current", "a", "c")
            current_checks += f"""
                SELECT public.serverpod_calendar_bind_timezone_followup_withdrawal(
                    {followup_args(family, delivery_id)}, '{capture["inputDigest"]}', repeat('a',64), repeat('e',64));
            """
            changed_checks += followup_proof(family, delivery_id, capture, "candidateChange", "f", "b")
            equal_checks += followup_proof(family, delivery_id, capture, "candidateChange", "a", "b")
            decisions[family] = {
                delivery_id: {"currentAuthorityDigest": "c" * 64, "noHandoffAuditDigest": "e" * 64},
            }
            reads += f"""
                SELECT state, "attemptCount", "terminalAt" IS NOT NULL, "leaseToken" IS NULL, "resultCode"
                FROM {table} WHERE id = '{delivery_id}';
            """
            terminal = "superseded" if family.startswith("organizer") else "withdrawn"
            expected_rows.append(f"{terminal}|0|t|t|timezoneChanged")
            if personal_count:
                reads += f"""
                    SELECT count(*) FROM {response_state} WHERE "latestResponseId" = '{delivery_id}'
                        AND choice = 'accepted' AND revision = 1 AND "lastStamp" = '2026-01-02' AND outcome = 'withdrawn';
                """
                expected_rows.append(str(personal_count))
            expected_writes += 1 + personal_count
        families = ', '.join(f"'{family}'" for family in decisions)
        plan = f"""
            public.serverpod_calendar_plan_timezone_followups(
                '{upgrade}', 1, '{{}}', $dispositions${json.dumps(decisions)}$dispositions$, ARRAY[{families}])
        """
        preflight = f"SELECT ({plan})->>'writeRows';"
        apply = f"SELECT public.serverpod_calendar_apply_timezone_followup_withdrawals('{upgrade}', 1, ({plan})->'actions');"
        effect = sql(database, f"BEGIN; {fixture} {current_checks} {changed_checks} {preflight} {apply} {reads} ROLLBACK;").splitlines()
        assert effect[-1 - len(expected_rows):-1] == expected_rows, effect
        assert effect[-3 - len(expected_rows)] == str(expected_writes), effect
        sql(database, f"BEGIN; {fixture} {current_checks} {equal_checks} {preflight} ROLLBACK;",
            expected_error="requires positive artifact change and fresh no-handoff evidence")
        sql(database, f"BEGIN; {fixture} {changed_checks} {preflight} ROLLBACK;",
            expected_error="requires positive artifact change and fresh no-handoff evidence")
        sql(database, f"""
            BEGIN; {fixture} {current_checks} {changed_checks}
            UPDATE public.serverpod_calendar_timezone_followup_proof
            SET current_check_transaction = '3'::xid8 WHERE side = 'current';
            {preflight} ROLLBACK;
        """, expected_error="requires positive artifact change and fresh no-handoff evidence")
        sql(database, f"""
            BEGIN; {fixture} {current_checks} {changed_checks}
            {preflight.replace("e" * 64, "d" * 64)} ROLLBACK;
        """, expected_error="requires positive artifact change and fresh no-handoff evidence")

    exercise_followup_withdrawal(followup_setup, [
        ("organizerAdd", add_delivery, "public.serverpod_calendar_organizer_add_delivery", add_page, 0),
        ("organizerCounterDecline", decline, "public.serverpod_calendar_counter_decline", decline_page, 0),
    ])
    attendee_cases = []
    for family, delivery_id, table, personal_count in [
        ("attendeeResponse", reply, response_table, 1),
        ("attendeeRefresh", attendee_refresh, "public.serverpod_calendar_attendee_refresh", 0),
        ("attendeeCounter", attendee_counter, "public.serverpod_calendar_attendee_counter", 0),
    ]:
        read = f"SELECT public.serverpod_calendar_read_timezone_scheduling_followup({followup_args(family, delivery_id)});"
        capture = json.loads(sql(database, f"BEGIN; {attendee_setup} {read} ROLLBACK;").splitlines()[-2])
        attendee_cases.append((family, delivery_id, table, capture, personal_count))
    exercise_followup_withdrawal(attendee_setup, attendee_cases)
    suffix_capture = json.loads(sql(database, f"BEGIN; {response_setup} {suffix_setup} {suffix_read} ROLLBACK;").splitlines()[-2])
    exercise_followup_withdrawal(response_setup + suffix_setup, [
        ("attendeeSuffixResponse", suffix, suffix_table, suffix_capture, 2),
    ])



    # Each disposition recaptures the exact drained ledger. These SQL
    # fixtures record the paired host digests independently of worker tests.
    transport_attempt_id = "6a000000-0000-4000-8000-000000000001"
    transport_lease = "6a000000-0000-4000-8000-000000000002"
    transport_owner = "6a000000-0000-4000-8000-000000000003"

    def exercise_interrupted_followup(fixture, family, delivery_id, table, attempts, parent, decision,
                                      personal_rows=0, superseded=False):
        response = family in {"attendeeResponse", "attendeeSuffixResponse"}
        previous_state = "claimed"
        attempt_fence = ', "leaseFence"' if response else ""
        fence_value = ", 1" if response else ""
        owner = f""", "leaseOwner" = '{transport_owner}', "leaseFence" = 1""" if response else ""
        submission_eligible = ', "submissionEligibleAt"' if family == "attendeeCounter" else ""
        eligible_value = ", now() - interval '90 seconds'" if family == "attendeeCounter" else ""
        private_state = (
            f"""UPDATE {response_state} SET outcome = 'claimed' WHERE "latestResponseId" = '{delivery_id}';"""
            if response else ""
        )
        if superseded:
            private_state += f"""
                UPDATE {response_state} SET "latestResponseId" = '{transport_owner}',
                    revision = 2, choice = 'declined', outcome = 'queued'
                WHERE "latestResponseId" = '{delivery_id}';
            """
        interrupted = fixture + f"""
            UPDATE {table} SET state = '{previous_state}', "attemptCount" = 1,
                "leaseToken" = '{transport_lease}', "leaseUntil" = now() - interval '1 minute'{owner}
            WHERE id = '{delivery_id}';
            INSERT INTO {attempts} (id, "{parent}", "attemptNumber", "leaseToken", "startedAt", outcome
                {attempt_fence}{submission_eligible})
            VALUES ('{transport_attempt_id}', '{delivery_id}', 1, '{transport_lease}', now() - interval '2 minutes',
                'claimed'{fence_value}{eligible_value});
            {private_state}
            DELETE FROM {delivery_work} WHERE upgrade_id = '{upgrade}' AND family = '{family}';
            DELETE FROM {checkpoint_table} WHERE upgrade_id = '{upgrade}' AND family = '{family}';
            {capture_delivery(family)}
            INSERT INTO {checkpoint_table} (upgrade_id, scope_id, family, inventory_complete)
            VALUES ('{upgrade}', 20, '{family}', true);
        """
        # Use fixed times and identity values so the same isolated fixture can
        # replay the exact reviewed state in a new transaction.
        interrupted = (interrupted.replace("now() - interval '1 minute'", "'2026-01-03T00:02:00'")
                       .replace("now() - interval '2 minutes'", "'2026-01-03T00:01:00'")
                       .replace("now() - interval '90 seconds'", "'2026-01-03T00:01:30'"))
        call_args = followup_args(family, delivery_id)
        read_packet = f"SELECT public.serverpod_calendar_read_timezone_followup_transport_packet({call_args});"
        packet = json.loads(sql(database, f"BEGIN; {interrupted} {read_packet} ROLLBACK;").splitlines()[-2])
        assert packet["facts"]["attemptId"] == transport_attempt_id
        assert packet["facts"]["outcomes"] == {transport_attempt_id: "notAccepted"}
        assert packet["facts"]["requiresLeaseReset"] and packet["latest"]["outcome"] == "claimed"
        report = {"disposition": decision, "inputDigest": packet["inputDigest"], "currentAuthorityDigest": "c" * 64}
        proofs = ""
        if decision == "accepted":
            report.update(attemptId=transport_attempt_id, receipt="verified-synthetic-acceptance")
        else:
            read_source = f"SELECT public.serverpod_calendar_read_timezone_scheduling_followup({call_args}, true);"
            source = json.loads(sql(database, f"BEGIN; {interrupted} {read_source} ROLLBACK;").splitlines()[-2])
            report.update(sourceInputDigest=source["inputDigest"], attempts=packet["facts"]["outcomes"])
            if decision == "retry":
                report["candidateAuthorityDigest"] = "d" * 64
                current_side, candidate_side = "transportRetryCurrent", "transportRetryCandidate"
                candidate_projection = "a"
            else:
                current_side, candidate_side = "transportWithdrawCurrent", "transportWithdrawCandidate"
                candidate_projection = "b"
            proofs = followup_proof(family, delivery_id, source, current_side, "a", "c") + followup_proof(
                family, delivery_id, source, candidate_side, candidate_projection, "d"
            )

        def stage_report(value):
            return f"""
                SELECT public.serverpod_calendar_stage_timezone_followup_transport(
                    {call_args}, $audit${json.dumps(value)}$audit$, repeat('e',64));
            """

        stage = stage_report(report)
        approvals = {family: {delivery_id: "e" * 64}}
        plan = f"""
            public.serverpod_calendar_plan_timezone_followup_transport(
                '{upgrade}', 1, $approved${json.dumps(approvals)}$approved$)
        """
        write = f"SELECT public.serverpod_calendar_apply_timezone_followup_transport('{upgrade}', 1, ({plan})->'actions');"
        return_pending = "pending" if family.startswith("organizer") else "queued"
        terminal = ("superseded" if family.startswith("organizer") else "withdrawn") if decision == "withdraw" else "accepted"
        state = return_pending if decision == "retry" else terminal
        personal_check = f"""
            SELECT count(*) FROM {response_state} WHERE "latestResponseId" = '{delivery_id}'
                AND outcome = '{state}' AND choice = 'accepted' AND "lastStamp" = '2026-01-02';
        """ if response else ""
        effect = sql(database, f"""
            BEGIN; {interrupted} {proofs} {stage}
            SELECT ({plan})->>'writeRows';
            {write}
            SELECT state, "attemptCount", "terminalAt" IS NOT NULL, "leaseToken" IS NULL FROM {table} WHERE id = '{delivery_id}';
            SELECT outcome, "finishedAt" IS NULL FROM {attempts} WHERE id = '{transport_attempt_id}';
            SELECT disposition, receipt IS NOT NULL FROM public.serverpod_calendar_tz_followup_transport_audit WHERE delivery_id = '{delivery_id}';
            {personal_check}
            ROLLBACK;
        """).splitlines()
        expected = [f"{state}|1|{'f' if decision == 'retry' else 't'}|t", "claimed|t",
                    f"{decision}|{'t' if decision == 'accepted' else 'f'}"]
        if response:
            expected.append(str(personal_rows))
        assert effect[-1 - len(expected):-1] == expected, effect
        assert effect[-3 - len(expected)] == str(2 + personal_rows), effect
        sql(database, f"BEGIN; {interrupted} {proofs} {write} ROLLBACK;",
            expected_error="requires a fresh exact coordinated audit")
        sql(database, f"""
            BEGIN; {interrupted} {proofs} {stage}
            UPDATE {table} SET "routeRef" = 'stale-route' WHERE id = '{delivery_id}';
            {write} ROLLBACK;
        """, expected_error="packet or attempt history changed")
        if superseded:
            newest = sql(database, f"""
                BEGIN; {interrupted} {proofs} {stage} {write}
                SELECT revision, choice, outcome FROM {response_state}
                WHERE "latestResponseId" = '{transport_owner}';
                ROLLBACK;
            """).splitlines()
            assert newest[-2] == "2|declined|queued"
        if decision == "accepted":
            sql(database, f"BEGIN; {interrupted} {stage_report(dict(report, attemptId=transport_lease))} ROLLBACK;",
                expected_error="requires the exact submitted attempt and receipt")
        else:
            sql(database, f"BEGIN; {interrupted} {stage_report(dict(report, attempts={}))} ROLLBACK;",
                expected_error="requires definitive non-acceptance for the entire exact ledger")
            sql(database, f"BEGIN; {interrupted} {stage} {write} ROLLBACK;",
                expected_error="requires the exact paired source proof and fresh authority")

    exercise_interrupted_followup(followup_setup, "organizerAdd", add_delivery,
        "public.serverpod_calendar_organizer_add_delivery", "public.serverpod_calendar_organizer_add_attempt",
        "deliveryId", "accepted")
    exercise_interrupted_followup(followup_setup, "organizerCounterDecline", decline,
        "public.serverpod_calendar_counter_decline", "public.serverpod_calendar_counter_attempt", "declineId", "retry")
    stable_refresh_fixture = (refresh_setup.replace("gen_random_uuid()", f"'{resend}'")
        .replace("now() + interval '1 day'", "'2099-01-01'").replace("now()", "'2026-01-03'"))
    exercise_interrupted_followup(stable_refresh_fixture, "organizerRefresh", resend, refresh_delivery, refresh_attempt,
        "resendId", "retry")
    exercise_interrupted_followup(response_setup, "attendeeResponse", reply, response_table,
        "public.serverpod_calendar_invitation_response_attempt", "responseId", "accepted", 1)
    exercise_interrupted_followup(response_setup, "attendeeResponse", reply, response_table,
        "public.serverpod_calendar_invitation_response_attempt", "responseId", "accepted", superseded=True)
    exercise_interrupted_followup(response_setup + suffix_setup, "attendeeSuffixResponse", suffix, suffix_table,
        "public.calendar_inv_suffix_attempt", "responseId", "accepted", 2)
    exercise_interrupted_followup(attendee_setup, "attendeeRefresh", attendee_refresh,
        "public.serverpod_calendar_attendee_refresh", "public.serverpod_calendar_attendee_refresh_attempt", "deliveryId", "retry")
    exercise_interrupted_followup(attendee_setup, "attendeeCounter", attendee_counter,
        "public.serverpod_calendar_attendee_counter", "public.serverpod_calendar_attendee_counter_attempt", "deliveryId", "withdraw")



    lose_session(database, valid_pair + stage_carry(), committed=False, function_name=stage_recorder)
    assert sql(database, f"SELECT count(*) FROM {stage_table};") == "0"
    cleaned = sql(database, f"""
        BEGIN; {valid_pair} {stage_carry()}
        SELECT * FROM {ABORT}('{upgrade}', 1, 1, 64);
        SELECT count(*) FROM {stage_table}; ROLLBACK;
    """)
    assert cleaned.splitlines()[-2] == "0"

    lose_session(database, paired_stmt, committed=False, function_name=checkpoint_recorder)
    assert sql(database, f"SELECT count(*) FROM {checkpoint_evidence_table};") == "0"
    lose_session(database, paired_stmt, committed=True, function_name=checkpoint_recorder)
    assert sql(database, paired_stmt) == "0"
    assert sql(database, f"SELECT outcome FROM {checkpoint_evidence_table};") == "blocked"
    sql(database, valid_pair, expected_error="conflicts with its recorded result")

    sql(database, f"UPDATE {SCOPES} SET revision = 10 WHERE id = 10;")
    sql(database, page("task"), expected_error="scope revision changed")
    sql(database, task_inputs("zoned"), expected_error="scope revision changed")
    sql(database, rule_inputs(), expected_error="scope revision changed")
    sql(database, delivery_page("freeBusy"), expected_error="scope revision changed")
    sql(database, capture_delivery("freeBusy", revision=2), expected_error="scope revision changed")
    sql(database, retained_status, expected_error="scope revision changed")
    sql(database, stage_status, expected_error="scope revision changed")
    abort = f"SELECT * FROM {ABORT}('{upgrade}', 1, 1, 2);"
    assert sql(database, abort) == "2|f|1"
    sql(database, page("availability"), expected_error="matching closed activation gate")
    sql(database, task_inputs("zoned"), expected_error="matching closed activation gate")
    for _ in range(17):
        assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|t|2"
    assert sql(database, f"SELECT count(*) FROM {checkpoint_evidence_table};") == "0"
    assert sql(database, f"SELECT count(*) FROM {organizer_evidence_table};") == "0"
    assert sql(database, f"SELECT count(*) FROM {refs_evidence_table};") == "0"
    assert sql(database, f"SELECT count(*) FROM {snapshot_evidence_table};") == "0"
    assert sql(database, f"SELECT count(*) FROM {checkpoint_table};") == "0"
    assert sql(database, f"SELECT count(*) FROM {delivery_work};") == "0"
    assert sql(database, f"SELECT count(*) FROM {RETAINED_EVIDENCE};") == "0"
    assert sql(database, f"SELECT count(*) FROM {COMBINED_COVERAGE};") == "0"
    assert sql(database, f"SELECT count(*) FROM {TIMING};") == "0"
    assert sql(database, f"SELECT count(*) FROM {TASK_MEMBERSHIP};") == "0"
    assert sql(database, f"SELECT count(*) FROM {TASK_HORIZON};") == "0"
    assert sql(database, f"SELECT count(*) FROM {GEOMETRY};") == "0"
    assert sql(database, f"SELECT count(*) FROM {CALENDAR_AVAILABILITY};") == "0"
    assert sql(database, f"SELECT count(*) FROM {AVAILABILITY_HORIZON};") == "0"
    assert sql(database, f"SELECT count(*) FROM {WORK};") == "0"
    assert sql(database, f"SELECT count(*) FROM {CURSORS};") == "0"
    assert sql(database, f"SELECT count(*) FROM public.{deliveries};") == "7"
    assert sql(database, "SELECT count(*) FROM public.serverpod_calendar_task;") == "9"
    assert sql(database, "SELECT count(*) FROM public.serverpod_calendar_availability;") == "4"


def verify_activation_switch(database):
    timezone = json.loads((ROOT / "toolchain.json").read_text(encoding="utf-8"))["timezone"]
    upgrade = str(uuid4())
    current = {"iana": timezone["iana"], "sha256": timezone["tzfSha256"], "profile": timezone["profile"]}
    candidate = dict(current, iana="2026f", sha256="f" * 64)
    activate = "public.serverpod_calendar_activate_timezone_upgrade"
    receipt_table = "public.serverpod_calendar_timezone_activation_receipt"
    gate_query = f"""SELECT mode, generation, preparation_revision, "activeIanaRelease",
        "pendingUpgradeId" IS NULL FROM {ACTIVATION};"""

    def switch(approvals=None):
        return f"""
            SELECT * FROM {activate}('{upgrade}', 1, 1, $old${json.dumps(current)}$old$,
                $new${json.dumps(candidate)}$new$, $approvals${json.dumps(approvals or {})}$approvals$);
        """

    sql(database, f"""
        UPDATE {ACTIVATION} SET mode = 'maintenance' WHERE id = 1;
        SELECT * FROM {CAPTURE}('{upgrade}', 1, '{current["iana"]}', '{current["sha256"]}', {current["profile"]},
            '{candidate["iana"]}', '{candidate["sha256"]}', {candidate["profile"]});
    """)
    sql(database, f"""
        BEGIN;
        INSERT INTO public.serverpod_calendar_invitation (
            "scopeKey","recipientKey","correlationDigest","targetKey",kind,recurring,
            uid,organizer,revision,stamp,digest,"createdAt","updatedAt")
        VALUES (
            'synthetic-proof','recipient',repeat('1',64),'master','detachedBundleRequest',true,
            'detached-tz@example.invalid','mailto:organizer@example.invalid',1,now(),
            repeat('2',64),now(),now());
        {switch()}
        ROLLBACK;
    """, expected_error="Detached invitation bundle requires complete retained-source proof")
    assert sql(database, gate_query) == f"maintenance|1|1|{current['iana']}|f"
    lose_session(database, switch(), committed=False, function_name=activate)
    assert sql(database, gate_query) == f"maintenance|1|1|{current['iana']}|f"
    assert sql(database, f"SELECT count(*) FROM {receipt_table};") == "0"
    lose_session(database, switch(), committed=True, function_name=activate)
    assert sql(database, gate_query) == f"maintenance|2|2|{candidate['iana']}|t"
    committed = json.loads(sql(database, switch()))
    assert committed["scopeCount"] == 0 and committed["writeRows"] == 2 and committed["rewriteBytes"] > 0
    assert committed["newGeneration"] == 2 and committed["candidateArtifact"]["sha256"] == candidate["sha256"]
    assert json.loads(sql(database, switch())) == committed
    sql(database, switch({"booking": {}}), expected_error="retry does not match the committed request")

    reopen = "public.serverpod_calendar_reopen_timezone_upgrade"

    def reopen_call(probe=committed, audit="a", rehearsal="b"):
        return f"""
            SELECT * FROM {reopen}('{upgrade}', 1, 1, '{current["iana"]}', '{current["sha256"]}', {current["profile"]},
                '{candidate["iana"]}', '{candidate["sha256"]}', {candidate["profile"]},
                $probe${json.dumps(probe)}$probe$, repeat('{audit}', 64), repeat('{rehearsal}', 64));
        """

    sql(database, reopen_call(dict(committed, newGeneration=3)),
        expected_error="requires the current candidate host probe")
    sql(database, reopen_call(rehearsal="?"), expected_error="Invalid timezone reopen evidence")
    sql(database, f"""
        BEGIN; INSERT INTO {INVENTORY} (upgrade_id, scope_id, captured_revision) VALUES ('{upgrade}', 10, 1);
        {reopen_call()} ROLLBACK;
    """, expected_error="requires completed cleanup under the closed gate")
    lose_session(database, reopen_call(), committed=False, function_name=reopen)
    assert sql(database, gate_query) == f"maintenance|2|2|{candidate['iana']}|t"
    lose_session(database, reopen_call(), committed=True, function_name=reopen)
    assert sql(database, gate_query) == f"active|2|2|{candidate['iana']}|t"
    assert json.loads(sql(database, reopen_call())) == committed
    sql(database, reopen_call(audit="c"), expected_error="retry does not match the recorded evidence")

    # Rollback requires a fresh upgrade and a fresh generation.
    reverse_upgrade = str(uuid4())
    sql(database, f"UPDATE {ACTIVATION} SET mode = 'maintenance' WHERE id = 1;")
    reverse_capture = f"""
        SELECT * FROM {CAPTURE}('{reverse_upgrade}', 2, '{candidate["iana"]}', '{candidate["sha256"]}',
            {candidate["profile"]}, '{current["iana"]}', '{current["sha256"]}', {current["profile"]}, 64, 2);
    """
    sql(database, reverse_capture.replace(reverse_upgrade, upgrade), expected_error="requires a new upgrade identity")
    sql(database, reverse_capture)
    reverse_switch = f"""
        SELECT * FROM {activate}('{reverse_upgrade}', 2, 2, $old${json.dumps(candidate)}$old$,
            $new${json.dumps(current)}$new$, '{{}}');
    """
    returned = json.loads(sql(database, reverse_switch))
    assert returned["newGeneration"] == 3 and returned["candidateArtifact"]["sha256"] == current["sha256"]
    assert sql(database, gate_query) == f"maintenance|3|3|{current['iana']}|t"
    sql(database, reopen_call(), expected_error="receipt does not match")
    reverse_reopen = f"""
        SELECT * FROM {reopen}('{reverse_upgrade}', 2, 2, '{candidate["iana"]}', '{candidate["sha256"]}',
            {candidate["profile"]}, '{current["iana"]}', '{current["sha256"]}', {current["profile"]},
            $probe${json.dumps(returned)}$probe$, repeat('c', 64), repeat('d', 64));
    """
    assert json.loads(sql(database, reverse_reopen)) == returned
    assert sql(database, gate_query) == f"active|3|3|{current['iana']}|t"

    # Restore the baseline in this disposable database before the independent
    # inventory cases. A production rollback always uses a new upgrade.
    sql(database, f"""
        DELETE FROM {receipt_table};
        UPDATE {ACTIVATION} SET mode = 'active', generation = 1, preparation_revision = 1,
            "activeIanaRelease" = '{current["iana"]}', "activeArtifactDigest" = '{current["sha256"]}'
        WHERE id = 1;
    """)


def install_activation_sql(database, *, definition=None, include_baseline=True):
    schema = [] if definition is None else [definition]
    baseline = [BASELINE] if include_baseline else []
    for path in (*schema, *baseline, PREPARATION, *(
        BASELINE.with_name(name) for name in (
            "timezone_calendar_zone_scan_v1.sql", "timezone_preparation_abort_v1.sql",
            "timezone_event_inventory_v1.sql", "timezone_task_rule_inventory_v1.sql",
            "timezone_task_inputs_v1.sql", "timezone_task_results_v1.sql",
            "timezone_availability_inputs_v1.sql", "timezone_availability_results_v1.sql",
            "timezone_task_originals_v1.sql", "timezone_event_date_inputs_v1.sql",
            "timezone_event_date_results_v1.sql", "timezone_event_originals_v1.sql",
            "timezone_event_original_results_v1.sql", "timezone_task_original_results_v1.sql",
            "timezone_recurring_event_horizon_v1.sql", "timezone_recurring_task_horizon_v1.sql",
            "timezone_availability_horizon_v1.sql", "timezone_calendar_availability_v1.sql",
            "timezone_calendar_booking_inputs_v1.sql", "timezone_combined_coverage_v1.sql",
            "timezone_booking_overlap_evidence_v1.sql", "timezone_booking_host_review_v1.sql",
            "timezone_retained_source_inputs_v1.sql", "timezone_retained_source_results_v1.sql",
            "timezone_baseline_staging_v1.sql", "timezone_baseline_stage_status_v1.sql",
            "timezone_final_activation_guards_v1.sql", "timezone_final_activation_receipt_v1.sql",
            "timezone_final_baseline_preflight_v1.sql", "timezone_final_baseline_write_v1.sql",
            "timezone_source_proof_activation_preflight_v1.sql",
            "timezone_booking_group_review_v1.sql", "timezone_booking_review_preflight_v1.sql",
            "timezone_delivery_inventory_v1.sql", "timezone_delivery_checkpoint_v1.sql",
            "timezone_alarm_firing_evidence_v1.sql", "timezone_relative_alarm_inputs_v1.sql",
            "timezone_relative_alarm_results_v1.sql",
            "timezone_fixed_alarm_inputs_v1.sql", "timezone_fixed_alarm_results_v1.sql",
            "timezone_alarm_plan_evidence_v1.sql", "timezone_alarm_plan_inputs_v1.sql",
            "timezone_alarm_plan_results_v1.sql", "timezone_alarm_carry_forward_v1.sql",
            "timezone_alarm_rebuild_write_v1.sql",
            "timezone_freebusy_delivery_evidence_v1.sql", "timezone_freebusy_snapshot_inputs_v1.sql",
            "timezone_freebusy_snapshot_results_v1.sql", "timezone_freebusy_source_refs_v1.sql",
            "timezone_freebusy_source_ref_results_v1.sql", "timezone_organizer_delivery_evidence_v1.sql",
            "timezone_organizer_wire_inputs_v1.sql", "timezone_organizer_wire_results_v1.sql",
            "timezone_freebusy_carry_forward_inputs_v1.sql",
            "timezone_freebusy_data_free_v1.sql",
            "timezone_freebusy_acceptance_stage_v1.sql",
            "timezone_freebusy_acceptance_preflight_v1.sql",
            "timezone_freebusy_nonacceptance_v1.sql",
            "timezone_freebusy_command_binding_stage_v1.sql",
            "timezone_freebusy_command_activation_preflight_v1.sql",
            "timezone_freebusy_activation_write_v1.sql",
            "timezone_organizer_checkpoint_inputs_v1.sql", "timezone_organizer_checkpoint_results_v1.sql",
            "timezone_organizer_transport_v1.sql",
            "timezone_organizer_carry_forward_inputs_v1.sql",
            "timezone_organizer_carry_forward_stage_v1.sql", "timezone_organizer_withdrawal_v1.sql",
            "timezone_scheduling_followup_transport_v1.sql",
            "timezone_organizer_refresh_inputs_v1.sql", "timezone_organizer_refresh_stage_v1.sql",
            "timezone_organizer_refresh_activation_v1.sql",
            "timezone_organizer_followup_inputs_v1.sql", "timezone_attendee_response_inputs_v1.sql",
            "timezone_organizer_followup_proof_v1.sql",
            "timezone_organizer_history_v1.sql",
            "timezone_organizer_activation_preflight_v1.sql", "timezone_organizer_activation_write_v1.sql",
            "timezone_final_activation_v1.sql", "timezone_final_reopen_v1.sql",
            "timezone_committed_upgrade_identity_v1.sql", "timezone_final_activation_cleanup_v1.sql",
        )
    )):
        sql(database, path.read_text(encoding="utf-8"))


def verify_subject_freebusy_activation_guard(database):
    sql(database, """
BEGIN;
DO $guard$
DECLARE
    command_id uuid;
    delivery_id uuid;
BEGIN
    INSERT INTO serverpod_calendar_fb_command (
        "scopeKey","ownerKey","commandId","criteriaDigest",method,action,
        "subjectBindingRef",arguments,stamp,"payloadDigest","byteCount",generation,receipt,
        "createdAt","expiresAt")
    VALUES ('subject-guard','owner',gen_random_uuid(),repeat('a',64),'publish',
        'publishSubject','synthetic-binding',
        '{"kind":"publishSubject","version":1,"subjectMailbox":{"binding":"synthetic-binding"}}',
        now(),repeat('b',64),0,1,'{}',
        now(),now()+interval '10 minutes')
    RETURNING id INTO command_id;
    INSERT INTO serverpod_calendar_fb_delivery (
        "scopeKey","ownerKey","commandId",generation,state,"nextAttemptAt",
        "createdAt","expiresAt")
    VALUES ('subject-guard','owner',command_id,1,'queued',now(),now(),
        now()+interval '10 minutes')
    RETURNING id INTO delivery_id;
    PERFORM public.serverpod_calendar_require_terminal_subject_freebusy('unrelated-scope');
    BEGIN
        PERFORM public.serverpod_calendar_require_terminal_subject_freebusy('subject-guard');
        RAISE EXCEPTION 'Queued subject delivery unexpectedly admitted';
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM <> 'Subject free/busy publication has unresolved delivery work' THEN RAISE; END IF;
    END;
    UPDATE serverpod_calendar_fb_command SET "terminalAt"=now() WHERE id=command_id;
    UPDATE serverpod_calendar_fb_delivery SET "terminalAt"=now(), state='withdrawn',
        "attemptCount"=1 WHERE id=delivery_id;
    INSERT INTO serverpod_calendar_fb_attempt (
        "scopeKey","ownerKey","deliveryId",generation,ordinal,"leaseOwner","startedAt",
        "finishedAt",outcome,"payloadDigest")
    VALUES ('subject-guard','owner',delivery_id,1,1,gen_random_uuid(),now(),now(),
        'uncertain',repeat('b',64));
    BEGIN
        PERFORM public.serverpod_calendar_require_terminal_subject_freebusy();
        RAISE EXCEPTION 'Indeterminate terminal subject delivery unexpectedly admitted';
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM <> 'Subject free/busy publication has unresolved delivery work' THEN RAISE; END IF;
    END;
    UPDATE serverpod_calendar_fb_attempt SET "reasonCode"='subjectHandoffVerified'
        WHERE "deliveryId"=delivery_id;
    PERFORM public.serverpod_calendar_require_terminal_subject_freebusy();
END;
$guard$;
ROLLBACK;
""")
    print("PASS: timezone activation blocks pending subject work and requires reconciliation of indeterminate handoff.")


def main():
    database = f"calendar_tz_sources_{uuid4().hex}"
    sql("postgres", f'CREATE DATABASE "{database}";')
    try:
        definition = sorted((SERVER / "migrations").glob("*/definition.sql"))[-1]
        install_activation_sql(database, definition=definition)
        verify_subject_freebusy_activation_guard(database)
        verify_activation_switch(database)
        verify(database)
    finally:
        sql("postgres", f'DROP DATABASE "{database}";')
    print("PASS: task and availability inventory, stored task and availability proof pages, shared budget and abort cleanup.")


if __name__ == "__main__":
    main()

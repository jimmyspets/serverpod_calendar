"""Verify task and availability timezone inventories in an isolated database."""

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
        INSERT INTO public.serverpod_calendar_task (id, "calendarId", revision, "deletedAt")
        SELECT ('20000000-0000-4000-8000-00000000000' || n)::uuid,
            CASE WHEN n = 4 THEN '{other}'::uuid ELSE '{calendar}'::uuid END,
            n, CASE WHEN n = 5 THEN now() END FROM generate_series(1,7) AS n;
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
        FROM (VALUES (1, 'date'), (2, 'zoned'), (3, 'zoned'), (6, 'utc'), (7, 'date')) AS typed(n, kind);
        INSERT INTO public.serverpod_calendar_task_history
            ("taskId", "originalKey", "originalStart", revision, action, before, after, "recordedAt")
        VALUES ('20000000-0000-4000-8000-000000000001', 'synthetic-original', '{{}}',
            1, 'complete', '{{}}', '{{}}', now());
        INSERT INTO public.serverpod_calendar_availability (id, "calendarId", revision)
        SELECT ('30000000-0000-4000-8000-00000000000' || n)::uuid,
            CASE WHEN n = 3 THEN '{other}'::uuid ELSE '{calendar}'::uuid END,
            n FROM generate_series(1,3) AS n;
        INSERT INTO public.serverpod_calendar_availability_data
            ("availabilityId", "calendarId", "protocolUid", "uidDigest", content,
             "timingOverrides", "importBaseline", "createdAt", "updatedAt")
        VALUES ('30000000-0000-4000-8000-000000000001', '{calendar}', 'synthetic-rule',
            repeat('c', 64), '{{"openings":[{{}}]}}', '[{{}}]', '{{}}', now(), now());
        SELECT * FROM {CAPTURE}('{upgrade}', 1, '{timezone["iana"]}',
            '{timezone["tzfSha256"]}', {timezone["profile"]}, '2026f',
            '{timezone["tzfSha256"]}', 2);
    """)
    sql(database, page("task"), expected_error="requires a completed event inventory")
    sql(database, f"SELECT * FROM {CALENDARS}('{upgrade}', 1, 10, $proof${report}$proof$);")
    assert sql(database, f"SELECT * FROM {EVENTS}('{upgrade}', 1, 10);") == "0|f"
    assert sql(database, f"SELECT * FROM {EVENTS}('{upgrade}', 1, 10);") == "0|t"
    sql(database, task_inputs("zoned"), expected_error="requires a completed task inventory")
    sql(database, page("worker"), expected_error="Invalid timezone source inventory parameters")
    sql(database, f"UPDATE {INVENTORY} SET source_scanned = 65535 WHERE scope_id = 20;")
    sql(database, page("task"), expected_error="exceeded the shared row limit")
    sql(database, f"UPDATE {INVENTORY} SET source_scanned = 0 WHERE scope_id = 20;")
    lose_session(database, page("task"), committed=False, function_name=SCAN)
    assert sql(database, f"SELECT count(*) FROM {CURSORS};") == "0"
    assert sql(database, f"SELECT count(*) FROM {WORK};") == "0"
    lose_session(database, page("task"), committed=True, function_name=SCAN)
    assert sql(database, f"SELECT scanned FROM {CURSORS} WHERE family = 'task';") == "1"
    assert sql(database, page("availability", 3)) == "2|f"
    assert sql(database, page("task", 5)) == "5|f"
    assert sql(database, page("task")) == "5|t"
    assert sql(database, page("availability")) == "2|t"
    assert sql(database, page("availability")) == "2|t"
    assert sql(database, f"SELECT source_scanned FROM {INVENTORY} WHERE scope_id = 10;") == "7"
    assert sql(database, f"""
        SELECT family, source_revision, array_to_string(required_proofs, ',')
        FROM {WORK} ORDER BY family, source_id;
    """) == (
        "availability|1|availabilityGeometry,openingOverrides,retainedSource\n"
        "availability|2|missingAvailabilityData\n"
        "task|1|dateTaskTiming,taskRecurrenceOrHistory\n"
        "task|2|zonedTaskTiming,retainedSource\n"
        "task|3|zonedTaskTiming\n"
        "task|7|dateTaskTiming"
    )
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
        result = proof_cli(input_page, tasks=True)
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
    rejected = proof_cli(first, use_candidate=False, tasks=True)
    assert rejected.returncode != 0 and not rejected.stdout
    assert "artifacts do not match the page" in rejected.stderr
    altered = {**first, "items": [{**first["items"][0], "timingJson": "{}"}]}
    rejected = proof_cli(altered, tasks=True)
    assert rejected.returncode != 0 and not rejected.stdout
    assert "digest does not match" in rejected.stderr
    stale = {**reports[1], "entries": [{**reports[1]["entries"][0], "inputDigest": "0" * 64}]}
    record(stale, expected_error="proof input changed")
    assert sql(database, f"SELECT count(*) FROM {TIMING} WHERE outcome = 'blocked';") == "1"
    sql(database, f"UPDATE {SCOPES} SET revision = 10 WHERE id = 10;")
    sql(database, page("task"), expected_error="scope revision changed")
    sql(database, task_inputs("zoned"), expected_error="scope revision changed")
    abort = f"SELECT * FROM {ABORT}('{upgrade}', 1, 1, 2);"
    assert sql(database, abort) == "2|f|1"
    sql(database, page("availability"), expected_error="matching closed activation gate")
    sql(database, task_inputs("zoned"), expected_error="matching closed activation gate")
    for _ in range(5):
        assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "1|t|2"
    assert sql(database, f"SELECT count(*) FROM {TIMING};") == "0"
    assert sql(database, f"SELECT count(*) FROM {WORK};") == "0"
    assert sql(database, f"SELECT count(*) FROM {CURSORS};") == "0"
    assert sql(database, "SELECT count(*) FROM public.serverpod_calendar_task;") == "7"
    assert sql(database, "SELECT count(*) FROM public.serverpod_calendar_availability;") == "3"


def main():
    database = f"calendar_tz_sources_{uuid4().hex}"
    sql("postgres", f'CREATE DATABASE "{database}";')
    try:
        definition = sorted((SERVER / "migrations").glob("*/definition.sql"))[-1]
        for path in (definition, BASELINE, PREPARATION, *(
            BASELINE.with_name(name) for name in (
                "timezone_calendar_zone_scan_v1.sql", "timezone_preparation_abort_v1.sql",
                "timezone_event_inventory_v1.sql", "timezone_task_rule_inventory_v1.sql",
                "timezone_task_inputs_v1.sql", "timezone_task_results_v1.sql",
            )
        )):
            sql(database, path.read_text(encoding="utf-8"))
        verify(database)
    finally:
        sql("postgres", f'DROP DATABASE "{database}";')
    print("PASS: task and availability inventory, stored task timing pages, shared budget and abort cleanup.")


if __name__ == "__main__":
    main()

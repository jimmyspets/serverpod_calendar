"""Verify task and availability timezone inventories in an isolated database."""

import json
from uuid import uuid4

from timezone_activation_smoke import BASELINE, ROOT, SERVER, sql
from timezone_scope_capture_smoke import (
    ACTIVATION, CAPTURE, INVENTORY, PREPARATION, SCOPES, lose_session,
)


WORK = "public.serverpod_calendar_timezone_source_work"
CURSORS = "public.serverpod_calendar_timezone_source_checkpoint"
SCAN = "public.serverpod_calendar_capture_timezone_sources"
CALENDARS = "public.serverpod_calendar_scan_timezone_calendars"
EVENTS = "public.serverpod_calendar_capture_timezone_events"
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
            n, CASE WHEN n = 5 THEN now() END FROM generate_series(1,5) AS n;
        INSERT INTO public.serverpod_calendar_task_data
            ("taskId", "calendarId", "protocolUid", "uidDigest", "protocolVersion", content,
             progress, assignees, "createdAt", "updatedAt", "importBaseline")
        SELECT ('20000000-0000-4000-8000-00000000000' || n)::uuid,
            '{calendar}', 'synthetic-task-' || n, repeat('b', 64), '{{}}',
            json_build_object('summary', 'Only on the source row',
                'timing', json_build_object('kind', kind)),
            '{{}}', '[]', now(), now(), CASE WHEN n = 2 THEN '{{}}'::json END
        FROM (VALUES (1, 'date'), (2, 'zoned'), (3, 'utc')) AS typed(n, kind);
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
    assert sql(database, page("task", 3)) == "3|f"
    assert sql(database, page("task")) == "3|t"
    assert sql(database, page("availability")) == "2|t"
    assert sql(database, page("availability")) == "2|t"
    assert sql(database, f"SELECT source_scanned FROM {INVENTORY} WHERE scope_id = 10;") == "5"
    assert sql(database, f"""
        SELECT family, source_revision, array_to_string(required_proofs, ',')
        FROM {WORK} ORDER BY family, source_id;
    """) == (
        "availability|1|availabilityGeometry,openingOverrides,retainedSource\n"
        "availability|2|missingAvailabilityData\n"
        "task|1|dateTaskTiming,taskRecurrenceOrHistory\n"
        "task|2|zonedTaskTiming,retainedSource"
    )
    sql(database, f"UPDATE {SCOPES} SET revision = 10 WHERE id = 10;")
    sql(database, page("task"), expected_error="scope revision changed")
    abort = f"SELECT * FROM {ABORT}('{upgrade}', 1, 1, 2);"
    assert sql(database, abort) == "2|f|1"
    sql(database, page("availability"), expected_error="matching closed activation gate")
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|t|2"
    assert sql(database, f"SELECT count(*) FROM {WORK};") == "0"
    assert sql(database, f"SELECT count(*) FROM {CURSORS};") == "0"
    assert sql(database, "SELECT count(*) FROM public.serverpod_calendar_task;") == "5"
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
            )
        )):
            sql(database, path.read_text(encoding="utf-8"))
        verify(database)
    finally:
        sql("postgres", f'DROP DATABASE "{database}";')
    print("PASS: bounded task and availability inventory, shared budget and abort cleanup.")


if __name__ == "__main__":
    main()

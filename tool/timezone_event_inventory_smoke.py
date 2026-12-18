"""Verify bounded event preflight work and abort cleanup on synthetic PostgreSQL."""

import json
from uuid import uuid4

from timezone_activation_smoke import BASELINE, ROOT, SERVER, sql
from timezone_scope_capture_smoke import ACTIVATION, CAPTURE, INVENTORY, PREPARATION, SCOPES


WORK = "public.serverpod_calendar_timezone_event_work"
EVENTS = "public.serverpod_calendar_capture_timezone_events"
SCAN = "public.serverpod_calendar_scan_timezone_calendars"
ABORT = "public.serverpod_calendar_abort_timezone_preparation"


def verify(database):
    timezone = json.loads((ROOT / "toolchain.json").read_text(encoding="utf-8"))["timezone"]
    upgrade = str(uuid4())
    report = json.dumps({
        "current": {"iana": timezone["iana"], "sha256": timezone["tzfSha256"]},
        "candidate": {"iana": "2026f", "sha256": "a" * 64},
        "profile": timezone["profile"],
        "utcPadding": timezone["utcPadding"],
        "availabilityZoneImpact": {"Etc/UTC": ["unchanged"]},
    })
    page = f"SELECT * FROM {EVENTS}('{upgrade}', 1, 10, 1);"
    calendar = "10000000-0000-4000-8000-000000000001"
    other = "10000000-0000-4000-8000-000000000002"
    sql(database, f"""
        UPDATE {ACTIVATION} SET mode = 'maintenance';
        INSERT INTO {SCOPES} (id, "scopeKey", revision)
        VALUES (10, 'synthetic-events', 9), (20, 'synthetic-other', 1);
        INSERT INTO public.serverpod_calendar_identity (id, "scopeKey", revision)
        VALUES ('{calendar}', 'synthetic-events', 1), ('{other}', 'synthetic-other', 1);
        INSERT INTO public.serverpod_calendar_data
            ("calendarId", "displayName", "availabilityZoneId", "noRuleFallback",
             "createdAt", "updatedAt")
        VALUES ('{calendar}', 'Synthetic DATE calendar', 'Etc/UTC', 'free', now(), now());
        INSERT INTO public.serverpod_calendar_event (id, "calendarId", revision, "deletedAt")
        SELECT ('20000000-0000-4000-8000-00000000000' || n)::uuid,
            CASE WHEN n = 6 THEN '{other}'::uuid ELSE '{calendar}'::uuid END,
            n, CASE WHEN n = 5 THEN now() END
        FROM generate_series(1,7) AS n;
        INSERT INTO public.serverpod_calendar_event_data
            ("eventId", "calendarId", "protocolUid", "uidDigest", "importBaseline",
             content, "createdAt", "updatedAt")
        SELECT ('20000000-0000-4000-8000-00000000000' || n)::uuid,
            '{calendar}', 'synthetic-event-' || n, repeat('b', 64),
            CASE WHEN n = 3 THEN '{{}}'::json END,
            json_build_object('summary', 'Only on the source row',
                'timing', json_build_object('kind', kind),
                'recurrence', CASE WHEN n = 3 THEN '{{}}'::json END),
            now(), now()
        FROM (VALUES (1, 'date'), (2, 'utc'), (3, 'zoned'), (7, 'floating')) AS source(n, kind);
        SELECT * FROM {CAPTURE}('{upgrade}', 1, '{timezone["iana"]}',
            '{timezone["tzfSha256"]}', {timezone["profile"]},
            '2026f', repeat('a', 64), 2);
    """)
    sql(database, page, expected_error="requires a completed calendar scan")
    sql(database, f"SELECT * FROM {SCAN}('{upgrade}', 1, 10, $proof${report}$proof$);")
    sql(database, f"UPDATE {INVENTORY} SET calendar_scanned = 65535 WHERE scope_id = 20;")
    sql(database, page, expected_error="exceeded the shared row limit")
    sql(database, f"UPDATE {INVENTORY} SET calendar_scanned = 0 WHERE scope_id = 20;")
    sql(database, f"BEGIN; {page} ROLLBACK;")
    assert sql(database, f"SELECT count(*) FROM {WORK};") == "0"
    assert sql(database, page) == "1|f"
    assert sql(database, f"SELECT * FROM {EVENTS}('{upgrade}', 1, 10, 4);") == "5|f"
    assert sql(database, page) == "5|t"
    assert sql(database, page) == "5|t"
    assert sql(database, f"""
        SELECT event_revision, array_to_string(required_proofs, ',')
        FROM {WORK} ORDER BY event_id;
    """) == (
        "1|dateGeometry\n3|zonedGeometry,recurrenceOrOverrides,retainedSource\n"
        "4|missingEventData\n7|invalidTiming"
    )
    abort = f"SELECT * FROM {ABORT}('{upgrade}', 1, 1, 2);"
    assert sql(database, abort) == "2|f|1"
    sql(database, page, expected_error="matching closed activation gate")
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|t|2"
    assert sql(database, f"SELECT count(*) FROM {WORK};") == "0"
    assert sql(database, "SELECT count(*) FROM public.serverpod_calendar_event;") == "7"


def main():
    database = f"calendar_tz_events_{uuid4().hex}"
    sql("postgres", f'CREATE DATABASE "{database}";')
    try:
        definition = sorted((SERVER / "migrations").glob("*/definition.sql"))[-1]
        for path in (definition, BASELINE, PREPARATION, *(
            BASELINE.with_name(name) for name in (
                "timezone_calendar_zone_scan_v1.sql", "timezone_preparation_abort_v1.sql",
                "timezone_event_inventory_v1.sql",
            )
        )):
            sql(database, path.read_text(encoding="utf-8"))
        verify(database)
    finally:
        sql("postgres", f'DROP DATABASE "{database}";')
    print("PASS: bounded event proof inventory, resumption and abort cleanup.")


if __name__ == "__main__":
    main()

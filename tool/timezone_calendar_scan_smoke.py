"""Verify durable calendar-zone findings on disposable PostgreSQL storage."""

import json
from uuid import uuid4

from timezone_scope_capture_smoke import ACTIVATION, CAPTURE, INVENTORY, PREPARATION, SCOPES
from timezone_activation_smoke import BASELINE, ROOT, SERVER, sql


SCAN = "public.serverpod_calendar_scan_timezone_calendars"
FINDINGS = "public.serverpod_calendar_timezone_calendar_findings"


def verify(database):
    timezone = json.loads((ROOT / "toolchain.json").read_text(encoding="utf-8"))["timezone"]
    upgrade = str(uuid4())
    report = {
        "current": {"iana": timezone["iana"], "sha256": timezone["tzfSha256"]},
        "candidate": {"iana": "2026f", "sha256": "a" * 64},
        "profile": timezone["profile"],
        "utcPadding": timezone["utcPadding"],
        "availabilityZoneImpact": {
            "Test/Changed": ["offsetChanged", "daylightChanged"],
            "Test/Missing": ["candidateMissing"],
            "Test/Unchanged": ["unchanged"],
        },
    }

    def page(*, report_input=report, generation=1, size=1):
        return f"""
            SELECT * FROM {SCAN}(
                '{upgrade}', {generation}, 10,
                $report${json.dumps(report_input)}$report$::jsonb, {size}
            );
        """

    sql(database, f"""
        UPDATE {ACTIVATION} SET mode = 'maintenance';
        INSERT INTO {SCOPES} (id, "scopeKey", revision)
        VALUES (10, 'synthetic-scan', 1), (20, 'synthetic-other-scope', 1);
        INSERT INTO public.serverpod_calendar_identity (id, "scopeKey", revision, "deletedAt")
        VALUES ('00000000-0000-4000-8000-000000000001', 'synthetic-scan', 2, NULL),
               ('00000000-0000-4000-8000-000000000002', 'synthetic-scan', 3, NULL),
               ('00000000-0000-4000-8000-000000000003', 'synthetic-scan', 4, NULL),
               ('00000000-0000-4000-8000-000000000004', 'synthetic-scan', 5, NULL),
               ('00000000-0000-4000-8000-000000000005', 'synthetic-scan', 6, now()),
               ('00000000-0000-4000-8000-000000000006', 'synthetic-other-scope', 1, NULL),
               ('00000000-0000-4000-8000-000000000007', 'synthetic-scan', 7, NULL);
        INSERT INTO public.serverpod_calendar_data
            ("calendarId", "displayName", "availabilityZoneId", "noRuleFallback",
             "createdAt", "updatedAt")
        VALUES ('00000000-0000-4000-8000-000000000001', 'Private text', 'Test/Changed', 'free', now(), now()),
               ('00000000-0000-4000-8000-000000000002', 'Private text', 'Test/Missing', 'free', now(), now()),
               ('00000000-0000-4000-8000-000000000003', 'Private text', 'Test/Unchanged', 'free', now(), now()),
               ('00000000-0000-4000-8000-000000000007', 'Private text', 'Test/NoReport', 'free', now(), now());
        SELECT * FROM {CAPTURE}(
            '{upgrade}', 1, '{timezone["iana"]}', '{timezone["tzfSha256"]}',
            {timezone["profile"]}, '2026f', repeat('a', 64), 2, 1
        );
    """)
    sql(database, page(), expected_error="intact captured scope inventory")
    sql(database, f"""
        SELECT * FROM {CAPTURE}('{upgrade}', 1, '{timezone["iana"]}',
            '{timezone["tzfSha256"]}', {timezone["profile"]}, '2026f', repeat('a', 64), 2, 1);
    """)
    sql(database, page(generation=2), expected_error="matching closed activation gate")
    sql(database, page(size=65), expected_error="Invalid timezone calendar scan parameters")
    wrong_candidate = {**report, "candidate": {"iana": "2026f", "sha256": "b" * 64}}
    sql(database, page(report_input=wrong_candidate), expected_error="does not match the candidate")
    malformed = {**report, "availabilityZoneImpact": {"Test/Changed": [None]}}
    sql(database, page(report_input=malformed), expected_error="Invalid timezone calendar scan findings")
    sql(database, f"BEGIN; {page()} ROLLBACK;")
    assert sql(database, f"SELECT count(*) FROM {FINDINGS};") == "0"
    assert sql(database, f"SELECT calendar_scanned FROM {INVENTORY} WHERE scope_id = 10;") == "0"
    assert sql(database, page()) == "1|2|0|f"
    changed = {**report, "availabilityZoneImpact": {}}
    sql(database, page(report_input=changed), expected_error="report changed after the checkpoint")
    assert sql(database, page()) == "2|3|1|f"
    assert sql(database, page(size=3)) == "5|5|3|t"
    assert sql(database, page()) == "5|5|3|t"
    assert sql(database, f"SELECT reason FROM {FINDINGS} ORDER BY reason;") == (
        "candidateMissing\ndaylightChanged\nmissingCalendarData\noffsetChanged\nzoneProofMissing"
    )
    assert sql(database, "SELECT count(*) FROM public.serverpod_calendar_data WHERE \"displayName\" = 'Private text';") == "4"
    sql(database, f"UPDATE {SCOPES} SET revision = 2 WHERE id = 10;")
    sql(database, page(), expected_error="intact captured scope inventory")


def main():
    database = f"calendar_tz_scan_{uuid4().hex}"
    sql("postgres", f'CREATE DATABASE "{database}";')
    try:
        definition = sorted((SERVER / "migrations").glob("*/definition.sql"))[-1]
        for path in (definition, BASELINE, PREPARATION, BASELINE.with_name("timezone_calendar_zone_scan_v1.sql")):
            sql(database, path.read_text(encoding="utf-8"))
        verify(database)
    finally:
        sql("postgres", f'DROP DATABASE "{database}";')
    print("PASS: durable availability-zone findings, report pinning, and scan resumption.")


if __name__ == "__main__":
    main()

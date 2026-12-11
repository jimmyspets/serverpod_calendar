"""Verify bounded event preflight work and abort cleanup on synthetic PostgreSQL."""

import base64
from copy import deepcopy
import json
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory
from uuid import uuid4

from timezone_activation_smoke import BASELINE, ROOT, SERVER, sql
from timezone_scope_capture_smoke import ACTIVATION, CAPTURE, INVENTORY, PREPARATION, SCOPES, lose_session


WORK = "public.serverpod_calendar_timezone_event_work"
EVENTS = "public.serverpod_calendar_capture_timezone_events"
SCAN = "public.serverpod_calendar_scan_timezone_calendars"
ABORT = "public.serverpod_calendar_abort_timezone_preparation"
READ_DATE = "public.serverpod_calendar_read_timezone_date_inputs"
RECORD_DATE = "public.serverpod_calendar_record_timezone_date_results"
GEOMETRY = "public.serverpod_calendar_timezone_event_geometry"
READ_GEOMETRY = "public.serverpod_calendar_read_timezone_geometry_inputs"
RECURRING_HORIZON = "public.serverpod_calendar_timezone_recurring_event_horizon"
RECORD_HORIZON = "public.serverpod_calendar_record_timezone_recurring_event_horizon"
RECURRING_SPANS = "public.serverpod_calendar_timezone_recurring_event_spans"
RECORD_SPANS = "public.serverpod_calendar_record_timezone_recurring_event_spans"
MEMBERSHIP = "public.serverpod_calendar_timezone_event_membership"
RECORD_ORIGINALS = "public.serverpod_calendar_record_timezone_event_original_results"
BOOKING_COVERAGE = "public.serverpod_calendar_timezone_calendar_booking_coverage"
RECORD_BOOKINGS = "public.serverpod_calendar_record_timezone_calendar_booking_coverage"
READ_BOOKINGS = "public.serverpod_calendar_read_timezone_calendar_bookings"
READ_ORIGINALS = "public.serverpod_calendar_read_timezone_event_originals"
RECORD_GEOMETRY = "public.serverpod_calendar_record_timezone_geometry_results"


def proof_cli(page, *, use_candidate=True, mode=None, retained_source=False, swap_artifact_labels=False):
    launcher = shutil.which("dart")
    if launcher is None:
        raise RuntimeError("The pinned Dart SDK is not on PATH.")
    dart = Path(launcher)
    if dart.suffix.lower() == ".bat":
        dart = dart.parent / "cache/dart-sdk/bin/dart.exe"
    command = (
        ROOT / "packages/serverpod_calendar/serverpod_calendar_server/tool"
        / ("timezone_retained_import_source_proof.dart" if retained_source
           else "timezone_event_geometry_preflight.dart")
    )
    encoded = (
        ROOT / "packages/serverpod_calendar_core/lib/src/bounded_timezone_data.dart"
    ).read_text(encoding="utf-8").split("const boundedTimezoneData =", maxsplit=1)[1]
    data = base64.b64decode("".join(re.findall(r"'([A-Za-z0-9+/=]+)'", encoded)), validate=True)
    old_manifest = json.loads((ROOT / "toolchain.json").read_text(encoding="utf-8"))
    new_manifest = {**old_manifest, "timezone": {**old_manifest["timezone"], "iana": "2026f"}}
    if swap_artifact_labels:
        old_manifest, new_manifest = new_manifest, old_manifest
    with TemporaryDirectory() as temp:
        directory = Path(temp)
        artifact = directory / "bounded.tzf"
        old = directory / "current.json"
        new = directory / "candidate.json"
        inputs = directory / "page.json"
        artifact.write_bytes(data)
        old.write_text(json.dumps(old_manifest), encoding="utf-8")
        new.write_text(json.dumps(new_manifest), encoding="utf-8")
        page_json = json.dumps(page)
        if not retained_source:
            inputs.write_text(page_json, encoding="utf-8")

        return subprocess.run(
            [str(dart), "run", str(command), *([mode] if mode else []),
             str(artifact), str(old), str(artifact),
             str(new if use_candidate else old), *([] if retained_source else [str(inputs)])],
            input=page_json if retained_source else None,
            text=True, capture_output=True, encoding="utf-8", cwd=ROOT, timeout=120,
        )


def verify_geometry_cli(page):
    result = proof_cli(page)
    if result.returncode:
        raise RuntimeError(result.stderr)
    report = json.loads(result.stdout)
    geometry = report["entries"][0]
    assert geometry["eventId"] == page["items"][0]["eventId"]
    assert geometry["eventRevision"] == page["items"][0]["eventRevision"]
    assert geometry["geometry"]["outcome"] == "unchanged"
    if page["timingKind"] == "date":
        assert geometry["geometry"]["current"] == {
            "status": "projected", "start": "2030-01-03T00:00:00.000Z",
            "endExclusive": "2030-01-05T00:00:00.000Z",
        }
        rejected = proof_cli(page, use_candidate=False)
        assert rejected.returncode != 0 and not rejected.stdout
        assert "artifacts do not match the page" in rejected.stderr
    else:
        assert geometry["geometry"]["current"] == {
            "status": "point", "start": "2030-01-03T08:00:00.000Z",
        }
    return report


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
    page = f"SELECT * FROM {EVENTS}('{upgrade}', 1, 10, 1);"
    inputs = f"SELECT {READ_DATE}('{upgrade}', 1, 10);"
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
        FROM generate_series(1,9) AS n;
        INSERT INTO public.serverpod_calendar_event_data
            ("eventId", "calendarId", "protocolUid", "uidDigest", "importBaseline",
             content, "createdAt", "updatedAt")
        SELECT ('20000000-0000-4000-8000-00000000000' || n)::uuid,
            '{calendar}', 'synthetic-event-' || n, repeat('b', 64),
            CASE WHEN n = 3 THEN '{{}}'::json END,
            json_build_object('summary', 'Only on the source row',
                'timing', CASE n WHEN 1 THEN
                    '{{"kind":"date","start":{{"year":2030,"month":1,"day":3}},"duration":{{"days":2}}}}'::json
                WHEN 8 THEN
                    '{{"kind":"zoned","zoneId":"Europe/Stockholm","start":{{"year":2030,"month":1,"day":3,"hour":9}}}}'::json
                ELSE json_build_object('kind', kind) END,
                'recurrence', CASE WHEN n = 3 THEN '{{}}'::json END),
            now(), now()
        FROM (VALUES (1, 'date'), (2, 'utc'), (3, 'zoned'), (7, 'floating'), (8, 'zoned'), (9, 'date')) AS source(n, kind);
        SELECT * FROM {CAPTURE}('{upgrade}', 1, '{timezone["iana"]}',
            '{timezone["tzfSha256"]}', {timezone["profile"]},
            '2026f', '{timezone["tzfSha256"]}', 2);
    """)
    recurring_event = "20000000-0000-4000-8000-000000000003"

    def original(n):
        return {"kind":"zoned", "zoneId":"Europe/Stockholm",
                "start":{"year":2030, "month":1, "day":n, "hour":9}}

    recurrence = {
        "rule": {
            "frequency": "daily", "count": 6, "byDay": [], "byMonthDay": [],
            "byYearDay": [], "byWeekNo": [], "byMonth": [], "byHour": [],
            "byMinute": [], "bySetPosition": [],
        },
        "inclusions": [], "exclusions": [],
    }
    overrides = {
        "singles": [{"originalStart": original(4), "replacement": original(5),
                     "contentOverrides": {"summary": "Private recurring event text"}}],
        "future": [{"originalStart": original(5), "replacement": original(6)}],
        "cancelledFrom": original(6),
    }
    content_rules = [{"originalStart": original(day), "changes": [
        {"field": "summary", "value": "Private recurring event text"},
    ]} for day in (10, 3, 2)]
    periods = [{**original(day), "duration": {"hours": 1}} for day in (10, 2)]
    sql(database, f"""
        UPDATE public.serverpod_calendar_event_data
        SET content = (content::jsonb || $content${json.dumps({
            "timing": {**original(3), "duration": {"days": 1}},
            "recurrence": recurrence, "periods": periods,
        })}$content$::jsonb)::json,
            "timingOverrides" = $override${json.dumps(overrides)}$override$::json,
            "futureContentRules" = $rules${json.dumps(content_rules)}$rules$::json
        WHERE "eventId" = '{recurring_event}';
    """)
    utc_event = "20000000-0000-4000-8000-000000000002"
    sql(database, f"""
        UPDATE public.serverpod_calendar_event_data
        SET content = (content::jsonb || $utc${json.dumps({
            "timing": {"kind": "utc", "start": {"year": 2030, "month": 1, "day": 3}},
            "recurrence": recurrence,
        })}$utc$::jsonb)::json
        WHERE "eventId" = '{utc_event}';
    """)
    date_series = "20000000-0000-4000-8000-000000000009"
    date_original = {"kind": "date", "start": {"year": 2030, "month": 1, "day": 4}}
    sql(database, f"""
        UPDATE public.serverpod_calendar_event_data
        SET content = (content::jsonb || $date${json.dumps({
            "timing": {"kind": "date", "start": {"year": 2030, "month": 1, "day": 3}},
            "recurrence": recurrence,
        })}$date$::jsonb)::json, "timingOverrides" = $changes${json.dumps({
            "singles": [{"originalStart": date_original,
                         "replacement": {**date_original, "duration": {"days": 2}}}],
            "future": [],
        })}$changes$::json
        WHERE "eventId" = '{date_series}';
    """)
    recurring = f"SELECT {READ_ORIGINALS}('{upgrade}', 1, 10);"
    sql(database, recurring, expected_error="requires a completed event inventory")
    sql(database, page, expected_error="requires a completed calendar scan")
    sql(database, inputs, expected_error="requires a completed event inventory")
    sql(database, f"SELECT * FROM {SCAN}('{upgrade}', 1, 10, $proof${report}$proof$);")
    sql(database, f"UPDATE {INVENTORY} SET calendar_scanned = 65535 WHERE scope_id = 20;")
    sql(database, page, expected_error="exceeded the shared row limit")
    sql(database, f"UPDATE {INVENTORY} SET calendar_scanned = 0 WHERE scope_id = 20;")
    sql(database, f"BEGIN; {page} ROLLBACK;")
    assert sql(database, f"SELECT count(*) FROM {WORK};") == "0"
    assert sql(database, page) == "1|f"
    assert sql(database, f"SELECT * FROM {EVENTS}('{upgrade}', 1, 10, 4);") == "5|f"
    assert sql(database, page) == "6|f"
    assert sql(database, page) == "7|f"
    assert sql(database, page) == "7|t"

    booking_read = f"SELECT {READ_BOOKINGS}('{upgrade}', 1, 10, '{calendar}');"
    blocked_bookings = json.loads(sql(database, booking_read))
    assert json.loads(blocked_bookings["calendarInputJson"])["inputBlocker"] == "unavailableEvent"
    result = proof_cli(blocked_bookings, mode="--calendar-bookings")
    assert result.returncode == 0, result.stderr
    blocked_booking_report = json.loads(result.stdout)
    assert blocked_booking_report["reason"] == "unavailableEvent"
    clean_bookings = '''
        UPDATE public.serverpod_calendar_event SET "deletedAt" = now()
        WHERE id IN ('20000000-0000-4000-8000-000000000004',
                     '20000000-0000-4000-8000-000000000007');
    '''
    page_with_bookings = json.loads(sql(database, f'''
        BEGIN;
        {clean_bookings}
        {booking_read}
        ROLLBACK;
    ''').splitlines()[-2])
    booking_input = json.loads(page_with_bookings["calendarInputJson"])
    assert booking_input["availabilityZone"] == "Etc/UTC" and len(booking_input["events"]) == 5
    assert "Private recurring event text" not in page_with_bookings["calendarInputJson"]
    result = proof_cli(page_with_bookings, mode="--calendar-bookings")
    assert result.returncode == 0, result.stderr
    booking_report = json.loads(result.stdout)
    assert booking_report["outcome"] == "unchanged", booking_report
    assert booking_report["changedBookingEvents"] == []
    assert booking_report["partition"]["current"] == booking_report["partition"]["candidate"]
    assert booking_report["partition"]["current"]["intervals"] == 5
    assert booking_report["inputDigest"] == page_with_bookings["inputDigest"]

    result = proof_cli(page_with_bookings, mode="--calendar-booking-overlaps")
    assert result.returncode == 0, result.stderr
    overlaps = json.loads(result.stdout)
    assert overlaps["outcome"] == "unchanged" and overlaps["changedPairs"] == []
    assert overlaps["currentPairs"] == overlaps["candidatePairs"] == 3, overlaps
    assert overlaps["inputDigest"] == page_with_bookings["inputDigest"]
    result = proof_cli(blocked_bookings, mode="--calendar-booking-overlaps")
    assert result.returncode == 0, result.stderr
    assert json.loads(result.stdout)["reason"] == "unavailableEvent"

    overlap_recorder = "public.serverpod_calendar_record_timezone_booking_overlap"
    overlap_table = "public.serverpod_calendar_timezone_booking_overlap"

    def submit_overlap(value):
        return f"""
            SELECT * FROM {overlap_recorder}(
                '{upgrade}', 1, 10, '{calendar}', $overlap${json.dumps(value)}$overlap$
            );
        """

    unchanged_overlap = submit_overlap(overlaps)
    receipt = sql(database, f"BEGIN; {clean_bookings} {unchanged_overlap} {unchanged_overlap} ROLLBACK;")
    assert receipt.splitlines()[-3:-1] == ["1", "0"]
    sql(database, unchanged_overlap, expected_error="does not match the current page")
    eligible = sorted(row["eventId"] for row in booking_input["events"]
                      if row["status"] in ["confirmed", "tentative"] and row["transparency"] == "opaque")
    changed_overlap = dict(overlaps, outcome="changed", candidatePairs=4, changedPairs=[{
        "events": eligible[:2], "outcome": "introduced",
        "candidate": {"intervals": 1, "digest": "a" * 64},
    }])
    changed_stmt = submit_overlap(changed_overlap)
    assert sql(database, f"BEGIN; {clean_bookings} {changed_stmt} ROLLBACK;").splitlines()[-2] == "1"
    sql(database, f"BEGIN; {clean_bookings} {unchanged_overlap} {changed_stmt} ROLLBACK;",
        expected_error="conflicts with recorded evidence")
    invalid_overlap = dict(changed_overlap, candidatePairs=3)
    sql(database, f"BEGIN; {clean_bookings} {submit_overlap(invalid_overlap)} ROLLBACK;",
        expected_error="overlap counts")
    blocker = submit_overlap(json.loads(result.stdout))
    lose_session(database, blocker, committed=False, function_name=overlap_recorder)
    assert sql(database, f"SELECT count(*) FROM {overlap_table};") == "0"
    lose_session(database, blocker, committed=True, function_name=overlap_recorder)
    assert sql(database, blocker) == "0"

    def submit_booking(value):
        return f'''
            SELECT * FROM {RECORD_BOOKINGS}(
                '{upgrade}', 1, 10, '{calendar}', $booking${json.dumps(value)}$booking$
            );
        '''

    statement = submit_booking(booking_report)
    recorded = sql(database, f"BEGIN; {clean_bookings} {statement} {statement} ROLLBACK;")
    assert recorded.splitlines()[-3:-1] == ["1", "0"]
    bad_booking = deepcopy(booking_report)
    bad_booking["changedBookingEvents"] = ["20000000-0000-4000-8000-000000000099"]
    sql(database, f"BEGIN; {clean_bookings} {submit_booking(bad_booking)} ROLLBACK;",
        expected_error="Invalid changed calendar booking event")
    sql(database, statement, expected_error="does not match the current page")
    blocked_stmt = submit_booking(blocked_booking_report)
    lose_session(database, blocked_stmt, committed=False, function_name=RECORD_BOOKINGS)
    assert sql(database, f"SELECT count(*) FROM {BOOKING_COVERAGE};") == "0"
    lose_session(database, blocked_stmt, committed=True, function_name=RECORD_BOOKINGS)
    assert sql(database, blocked_stmt) == "0"

    original_inputs = json.loads(sql(database, recurring))
    [event_input] = original_inputs["items"]
    assert original_inputs["nextAfter"] is None
    assert event_input["eventId"] == recurring_event and event_input["eventRevision"] == 3
    assert "Private recurring event text" not in event_input["recurrenceJson"]
    stored = json.loads(event_input["recurrenceJson"])
    assert stored["originals"] == [original(day) for day in (4, 5, 6, 10, 3, 2)]
    assert stored["periodStarts"] == [original(10), original(2)]
    proved = proof_cli(original_inputs, mode="--event-originals")
    if proved.returncode:
        raise RuntimeError(proved.stderr)
    original_report = json.loads(proved.stdout)
    [entry] = original_report["entries"]
    assert entry["outcome"] == "unchanged" and entry["inputDigest"] == event_input["inputDigest"]
    assert [row["instant"] for row in entry["membership"]["candidate"]["originals"]] == [
        f"2030-01-{day:02d}T08:00:00.000Z" for day in (4, 5, 6, 10, 3, 2)
    ]
    spans_read = f"SELECT {READ_ORIGINALS}('{upgrade}', 1, 10, NULL, true);"
    spans_input = json.loads(sql(database, spans_read))
    assert spans_input["proofKind"] == "effectiveEventSpans"
    [span_item] = spans_input["items"]
    assert span_item["inputDigest"] != event_input["inputDigest"]
    assert "Private recurring event text" not in span_item["recurrenceJson"]
    projected = proof_cli(spans_input, mode="--event-spans")
    if projected.returncode:
        raise RuntimeError(projected.stderr)
    spans_report = json.loads(projected.stdout)
    [span_entry] = spans_report["entries"]
    assert span_entry["outcome"] == "unchanged"
    assert span_entry["effectiveGeometry"]["outcome"] == "unchanged"
    spans = span_entry["effectiveGeometry"]["candidate"]["originals"]
    assert [(row["original"], row["start"], row.get("endExclusive")) for row in spans] == [
        ("2030-01-04T09:00:00", "2030-01-05T08:00:00.000Z", None),
        ("2030-01-05T09:00:00", "2030-01-06T08:00:00.000Z", None),
        ("2030-01-06T09:00:00", "2030-01-07T08:00:00.000Z", None),
        ("2030-01-10T09:00:00", "2030-01-11T08:00:00.000Z", None),
        ("2030-01-03T09:00:00", "2030-01-03T08:00:00.000Z", "2030-01-04T08:00:00.000Z"),
        ("2030-01-02T09:00:00", "2030-01-02T08:00:00.000Z", "2030-01-02T09:00:00.000Z"),
    ]
    first_horizon_input = json.loads(sql(database,
        f"SELECT {READ_ORIGINALS}('{upgrade}', 1, 10, NULL, true, true);"))
    assert first_horizon_input["nextAfter"] == utc_event
    utc_proof = proof_cli(first_horizon_input, mode="--event-horizon")
    if utc_proof.returncode:
        raise RuntimeError(utc_proof.stderr)
    utc_report = json.loads(utc_proof.stdout)
    [utc_entry] = utc_report["entries"]
    assert utc_entry["eventId"] == utc_event and utc_entry["outcome"] == "unchanged"
    assert utc_entry["horizon"]["current"] == utc_entry["horizon"]["candidate"]
    assert utc_entry["horizon"]["current"]["occurrences"] == 6
    next_horizon_input = json.loads(sql(database,
        f"SELECT {READ_ORIGINALS}('{upgrade}', 1, 10, '{utc_event}', true, true);"))
    assert next_horizon_input["nextAfter"] == recurring_event
    horizon_proof = proof_cli(next_horizon_input, mode="--event-horizon")
    if horizon_proof.returncode:
        raise RuntimeError(horizon_proof.stderr)
    horizon_report = json.loads(horizon_proof.stdout)
    assert horizon_report["proofKind"] == "recurringEventHorizon"
    [horizon_entry] = horizon_report["entries"]
    assert horizon_entry["inputDigest"] == span_item["inputDigest"]
    assert horizon_entry["outcome"] == "unchanged"
    assert horizon_entry["horizon"]["current"] == horizon_entry["horizon"]["candidate"]
    assert horizon_entry["horizon"]["current"]["occurrences"] == 8
    assert len(horizon_entry["horizon"]["current"]["spanDigest"]) == 64

    date_horizon_input = json.loads(sql(database,
        f"SELECT {READ_ORIGINALS}('{upgrade}', 1, 10, '{recurring_event}', true, true);"))
    assert date_horizon_input["nextAfter"] is None
    [date_item] = date_horizon_input["items"]
    assert date_item["eventId"] == date_series
    assert json.loads(date_item["recurrenceJson"])["availabilityZone"] == "Etc/UTC"
    date_proof = proof_cli(date_horizon_input, mode="--event-horizon")
    if date_proof.returncode:
        raise RuntimeError(date_proof.stderr)
    date_report = json.loads(date_proof.stdout)
    [date_entry] = date_report["entries"]
    assert date_entry["outcome"] == "unchanged"
    assert date_entry["horizon"]["current"] == date_entry["horizon"]["candidate"]
    assert date_entry["horizon"]["current"]["occurrences"] == 6

    def record_horizon(report=horizon_report):
        cursor = "NULL" if report["afterEvent"] is None else f"'{report['afterEvent']}'"
        return f"SELECT * FROM {RECORD_HORIZON}('{upgrade}', 1, 10, {cursor}, $report${json.dumps(report)}$report$);"

    sql(database, record_horizon(spans_report), expected_error="does not match the current page")
    stale_horizon = deepcopy(horizon_report)
    stale_horizon["entries"][0]["inputDigest"] = event_input["inputDigest"]
    sql(database, record_horizon(stale_horizon), expected_error="Recurring event horizon input changed")
    broken_counts = deepcopy(horizon_report)
    broken_counts["entries"][0]["horizon"]["addedOriginals"] = 1
    sql(database, record_horizon(broken_counts), expected_error="Inconsistent recurring event horizon change counts")
    blocker = deepcopy(horizon_report)
    blocked_entry = blocker["entries"][0]
    blocked_entry["outcome"] = "blocked"
    blocked_entry["horizon"]["candidate"] = {"status": "workLimit"}
    sql(database, record_horizon(blocker), expected_error="cannot include change counts")
    blocked_entry["horizon"] = {
        key: blocked_entry["horizon"][key] for key in ("current", "candidate")
    }
    sql(database, f"BEGIN; {record_horizon(blocker)} ROLLBACK;")
    assert sql(database, f"SELECT count(*) FROM {RECURRING_HORIZON};") == "0"
    lose_session(database, record_horizon(), committed=False, function_name=RECORD_HORIZON)
    assert sql(database, f"SELECT count(*) FROM {RECURRING_HORIZON};") == "0"
    lose_session(database, record_horizon(), committed=True, function_name=RECORD_HORIZON)
    assert sql(database, record_horizon()) == "0"
    sql(database, record_horizon(blocker), expected_error="conflicts with its recorded result")

    wrong_utc = deepcopy(utc_report)
    wrong_utc["entries"][0]["horizon"]["candidate"]["spanDigest"] = "0" * 64
    sql(database, record_horizon(wrong_utc), expected_error="must have identical summaries")
    assert sql(database, record_horizon(utc_report)) == "1"
    assert sql(database, record_horizon(utc_report)) == "0"
    assert sql(database, record_horizon(date_report)) == "1"
    assert sql(database, record_horizon(date_report)) == "0"

    def record_spans(report=spans_report):
        return f"SELECT * FROM {RECORD_SPANS}('{upgrade}', 1, 10, NULL, $report${json.dumps(report)}$report$);"

    sql(database, record_spans(original_report), expected_error="does not match the current page")
    sql(database, record_spans(horizon_report), expected_error="does not match the current page")
    missing = deepcopy(spans_report)
    missing["entries"][0]["effectiveGeometry"]["candidate"]["originals"].pop()
    sql(database, record_spans(missing), expected_error="Invalid recurring event span proof")
    invalid = deepcopy(spans_report)
    span = invalid["entries"][0]["effectiveGeometry"]["candidate"]["originals"][4]
    span["endExclusive"] = span["start"]
    sql(database, record_spans(invalid), expected_error="Invalid recurring event span proof")
    stale_span = deepcopy(spans_report)
    stale_span["entries"][0]["inputDigest"] = event_input["inputDigest"]
    sql(database, record_spans(stale_span), expected_error="Recurring event span input changed")
    lose_session(database, record_spans(), committed=False, function_name=RECORD_SPANS)
    assert sql(database, f"SELECT count(*) FROM {RECURRING_SPANS};") == "0"
    lose_session(database, record_spans(), committed=True, function_name=RECORD_SPANS)
    assert sql(database, record_spans()) == "0"
    conflicting = deepcopy(spans_report)
    conflicting["entries"][0]["effectiveGeometry"]["candidate"]["originals"][0]["start"] = "2030-01-05T08:01:00.000Z"
    conflicting["entries"][0]["effectiveGeometry"]["outcome"] = "changed"
    conflicting["entries"][0]["outcome"] = "changed"
    sql(database, record_spans(conflicting), expected_error="conflicts with its recorded result")

    def record_originals(report=original_report):
        return f"SELECT {RECORD_ORIGINALS}('{upgrade}', 1, 10, NULL, $report${json.dumps(report)}$report$);"

    sql(database, record_originals(spans_report), expected_error="does not match the current page")
    shifted = deepcopy(original_report)
    shifted["entries"][0]["membership"]["candidate"]["originals"].pop()
    sql(database, record_originals(shifted), expected_error="Invalid recurring event membership proof")
    shifted = deepcopy(original_report)
    shifted["entries"][0]["inputDigest"] = "0" * 64
    sql(database, record_originals(shifted), expected_error="membership input changed")
    shifted = deepcopy(original_report)
    shifted["entries"][0]["membership"]["candidate"]["originals"][0]["instant"] = "2030-01-04T08:01:00.000Z"
    sql(database, record_originals(shifted), expected_error="Inconsistent recurring event membership outcome")
    sql(database, f"BEGIN; {record_originals()} ROLLBACK;")
    assert sql(database, f"SELECT count(*) FROM {MEMBERSHIP};") == "0"
    assert sql(database, record_originals()) == "1"
    assert sql(database, record_originals()) == "0"
    shifted["entries"][0]["outcome"] = "changed"
    sql(database, record_originals(shifted), expected_error="conflicts with its recorded result")
    altered = {**original_inputs, "items": [{**event_input, "recurrenceJson": "{}"}]}
    rejected = proof_cli(altered, mode="--event-originals")
    assert rejected.returncode != 0 and not rejected.stdout
    assert "digest does not match" in rejected.stderr
    sql(database, f"""
        BEGIN;
        UPDATE public.serverpod_calendar_event SET revision = 99
        WHERE id = '{recurring_event}';
        {recurring}
        ROLLBACK;
    """, expected_error="event or parent changed")
    date_inputs = json.loads(sql(database, inputs))
    assert date_inputs["scopeRevision"] == 9
    assert [item["eventRevision"] for item in date_inputs["items"]] == [1]
    assert "Only on the source row" not in json.dumps(date_inputs)
    report = verify_geometry_cli(date_inputs)

    def submit(result=report):
        return f"""
            SELECT {RECORD_DATE}('{upgrade}', 1, 10, NULL, 64,
                $result${json.dumps(result)}$result$::jsonb);
        """

    sql(database, submit({**report, "scopeRevision": 8}), expected_error="does not match the current page")
    sql(database, f"BEGIN; {submit()} ROLLBACK;")
    assert sql(database, f"SELECT count(*) FROM {GEOMETRY};") == "0"
    assert sql(database, submit()) == "1"
    assert sql(database, submit()) == "0"
    assert sql(database, f"SELECT outcome FROM {GEOMETRY};") == "unchanged"
    different = json.loads(json.dumps(report))
    different["entries"][0]["geometry"]["candidate"]["start"] = "2030-01-03T01:00:00.000Z"
    sql(database, submit(different), expected_error="Inconsistent timezone DATE proof outcome")
    different["entries"][0]["geometry"]["outcome"] = "changed"
    sql(database, submit(different), expected_error="conflicts with its recorded result")
    sql(database, f"""
        UPDATE public.serverpod_calendar_event_data
        SET content = jsonb_set(content::jsonb, '{{timing,duration,days}}', '3')::json
        WHERE "eventId" = '20000000-0000-4000-8000-000000000001';
    """)
    sql(database, submit(), expected_error="event input changed")
    sql(database, f"""
        UPDATE public.serverpod_calendar_event SET revision = 2
        WHERE id = '20000000-0000-4000-8000-000000000001';
    """)
    sql(database, inputs, expected_error="event or parent changed")
    assert sql(database, page) == "7|t"
    zoned_inputs = json.loads(sql(database, f"SELECT {READ_GEOMETRY}('{upgrade}', 1, 10, 'zoned');"))
    assert [item["eventRevision"] for item in zoned_inputs["items"]] == [8]
    assert zoned_inputs["items"][0]["zone"] == "Europe/Stockholm"
    zoned_report = verify_geometry_cli(zoned_inputs)
    zoned_submit = f"""
        SELECT {RECORD_GEOMETRY}('{upgrade}', 1, 10, 'zoned', NULL, 64,
            $result${json.dumps(zoned_report)}$result$::jsonb);
    """
    assert sql(database, zoned_submit) == "1"
    assert sql(database, zoned_submit) == "0"
    assert sql(database, f"SELECT timing_kind, outcome FROM {GEOMETRY} ORDER BY timing_kind;") == (
        "date|unchanged\nzoned|unchanged"
    )
    assert sql(database, f"""
        SELECT event_revision, array_to_string(required_proofs, ',')
        FROM {WORK} ORDER BY event_id;
    """) == (
        "1|dateGeometry\n2|recurrenceOrOverrides\n3|zonedGeometry,recurrenceOrOverrides,retainedSource\n"
        "4|missingEventData\n7|invalidTiming\n8|zonedGeometry\n9|dateGeometry,recurrenceOrOverrides"
    )
    abort = f"SELECT * FROM {ABORT}('{upgrade}', 1, 1, 2);"
    assert sql(database, abort) == "2|f|1"
    sql(database, page, expected_error="matching closed activation gate")
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|f|1"
    assert sql(database, abort) == "2|t|2"
    assert sql(database, f"SELECT count(*) FROM {overlap_table};") == "0"
    assert sql(database, f"SELECT count(*) FROM {BOOKING_COVERAGE};") == "0"
    assert sql(database, f"SELECT count(*) FROM {WORK};") == "0"
    assert sql(database, f"SELECT count(*) FROM {GEOMETRY};") == "0"
    assert sql(database, f"SELECT count(*) FROM {MEMBERSHIP};") == "0"
    assert sql(database, f"SELECT count(*) FROM {RECURRING_SPANS};") == "0"
    assert sql(database, f"SELECT count(*) FROM {RECURRING_HORIZON};") == "0"
    assert sql(database, "SELECT count(*) FROM public.serverpod_calendar_event;") == "9"


def main():
    database = f"calendar_tz_events_{uuid4().hex}"
    sql("postgres", f'CREATE DATABASE "{database}";')
    try:
        definition = sorted((SERVER / "migrations").glob("*/definition.sql"))[-1]
        for path in (definition, BASELINE, PREPARATION, *(
            BASELINE.with_name(name) for name in (
                "timezone_calendar_zone_scan_v1.sql", "timezone_preparation_abort_v1.sql",
                "timezone_event_inventory_v1.sql",
                "timezone_event_date_inputs_v1.sql",
                "timezone_event_date_results_v1.sql",
                "timezone_calendar_booking_inputs_v1.sql", "timezone_calendar_booking_results_v1.sql",
                "timezone_booking_overlap_evidence_v1.sql", "timezone_event_originals_v1.sql", "timezone_event_original_results_v1.sql",
                "timezone_recurring_event_spans_v1.sql", "timezone_recurring_event_horizon_v1.sql",
            )
        )):
            sql(database, path.read_text(encoding="utf-8"))
        verify(database)
    finally:
        sql("postgres", f'DROP DATABASE "{database}";')
    print("PASS: bounded event proof inventory, resumption and abort cleanup.")


if __name__ == "__main__":
    main()

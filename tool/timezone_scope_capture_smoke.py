"""Verify resumable scope capture on a disposable migrated PostgreSQL database."""

from concurrent.futures import ThreadPoolExecutor
import json
import subprocess
from time import monotonic, sleep
from uuid import uuid4

from timezone_activation_smoke import BASELINE, PSQL, ROOT, SERVER, sql


PREPARATION = BASELINE.with_name("timezone_scope_preparation_v1.sql")
FINAL_GUARDS = BASELINE.with_name("timezone_final_activation_guards_v1.sql")
FINAL_RECEIPT = BASELINE.with_name("timezone_final_activation_receipt_v1.sql")
FINAL_CLEANUP = BASELINE.with_name("timezone_final_activation_cleanup_v1.sql")
COMMITTED_IDENTITY = BASELINE.with_name("timezone_committed_upgrade_identity_v1.sql")
CALENDAR_SCAN = BASELINE.with_name("timezone_calendar_zone_scan_v1.sql")
ABORT = BASELINE.with_name("timezone_preparation_abort_v1.sql")
CAPTURE = "public.serverpod_calendar_capture_timezone_scopes"
SCOPES = "public.serverpod_calendar_scope"
ACTIVATION = "public.serverpod_calendar_timezone_activation"
INVENTORY = "public.serverpod_calendar_timezone_scope_preparation"


def lose_session(database, statement, *, committed, function_name=CAPTURE):
    with subprocess.Popen(
        [*PSQL, "-d", database], stdin=subprocess.PIPE, stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL, text=True, encoding="utf-8", cwd=ROOT,
    ) as worker:
        worker.stdin.write(
            "SET application_name = 'timezone_scope_loss_fixture';\n"
            f"BEGIN;\n{statement}\n" + ("COMMIT;\n" if committed else "")
        )
        worker.stdin.flush()
        state = "idle" if committed else "idle in transaction"
        query = "COMMIT%" if committed else f"SELECT * FROM {function_name}(%"
        deadline = monotonic() + 10
        try:
            while True:
                terminated = sql(database, f"""
                    SELECT pg_terminate_backend(pid, 5000) FROM pg_stat_activity
                    WHERE datname = current_database()
                    AND application_name = 'timezone_scope_loss_fixture'
                    AND state = '{state}' AND ltrim(query) LIKE '{query}';
                """)
                if terminated == "t":
                    break
                if worker.poll() is not None or monotonic() >= deadline:
                    raise RuntimeError("The scope capture session did not reach its loss boundary.")
                sleep(0.1)
        finally:
            worker.stdin.close()
            if worker.poll() is None:
                worker.wait(timeout=10)


def verify(database):
    timezone = json.loads((ROOT / "toolchain.json").read_text(encoding="utf-8"))["timezone"]
    upgrade = str(uuid4())
    alternate = str(uuid4())

    def page(upgrade_id=upgrade, generation=1, page_size=1):
        return f"""
            SELECT * FROM {CAPTURE}(
                '{upgrade_id}', {generation}, '{timezone["iana"]}',
                '{timezone["tzfSha256"]}', {timezone["profile"]},
                '2026f', repeat('a', 64), 2, {page_size}
            );
        """


    def final_inputs(generation=1, revision=1, candidate_release="2026f"):
        return f'''
            SELECT public.serverpod_calendar_lock_timezone_activation_inputs(
                '{upgrade}', {generation}, {revision}, '{timezone["iana"]}',
                '{timezone["tzfSha256"]}', {timezone["profile"]},
                '{candidate_release}', repeat('a',64), 2
            );
        '''

    def write_budget(rows, bytes_count):
        return f"SELECT public.serverpod_calendar_check_timezone_activation_write_budget({rows}, {bytes_count});"

    sql(database, final_inputs(), expected_error="matching closed gate and preparation identity")
    sql(database, write_budget(1024, 67108864))
    sql(database, write_budget(2, 0))
    for rows, bytes_count in [(1025, 0), (2, 67108865), (1, 0), (2, -1), ("NULL", 0)]:
        sql(database, write_budget(rows, bytes_count), expected_error="overall write budget")

    sql(database, page(), expected_error="matching closed activation gate")
    sql(database, f"UPDATE {ACTIVATION} SET mode = 'maintenance';")
    sql(database, page(generation=2), expected_error="matching closed activation gate")
    sql(database, page(page_size=65), expected_error="Invalid timezone scope-capture")

    sql(database, f"BEGIN; {page()} ROLLBACK;")
    assert sql(database, f"SELECT count(*) FROM {INVENTORY};") == "0"
    assert sql(database, f'SELECT "pendingUpgradeId" IS NULL FROM {ACTIVATION};') == "t"
    assert sql(database, page()) == "0|t"
    empty = json.loads(sql(database, final_inputs()))
    assert empty["scopeCount"] == 0 and len(empty["scopeInputDigest"]) == 64
    sql(database, final_inputs(revision=2), expected_error="matching closed gate and preparation identity")
    sql(database, final_inputs(candidate_release="2026g"), expected_error="matching closed gate and preparation identity")
    sql(database, f"BEGIN; UPDATE {ACTIVATION} SET preparation_aborting = true WHERE id = 1;"
        f" {final_inputs()} ROLLBACK;", expected_error="matching closed gate and preparation identity")
    sql(database, f"BEGIN; UPDATE {ACTIVATION} SET generation = 9007199254740991 WHERE id = 1;"
        f" {final_inputs(generation=9007199254740991)} ROLLBACK;", expected_error="generation is exhausted")

    sql(database, f"""
        INSERT INTO {SCOPES} (id, "scopeKey", revision)
        VALUES (10, 'synthetic-first', 7), (20, 'synthetic-second', 8),
               (30, 'synthetic-third', 9);
    """)
    lose_session(database, page(), committed=False)
    assert sql(database, f"SELECT count(*) FROM {INVENTORY};") == "0"
    lose_session(database, page(), committed=True)
    assert sql(database, f"SELECT scope_id FROM {INVENTORY};") == "10"
    sql(database, page(upgrade_id=alternate), expected_error="pending timezone candidate")

    with ThreadPoolExecutor(max_workers=2) as workers:
        results = list(workers.map(lambda _: sql(database, page()), range(2)))
    assert sorted(results) == ["2|f", "3|t"]
    assert sql(database, page()) == "3|t"
    ready = json.loads(sql(database, final_inputs()))
    assert ready["scopeCount"] == 3 and ready["scopeInputDigest"] != empty["scopeInputDigest"]
    assert ready == json.loads(sql(database, final_inputs()))
    sql(database, f"BEGIN; DELETE FROM {INVENTORY} WHERE scope_id = 20; {final_inputs()} ROLLBACK;",
        expected_error="scope set or revision changed")
    sql(database, f"BEGIN; DELETE FROM {SCOPES} WHERE id = 20; {final_inputs()} ROLLBACK;",
        expected_error="scope set or revision changed")

    assert sql(database, f"SELECT scope_id, captured_revision FROM {INVENTORY} ORDER BY scope_id;") == (
        "10|7\n20|8\n30|9"
    )

    sql(database, f"UPDATE {SCOPES} SET revision = 10 WHERE id = 10;")
    sql(database, page(), expected_error="captured timezone scope inventory changed")
    sql(database, final_inputs(), expected_error="scope set or revision changed")
    sql(database, f"UPDATE {SCOPES} SET revision = 7 WHERE id = 10;")
    sql(database, f"""INSERT INTO {SCOPES} (id, "scopeKey", revision)
        VALUES (15, 'synthetic-backfilled', 1);""")
    sql(database, page(), expected_error="captured timezone scope inventory changed")
    sql(database, final_inputs(), expected_error="scope set or revision changed")
    sql(database, f"DELETE FROM {SCOPES} WHERE id = 15;")
    sql(database, f"""INSERT INTO {SCOPES} (id, "scopeKey", revision)
        SELECT id, 'synthetic-over-limit-' || id, 1 FROM generate_series(100, 353) AS id;""")
    sql(database, page(), expected_error="exceeded the scope limit")
    sql(database, final_inputs(), expected_error="exceeded the scope limit")
    assert sql(database, f"SELECT count(*) FROM {INVENTORY};") == "3"
    assert sql(database, f"""SELECT mode, generation,
        "activeArtifactDigest" = '{timezone["tzfSha256"]}' FROM {ACTIVATION};""") == (
        "maintenance|1|t"
    )


    # Simulate the future atomic switch using only this disposable database.
    receipt_reader = "public.serverpod_calendar_read_timezone_activation_receipt"
    receipts = "public.serverpod_calendar_timezone_activation_receipt"
    read_receipt = f'''
        SELECT * FROM {receipt_reader}(
            '{upgrade}', 1, 1, '{timezone["iana"]}', '{timezone["tzfSha256"]}', 2,
            '2026f', repeat('a',64), 2
        );
    '''
    receipt_fixture = f'''
        UPDATE {ACTIVATION} SET "activeIanaRelease" = '2026f', "activeArtifactDigest" = repeat('a',64),
            generation = 2, preparation_revision = 2,
            "pendingUpgradeId" = NULL, "candidateIanaRelease" = NULL,
            "candidateArtifactDigest" = NULL, "candidateCalculationProfile" = NULL WHERE id = 1;
        INSERT INTO {receipts} (
            id, upgrade_id, preparation_revision, old_generation, new_generation,
            old_release, old_digest, candidate_release, candidate_digest, calculation_profile,
            scope_count, scope_input_digest, write_rows, rewrite_bytes
        ) VALUES (1, '{upgrade}', 1, 1, 2, '{timezone["iana"]}', '{timezone["tzfSha256"]}',
            '2026f', repeat('a',64), 2, 3, '{ready["scopeInputDigest"]}', 5, 800);
    '''
    sql(database, read_receipt, expected_error="does not match the requested activation")
    lose_session(database, receipt_fixture + read_receipt, committed=False, function_name=receipt_reader)
    assert sql(database, f"SELECT count(*) FROM {receipts};") == "0"
    assert sql(database, f"SELECT generation FROM {ACTIVATION};") == "1"
    lose_session(database, receipt_fixture + read_receipt, committed=True, function_name=receipt_reader)
    replayed = json.loads(sql(database, read_receipt))
    assert replayed["upgradeId"] == upgrade
    assert replayed["oldGeneration"] == 1 and replayed["newGeneration"] == 2
    assert replayed["scopeInputDigest"] == ready["scopeInputDigest"]
    assert replayed["writeRows"] == 5 and replayed["rewriteBytes"] == 800
    assert replayed == json.loads(sql(database, read_receipt))
    sql(database, read_receipt.replace("'2026f'", "'2026g'"), expected_error="does not match the requested activation")
    sql(database, f"BEGIN; UPDATE {ACTIVATION} SET preparation_revision = 3 WHERE id = 1; {read_receipt} ROLLBACK;",
        expected_error="stale for the current gate")
    cleanup_name = "public.serverpod_calendar_cleanup_timezone_activation"
    cleanup = read_receipt.replace(receipt_reader, cleanup_name).replace("repeat('a',64), 2", "repeat('a',64), 2, 1")
    sql(database, cleanup.replace("'2026f'", "'2026g'"), expected_error="does not match the requested activation")
    sql(database, f"""
        INSERT INTO public.serverpod_calendar_timezone_calendar_findings
            (upgrade_id, scope_id, calendar_id, calendar_revision, reason)
        VALUES ('{upgrade}', 10, gen_random_uuid(), 1, 'offsetChanged');
    """)
    lose_session(database, cleanup, committed=False, function_name=cleanup_name)
    assert sql(database, "SELECT count(*) FROM public.serverpod_calendar_timezone_calendar_findings;") == "1"
    lose_session(database, cleanup, committed=True, function_name=cleanup_name)
    assert sql(database, "SELECT count(*) FROM public.serverpod_calendar_timezone_calendar_findings;") == "0"
    assert sql(database, f"SELECT count(*) FROM {INVENTORY};") == "3"
    sql(database, f"BEGIN; UPDATE {ACTIVATION} SET mode = 'active' WHERE id = 1; {cleanup} ROLLBACK;",
        expected_error="requires the closed activation gate")
    assert [sql(database, cleanup) for _ in range(4)] == ["1|f", "1|f", "1|t", "0|t"]
    assert sql(database, f"SELECT mode, generation, preparation_revision FROM {ACTIVATION};") == "maintenance|2|2"
    assert sql(database, f"SELECT count(*) FROM {SCOPES};") == "257"
    sql(database, f"UPDATE {ACTIVATION} SET mode = 'active' WHERE id = 1;")
    assert replayed == json.loads(sql(database, read_receipt))
    assert sql(database, cleanup) == "0|t"

    def reverse_capture(request_id, revision):
        return f"""
            BEGIN;
            UPDATE {ACTIVATION} SET mode = 'maintenance' WHERE id = 1;
            DELETE FROM {SCOPES} WHERE id >= 100;
            SELECT * FROM {CAPTURE}(
                '{request_id}', 2, '2026f', repeat('a',64), 2,
                '{timezone["iana"]}', '{timezone["tzfSha256"]}', 2, 64, {revision}
            );
        """

    sql(database, reverse_capture(upgrade, 2) + "ROLLBACK;",
        expected_error="requires a new upgrade identity")
    sql(database, reverse_capture(alternate, 1) + "ROLLBACK;",
        expected_error="requires the current preparation revision")
    resumed = sql(database, reverse_capture(alternate, 2) + "ROLLBACK;").splitlines()
    assert resumed[-2] == "3|t"
    sql(database, reverse_capture(alternate, 2) + read_receipt + "ROLLBACK;",
        expected_error="stale for the current gate")
    assert replayed == json.loads(sql(database, read_receipt))



def main():
    database = f"calendar_tz_scope_{uuid4().hex}"
    sql("postgres", f'CREATE DATABASE "{database}";')
    try:
        definition = sorted((SERVER / "migrations").glob("*/definition.sql"))[-1]
        for path in (definition, BASELINE, PREPARATION, CALENDAR_SCAN, ABORT, FINAL_GUARDS, FINAL_RECEIPT, FINAL_CLEANUP, COMMITTED_IDENTITY):
            sql(database, path.read_text(encoding="utf-8"))
        verify(database)
    finally:
        sql("postgres", f'DROP DATABASE "{database}";')
    print("PASS: timezone scope capture resumes, serializes and detects changed inventory.")


if __name__ == "__main__":
    main()

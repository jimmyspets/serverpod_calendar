"""Verify resumable scope capture on a disposable migrated PostgreSQL database."""

from concurrent.futures import ThreadPoolExecutor
import json
import subprocess
from time import monotonic, sleep
from uuid import uuid4

from timezone_activation_smoke import BASELINE, PSQL, ROOT, SERVER, sql


PREPARATION = BASELINE.with_name("timezone_scope_preparation_v1.sql")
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

    sql(database, page(), expected_error="matching closed activation gate")
    sql(database, f"UPDATE {ACTIVATION} SET mode = 'maintenance';")
    sql(database, page(generation=2), expected_error="matching closed activation gate")
    sql(database, page(page_size=65), expected_error="Invalid timezone scope-capture")

    sql(database, f"BEGIN; {page()} ROLLBACK;")
    assert sql(database, f"SELECT count(*) FROM {INVENTORY};") == "0"
    assert sql(database, f'SELECT "pendingUpgradeId" IS NULL FROM {ACTIVATION};') == "t"
    assert sql(database, page()) == "0|t"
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
    assert sql(database, f"SELECT scope_id, captured_revision FROM {INVENTORY} ORDER BY scope_id;") == (
        "10|7\n20|8\n30|9"
    )

    sql(database, f"UPDATE {SCOPES} SET revision = 10 WHERE id = 10;")
    sql(database, page(), expected_error="captured timezone scope inventory changed")
    sql(database, f"UPDATE {SCOPES} SET revision = 7 WHERE id = 10;")
    sql(database, f"""INSERT INTO {SCOPES} (id, "scopeKey", revision)
        VALUES (15, 'synthetic-backfilled', 1);""")
    sql(database, page(), expected_error="captured timezone scope inventory changed")
    sql(database, f"DELETE FROM {SCOPES} WHERE id = 15;")
    sql(database, f"""INSERT INTO {SCOPES} (id, "scopeKey", revision)
        SELECT id, 'synthetic-over-limit-' || id, 1 FROM generate_series(100, 353) AS id;""")
    sql(database, page(), expected_error="exceeded the scope limit")
    assert sql(database, f"SELECT count(*) FROM {INVENTORY};") == "3"
    assert sql(database, f"""SELECT mode, generation,
        "activeArtifactDigest" = '{timezone["tzfSha256"]}' FROM {ACTIVATION};""") == (
        "maintenance|1|t"
    )


def main():
    database = f"calendar_tz_scope_{uuid4().hex}"
    sql("postgres", f'CREATE DATABASE "{database}";')
    try:
        definition = sorted((SERVER / "migrations").glob("*/definition.sql"))[-1]
        for path in (definition, BASELINE, PREPARATION):
            sql(database, path.read_text(encoding="utf-8"))
        verify(database)
    finally:
        sql("postgres", f'DROP DATABASE "{database}";')
    print("PASS: timezone scope capture resumes, serializes and detects changed inventory.")


if __name__ == "__main__":
    main()

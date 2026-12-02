"""Verify the host-owned timezone baseline in disposable PostgreSQL databases."""

import base64
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
from time import monotonic, sleep
from uuid import uuid4


ROOT = Path(__file__).resolve().parent.parent
SERVER = ROOT / "example/calendar_example/calendar_example_server"
BASELINE = (
    ROOT / "packages/serverpod_calendar/serverpod_calendar_server/sql"
    / "timezone_activation_baseline_2026e.sql"
)
TABLE = "public.serverpod_calendar_timezone_activation"
PSQL = [
    "docker", "compose", "--env-file", str(ROOT / ".local/compose.env"),
    "-f", str(SERVER / "docker-compose.yaml"), "exec", "-T", "postgres_test",
    "psql", "-X", "-U", "postgres", "-At", "--set", "ON_ERROR_STOP=1",
]


def sql(database, statement, *, expected_error=None):
    result = subprocess.run(
        [*PSQL, "-d", database], input=statement, text=True, encoding="utf-8",
        capture_output=True, cwd=ROOT, timeout=120,
    )
    if expected_error is not None:
        if result.returncode == 0 or expected_error not in result.stderr:
            raise RuntimeError(f"Expected {expected_error}: {result.stderr}")
    elif result.returncode:
        raise RuntimeError(result.stderr)
    return result.stdout.strip()


def verify(database, expected):
    identity = f"""
        SELECT "activeIanaRelease", "activeArtifactDigest",
               "activeCalculationProfile", generation, mode,
               "pendingUpgradeId" IS NULL, "updatedAt" IS NOT NULL
        FROM {TABLE} ORDER BY id;
    """
    assert sql(database, identity) == expected
    sql(database, f'UPDATE {TABLE} SET id = 2;', expected_error="check constraint")
    sql(
        database, f'INSERT INTO {TABLE} SELECT * FROM {TABLE};',
        expected_error="duplicate key",
    )
    sql(
        database, f'UPDATE {TABLE} SET generation = 0;',
        expected_error="check constraint",
    )
    sql(
        database, f"""UPDATE {TABLE} SET mode = 'maintenance',
            "candidateIanaRelease" = '2026e';""",
        expected_error="check constraint",
    )
    sql(database, f"""
        BEGIN;
        UPDATE {TABLE}
        SET mode = 'maintenance',
            "pendingUpgradeId" = '00000000-0000-4000-8000-000000000001',
            "candidateIanaRelease" = '2026e',
            "candidateArtifactDigest" = "activeArtifactDigest",
            "candidateCalculationProfile" = "activeCalculationProfile";
        ROLLBACK;
    """)
    sql(database, BASELINE.read_text(encoding="utf-8"), expected_error="already exists")
    assert sql(database, identity) == expected


def verify_lock_order(database):
    with subprocess.Popen(
        [*PSQL, "-d", database], stdin=subprocess.PIPE, stdout=subprocess.DEVNULL,
        stderr=subprocess.PIPE, text=True, encoding="utf-8", cwd=ROOT,
    ) as reader:
        reader.stdin.write(
            "SET application_name = 'calendar_tz_gate_smoke';\n"
            f"BEGIN;\nSELECT id FROM {TABLE} WHERE id = 1 FOR SHARE;\n"
        )
        reader.stdin.flush()
        try:
            deadline = monotonic() + 10
            while sql(database, """
                SELECT count(*) FROM pg_stat_activity WHERE datname = current_database()
                AND application_name = 'calendar_tz_gate_smoke'
                AND state = 'idle in transaction';
            """) != "1":
                if monotonic() >= deadline:
                    raise RuntimeError("The test reader did not acquire the activation lock.")
                sleep(0.1)
            sql(
                database, f"SELECT id FROM {TABLE} WHERE id = 1 FOR UPDATE NOWAIT;",
                expected_error="could not obtain lock",
            )
        finally:
            _, errors = reader.communicate("ROLLBACK;\n", timeout=10)
            if reader.returncode:
                raise RuntimeError(errors)
    assert sql(database, f"SELECT id FROM {TABLE} WHERE id = 1 FOR UPDATE NOWAIT;") == "1"


def main():
    timezone = json.loads((ROOT / "toolchain.json").read_text(encoding="utf-8"))["timezone"]
    generated = (
        ROOT / "packages/serverpod_calendar_core/lib/src/bounded_timezone_data.dart"
    ).read_text(encoding="utf-8")
    _, artifact = generated.split("const boundedTimezoneData =", maxsplit=1)
    encoded = "".join(re.findall(r"'([A-Za-z0-9+/=]+)'", artifact))
    digest = hashlib.sha256(base64.b64decode(encoded, validate=True)).hexdigest()
    assert digest == timezone["tzfSha256"]
    expected = "|".join(str(timezone[key]) for key in ("iana", "tzfSha256", "profile"))
    expected += "|1|active|t|t"
    definitions = sorted((SERVER / "migrations").glob("*/definition.sql"))
    for populated in (False, True):
        database = f"calendar_tz_gate_{uuid4().hex}"
        sql("postgres", f'CREATE DATABASE "{database}";')
        try:
            if populated:
                sql(database, definitions[-1].read_text(encoding="utf-8"))
                sql(database, """
                    INSERT INTO public.serverpod_calendar_scope ("scopeKey", revision)
                    VALUES ('synthetic-timezone-baseline', 7);
                """)
            sql(database, BASELINE.read_text(encoding="utf-8"))
            verify(database, expected)
            if populated:
                verify_lock_order(database)
                assert sql(database, """
                    SELECT revision FROM public.serverpod_calendar_scope
                    WHERE "scopeKey" = 'synthetic-timezone-baseline';
                """) == "7"
        finally:
            sql("postgres", f'DROP DATABASE "{database}";')
    print("PASS: fresh and populated timezone baselines enforce singleton and identity.")


if __name__ == "__main__":
    if len(sys.argv) == 1:
        main()
    else:
        if sys.argv[1:] not in (["active"], ["maintenance"]):
            raise ValueError("Expected active or maintenance")
        database = os.environ.get("SERVERPOD_DATABASE_NAME", "")
        if not re.fullmatch(r"calendar_example_test_tz_gate_[a-z0-9_]{1,24}", database):
            raise ValueError("Expected a dedicated timezone gate test database")
        mode = sys.argv[1]
        result = sql(database, f"""
            UPDATE {TABLE} SET mode = '{mode}' WHERE id = 1 RETURNING mode;
        """)
        if result.splitlines()[:1] != [mode]:
            raise RuntimeError("The activation row was not found.")

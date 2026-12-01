"""Test-only revocation fixture for the synthetic Compose test service."""
import os
import re
import sys
from uuid import UUID
from metadata_upgrade_smoke import sql

if __name__ == "__main__":
    user_id = str(UUID(sys.argv[1]))
    if sys.argv[2] not in ("block", "unblock"):
        raise ValueError("Expected bounded fixture action")
    database = os.environ.get("SERVERPOD_DATABASE_NAME", "calendar_example_test")
    if not re.fullmatch(r"calendar_example_test(?:_[a-z0-9_]{1,41})?", database):
        raise ValueError("Expected a synthetic calendar test database")
    blocked = "TRUE" if sys.argv[2] == "block" else "FALSE"
    sql(database, f"""
DO $fixture$
BEGIN
 UPDATE serverpod_auth_core_user SET blocked={blocked} WHERE id='{user_id}'::uuid;
 IF NOT FOUND THEN RAISE EXCEPTION 'Synthetic fixture user missing'; END IF;
END;
$fixture$;
""")

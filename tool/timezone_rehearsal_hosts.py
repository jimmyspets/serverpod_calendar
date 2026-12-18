"""Exercise real distinct Serverpod builds against synthetic activation gate states."""

import argparse
from hashlib import sha256
import json
import os
from pathlib import Path
import shutil
import subprocess
import time
from uuid import UUID, uuid4

from timezone_activation_smoke import BASELINE, sql
from timezone_rehearsal_builds import OUTPUT, ROOT
from timezone_task_rule_inventory_smoke import install_activation_sql


SERVER = ROOT / "example" / "calendar_example" / "calendar_example_server"
CLIENT = ROOT / "tool" / "timezone_rehearsal_host_admission.dart"
TZ_COMPARE = ROOT / "packages/serverpod_calendar_core/tool/compare_timezone_artifacts.dart"
PROOF_CLI = ROOT / "packages/serverpod_calendar/serverpod_calendar_server/tool/timezone_event_geometry_preflight.dart"
OLD_PORT = int(os.environ.get("CALENDAR_TIMEZONE_REHEARSAL_OLD_PORT", "18180"))
CANDIDATE_PORT = int(os.environ.get("CALENDAR_TIMEZONE_REHEARSAL_CANDIDATE_PORT", "18280"))


def bundle(label):
    suffix = ".exe" if os.name == "nt" else ""
    return OUTPUT / label / "host" / "bundle" / "bin" / f"main{suffix}"


def build_native_host(dart, label):
    directory = OUTPUT / label
    package_config = directory / "package_config.json"
    build_output = (directory / "host").resolve()
    if not build_output.is_relative_to(OUTPUT) or build_output == OUTPUT:
        raise RuntimeError("The host build output must stay inside the rehearsal directory.")
    if not package_config.is_file():
        raise RuntimeError("Run tool/timezone_rehearsal_builds.py before building the rehearsal hosts.")
    shutil.copyfile(ROOT / ".dart_tool" / "package_graph.json", directory / "package_graph.json")
    shutil.copyfile(
        ROOT / "packages" / "serverpod_calendar_core" / "pubspec.yaml",
        directory / "serverpod_calendar_core" / "pubspec.yaml",
    )
    subprocess.run(
        [dart, "build", "cli", f"--packages={package_config}", "--target=bin/main.dart",
         f"--output={build_output}"],
        cwd=SERVER, check=True, timeout=300,
    )


def configure_runtime(database):
    runtime = OUTPUT / database
    runtime.mkdir()
    for name in ("config", "migrations", "web"):
        if (SERVER / name).is_dir():
            shutil.copytree(SERVER / name, runtime / name)
    test_config = runtime / "config" / "test.yaml"
    contents = test_config.read_text(encoding="utf-8")
    original = "name: calendar_example_test"
    if contents.count(original) != 1:
        raise RuntimeError("The synthetic database setting could not be isolated.")
    test_config.write_text(contents.replace(original, f"name: {database}"), encoding="utf-8")
    return runtime


def set_gate(database, label, generation, mode):
    manifest = json.loads((OUTPUT / label / "toolchain.json").read_text(encoding="utf-8"))["timezone"]
    if label not in ("old", "candidate") or mode not in ("active", "maintenance"):
        raise ValueError("Invalid synthetic gate transition.")
    if not manifest["iana"].isascii() or not manifest["iana"].isalnum() or len(manifest["iana"]) != 5:
        raise ValueError("Invalid synthetic release.")
    digest = manifest["tzfSha256"]
    if len(digest) != 64 or any(char not in "0123456789abcdef" for char in digest):
        raise ValueError("Invalid synthetic digest.")
    sql(database, f"""
        UPDATE public.serverpod_calendar_timezone_activation
        SET "activeIanaRelease" = '{manifest["iana"]}', "activeArtifactDigest" = '{digest}',
            generation = {generation}, mode = '{mode}' WHERE id = 1;
    """)


def stop(host):
    if host.poll() is not None:
        return
    host.terminate()
    try:
        host.wait(timeout=20)
    except subprocess.TimeoutExpired:
        host.kill()
        host.wait(timeout=20)


def file_report(dart, command, arguments, input_path, page):
    input_path.write_text(json.dumps(page), encoding="utf-8")
    return json.loads(subprocess.check_output(
        [dart, *command, *map(str, arguments), str(input_path)], cwd=ROOT, text=True, timeout=120
    ))


def withdrawal_evidence(dart, database, runtime, artifact_paths, proof_kernel, setup, publication, historical):
    delivery, delivery_key = sql(database, f"""
        SELECT id, "deliveryKey" FROM public.serverpod_calendar_scheduling_delivery
        WHERE "publicationId" = '{publication}' AND state = 'pending'
            AND "attemptCount" = 0 AND "leaseFence" = 0 AND "terminalAt" IS NULL;
    """).split("|")
    delivery, delivery_key = str(UUID(delivery)), str(UUID(delivery_key))
    spool = (runtime / "../../../.local/scheduling-mail").resolve()
    if any(spool.glob(f"{delivery_key}-*.json")):
        raise RuntimeError("The supposedly unattempted synthetic delivery reached the transport.")
    args = f"{setup}, '{delivery}'"
    page = json.loads(sql(database,
        f"SELECT public.serverpod_calendar_read_timezone_organizer_wire({args});"))
    report = file_report(
        dart, [str(proof_kernel), "--organizer-wire"], artifact_paths, runtime / "withdrawal-proof.json", page,
    )
    if report["outcome"] != "wireChanged":
        raise RuntimeError("The queued organizer wire proof did not positively change.")
    assert sql(database, f"""
        SELECT public.serverpod_calendar_record_timezone_organizer_wire({args}, $wire${json.dumps(report)}$wire$);
    """) == "1"
    # This disposable host uses the real synthetic transport. The ledger and
    # spool checks establish the fixture no-handoff evidence. The test owner
    # attests the exact captured input while the gate is closed.
    audit = sha256(f"synthetic-no-handoff:{delivery_key}".encode()).hexdigest()
    proof = json.loads(sql(database, f"""
        SELECT public.serverpod_calendar_read_timezone_organizer_withdrawal({args}, '{audit}');
    """))
    authority = sha256(f"synthetic-coordinated-withdrawal:{proof['inputDigest']}".encode()).hexdigest()
    assert sql(database, f"""
        SELECT public.serverpod_calendar_stage_timezone_organizer_withdrawal(
            {args}, '{proof['inputDigest']}', '{authority}', '{audit}');
    """) == "1"
    approval = {"authorityDigest": authority, "withdrawalAuditDigest": audit}
    if historical:
        captured = json.loads(sql(database,
            f"SELECT public.serverpod_calendar_read_timezone_organizer_checkpoint({args});"))
        checkpoint = file_report(
            dart, [str(proof_kernel), "--organizer-historical-checkpoint"], artifact_paths,
            runtime / "historical-checkpoint-proof.json", captured,
        )
        if checkpoint["outcome"] != "historicalCheckpointValid" or checkpoint["historical"]["replaceable"] is not True:
            raise RuntimeError("The old build could not verify the exact historical checkpoint.")
        approval["historicalCheckpoint"] = checkpoint
    return {delivery: approval}


def terminal_history_evidence(dart, database, runtime, artifact_paths, proof_kernel, scope, setup, publication):
    delivery = str(UUID(sql(database, f"""
        SELECT id FROM public.serverpod_calendar_scheduling_delivery
        WHERE "publicationId" = '{publication}' AND state = 'accepted' AND "terminalAt" IS NOT NULL;
    """)))
    page = json.loads(sql(database, f"""
        SELECT public.serverpod_calendar_read_timezone_terminal_organizer_checkpoint({setup}, '{delivery}');
    """))
    current = file_report(
        dart, [str(proof_kernel), "--organizer-historical-checkpoint"], artifact_paths,
        runtime / "terminal-checkpoint-proof.json", page,
    )
    candidate = file_report(
        dart, [str(runtime / "active-data-proof-old.dill"), "--organizer-checkpoint-candidate"],
        artifact_paths, runtime / "terminal-checkpoint-proof.json", page,
    )
    if current["outcome"] != "historicalCheckpointValid" or candidate["outcome"] != "blocked":
        raise RuntimeError("The exact terminal publication must validate on the current build and block on the candidate.")
    return {delivery: {"scopeId": scope, "historicalCheckpoint": current, "candidateCheckpoint": candidate}}


def verify_withdrawn_delivery(database, runtime, publication):
    result = sql(database, f"""
        SELECT delivery."deliveryKey", delivery.state, delivery."attemptCount", delivery."leaseFence", publication.outcome,
            audit.delivery_id IS NOT NULL
        FROM public.serverpod_calendar_scheduling_publication AS publication
        JOIN public.serverpod_calendar_scheduling_delivery AS delivery ON delivery."publicationId" = publication.id
        LEFT JOIN public.serverpod_calendar_timezone_organizer_withdrawal_audit AS audit ON audit.delivery_id = delivery.id
        WHERE publication.id = '{publication}' AND NOT EXISTS (
            SELECT FROM public.serverpod_calendar_scheduling_attempt WHERE "deliveryId" = delivery.id
        );
    """).split("|")
    if len(result) != 6 or result[1:] != ["superseded", "0", "0", "notAccepted", "t"]:
        raise RuntimeError("Withdrawal did not preserve the exact terminal delivery and empty attempt history.")
    spool = (runtime / "../../../.local/scheduling-mail").resolve()
    if any(spool.glob(f"{UUID(result[0])}-*.json")):
        raise RuntimeError("The withdrawn synthetic packet reached the transport.")


def activate_and_reopen(dart, database, current_label, candidate_label, generation, check, runtime, fixture=None, followups=None, allow_calendars=False, reopen_probe=None):
    artifact_paths = [
        OUTPUT / label / file
        for label in (current_label, candidate_label)
        for file in ("bounded.tzf", "toolchain.json")
    ]
    upgrade = str(uuid4())
    current = json.loads(subprocess.check_output(
        [dart, str(OUTPUT / current_label / "compiled_timezone_identity.dill")], cwd=ROOT, text=True, timeout=30
    ))
    candidate = json.loads(subprocess.check_output(
        [dart, str(OUTPUT / candidate_label / "compiled_timezone_identity.dill")], cwd=ROOT, text=True, timeout=30
    ))
    manifest = json.loads((OUTPUT / current_label / "toolchain.json").read_text(encoding="utf-8"))["timezone"]
    calendars = json.loads(sql(database, """
        SELECT coalesce(jsonb_agg(jsonb_build_object(
            'scopeId', scope.id, 'calendarId', identity.id, 'zone', data."availabilityZoneId"
        )), '[]'::jsonb)
        FROM public.serverpod_calendar_identity AS identity
        JOIN public.serverpod_calendar_data AS data ON data."calendarId" = identity.id
        JOIN public.serverpod_calendar_scope AS scope ON scope."scopeKey" = identity."scopeKey"
        WHERE identity."deletedAt" IS NULL;
    """))
    if fixture is None and calendars and not allow_calendars:
        raise RuntimeError("Unexpected active calendar in the empty-scope rehearsal.")
    publication = None
    if fixture is not None:
        expected = json.loads(fixture.read_text(encoding="utf-8"))
        if [calendar["calendarId"] for calendar in calendars] != [expected["calendarId"]]:
            raise RuntimeError("The retained calendar fixture was not captured exactly.")
        if expected["publicationId"] is not None:
            publication = str(UUID(expected["publicationId"]))
    sql(database, """
        UPDATE public.serverpod_calendar_timezone_activation SET mode = 'maintenance' WHERE id = 1;
    """)
    check("closed")
    args = (f"'{upgrade}', {generation}, {generation}, '{current['iana']}', '{current['sha256']}', "
            f"{current['profile']}, '{candidate['iana']}', '{candidate['sha256']}', {candidate['profile']}")
    capture = f"""
        SELECT * FROM public.serverpod_calendar_capture_timezone_scopes(
            '{upgrade}', {generation}, '{current['iana']}', '{current['sha256']}', {current['profile']},
            '{candidate['iana']}', '{candidate['sha256']}', {candidate['profile']}, 64, {generation});
    """
    assert sql(database, capture).endswith("|t")
    report = {"current": {key: current[key] for key in ("iana", "sha256")},
              "candidate": {key: candidate[key] for key in ("iana", "sha256")},
              "profile": current["profile"], "utcPadding": manifest["utcPadding"], "availabilityZoneImpact": {}}
    proof_kernel = runtime / f"active-data-proof-{current_label}.dill"
    if calendars:
        zone_report = file_report(
            dart, ["run", str(TZ_COMPARE)], artifact_paths, runtime / "zone-input.json",
            sorted({row["zone"] for row in calendars}),
        )
        report["availabilityZoneImpact"] = zone_report["availabilityZoneImpact"]
        if not proof_kernel.is_file():
            packages = [f"--packages={OUTPUT / current_label / 'package_config.json'}"] if publication or allow_calendars else []
            subprocess.run([dart, "compile", "kernel", *packages, str(PROOF_CLI), "-o", str(proof_kernel)],
                           cwd=ROOT, check=True, timeout=180)

    def complete(statement):
        for _ in range(128):
            if sql(database, statement).endswith("|t"):
                return
        raise RuntimeError("The rehearsal inventory did not finish.")

    scope_ids = sql(database, """
        SELECT id FROM public.serverpod_calendar_scope ORDER BY id;
    """).splitlines()
    approvals = {}
    for scope in map(int, scope_ids):
        setup = f"'{upgrade}', {generation}, {scope}"
        complete(f"""
            SELECT * FROM public.serverpod_calendar_scan_timezone_calendars({setup}, $report${json.dumps(report)}$report$);
        """)
        complete(f"SELECT * FROM public.serverpod_calendar_capture_timezone_events({setup});")
        for family in ("task", "availability"):
            complete(f"SELECT * FROM public.serverpod_calendar_capture_timezone_sources({setup}, '{family}');")
        expected_pending = publication is not None and generation == 1 and scope == calendars[0]["scopeId"]
        pending_followups = followups.pending_count(scope) if followups is not None else 0
        expected_inventory = f"t|{int(expected_pending) + pending_followups}"
        assert sql(database, f"""
            SELECT bool_and(captured.scan_complete), sum(captured.review_required)
            FROM unnest(public.serverpod_calendar_timezone_delivery_families()) AS family(name)
            CROSS JOIN LATERAL public.serverpod_calendar_capture_timezone_delivery_inventory(
                {setup}, family.name, 0
            ) AS captured;
        """) == expected_inventory
        if publication is not None and scope == calendars[0]["scopeId"]:
            page = json.loads(sql(database, f"""
                SELECT public.serverpod_calendar_read_timezone_geometry_inputs({setup}, 'zoned');
            """))
            if [entry["eventId"] for entry in page["items"]] != [expected["eventId"]]:
                raise RuntimeError("The queued organizer fixture did not capture its exact event.")
            geometry = file_report(
                dart, [str(proof_kernel)], artifact_paths, runtime / "queued-event-proof.json", page,
            )
            assert sql(database, f"""
                SELECT public.serverpod_calendar_record_timezone_geometry_results(
                    {setup}, 'zoned', NULL, 64, $geometry${json.dumps(geometry)}$geometry$);
            """) == "1"
        if allow_calendars:
            after = "NULL"
            while True:
                page = json.loads(sql(database, f"""
                    SELECT public.serverpod_calendar_read_timezone_event_originals({setup}, {after}, true, true);
                """))
                if page["items"]:
                    horizon = file_report(
                        dart, [str(proof_kernel), "--event-horizon"], artifact_paths,
                        runtime / "work-event-proof.json", page,
                    )
                    assert sql(database, f"""
                        SELECT public.serverpod_calendar_record_timezone_recurring_event_horizon(
                            {setup}, {after}, $horizon${json.dumps(horizon)}$horizon$);
                    """) == "1"
                if page["nextAfter"] is None:
                    break
                after = f"'{UUID(page['nextAfter'])}'"
        if expected_pending:
            approvals["organizer"] = withdrawal_evidence(
                dart, database, runtime, artifact_paths, proof_kernel, setup, publication, expected.get("historical", False),
            )
        elif publication is not None and scope == calendars[0]["scopeId"] and expected.get("historical", False):
            replacement = str(UUID(expected["replacementPublicationId"]))
            approvals["terminalOrganizerHistory"] = terminal_history_evidence(
                dart, database, runtime, artifact_paths, proof_kernel, scope, setup, replacement,
            )

    for calendar in calendars:
        member = f"'{upgrade}', {generation}, {calendar['scopeId']}, '{calendar['calendarId']}'"
        page = json.loads(sql(database,
            f"SELECT public.serverpod_calendar_read_timezone_combined_coverage({member});"))
        coverage = file_report(
            dart, [str(proof_kernel), "--calendar-coverage"], artifact_paths, runtime / "proof-input.json", page,
        )
        overlap = file_report(
            dart, [str(proof_kernel), "--calendar-booking-overlaps"], artifact_paths,
            runtime / "proof-input.json", page["bookings"],
        )
        if coverage["outcome"] != "unchanged" or coverage["changedBookingEvents"] or overlap["outcome"] != "unchanged":
            raise RuntimeError("The supported retained UTC fixture unexpectedly changed its booking projection.")
        assert sql(database, f"""
            SELECT public.serverpod_calendar_record_timezone_combined_coverage({member},
                $coverage${json.dumps(coverage)}$coverage$);
        """) == "1"
        assert sql(database, f"""
            SELECT public.serverpod_calendar_record_timezone_booking_overlap({member},
                $overlap${json.dumps(overlap)}$overlap$);
        """) == "1"

    activate = f"""
        SELECT public.serverpod_calendar_activate_timezone_upgrade('{upgrade}', {generation}, {generation},
            $current${json.dumps(current)}$current$, $candidate${json.dumps(candidate)}$candidate$, $approvals${json.dumps(approvals)}$approvals$);
    """
    if publication and generation == 1 and expected.get("historical", False):
        bad = json.loads(json.dumps(approvals))
        proof = next(iter(bad["organizer"].values()))["historicalCheckpoint"]
        proof["checkpointInputDigest"] = "0" * 64
        sql(database, activate.replace(json.dumps(approvals), json.dumps(bad)),
            expected_error="Historical organizer checkpoint does not match the retained source")
        assert sql(database, f"""
            SELECT outcome FROM public.serverpod_calendar_scheduling_publication WHERE id = '{publication}';
        """) == "pending"
    if "terminalOrganizerHistory" in approvals:
        bad = json.loads(json.dumps(approvals))
        next(iter(bad["terminalOrganizerHistory"].values()))["candidateCheckpoint"]["validatedArtifact"] = "current"
        sql(database, activate.replace(json.dumps(approvals), json.dumps(bad)),
            expected_error="Terminal organizer history requires matching old and candidate proof reports")
    if followups is None:
        receipt = json.loads(sql(database, activate))
        assert json.loads(sql(database, activate)) == receipt
    else:
        receipt = followups.activate(upgrade, generation, current, candidate)
    if reopen_probe is not None:
        reopen_probe(upgrade, generation, current, receipt)
    assert receipt["newGeneration"] == generation + 1 and receipt["scopeCount"] == len(scope_ids)
    if publication is not None:
        verify_withdrawn_delivery(database, runtime, publication)
        expected["withdrawn"] = True
        if "terminalOrganizerHistory" in approvals:
            expected["terminalHistorical"] = True
        fixture.write_text(json.dumps(expected), encoding="utf-8")
    check("closed")
    cleanup = f"SELECT * FROM public.serverpod_calendar_cleanup_timezone_activation({args}, 64);"
    for _ in range(128):
        if sql(database, cleanup).endswith("|t"):
            break
    else:
        raise RuntimeError("The disposable timezone scope cleanup did not finish.")
    # These are synthetic owner attestations. The probe combines the exact
    # compiled candidate identity, the receipt, and both live hosts denying
    # ordinary access while admission is closed.
    plan_digest = sha256(json.dumps(receipt, sort_keys=True).encode()).hexdigest()
    rehearsal_digest = sha256(f"closed:{candidate['sha256']}:{plan_digest}".encode()).hexdigest()
    reopen = f"""
        SELECT public.serverpod_calendar_reopen_timezone_upgrade({args},
            $receipt${json.dumps(receipt)}$receipt$, '{plan_digest}', '{rehearsal_digest}');
    """
    assert json.loads(sql(database, reopen)) == receipt
    assert json.loads(sql(database, reopen)) == receipt


def verify_admission(dart, runtime, database, atomic=False, active_data=False, withdrawal=False, historical=False):
    hosts = []

    def start(label, generation, port, apply_migrations=False):
        log = runtime / f"{label}-{generation}.log"
        env = dict(os.environ, CALENDAR_EXAMPLE_SEED_DEMO="true",
                   CALENDAR_EXAMPLE_TIMEZONE_ACTIVATION_GENERATION=str(generation),
                   SERVERPOD_API_SERVER_PORT=str(port), SERVERPOD_INSIGHTS_SERVER_PORT=str(port + 1),
                   SERVERPOD_WEB_SERVER_PORT=str(port + 2))
        if withdrawal:
            env["SERVERPOD_FUTURE_CALL_EXECUTION_ENABLED"] = "false"
        args = [str(bundle(label)), "--mode=test", f"--server-id=tz-{label}"]
        if apply_migrations:
            args.append("--apply-migrations")
        with log.open("w", encoding="utf-8") as stream:
            host = subprocess.Popen(args, cwd=runtime, env=env, stdout=stream, stderr=subprocess.STDOUT)
        hosts.append(host)
        deadline = time.monotonic() + 120
        while time.monotonic() < deadline and host.poll() is None:
            if "Synthetic demo accounts are ready" in log.read_text(encoding="utf-8", errors="replace"):
                return host
            time.sleep(0.5)
        raise RuntimeError(f"Synthetic host {label} did not start. See {log}.")

    def check(phase):
        options = ["--leave-empty"] if atomic else []
        env = dict(os.environ)
        env.pop("CALENDAR_TIMEZONE_REHEARSAL_ACTIVE_FIXTURE", None)
        env.pop("CALENDAR_TIMEZONE_REHEARSAL_WITHDRAWAL", None)
        env.pop("CALENDAR_TIMEZONE_REHEARSAL_HISTORICAL", None)
        if historical:
            env["CALENDAR_TIMEZONE_REHEARSAL_HISTORICAL"] = "true"
        if withdrawal:
            env["CALENDAR_TIMEZONE_REHEARSAL_WITHDRAWAL"] = "true"
        if active_data:
            env["CALENDAR_TIMEZONE_REHEARSAL_ACTIVE_FIXTURE"] = str(runtime / "active-fixture.json")
        subprocess.run([dart, "run", str(CLIENT), phase, *options], cwd=ROOT, env=env, check=True, timeout=90)

    try:
        sql(database, BASELINE.read_text(encoding="utf-8"))
        set_gate(database, "old", 1, "active")
        old = start("old", 1, OLD_PORT, apply_migrations=True)
        start("candidate", 2, CANDIDATE_PORT)
        if atomic:
            install_activation_sql(database, include_baseline=False)
        check("old")
        fixture = runtime / "active-fixture.json" if active_data else None
        if atomic:
            activate_and_reopen(dart, database, "old", "candidate", 1, check, runtime, fixture)
        else:
            set_gate(database, "candidate", 2, "maintenance")
            check("closed")
            set_gate(database, "candidate", 2, "active")
        check("candidate")
        if withdrawal:
            evidence = json.loads(fixture.read_text(encoding="utf-8"))
            spool = (runtime / "../../../.local/scheduling-mail").resolve()
            control = UUID(evidence["controlDeliveryKey"])
            if len(list(spool.glob(f"{control}-*.json"))) != 1:
                raise RuntimeError("The candidate transport must record exactly one control submission.")
            verify_withdrawn_delivery(database, runtime, str(UUID(evidence["publicationId"])))
            if historical:
                old_publication = UUID(evidence["publicationId"])
                replaced = UUID(evidence["replacementPublicationId"])
                assert sql(database, f"""
                    SELECT replacement.sequence > previous.sequence AND replacement.stamp > previous.stamp
                        AND replacement."payloadDigest" <> previous."payloadDigest"
                        AND replacement.recipients::jsonb = previous.recipients::jsonb
                        AND replacement."meetingId" = previous."meetingId"
                        AND previous."payloadDigest" = history.evidence->>'payloadDigest'
                        AND encode(sha256(convert_to(previous.payload, 'UTF8')), 'hex') = previous."payloadDigest"
                        AND replacement.generation = previous.generation + 1
                    FROM public.serverpod_calendar_scheduling_publication AS previous
                    JOIN public.serverpod_calendar_timezone_organizer_history AS history
                        ON history.publication_id = previous.id
                    JOIN public.serverpod_calendar_scheduling_publication AS replacement
                        ON replacement.id = '{replaced}'
                    WHERE previous.id = '{old_publication}';
                """) == "t"
                print("PASS: authorized historical status, explicit newer publication and immutable old packet.", flush=True)
        if atomic:
            activate_and_reopen(dart, database, "candidate", "old", 2, check, runtime, fixture)
        else:
            set_gate(database, "old", 3, "maintenance")
            check("closed")
            set_gate(database, "old", 3, "active")
        check("closed")
        stop(old)
        start("old", 3, OLD_PORT)
        check("old")
        if withdrawal:
            publication = str(UUID(json.loads(fixture.read_text(encoding="utf-8"))["publicationId"]))
            verify_withdrawn_delivery(database, runtime, publication)
            if historical:
                evidence = json.loads(fixture.read_text(encoding="utf-8"))
                replacement = UUID(evidence["replacementPublicationId"])
                key = UUID(evidence["controlDeliveryKey"])
                spool = (runtime / "../../../.local/scheduling-mail").resolve()
                if len(list(spool.glob(f"{key}-*.json"))) != 1:
                    raise RuntimeError("Rollback replayed the already-accepted replacement.")
                assert sql(database, f"""
                    SELECT count(*) FROM public.serverpod_calendar_timezone_organizer_history
                    WHERE publication_id = '{replacement}' AND evidence->'terminalOriginal' = 'true'::jsonb;
                """) == "1"
                print("PASS: rollback restored terminal replacement status without another submission.", flush=True)
            print("PASS: organizer withdrawal remained terminal through candidate worker and rollback.", flush=True)
    finally:
        for host in reversed(hosts):
            stop(host)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reuse-bundles", action="store_true", help="Run using previously built rehearsal bundles.")
    parser.add_argument("--atomic", action="store_true", help="Run the real owner switch and reopen procedures.")
    parser.add_argument("--active-data", action="store_true", help="Keep a synthetic calendar and event through both switches.")
    parser.add_argument("--withdrawal", action="store_true", help="Publish and withdraw a zoned organizer fixture.")
    parser.add_argument("--historical", action="store_true", help="Verify historical status and explicit candidate replacement.")
    args = parser.parse_args()
    if args.historical and not args.withdrawal:
        parser.error("--historical requires --withdrawal.")
    if args.withdrawal and not args.active_data:
        parser.error("--withdrawal requires --active-data.")
    if args.active_data and not args.atomic:
        parser.error("--active-data requires --atomic")
    dart = shutil.which("dart")
    if dart is None:
        raise RuntimeError("The pinned Dart toolchain must be available on PATH.")
    if os.name == "nt" and Path(dart).suffix.lower() == ".exe":
        dart = str(Path(dart).with_suffix(".exe"))
    for label in ("old", "candidate"):
        if not args.reuse_bundles:
            build_native_host(dart, label)
        if not bundle(label).is_file():
            raise RuntimeError(f"The {label} rehearsal bundle is missing.")

    database = f"calendar_tz_host_{uuid4().hex}"
    runtime = configure_runtime(database)
    sql("postgres", f'CREATE DATABASE "{database}";')
    try:
        verify_admission(dart, runtime, database, atomic=args.atomic, active_data=args.active_data, withdrawal=args.withdrawal, historical=args.historical)
    finally:
        sql("postgres", f'DROP DATABASE "{database}";')


if __name__ == "__main__":
    main()

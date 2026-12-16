"""Run independent coordinated calendar artifact builds with real synthetic work."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import queue
import re
import shutil
import subprocess
import threading
from uuid import UUID, uuid4

from timezone_activation_smoke import BASELINE, sql
from timezone_rehearsal_builds import OUTPUT, ROOT, compile_identity
from timezone_rehearsal_hosts import activate_and_reopen, configure_runtime, set_gate
from timezone_task_rule_inventory_smoke import install_activation_sql


SOURCE = ROOT / "example/calendar_example/calendar_example_server/test/support/invitation_work_probe.dart"
FAMILIES = {
    "attendeeResponse": "serverpod_calendar_invitation_response",
    "attendeeSuffixResponse": "calendar_inv_suffix_response",
    "attendeeRefresh": "serverpod_calendar_attendee_refresh",
    "attendeeCounter": "serverpod_calendar_attendee_counter",
}
ATTEMPTS = {
    "attendeeResponse": ("serverpod_calendar_invitation_response_attempt", "responseId"),
    "attendeeSuffixResponse": ("calendar_inv_suffix_attempt", "responseId"),
    "attendeeRefresh": ("serverpod_calendar_attendee_refresh_attempt", "deliveryId"),
    "attendeeCounter": ("serverpod_calendar_attendee_counter_attempt", "deliveryId"),
}
ADDRESS = "mailto:organizer@example.invalid"
ROUTE = "verified-probe-route"
SYSTEM_CASE = str(uuid4())


def digest(data):
    value = json.dumps(data, sort_keys=True, separators=(",", ":")).encode()
    return hashlib.sha256(value).hexdigest()


def literal(value):
    return "'" + str(value).replace("'", "''") + "'"


def as_json(value):
    return literal(json.dumps(value)) + "::jsonb"


class Probe:
    def __init__(self, dart, kernel, runtime, generation, database, spool, marker):
        self.marker = marker
        self.log = runtime / f"{kernel.stem}-{generation}-{uuid4().hex[:8]}.log"
        self.process = subprocess.Popen(
            [dart, str(kernel), f"tz-work-{generation}"], cwd=runtime, text=True, encoding="utf-8",
            stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
            env=dict(os.environ,
                SERVERPOD_API_SERVER_PORT="0", SERVERPOD_INSIGHTS_SERVER_PORT="0", SERVERPOD_WEB_SERVER_PORT="0",
                SERVERPOD_DATABASE_NAME=database, SERVERPOD_FUTURE_CALL_EXECUTION_ENABLED="false",
                CALENDAR_TIMEZONE_WORK_GENERATION=str(generation), CALENDAR_TIMEZONE_WORK_DATABASE=database,
                CALENDAR_TIMEZONE_WORK_SPOOL=str(spool), CALENDAR_INVITATION_PROBE_RECURRING_RESPONSES="true"),
        )
        self.lines = queue.Queue()

        def read():
            with self.log.open("w", encoding="utf-8") as log:
                for line in self.process.stdout:
                    log.write(line)
                    log.flush()
                    self.lines.put(line.rstrip())
            self.lines.put(None)

        self.reader = threading.Thread(target=read, daemon=True)
        self.reader.start()
        try:
            self.wait(self.marker + "_READY")
        except Exception:
            self.close()
            raise

    def wait(self, marker):
        while True:
            try:
                line = self.lines.get(timeout=70)
            except queue.Empty as error:
                raise RuntimeError(f"Synthetic probe timed out waiting for {marker}. See {self.log}.") from error
            if line is None:
                raise RuntimeError(f"Synthetic probe exited before {marker}. See {self.log}.")
            if line.startswith(marker):
                suffix = line.removeprefix(marker).strip()
                return json.loads(suffix) if suffix else None

    def command(self, command, case_id=SYSTEM_CASE, *, pause=None, expected_error=None, idle_ok=False, **data):
        if pause is not None:
            data["pause"] = pause
        self.process.stdin.write(json.dumps({"command": command, "caseId": case_id, **data}) + "\n")
        self.process.stdin.flush()
        result = self.wait(self.marker + ("_PAUSED" if pause else "_RESULT"))
        if idle_ok and result in (True, {"error": "unavailable"}):
            return result
        if expected_error is not None:
            assert isinstance(result, dict) and expected_error in result.get("error", ""), result
            return result
        if isinstance(result, dict) and "error" in result:
            raise RuntimeError(f"Synthetic probe rejected {command}: {result['error']}. See {self.log}.")
        return result

    def close(self):
        if self.process.poll() is None:
            self.process.kill()
            self.process.wait(timeout=20)
        self.reader.join(timeout=10)


class WorkRehearsal:
    source = SOURCE
    marker = "INVITATION"
    worker_command = "response-work"
    families = FAMILIES
    attempts = ATTEMPTS
    allow_calendars = False

    def __init__(self, dart, runtime, database):
        self.dart = dart
        self.runtime = runtime
        self.database = database
        self.spool = runtime / "transport-evidence"
        self.spool.mkdir()
        self.probes = []
        self.work = []
        self.handoff_complete = False
        self.kernels = {}
        for label in ("old", "candidate"):
            kernel = runtime / f"{self.marker.lower()}-work-{label}.dill"
            subprocess.run(
                [dart, "compile", "kernel", f"--packages={OUTPUT / label / 'package_config.json'}",
                 str(self.source), "-o", str(kernel)], cwd=ROOT, timeout=180, check=True,
            )
            self.kernels[label] = kernel

    def start(self, label, generation):
        probe = Probe(self.dart, self.kernels[label], self.runtime, generation, self.database, self.spool, self.marker)
        self.probes.append(probe)
        return probe

    def query(self, statement, **options):
        return sql(self.database, statement, **options)

    def close(self):
        for probe in reversed(self.probes):
            probe.close()

    def queue(self, family, disposition, *, named=False, recurring=False):
        case_id = str(uuid4())
        scope = f"invitation-probe:{case_id}"
        policy = [(scope, purpose, ADDRESS, ROUTE) for purpose in FAMILIES]
        policy.append((scope, "invitation", "", ""))
        values = ",".join("(" + ",".join(map(literal, row)) + ")" for row in policy)
        self.query(f"""
            INSERT INTO public.calendar_timezone_rehearsal_policy (scope_key, purpose, address, route)
            VALUES {values};
        """)
        source = self.old.command("receive", case_id, key="synthetic", sequence=0, named=named, recurring=recurring)
        command = {
            "invitationId": source["entryId"], "expectedInvitationRevision": source["entryRevision"],
            "commandId": str(uuid4()),
        }
        if family == "attendeeResponse":
            command.update(sourceId=source["sourceId"], expectedResponseRevision=0, choice="accepted")
            self.old.command("response", case_id, request=command)
        elif family == "attendeeSuffixResponse":
            request = self.old.command("suffix-freeze", case_id, entryId=source["entryId"])
            self.old.command("suffix-send", case_id, request=request)
        elif family == "attendeeRefresh":
            self.old.command("attendee-refresh", case_id, request=command)
        elif family == "attendeeCounter":
            command["timing"] = {
                "kind": "utc", "start": {"year": 2030, "month": 1, "day": 1, "hour": 11},
                "duration": {"hours": 1},
            }
            self.old.command("attendee-counter", case_id, request=command)
        else:
            raise RuntimeError("Unknown synthetic scheduling family.")
        found = json.loads(self.query(f"""
            SELECT jsonb_build_object('delivery', delivery.id, 'scopeId', scope.id, 'payloadDigest', delivery."payloadDigest")
            FROM public.{self.families[family]} AS delivery
            JOIN public.serverpod_calendar_scope AS scope ON scope."scopeKey" = delivery."scopeKey"
            WHERE delivery."scopeKey" = {literal(scope)};
        """))
        found["delivery"] = str(UUID(found["delivery"]))
        work = dict(found, family=family, disposition=disposition, scope=scope, address=ADDRESS, route=ROUTE)
        self.work.append(work)
        return work

    def submissions(self, work):
        path = self.spool / f"{work['delivery']}.jsonl"
        return [json.loads(line) for line in path.read_text(encoding="utf-8").splitlines()] if path.exists() else []

    def interrupted(self, work, pause, **worker_options):
        event = self.old.command(self.worker_command, work["scope"].split(":")[-1], pause=pause, **worker_options)
        assert event["key"] == work["delivery"] and event["digest"] == work["payloadDigest"], event
        self.old.close()
        self.old = self.start("old", 1)
        if pause.endswith("after"):
            assert len(self.submissions(work)) == 1
        else:
            assert self.submissions(work) == []

    def pending_count(self, scope_id):
        return sum(item["scopeId"] == scope_id for item in self.work)

    def prepare(self):
        self.query("""
            CREATE TABLE public.calendar_timezone_rehearsal_policy (
                scope_key text NOT NULL, purpose text NOT NULL, address text NOT NULL, route text NOT NULL,
                allowed boolean NOT NULL DEFAULT true, revision integer NOT NULL DEFAULT 1,
                PRIMARY KEY (scope_key, purpose, address, route)
            );
        """)
        self.old = self.start("old", 1)
        self.candidate = self.start("candidate", 2)
    def setup(self):
        self.prepare()
        accepted = self.queue("attendeeCounter", "accepted")
        self.interrupted(accepted, "response-after")
        retry = self.queue("attendeeRefresh", "retry")
        self.interrupted(retry, "response-before")
        self.queue("attendeeResponse", "keep")
        self.queue("attendeeSuffixResponse", "keep", recurring=True)
        self.queue("attendeeRefresh", "changed", named=True)
        self.drain_claims(accepted, retry)

    def drain_claims(self, *work):
        for item in work:
            self.query(f"""
                UPDATE public.{self.families[item['family']]} SET "leaseUntil" = clock_timestamp() - interval '1 minute'
                WHERE id = {literal(item['delivery'])} AND state = 'claimed';
            """)

    def read(self, work, function, upgrade, generation, *, interrupted=False):
        args = f"{literal(upgrade)}, {generation}, {work['scopeId']}, {literal(work['family'])}, {literal(work['delivery'])}"
        if interrupted:
            args += ", true"
        return json.loads(self.query(f"SELECT public.{function}({args});"))

    def activate(self, upgrade, generation, current, candidate):
        context = dict(upgrade=upgrade, generation=generation, current=current, candidateArtifact=candidate)
        policy = self.work[0]
        revoke = (
            "UPDATE public.calendar_timezone_rehearsal_policy SET allowed = false "
            f"WHERE scope_key = {literal(policy['scope'])} AND purpose = {literal(policy['family'])};"
        )
        for work in self.work:
            disposition = work["disposition"]
            if disposition in {"accepted", "retry"}:
                packet = self.read(work, "serverpod_calendar_read_timezone_followup_transport_packet", upgrade, generation)
                report = {"disposition": disposition, "inputDigest": packet["inputDigest"]}
                if disposition == "accepted":
                    report.update(attemptId=packet["facts"]["attemptId"], receipt=digest(self.submissions(work)))
                else:
                    assert not self.submissions(work)
                    report["attempts"] = packet["facts"]["outcomes"]
                work["report"] = report
                work["inputDigest"] = packet["inputDigest"]
            if disposition != "accepted":
                source = self.read(work, "serverpod_calendar_read_timezone_scheduling_followup",
                                   upgrade, generation, interrupted=disposition == "retry")
                work["inputDigest"] = source["inputDigest"]
                candidate_authority = self.candidate.command("timezone-proof", work=work, candidate=True, **context)
                work["candidateAuthority"] = candidate_authority
                if disposition == "retry":
                    work["report"].update(sourceInputDigest=source["inputDigest"], candidateAuthorityDigest=candidate_authority)
            if disposition in {"accepted", "retry", "changed"}:
                work["audit"] = digest([work["delivery"], work["inputDigest"], work.get("report"), self.submissions(work)])

        for disposition, invalid, expected in (
            ("accepted", {"attemptId": SYSTEM_CASE}, "requires the exact submitted attempt"),
            ("retry", {"attempts": {}}, "requires definitive non-acceptance"),
        ):
            work = [
                dict(item, report={**item["report"], **invalid}) if item["disposition"] == disposition else item
                for item in self.work
            ]
            self.old.command("timezone-activate", work=work, expected_error=expected, **context)
            assert self.query("SELECT count(*) FROM public.serverpod_calendar_tz_followup_transport_audit;") == "0"

        before = self.old.command("timezone-activate", pause="timezone-before-commit", work=self.work, **context)
        assert before["phase"] == "before-commit"
        self.query("SET lock_timeout = '900ms'; " + revoke, expected_error="lock timeout")
        self.old.close()
        self.old = self.start("old", 1)
        assert self.query("""
            SELECT generation, mode, "pendingUpgradeId" IS NOT NULL FROM public.serverpod_calendar_timezone_activation;
        """) == "1|maintenance|t"
        assert self.query("SELECT count(*) FROM public.serverpod_calendar_tz_followup_transport_audit;") == "0"

        self.query(revoke)
        try:
            self.old.command("timezone-activate", work=self.work, **context)
        except RuntimeError as error:
            assert "rejected" in str(error), error
        else:
            raise AssertionError("Owner activated after current route revocation.")
        self.query(revoke.replace("allowed = false", "allowed = true, revision = revision + 1"))

        after = self.old.command("timezone-activate", pause="timezone-after-commit", work=self.work, **context)
        assert after["phase"] == "after-commit"
        self.old.close()
        self.old = self.start("old", 1)
        receipt = json.loads(self.query(f"""
            SELECT public.serverpod_calendar_activate_timezone_upgrade(
                {literal(upgrade)}, {generation}, {generation}, {as_json(current)}, {as_json(candidate)},
                {as_json(after['approvals'])});
        """))
        assert receipt == after["receipt"] and receipt["newGeneration"] == 2
        print("PASS: coordinated revocation blocks while authority is locked; pre-commit loss rolls back and committed receipt replays.",
              flush=True)
        return receipt

    def probe(self, upgrade, generation, current, receipt):
        if generation == 2:
            self.old.close()
            self.old = self.start("old", 3)
        receiver = self.candidate if generation == 1 else self.old
        probe = receiver.command("timezone-probe", upgrade=upgrade, generation=generation,
                                       oldRelease=current["iana"], oldDigest=current["sha256"])
        assert probe == receipt, (probe, receipt)

    def check_closed(self, phase):
        if phase != "closed":
            return
        before = [self.submissions(item) for item in self.work]
        expected = None if self.handoff_complete else "unavailable"
        self.old.command(self.worker_command, expected_error=expected, idle_ok=self.handoff_complete)
        self.candidate.command(self.worker_command, expected_error=expected, idle_ok=self.handoff_complete)
        assert [self.submissions(item) for item in self.work] == before

    def verify_after_reopen(self):
        self.old.command(self.worker_command, expected_error="unavailable")
        self.candidate.close()
        self.candidate = self.start("candidate", 2)
        self.candidate.command(self.worker_command)
        for item in self.work:
            expected = 0 if item["disposition"] == "changed" else 1
            submitted = self.submissions(item)
            assert len(submitted) == expected, (item, submitted)
            for record in submitted:
                assert record["key"] == item["delivery"] and record["digest"] == item["payloadDigest"]
            attempts, link = self.attempts[item["family"]]
            rows = self.query(f"""
                SELECT state, "attemptCount", (SELECT count(*) FROM public.{attempts} WHERE "{link}" = delivery.id)
                FROM public.{self.families[item['family']]} AS delivery WHERE id = {literal(item['delivery'])};
            """)
            expected_attempts = {"retry": 2, "changed": 0}.get(item["disposition"], 1)
            assert rows == f"{'withdrawn' if expected == 0 else 'accepted'}|{expected_attempts}|{expected_attempts}", rows
        self.handoff_complete = True
        print("PASS: live candidate dispatch kept delivery keys and bytes, preserved accepted transport, and skipped the changed packet.",
              flush=True)

    def verify_rollback(self):
        seen = [self.submissions(item) for item in self.work]
        identity = self.old.command("timezone-identity")
        assert self.query("""
            SELECT generation, mode, "activeArtifactDigest"
            FROM public.serverpod_calendar_timezone_activation;
        """) == f"3|active|{identity['sha256']}"
        self.candidate.command(self.worker_command, idle_ok=True)
        self.old.command(self.worker_command)
        assert [self.submissions(item) for item in self.work] == seen
        print("PASS: fresh reverse upgrade reopened the original artifact without another submission.", flush=True)


class OrganizerWorkRehearsal(WorkRehearsal):
    source = SOURCE.with_name("scheduling_work_probe.dart")
    marker = "SCHEDULING"
    worker_command = "work"
    allow_calendars = True
    families = {
        "organizerAdd": "serverpod_calendar_organizer_add_delivery",
        "organizerCounterDecline": "serverpod_calendar_counter_decline",
        "organizerRefresh": "serverpod_calendar_refresh_resend",
    }
    attempts = {
        "organizerAdd": ("serverpod_calendar_organizer_add_attempt", "deliveryId"),
        "organizerCounterDecline": ("serverpod_calendar_counter_attempt", "declineId"),
        "organizerRefresh": ("serverpod_calendar_refresh_attempt", "resendId"),
    }

    def base_publication(self, family):
        fixture = self.old.command(
            "seed", method="REPLY" if family == "organizerCounterDecline" else "REQUEST", plainRecurring=True,
        )
        scope = self.query(f"""
            SELECT "scopeKey" FROM public.serverpod_calendar_scheduling_meeting
            WHERE "eventId" = {literal(fixture['eventId'])};
        """)
        address = "mailto:bob@example.invalid"
        policies = [(scope, purpose, address, address) for purpose in [*self.families, "scheduling"]]
        policies.append((scope, "scheduling", "", ""))
        values = ",".join("(" + ",".join(map(literal, row)) + ")" for row in policies)
        self.query(f"""
            INSERT INTO public.calendar_timezone_rehearsal_policy (scope_key, purpose, address, route)
            VALUES {values};
        """)
        return fixture, scope, address

    def queue_organizer(self, fixture, scope, address, family, disposition):
        if family == "organizerAdd":
            self.old.command("organizer-add", key=str(uuid4()), **fixture)
            source = 'JOIN public.serverpod_calendar_organizer_add AS addition ON addition.id = delivery."additionId"'
            digest_field = 'addition."payloadDigest"'
        elif family == "organizerRefresh":
            incoming = self.old.command("refresh", key=str(uuid4()), **fixture)
            self.old.command("refresh", key=str(uuid4()), requestId=incoming["id"], **fixture)
            source = ''
            digest_field = 'delivery."payloadDigest"'
        else:
            incoming = self.old.command("counter", key=str(uuid4()), **fixture)
            self.old.command("counter", key=str(uuid4()), proposalId=incoming["id"], **fixture)
            source = ''
            digest_field = 'delivery."payloadDigest"'
        found = json.loads(self.query(f"""
            SELECT jsonb_build_object('delivery', delivery.id, 'scopeId', scope.id, 'payloadDigest', {digest_field})
            FROM public.{self.families[family]} AS delivery {source}
            JOIN public.serverpod_calendar_scope AS scope ON scope."scopeKey" = delivery."scopeKey"
            WHERE delivery."scopeKey" = {literal(scope)};
        """))
        found["delivery"] = str(UUID(found["delivery"]))
        work = dict(found, family=family, disposition=disposition, scope=scope, address=address, route=address)
        self.work.append(work)
        return work

    def setup(self):
        self.prepare()
        cases = {family: self.base_publication(family) for family in self.families}
        self.old.command(self.worker_command)
        accepted = self.queue_organizer(*cases["organizerCounterDecline"], "organizerCounterDecline", "accepted")
        self.interrupted(accepted, "after", counter=True)
        retry = self.queue_organizer(*cases["organizerRefresh"], "organizerRefresh", "retry")
        self.interrupted(retry, "before")
        self.queue_organizer(*cases["organizerAdd"], "organizerAdd", "keep")
        self.drain_claims(accepted, retry)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--organizer", action="store_true", help="Exercise the independent organizer fixtures.")
    options = parser.parse_args()
    dart = shutil.which("dart")
    if dart is None:
        raise RuntimeError("The pinned Dart SDK is required.")
    for label in ("old", "candidate"):
        compile_identity(dart, label)
    database = f"calendar_tz_host_{uuid4().hex}"
    assert re.fullmatch(r"calendar_tz_host_[0-9a-f]{32}", database)
    runtime = configure_runtime(database)
    sql("postgres", f'CREATE DATABASE "{database}";')
    rehearsal = None
    try:
        sql(database, BASELINE.read_text(encoding="utf-8"))
        set_gate(database, "old", 1, "active")
        rehearsal_type = OrganizerWorkRehearsal if options.organizer else WorkRehearsal
        rehearsal = rehearsal_type(dart, runtime, database)
        # The worker migrates the example tables before adding owner SQL.
        rehearsal.setup()
        install_activation_sql(database, include_baseline=False)
        activate_and_reopen(dart, database, "old", "candidate", 1, rehearsal.check_closed, runtime, followups=rehearsal,
                            allow_calendars=rehearsal.allow_calendars, reopen_probe=rehearsal.probe)
        rehearsal.verify_after_reopen()
        activate_and_reopen(dart, database, "candidate", "old", 2, rehearsal.check_closed, runtime,
                            allow_calendars=rehearsal.allow_calendars, reopen_probe=rehearsal.probe)
        rehearsal.verify_rollback()
    finally:
        if rehearsal is not None:
            rehearsal.close()
        sql("postgres", f'DROP DATABASE "{database}";')


if __name__ == "__main__":
    main()

"""Exercise generated metadata/identity upgrades on synthetic populated storage."""

import os
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parent.parent
SERVER = ROOT / "example/calendar_example/calendar_example_server"
COMPOSE = [
    "docker", "compose", "--env-file", str(ROOT / ".local/compose.env"),
    "-f", str(SERVER / "docker-compose.yaml"), "exec", "-T", "postgres_test",
    "psql", "-U", "postgres", "--set", "ON_ERROR_STOP=1",
]


def sql(database, statement):
    result = subprocess.run(
        [*COMPOSE, "-d", database], input=statement, text=True,
        encoding="utf-8", capture_output=True, cwd=ROOT,
    )
    if result.returncode:
        raise RuntimeError(result.stderr)


def verify_incoming_publication_upgrade(database):
    sql(database, """
CREATE TABLE incoming_upgrade_guard (table_name text PRIMARY KEY, rows jsonb NOT NULL);
DO $snapshot_incoming$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
  AND tablename NOT IN ('serverpod_migrations','incoming_upgrade_guard') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s',item.tablename) INTO contents;
  INSERT INTO incoming_upgrade_guard VALUES(item.tablename,contents);
 END LOOP;
END;
$snapshot_incoming$;
""")
    sql(database, (SERVER / "migrations/20261113075420884-incoming-publications/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_incoming$
DECLARE item record; contents jsonb; expression text;
BEGIN
 FOR item IN SELECT * FROM incoming_upgrade_guard LOOP
  expression:=CASE WHEN item.table_name='serverpod_calendar_cursor' THEN format('to_jsonb(t)-%L','incomingPublicationState') ELSE 'to_jsonb(t)' END;
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT %s AS v FROM %I t) s',expression,item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Incoming migration changed %',item.table_name; END IF;
 END LOOP;
 IF EXISTS(SELECT 1 FROM serverpod_calendar_cursor WHERE "incomingPublicationState" IS NOT NULL)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_incoming_publication)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_incoming_publication_source)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_incoming_publication_receipt)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_incoming_publication_link)
 THEN RAISE EXCEPTION 'Incoming migration invented private publication state'; END IF;
END;
$verify_incoming$;
DROP TABLE incoming_upgrade_guard;
INSERT INTO serverpod_calendar_incoming_publication
(id,"scopeKey","recipientKey","correlationDigest",uid,organizer,recurring,revision,"currentSourceId",kind,sequence,stamp,digest,"createdAt","updatedAt")
VALUES('18300000-0000-4000-8000-000000000001','synthetic-upgrade','alice',repeat('1',64),'source@example.invalid','mailto:publisher@example.invalid',false,2,'18300000-0000-4000-8000-000000000003','cancellation',2,'2026-11-13',repeat('2',64),'2026-11-13','2026-11-13');
INSERT INTO serverpod_calendar_incoming_publication_source
(id,"entryId","normalizedSource","byteCount",digest,kind,sequence,stamp,outcome,"receivedAt") VALUES
('18300000-0000-4000-8000-000000000002','18300000-0000-4000-8000-000000000001','Synthetic preserved PUBLISH',26,repeat('3',64),'publication',1,'2026-11-13','selected','2026-11-13'),
('18300000-0000-4000-8000-000000000003','18300000-0000-4000-8000-000000000001','Synthetic preserved CANCEL',25,repeat('4',64),'cancellation',2,'2026-11-13','selected','2026-11-13');
CREATE TABLE incoming_source_guard AS SELECT id,to_jsonb(t) AS payload FROM serverpod_calendar_incoming_publication_source t;
""")
    sql(database,(SERVER / "migrations/20261113081427669-publication-source-basis/migration.sql").read_text(encoding="utf-8"))
    sql(database,"""
DO $verify_basis$
BEGIN
 IF EXISTS(SELECT 1 FROM incoming_source_guard g LEFT JOIN serverpod_calendar_incoming_publication_source s USING(id)
 WHERE s.id IS NULL OR to_jsonb(s)-'basisSourceId' IS DISTINCT FROM g.payload OR s."basisSourceId" IS NOT NULL)
 THEN RAISE EXCEPTION 'Source basis migration changed or guessed source history'; END IF;
END;
$verify_basis$;
DROP TABLE incoming_source_guard;
UPDATE serverpod_calendar_incoming_publication_source SET "basisSourceId"='18300000-0000-4000-8000-000000000002' WHERE id='18300000-0000-4000-8000-000000000003';
CREATE TABLE incoming_source_guard AS SELECT id,to_jsonb(t) AS payload FROM serverpod_calendar_incoming_publication_source t;
""")
    sql(database,(SERVER / "migrations/20261113083105671-publication-retention-indexes/migration.sql").read_text(encoding="utf-8"))
    sql(database,"""
DO $verify_indexes$
BEGIN
 IF EXISTS(SELECT 1 FROM incoming_source_guard g LEFT JOIN serverpod_calendar_incoming_publication_source s USING(id)
 WHERE s.id IS NULL OR to_jsonb(s) IS DISTINCT FROM g.payload)
 THEN RAISE EXCEPTION 'Retention indexes changed incoming source/basis history'; END IF;
END;
$verify_indexes$;
DROP TABLE incoming_source_guard;
""")
    print("PASS: incoming publication upgrades preserve populated legacy rows, add no invented state and retain separate cancellation source basis through index upgrades.")


def verify_publication_bundle_upgrade(database):
    sql(database, """
INSERT INTO serverpod_calendar_identity(id,"scopeKey",revision)
VALUES('18500000-0000-4000-8000-000000000010','bundle-upgrade',3);
INSERT INTO serverpod_calendar_event(id,"calendarId",revision,"deletedAt") VALUES
('18500000-0000-4000-8000-000000000011','18500000-0000-4000-8000-000000000010',2,NULL),
('18500000-0000-4000-8000-000000000012','18500000-0000-4000-8000-000000000010',4,'2026-11-13');
INSERT INTO serverpod_calendar_incoming_publication
(id,"scopeKey","recipientKey","correlationDigest",uid,organizer,recurring,revision,"currentSourceId",kind,sequence,stamp,digest,"createdAt","updatedAt")
SELECT ('18500000-0000-4000-8000-00000000000'||i)::uuid,'bundle-upgrade','alice',repeat(i::text,64),'synthetic-'||i,'mailto:publisher@example.invalid',true,2,
('18500000-0000-4000-8000-00000000000'||(i+2))::uuid,'publication',0,'2026-11-13',repeat('3',64),'2026-11-13','2026-11-13' FROM generate_series(1,2) i;
INSERT INTO serverpod_calendar_incoming_publication_link
(id,"scopeKey","recipientKey","entryId","correlationDigest","calendarId","eventId","creationActorId","creationCommandId","creationDigest","creationReceipt","deletedAt")
SELECT ('18500000-0000-4000-8000-00000000002'||i)::uuid,'bundle-upgrade','alice',
('18500000-0000-4000-8000-00000000000'||i)::uuid,repeat(i::text,64),'18500000-0000-4000-8000-000000000010',
('18500000-0000-4000-8000-00000000001'||i)::uuid,'alice',('18500000-0000-4000-8000-00000000003'||i)::uuid,repeat('4',64),'synthetic retained receipt',
CASE WHEN i=2 THEN '2026-11-13'::timestamp ELSE NULL END FROM generate_series(1,2) i;
CREATE TABLE publication_bundle_upgrade_guard(table_name text PRIMARY KEY,rows jsonb NOT NULL);
DO $snapshot$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
 AND tablename NOT IN ('serverpod_migrations','publication_bundle_upgrade_guard') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s',item.tablename) INTO contents;
  INSERT INTO publication_bundle_upgrade_guard VALUES(item.tablename,contents);
 END LOOP;
END;
$snapshot$;
""")
    sql(database, (SERVER / "migrations/20261113223532209-incoming-publication-bundles/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify$
DECLARE item record; contents jsonb; expression text;
BEGIN
 FOR item IN SELECT * FROM publication_bundle_upgrade_guard LOOP
  expression:=CASE WHEN item.table_name IN ('serverpod_calendar_incoming_publication','serverpod_calendar_incoming_publication_link') THEN 'to_jsonb(t)-''bundledPublication''' ELSE 'to_jsonb(t)' END;
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT %s AS v FROM %I t) s',expression,item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Bundle migration changed %',item.table_name; END IF;
 END LOOP;
 IF EXISTS(SELECT 1 FROM serverpod_calendar_incoming_publication WHERE "bundledPublication")
 OR EXISTS(SELECT 1 FROM serverpod_calendar_incoming_publication_link WHERE "bundledPublication")
 OR (SELECT count(*) FROM information_schema.columns WHERE table_schema='public'
 AND table_name IN ('serverpod_calendar_incoming_publication','serverpod_calendar_incoming_publication_link')
 AND column_name='bundledPublication' AND data_type='boolean' AND is_nullable='NO' AND column_default='false')<>2
 THEN RAISE EXCEPTION 'Bundle migration guessed legacy profiles or differs from approved schema'; END IF;
END;
$verify$;
DROP TABLE publication_bundle_upgrade_guard;
""")
    print("PASS: populated schema and active/deleted links survive publication bundle flags with false legacy profiles and no invented history.")


def verify_information_publication_upgrade(database):
    sql(database, """
CREATE TABLE information_upgrade_guard (table_name text PRIMARY KEY, rows jsonb NOT NULL);
DO $snapshot_information$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
   AND tablename NOT IN ('serverpod_migrations', 'information_upgrade_guard') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO information_upgrade_guard VALUES (item.tablename, contents);
 END LOOP;
END;
$snapshot_information$;
""")
    sql(database, (SERVER / "migrations/20261107095402700-information-publication/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_information$
DECLARE item record; contents jsonb; expression text;
BEGIN
 FOR item IN SELECT * FROM information_upgrade_guard LOOP
  expression := CASE WHEN item.table_name='serverpod_calendar_scheduling_meeting'
    THEN 'to_jsonb(t)-''purpose''' ELSE 'to_jsonb(t)' END;
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT %s AS v FROM %I t) s', expression, item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Information migration changed %', item.table_name; END IF;
 END LOOP;
 IF NOT EXISTS (SELECT 1 FROM serverpod_calendar_scheduling_meeting)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_scheduling_meeting WHERE purpose <> 'invitation')
 THEN RAISE EXCEPTION 'Information migration did not preserve populated invitation purpose'; END IF;
END;
$verify_information$;
DROP TABLE information_upgrade_guard;
""")
    print("PASS: information-purpose upgrade preserves every populated legacy row and initializes existing bindings as invitation without modifying receipts, leases or history.")


def seed_scalar_reply_upgrade(database):
    # Only synthetic rows in this process-owned upgrade database.
    sql(database, """
INSERT INTO serverpod_calendar_identity (id,"scopeKey",revision)
VALUES ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa','instance-upgrade-test',1);
INSERT INTO serverpod_calendar_event (id,"calendarId",revision)
VALUES ('bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb','aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',3);
INSERT INTO serverpod_calendar_scheduling_meeting
(id,"scopeKey","calendarId","eventId","organizerAddress","authorityRef",revision,generation,"createdAt","updatedAt")
VALUES ('cccccccc-cccc-4ccc-8ccc-cccccccccccc','instance-upgrade-test',
'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa','bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb',
'mailto:organizer@example.invalid','synthetic-upgrade',1,0,'2026-10-28','2026-10-28');
INSERT INTO serverpod_calendar_scheduling_reply_source
(id,"scopeKey","meetingId","attendeeAddress",digest,"normalizedSource",sequence,stamp,
"sourceParticipation","effectiveParticipation",outcome,"publishedSequence","publishedCancelled","receivedAt")
VALUES ('dddddddd-dddd-4ddd-8ddd-dddddddddddd','instance-upgrade-test',
'cccccccc-cccc-4ccc-8ccc-cccccccccccc','mailto:bob@example.invalid',repeat('a',64),
'Synthetic preserved legacy source',0,'2026-10-28','accepted','accepted','applied',0,false,'2026-10-28');
INSERT INTO serverpod_calendar_scheduling_reply_receipt
(id,"scopeKey","meetingId","sourceId","ingressDigest",outcome,"receivedAt")
VALUES ('eeeeeeee-eeee-4eee-8eee-eeeeeeeeeeee','instance-upgrade-test',
'cccccccc-cccc-4ccc-8ccc-cccccccccccc','dddddddd-dddd-4ddd-8ddd-dddddddddddd',repeat('b',64),'applied','2026-10-28');
INSERT INTO serverpod_calendar_scheduling_attendee_response
(id,"scopeKey","meetingId","attendeeAddress",revision,"sourceId",sequence,stamp,
"sourceParticipation","effectiveParticipation","receivedAt")
VALUES ('ffffffff-ffff-4fff-8fff-ffffffffffff','instance-upgrade-test',
'cccccccc-cccc-4ccc-8ccc-cccccccccccc','mailto:bob@example.invalid',4,
'dddddddd-dddd-4ddd-8ddd-dddddddddddd',0,'2026-10-28','accepted','accepted','2026-10-28');
CREATE TABLE instance_source_guard AS SELECT id,to_jsonb(t) AS payload FROM serverpod_calendar_scheduling_reply_source t;
CREATE TABLE instance_response_guard AS SELECT id,to_jsonb(t) AS payload FROM serverpod_calendar_scheduling_attendee_response t;
CREATE TABLE instance_receipt_guard AS SELECT id,to_jsonb(t) AS payload FROM serverpod_calendar_scheduling_reply_receipt t;
""")


def verify_instance_reply_upgrade(database):
    seed_scalar_reply_upgrade(database)
    sql(database, (SERVER / "migrations/20261028072139405-instance-replies/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_instance_replies$
BEGIN
 IF EXISTS (SELECT 1 FROM instance_source_guard g LEFT JOIN serverpod_calendar_scheduling_reply_source s USING(id)
  WHERE s.id IS NULL OR to_jsonb(s)-'targetKey'-'originalStart'-'targetBasisKey' IS DISTINCT FROM g.payload
  OR s."targetKey" <> 'master' OR s."targetBasisKey" <> 'master' OR s."originalStart" IS NOT NULL)
 THEN RAISE EXCEPTION 'Instance upgrade changed source/history identity'; END IF;
 IF EXISTS (SELECT 1 FROM instance_response_guard g LEFT JOIN serverpod_calendar_scheduling_attendee_response r USING(id)
  WHERE r.id IS NULL OR to_jsonb(r)-'targetKey' IS DISTINCT FROM g.payload OR r."targetKey" <> 'master')
 THEN RAISE EXCEPTION 'Instance upgrade changed response/history identity'; END IF;
 IF EXISTS (SELECT 1 FROM instance_receipt_guard g LEFT JOIN serverpod_calendar_scheduling_reply_receipt r USING(id)
  WHERE r.id IS NULL OR to_jsonb(r) IS DISTINCT FROM g.payload)
 THEN RAISE EXCEPTION 'Instance upgrade changed stable receipt'; END IF;
 IF (SELECT indexdef FROM pg_indexes WHERE indexname='calendar_attendee_response_address_unique')
  NOT LIKE '%("meetingId", "attendeeAddress", "targetKey")%'
 THEN RAISE EXCEPTION 'Instance target uniqueness index missing'; END IF;
 BEGIN
  INSERT INTO serverpod_calendar_scheduling_attendee_response
  ("scopeKey","meetingId","attendeeAddress",revision,"sourceId",sequence,stamp,"effectiveParticipation","receivedAt")
  VALUES ('instance-upgrade-test','cccccccc-cccc-4ccc-8ccc-cccccccccccc','mailto:bob@example.invalid',1,
  'dddddddd-dddd-4ddd-8ddd-dddddddddddd',0,'2026-10-28','accepted','2026-10-28');
  RAISE EXCEPTION 'Upgrade lost master-response uniqueness';
 EXCEPTION WHEN unique_violation THEN NULL;
 END;
END;
$verify_instance_replies$;
DROP TABLE instance_source_guard;
DROP TABLE instance_response_guard;
DROP TABLE instance_receipt_guard;
""")


def verify_invitation_upgrade(database):
    # This process owns the synthetic database; snapshot every existing domain row.
    sql(database, """
CREATE TABLE invitation_upgrade_guard(table_name text, rows jsonb);
DO $snapshot_invitation$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
  AND (tablename LIKE 'serverpod_calendar_%' OR tablename LIKE 'serverpod_notifications_%') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO invitation_upgrade_guard VALUES(item.tablename, contents);
 END LOOP;
END;
$snapshot_invitation$;
""")
    sql(database, (SERVER / "migrations/20261028182538524-invitation-review/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_invitation$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT * FROM invitation_upgrade_guard LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Invitation migration changed %', item.table_name; END IF;
 END LOOP;
 IF (SELECT count(*) FROM serverpod_calendar_invitation)<>0
 OR (SELECT count(*) FROM serverpod_calendar_invitation_source)<>0
 OR (SELECT count(*) FROM serverpod_calendar_invitation_receipt)<>0
 THEN RAISE EXCEPTION 'Invitation migration invented intake state'; END IF;
END;
$verify_invitation$;
DROP TABLE invitation_upgrade_guard;
-- Structural index fixtures only, never adopted or interpreted as source.
INSERT INTO serverpod_calendar_invitation(id,"scopeKey","recipientKey","correlationDigest",uid,organizer,revision,stamp,digest,"createdAt","updatedAt","dismissedAt")
VALUES ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa','invitation-upgrade','recipient',repeat('0',64),repeat('u',4096),'mailto:'||repeat('o',2048),1,now(),repeat('1',64),now(),now(),now());
DO $verify_invitation_key$
BEGIN
 BEGIN
  INSERT INTO serverpod_calendar_invitation(id,"scopeKey","recipientKey","correlationDigest",uid,organizer,revision,stamp,digest,"createdAt","updatedAt","dismissedAt")
  SELECT 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb',"scopeKey","recipientKey","correlationDigest",uid,organizer,revision,stamp,digest,"createdAt","updatedAt","dismissedAt" FROM serverpod_calendar_invitation;
  RAISE EXCEPTION 'Missing invitation correlation uniqueness';
 EXCEPTION WHEN unique_violation THEN NULL;
 END;
END;
$verify_invitation_key$;
INSERT INTO serverpod_calendar_invitation_source(id,"entryId","normalizedSource","byteCount",digest,stamp,outcome,"receivedAt","inactiveAt")
VALUES ('cccccccc-cccc-4ccc-8ccc-cccccccccccc','aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa','structural fixture',18,repeat('2',64),now(),'selected',now(),now());
INSERT INTO serverpod_calendar_invitation_receipt(id,"scopeKey","recipientKey","ingressDigest","sourceId","originDigest",outcome,"entryRevision","receivedAt","expiresAt")
VALUES ('dddddddd-dddd-4ddd-8ddd-dddddddddddd','invitation-upgrade','recipient',repeat('3',64),'cccccccc-cccc-4ccc-8ccc-cccccccccccc',repeat('4',64),'selected',1,now(),now()+interval '30 days');
DO $verify_invitation_receipt_key$
BEGIN
 BEGIN
  INSERT INTO serverpod_calendar_invitation_receipt(id,"scopeKey","recipientKey","ingressDigest","sourceId","originDigest",outcome,"entryRevision","receivedAt","expiresAt")
  SELECT 'eeeeeeee-eeee-4eee-8eee-eeeeeeeeeeee',"scopeKey","recipientKey","ingressDigest","sourceId","originDigest",outcome,"entryRevision","receivedAt","expiresAt" FROM serverpod_calendar_invitation_receipt;
  RAISE EXCEPTION 'Missing invitation delivery-key uniqueness';
 EXCEPTION WHEN unique_violation THEN NULL;
 END;
END;
$verify_invitation_receipt_key$;
""")


def verify_invitation_adoption_upgrade(database):
    sql(database, """
CREATE TABLE adoption_upgrade_guard(table_name text, rows jsonb);
DO $snapshot_adoption$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
  AND (tablename LIKE 'serverpod_calendar_%' OR tablename LIKE 'serverpod_notifications_%') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO adoption_upgrade_guard VALUES(item.tablename, contents);
 END LOOP;
END;
$snapshot_adoption$;
""")
    sql(database, (SERVER / "migrations/20261029065023341-invitation-adoption/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_adoption$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT * FROM adoption_upgrade_guard LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Adoption migration changed %', item.table_name; END IF;
 END LOOP;
 IF (SELECT count(*) FROM serverpod_calendar_invitation_link)<>0 THEN RAISE EXCEPTION 'Invented adoption links'; END IF;
 IF (SELECT count(*) FROM pg_indexes WHERE indexname IN ('calendar_invitation_link_correlation_unique','calendar_invitation_link_original_unique','calendar_invitation_link_event_unique') AND indexdef LIKE 'CREATE UNIQUE%')<>3
 THEN RAISE EXCEPTION 'Missing link uniqueness'; END IF;
 IF (SELECT count(*) FROM pg_constraint WHERE conrelid='serverpod_calendar_invitation_link'::regclass AND contype='f' AND confdeltype='a' AND convalidated)<>2
 THEN RAISE EXCEPTION 'Missing restrictive identity references'; END IF;
END;
$verify_adoption$;
-- Structural synthetic references only; historical inbox/source IDs need no rows.
INSERT INTO serverpod_calendar_invitation_link
(id,"scopeKey","recipientKey",uid,organizer,"correlationDigest","invitationId","sourceId","sourceDigest",stamp,"calendarId","eventId","requestDigest","eventRevision","invitationRevision","adoptedAt")
VALUES ('99999999-9999-4999-8999-999999999999','instance-upgrade-test','recipient',repeat('u',4096),'mailto:'||repeat('o',2048),repeat('a',64),
'88888888-8888-4888-8888-888888888888','77777777-7777-4777-8777-777777777777',repeat('b',64),now(),
'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa','bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb',repeat('c',64),1,2,now());
DO $verify_link_identity$
BEGIN
 BEGIN
  DELETE FROM serverpod_calendar_event WHERE id='bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb';
  RAISE EXCEPTION 'Physical identity deletion lost link';
 EXCEPTION WHEN foreign_key_violation THEN NULL;
 END;
END;
$verify_link_identity$;
DROP TABLE adoption_upgrade_guard;
""")


def verify_invitation_application_upgrade(database):
    sql(database, """
CREATE TABLE application_guard AS SELECT id,to_jsonb(t) payload FROM serverpod_calendar_invitation_link t;
""")
    sql(database, (SERVER / "migrations/20261029151703500-invitation-applications/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_applications$
BEGIN
 IF EXISTS (SELECT 1 FROM application_guard g LEFT JOIN serverpod_calendar_invitation_link l USING(id)
   WHERE l.id IS NULL OR to_jsonb(l) IS DISTINCT FROM g.payload)
 THEN RAISE EXCEPTION 'Application upgrade changed creation receipts'; END IF;
 IF (SELECT count(*) FROM serverpod_calendar_invitation_application)<>0
 THEN RAISE EXCEPTION 'Upgrade invented application history'; END IF;
END;
$verify_applications$;
INSERT INTO serverpod_calendar_invitation_application
(id,"scopeKey","recipientKey","linkId",revision,"invitationId","sourceId",digest,stamp,
"baselineDigest","creationDigest","eventRevision","invitationRevision","appliedAt","requestDigest","resultId")
VALUES ('66666666-6666-4666-8666-666666666666','instance-upgrade-test','recipient',
'99999999-9999-4999-8999-999999999999',1,'88888888-8888-4888-8888-888888888888',
'77777777-7777-4777-8777-777777777777',repeat('a',64),now(),repeat('b',64),repeat('c',64),2,2,now(),repeat('d',64),
'55555555-5555-4555-8555-555555555555');
DO $verify_application_constraints$
BEGIN
 IF (SELECT sequence FROM serverpod_calendar_invitation_application LIMIT 1) IS NOT NULL
 THEN RAISE EXCEPTION 'Invented source sequence zero'; END IF;
 BEGIN
  INSERT INTO serverpod_calendar_invitation_application
  SELECT '44444444-4444-4444-8444-444444444444',"scopeKey","recipientKey","linkId",revision,"invitationId","sourceId",digest,sequence,stamp,
  "baselineDigest","creationDigest","eventRevision","invitationRevision","appliedAt","requestDigest","resultId"
  FROM serverpod_calendar_invitation_application;
  RAISE EXCEPTION 'Missing one-checkpoint-per-link uniqueness';
 EXCEPTION WHEN unique_violation THEN NULL;
 END;
 IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conrelid='serverpod_calendar_invitation_application'::regclass
   AND contype='f' AND confdeltype='a' AND convalidated)
 THEN RAISE EXCEPTION 'Missing restrictive checkpoint identity reference'; END IF;
END;
$verify_application_constraints$;
DROP TABLE application_guard;
""")



def verify_invitation_cancellation_upgrade(database):
    sql(database, """
CREATE TABLE cancellation_guard(table_name text, rows jsonb);
DO $snapshot_cancellation$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
  AND tablename LIKE 'serverpod_calendar_%' LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO cancellation_guard VALUES(item.tablename, contents);
 END LOOP;
END;
$snapshot_cancellation$;
""")
    sql(database, (SERVER / "migrations/20261029170510929-cancellation-review/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_cancellation$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT * FROM cancellation_guard LOOP
  IF item.table_name='serverpod_calendar_invitation' THEN
   SELECT COALESCE(jsonb_agg(v ORDER BY v::text), '[]'::jsonb) INTO contents
    FROM (SELECT to_jsonb(t)-'kind' AS v FROM serverpod_calendar_invitation t) s;
  ELSE
   EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.table_name) INTO contents;
  END IF;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Cancellation migration changed %', item.table_name; END IF;
 END LOOP;
 IF EXISTS (SELECT 1 FROM serverpod_calendar_invitation WHERE kind IS DISTINCT FROM 'request')
 THEN RAISE EXCEPTION 'Legacy REQUEST marker misclassified'; END IF;
 UPDATE serverpod_calendar_invitation SET kind='meetingCancellation';
 IF EXISTS (SELECT 1 FROM serverpod_calendar_invitation WHERE kind IS DISTINCT FROM 'meetingCancellation')
 THEN RAISE EXCEPTION 'Cancellation kind not retained'; END IF;
END;
$verify_cancellation$;
DROP TABLE cancellation_guard;
""")



def verify_cancellation_application_upgrade(database):
    sql(database, """
CREATE TABLE cancellation_application_guard AS
 SELECT id,to_jsonb(t) payload FROM serverpod_calendar_invitation_application t;
""")
    sql(database, (SERVER / "migrations/20261029183508485-cancellation-application/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_cancellation_application$
BEGIN
 IF EXISTS (SELECT 1 FROM cancellation_application_guard g
   LEFT JOIN serverpod_calendar_invitation_application a USING(id)
   WHERE a.id IS NULL OR (to_jsonb(a)-'kind') IS DISTINCT FROM g.payload OR a.kind<>'request')
 THEN RAISE EXCEPTION 'Accepted-kind upgrade changed REQUEST state or retry digest'; END IF;
 IF (SELECT count(*) FROM serverpod_calendar_invitation_application) <>
    (SELECT count(*) FROM cancellation_application_guard)
 THEN RAISE EXCEPTION 'Upgrade invented accepted source history'; END IF;
 BEGIN
  UPDATE serverpod_calendar_invitation_application SET kind=NULL;
  RAISE EXCEPTION 'Nullable accepted source kind';
 EXCEPTION WHEN not_null_violation THEN NULL;
 END;
END;
$verify_cancellation_application$;
DROP TABLE cancellation_application_guard;
""")


def verify_invitation_response_upgrade(database):
    sql(database, """
CREATE TABLE response_upgrade_guard(table_name text, rows jsonb);
DO $snapshot_responses$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
  AND (tablename LIKE 'serverpod_calendar_%' OR tablename LIKE 'serverpod_notifications_%') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO response_upgrade_guard VALUES(item.tablename, contents);
 END LOOP;
END;
$snapshot_responses$;
""")
    sql(database, (SERVER / "migrations/20261030125640323/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_responses$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT * FROM response_upgrade_guard LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Response migration changed %', item.table_name; END IF;
 END LOOP;
 IF (SELECT count(*) FROM serverpod_calendar_invitation_response_state)<>0
 OR (SELECT count(*) FROM serverpod_calendar_invitation_response)<>0
 OR (SELECT count(*) FROM serverpod_calendar_invitation_response_attempt)<>0
 THEN RAISE EXCEPTION 'Upgrade invented personal responses or delivery history'; END IF;
END;
$verify_responses$;
DROP TABLE response_upgrade_guard;
""")


def verify_occurrence_cursor_upgrade(database):
    sql(database, """
INSERT INTO serverpod_calendar_cursor
 (token,"scopeKey","principalId","policyRevision","dataRevision","afterId","pageSize","fieldGroups","expiresAt")
 VALUES ('synthetic-occurrence-upgrade','occurrence-upgrade','actor','v1',1,
 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',1,'[]','2030-01-01');
CREATE TABLE occurrence_upgrade_guard(table_name text, rows jsonb);
DO $snapshot_occurrences$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
  AND (tablename LIKE 'serverpod_calendar_%' OR tablename LIKE 'serverpod_notifications_%') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO occurrence_upgrade_guard VALUES(item.tablename, contents);
 END LOOP;
END;
$snapshot_occurrences$;
""")
    sql(database, (SERVER / "migrations/20261030180336464/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_occurrences$
DECLARE item record; contents jsonb; projection text;
BEGIN
 FOR item IN SELECT * FROM occurrence_upgrade_guard LOOP
  projection := CASE WHEN item.table_name='serverpod_calendar_cursor'
    THEN 'to_jsonb(t)-''eventOccurrenceState''' ELSE 'to_jsonb(t)' END;
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT %s AS v FROM %I t) s', projection,item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Occurrence migration changed %',item.table_name; END IF;
 END LOOP;
 IF EXISTS (SELECT 1 FROM serverpod_calendar_cursor WHERE "eventOccurrenceState" IS NOT NULL)
 THEN RAISE EXCEPTION 'Upgrade invented occurrence cursor state'; END IF;
END;
$verify_occurrences$;
DROP TABLE occurrence_upgrade_guard;
""")


def verify_recurring_invitation_upgrade(database):
    sql(database, """
INSERT INTO serverpod_calendar_invitation
 (id,"scopeKey","recipientKey","correlationDigest",kind,uid,organizer,revision,sequence,stamp,digest,"createdAt","updatedAt","dismissedAt")
VALUES
 ('14801480-1480-4480-8480-148014801480','recurring-upgrade','recipient',repeat('1',64),'request','synthetic-request','mailto:organizer@example.invalid',1,NULL,'2026-01-01',repeat('2',64),'2026-01-01','2026-01-01',NULL),
 ('14801480-1480-4480-8480-148014801481','recurring-upgrade','recipient',repeat('3',64),'meetingCancellation','synthetic-cancel','mailto:organizer@example.invalid',2,1,'2026-01-02',repeat('4',64),'2026-01-01','2026-01-02','2026-01-02');
CREATE TABLE recurring_invitation_upgrade_guard(table_name text, rows jsonb);
DO $snapshot_recurring$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
  AND (tablename LIKE 'serverpod_calendar_%' OR tablename LIKE 'serverpod_notifications_%') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO recurring_invitation_upgrade_guard VALUES(item.tablename, contents);
 END LOOP;
END;
$snapshot_recurring$;
""")
    sql(database, (SERVER / "migrations/20261030224037775/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_recurring$
DECLARE item record; contents jsonb; projection text;
BEGIN
 FOR item IN SELECT * FROM recurring_invitation_upgrade_guard LOOP
  projection := CASE WHEN item.table_name='serverpod_calendar_invitation'
    THEN 'to_jsonb(t)-''recurring''' ELSE 'to_jsonb(t)' END;
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT %s AS v FROM %I t) s', projection,item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Recurring invitation migration changed %',item.table_name; END IF;
 END LOOP;
 IF EXISTS (SELECT 1 FROM serverpod_calendar_invitation WHERE recurring IS DISTINCT FROM false)
 THEN RAISE EXCEPTION 'Upgrade invented recurring invitation history'; END IF;
END;
$verify_recurring$;
DROP TABLE recurring_invitation_upgrade_guard;
""")



def verify_instance_invitation_upgrade(database):
    sql(database, """
INSERT INTO serverpod_calendar_invitation
 (id,"scopeKey","recipientKey","correlationDigest",kind,recurring,uid,organizer,revision,sequence,stamp,digest,"createdAt","updatedAt")
VALUES
 ('14901490-1490-4490-8490-149014901499','instance-upgrade','recipient',repeat('9',64),'request',true,'synthetic-recurring-master','mailto:organizer@example.invalid',1,1,'2026-01-01',repeat('8',64),'2026-01-01','2026-01-01');
CREATE TABLE instance_invitation_upgrade_guard(table_name text, rows jsonb);
DO $snapshot_instances$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
  AND (tablename LIKE 'serverpod_calendar_%' OR tablename LIKE 'serverpod_notifications_%') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO instance_invitation_upgrade_guard VALUES(item.tablename, contents);
 END LOOP;
END;
$snapshot_instances$;
""")
    sql(database, (SERVER / "migrations/20261031085639016/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_instances$
DECLARE item record; contents jsonb; projection text;
BEGIN
 FOR item IN SELECT * FROM instance_invitation_upgrade_guard LOOP
  projection := CASE WHEN item.table_name='serverpod_calendar_invitation'
    THEN concat('to_jsonb(t)-',quote_literal('targetKey'),'-',quote_literal('originalStart')) ELSE 'to_jsonb(t)' END;
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT %s AS v FROM %I t) s', projection,item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Instance invitation migration changed %',item.table_name; END IF;
 END LOOP;
 IF EXISTS (SELECT 1 FROM serverpod_calendar_invitation WHERE "targetKey" <> 'master' OR "originalStart" IS NOT NULL)
 THEN RAISE EXCEPTION 'Upgrade invented instance target history'; END IF;
 INSERT INTO serverpod_calendar_invitation
  (id,"scopeKey","recipientKey","correlationDigest","targetKey",kind,recurring,uid,organizer,revision,stamp,digest,"createdAt","updatedAt")
 SELECT '14901490-1490-4490-8490-149014901490',"scopeKey","recipientKey","correlationDigest",'instance-v1:synthetic-index-probe',kind,true,uid,organizer,revision,stamp,digest,"createdAt","updatedAt"
 FROM serverpod_calendar_invitation ORDER BY id LIMIT 1;
 BEGIN
  INSERT INTO serverpod_calendar_invitation
   (id,"scopeKey","recipientKey","correlationDigest","targetKey",kind,recurring,uid,organizer,revision,stamp,digest,"createdAt","updatedAt")
  SELECT '14901490-1490-4490-8490-149014901491',"scopeKey","recipientKey","correlationDigest","targetKey",kind,recurring,uid,organizer,revision,stamp,digest,"createdAt","updatedAt"
  FROM serverpod_calendar_invitation WHERE id='14901490-1490-4490-8490-149014901490';
  RAISE EXCEPTION 'Duplicate target admitted';
 EXCEPTION WHEN unique_violation THEN NULL;
 END;
 DELETE FROM serverpod_calendar_invitation WHERE id='14901490-1490-4490-8490-149014901490';
END;
$verify_instances$;
DROP TABLE instance_invitation_upgrade_guard;
""")


def verify_occurrence_application_upgrade(database):
    sql(database, """
INSERT INTO serverpod_calendar_identity(id,"scopeKey",revision)
 VALUES ('15101510-1510-4510-8510-151015101510','occurrence-upgrade',1);
INSERT INTO serverpod_calendar_event(id,"calendarId",revision)
 VALUES ('15101510-1510-4510-8510-151015101511','15101510-1510-4510-8510-151015101510',1);
INSERT INTO serverpod_calendar_invitation_link
 (id,"scopeKey","recipientKey",uid,organizer,"correlationDigest","invitationId","sourceId","sourceDigest",stamp,"calendarId","eventId","requestDigest","eventRevision","invitationRevision","adoptedAt")
 VALUES ('15101510-1510-4510-8510-151015101512','occurrence-upgrade','recipient','synthetic','mailto:organizer@example.invalid',repeat('1',64),'15101510-1510-4510-8510-151015101513','15101510-1510-4510-8510-151015101514',repeat('2',64),'2026-01-01','15101510-1510-4510-8510-151015101510','15101510-1510-4510-8510-151015101511',repeat('3',64),1,2,'2026-01-01');
INSERT INTO serverpod_calendar_invitation_application
 (id,"scopeKey","recipientKey","linkId",revision,"invitationId","sourceId",digest,stamp,"baselineDigest","creationDigest","eventRevision","invitationRevision","appliedAt","requestDigest","resultId")
 VALUES ('15101510-1510-4510-8510-151015101515','occurrence-upgrade','recipient','15101510-1510-4510-8510-151015101512',1,'15101510-1510-4510-8510-151015101513','15101510-1510-4510-8510-151015101514',repeat('4',64),'2026-01-02',repeat('5',64),repeat('6',64),2,3,'2026-01-02',repeat('7',64),'15101510-1510-4510-8510-151015101516');
CREATE TABLE occurrence_application_upgrade_guard(table_name text, rows jsonb);
DO $snapshot$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
 AND (tablename LIKE 'serverpod_calendar_%' OR tablename LIKE 'serverpod_notifications_%') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s',item.tablename) INTO contents;
  INSERT INTO occurrence_application_upgrade_guard VALUES(item.tablename,contents);
 END LOOP;
END;$snapshot$;
""")
    sql(database, (SERVER / "migrations/20261031120641063-instance-invitation-application/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT * FROM occurrence_application_upgrade_guard LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s',item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Occurrence acceptance migration changed %',item.table_name; END IF;
 END LOOP;
 IF EXISTS(SELECT 1 FROM serverpod_calendar_invitation_occurrence_application)
 THEN RAISE EXCEPTION 'Upgrade invented occurrence acceptance'; END IF;
END;$verify$;
DROP TABLE occurrence_application_upgrade_guard;
""")



def verify_serverpod_41_upgrade(database):
    # The upstream SDK adds OTP storage; existing application rows stay exact.
    sql(database, """
CREATE TABLE serverpod41_upgrade_guard (table_name text PRIMARY KEY, rows jsonb NOT NULL);
DO $snapshot_serverpod41$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
   AND tablename NOT IN ('serverpod_migrations', 'serverpod41_upgrade_guard') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO serverpod41_upgrade_guard VALUES (item.tablename, contents);
 END LOOP;
END;
$snapshot_serverpod41$;
""")
    sql(database, (SERVER / "migrations/20261103113437239-serverpod-4-1/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_serverpod41$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT * FROM serverpod41_upgrade_guard LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Serverpod 4.1 migration changed %', item.table_name; END IF;
 END LOOP;
 IF (SELECT count(*) FROM serverpod_auth_idp_email_account_otp_login_request) <> 0
 THEN RAISE EXCEPTION 'Serverpod 4.1 migration invented OTP requests'; END IF;
END;
$verify_serverpod41$;
DROP TABLE serverpod41_upgrade_guard;
""")
    print("PASS: Serverpod 4.1 upgrade preserves all populated prior tables and initializes empty upstream OTP request storage.")


def verify_bundled_invitation_upgrade(database):
    # Prior supported links could only originate from a single-component source.
    # Keep every original column byte-for-byte while adding the explicit profile.
    sql(database, """
CREATE TABLE bundled_link_upgrade_guard AS
 SELECT id, to_jsonb(t) AS payload FROM serverpod_calendar_invitation_link t;
""")
    sql(database, (SERVER / "migrations/20261104202627635-bundled-request-profile/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_bundle$
BEGIN
 IF NOT EXISTS(SELECT 1 FROM bundled_link_upgrade_guard)
 THEN RAISE EXCEPTION 'Bundle upgrade must exercise populated legacy links'; END IF;
 IF EXISTS(SELECT 1 FROM bundled_link_upgrade_guard g
 LEFT JOIN serverpod_calendar_invitation_link l USING(id)
 WHERE l.id IS NULL OR l."bundledRequest" IS DISTINCT FROM false
 OR to_jsonb(l)-'bundledRequest' IS DISTINCT FROM g.payload)
 THEN RAISE EXCEPTION 'Bundle profile upgrade changed legacy link data'; END IF;
END;$verify_bundle$;
DROP TABLE bundled_link_upgrade_guard;
""")
    print("PASS: populated legacy links retain every prior field and gain only bundledRequest=false; no bundle history is invented.")


def seed_attendee_response_upgrade(database):
    # Inert structural fixtures: preserved payloads are never submitted.
    sql(database, """
INSERT INTO serverpod_calendar_invitation_response_state
(id,"scopeKey","recipientKey","entryId","recipientAddress",revision,"latestResponseId","lastStamp",choice,"sourceId","sourceRevision","sourceDigest","sourceSequence","sourceStamp",outcome,"createdAt","updatedAt")
SELECT '17700000-0000-4000-8000-000000000003',e."scopeKey",e."recipientKey",e.id,'mailto:recipient@example.invalid',6,'17700000-0000-4000-8000-000000000005','2026-01-03','accepted',s.id,e.revision,s.digest,s.sequence,s.stamp,'claimed','2026-01-01','2026-01-03'
FROM serverpod_calendar_invitation_source s JOIN serverpod_calendar_invitation e ON e.id=s."entryId" ORDER BY s.id LIMIT 1;
INSERT INTO serverpod_calendar_invitation_response
(id,"scopeKey","recipientKey","stateId","entryId","commandId","criteriaDigest",request,receipt,"sourceId","sourceRevision","sourceDigest","sourceSequence","sourceStamp","recipientAddress","organizerAddress","authorityRef","routeRef",generation,choice,stamp,payload,"payloadDigest","byteCount",state,"attemptCount","createdAt","expiresAt","nextAttemptAt","leaseOwner","leaseToken","leaseFence","leaseUntil")
SELECT '17700000-0000-4000-8000-000000000005',s."scopeKey",s."recipientKey",s.id,s."entryId",'17700000-0000-4000-8000-000000000015',repeat('d',64),'{"fixture":"legacy-command"}','{"fixture":"legacy-receipt"}',s."sourceId",s."sourceRevision",s."sourceDigest",s."sourceSequence",s."sourceStamp",s."recipientAddress",'mailto:organizer@example.invalid','synthetic-authority','synthetic-route',6,'accepted','2026-01-03','Synthetic retained REPLY',repeat('e',64),24,'claimed',1,'2026-01-03','2030-01-10','2026-01-03','17700000-0000-4000-8000-000000000007','17700000-0000-4000-8000-000000000008',1,'2026-01-04'
FROM serverpod_calendar_invitation_response_state s WHERE id='17700000-0000-4000-8000-000000000003';
INSERT INTO serverpod_calendar_invitation_response_attempt
(id,"responseId","attemptNumber","leaseToken","leaseFence","startedAt",outcome)
VALUES ('17700000-0000-4000-8000-000000000006','17700000-0000-4000-8000-000000000005',1,'17700000-0000-4000-8000-000000000008',1,'2026-01-03','claimed');
""")


def verify_bundle_response_target_upgrade(database):
    seed_attendee_response_upgrade(database)
    sql(database, """
CREATE TABLE response_target_upgrade_guard(table_name text, rows jsonb);
DO $snapshot_target$
DECLARE item record; contents jsonb;
BEGIN
 IF (SELECT count(*) FROM serverpod_calendar_invitation_response_state)<>1
 THEN RAISE EXCEPTION 'Expected a populated legacy response fixture'; END IF;
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
 AND (tablename LIKE 'serverpod_calendar_%' OR tablename LIKE 'serverpod_notifications_%') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s',item.tablename) INTO contents;
  INSERT INTO response_target_upgrade_guard VALUES(item.tablename,contents);
 END LOOP;
END;$snapshot_target$;
""")
    sql(database, (SERVER / "migrations/20261105201822738-bundle-occurrence-responses/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_target$
DECLARE item record; contents jsonb; projection text;
BEGIN
 FOR item IN SELECT * FROM response_target_upgrade_guard LOOP
  projection := CASE WHEN item.table_name IN ('serverpod_calendar_invitation_response_state','serverpod_calendar_invitation_response')
    THEN $projection$to_jsonb(t)-'targetKey'-'responseOriginalStart'$projection$ ELSE 'to_jsonb(t)' END;
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT %s AS v FROM %I t) s',projection,item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Response target migration changed legacy %',item.table_name; END IF;
 END LOOP;
 IF EXISTS(SELECT 1 FROM serverpod_calendar_invitation_response_state WHERE "targetKey"<>'entry' OR "responseOriginalStart" IS NOT NULL)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_invitation_response WHERE "targetKey"<>'entry' OR "responseOriginalStart" IS NOT NULL)
 THEN RAISE EXCEPTION 'Response target upgrade invented occurrence history'; END IF;
END;$verify_target$;
-- Index-only fixtures: runtime tests separately reject noncanonical target keys.
INSERT INTO serverpod_calendar_invitation_response_state
SELECT (jsonb_populate_record(NULL::serverpod_calendar_invitation_response_state,
 to_jsonb(t)||jsonb_build_object('id','17700000-0000-4000-8000-000000000009','targetKey','synthetic-index-target'))).*
FROM serverpod_calendar_invitation_response_state t WHERE id='17700000-0000-4000-8000-000000000003';
DO $verify_unique_target$
BEGIN
 BEGIN
  INSERT INTO serverpod_calendar_invitation_response_state
  SELECT (jsonb_populate_record(NULL::serverpod_calendar_invitation_response_state,
   to_jsonb(t)||jsonb_build_object('id','17700000-0000-4000-8000-000000000010'))).*
  FROM serverpod_calendar_invitation_response_state t WHERE id='17700000-0000-4000-8000-000000000003';
  RAISE EXCEPTION 'Duplicate response target admitted';
 EXCEPTION WHEN unique_violation THEN NULL; END;
END;$verify_unique_target$;
DROP TABLE response_target_upgrade_guard;
""")
    print("PASS: populated legacy response/source/command/receipt/hash/lease/attempt fields survive target migration with only entry/null defaults; distinct targets coexist and duplicate targets reject, with no inferred occurrence history.")


def verify_recurring_response_proof_upgrade(database):
    # Preserve every populated pre-feature row; no legacy provenance is inferred.
    sql(database, """
CREATE TABLE recurring_proof_upgrade_guard(table_name text, rows jsonb);
DO $snapshot_recurring_proof$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
 AND (tablename LIKE 'serverpod_calendar_%' OR tablename LIKE 'serverpod_notifications_%') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s',item.tablename) INTO contents;
  INSERT INTO recurring_proof_upgrade_guard VALUES(item.tablename,contents);
 END LOOP;
END;$snapshot_recurring_proof$;
""")
    sql(database, (SERVER / "migrations/20261106101331242-recurring-response-proof/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_recurring_proof$
DECLARE item record; contents jsonb; projection text;
BEGIN
 FOR item IN SELECT * FROM recurring_proof_upgrade_guard LOOP
  projection := CASE WHEN item.table_name='serverpod_calendar_invitation_response'
    THEN $projection$to_jsonb(t)-'selectionEvidenceId'$projection$ ELSE 'to_jsonb(t)' END;
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT %s AS v FROM %I t) s',projection,item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Recurring proof migration changed legacy %',item.table_name; END IF;
 END LOOP;
 IF EXISTS(SELECT 1 FROM calendar_inv_response_selection_head)
 OR EXISTS(SELECT 1 FROM calendar_inv_response_selection_evidence)
 OR EXISTS(SELECT 1 FROM calendar_inv_response_selection_pin)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_invitation_response WHERE "selectionEvidenceId" IS NOT NULL)
 THEN RAISE EXCEPTION 'Recurring proof upgrade invented enrollment, evidence, pins or merged responses'; END IF;
END;$verify_recurring_proof$;
DROP TABLE recurring_proof_upgrade_guard;
""")
    print("PASS: recurring proof upgrade preserves populated legacy rows/commands/receipts/leases and adds only empty head/evidence/pin tables and null delivery relations; no history or shared choice is invented.")



def verify_freebusy_exchange_upgrade(database):
    sql(database, """
INSERT INTO serverpod_calendar_cursor
(token,"scopeKey","principalId","policyRevision","dataRevision","afterId","pageSize","fieldGroups","expiresAt")
VALUES (repeat('F',43),'freebusy-upgrade-test','synthetic','legacy',7,
'12345678-1234-4234-8234-123456789abc',2,'[]','2030-01-01');
CREATE TABLE freebusy_upgrade_guard(table_name text, rows jsonb);
DO $snapshot_freebusy$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
 AND (tablename LIKE 'serverpod_calendar_%' OR tablename LIKE 'serverpod_notifications_%') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s',item.tablename) INTO contents;
  INSERT INTO freebusy_upgrade_guard VALUES(item.tablename,contents);
 END LOOP;
END;$snapshot_freebusy$;
""")
    sql(database, (SERVER / "migrations/20261106202123523-freebusy-exchanges/migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_freebusy$
DECLARE item record; contents jsonb; projection text;
BEGIN
 FOR item IN SELECT * FROM freebusy_upgrade_guard LOOP
  projection := CASE WHEN item.table_name='serverpod_calendar_cursor'
    THEN $projection$to_jsonb(t)-'freeBusyExchangeState'$projection$ ELSE 'to_jsonb(t)' END;
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT %s AS v FROM %I t) s',projection,item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Busy exchange migration changed legacy %',item.table_name; END IF;
 END LOOP;
 IF EXISTS(SELECT 1 FROM serverpod_calendar_cursor WHERE "freeBusyExchangeState" IS NOT NULL)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_fb_request_head)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_fb_source)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_fb_ingress)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_fb_command)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_fb_source_ref)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_fb_delivery)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_fb_attempt)
 THEN RAISE EXCEPTION 'Busy exchange migration invented private mail or cursor state'; END IF;
END;$verify_freebusy$;
DROP TABLE freebusy_upgrade_guard;
""")
    print("PASS: VFREEBUSY upgrade preserves populated legacy rows and cursors, adds a null private cursor field and seven empty private exchange tables without invented mail, grants or history.")


def verify_refresh_schema(database):
    sql(database, """
DO $refresh$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_refresh_request)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_refresh_resend)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_refresh_attempt)
 THEN RAISE EXCEPTION 'REFRESH migration invented private requests or work'; END IF;
 IF (SELECT count(*) FROM pg_constraint WHERE contype='f'
 AND conrelid IN ('serverpod_calendar_refresh_request'::regclass,
 'serverpod_calendar_refresh_resend'::regclass,
 'serverpod_calendar_refresh_attempt'::regclass)) <> 5
 THEN RAISE EXCEPTION 'REFRESH source/attempt references are missing'; END IF;
END;
$refresh$;
""")


def verify_refresh_upgrade(database):
    migrations = SERVER / "migrations"
    prior = migrations / "20261113223532209-incoming-publication-bundles"
    refresh = migrations / "20261128121233666-authenticated-event-refresh"
    sql(database, (prior / "definition.sql").read_text(encoding="utf-8"))
    sql(database, """
INSERT INTO serverpod_calendar_identity(id,"scopeKey",revision)
VALUES('19000000-0000-4000-8000-000000000001','refresh-upgrade',1);
INSERT INTO serverpod_calendar_event(id,"calendarId",revision)
VALUES('19000000-0000-4000-8000-000000000002','19000000-0000-4000-8000-000000000001',2);
INSERT INTO serverpod_calendar_scheduling_meeting
(id,"scopeKey","calendarId","eventId","organizerAddress","authorityRef",revision,generation,"latestPublicationId","createdAt","updatedAt")
VALUES('19000000-0000-4000-8000-000000000003','refresh-upgrade','19000000-0000-4000-8000-000000000001','19000000-0000-4000-8000-000000000002',
'mailto:organizer@example.invalid','fixture',2,1,'19000000-0000-4000-8000-000000000004','2026-11-28','2026-11-28');
INSERT INTO serverpod_calendar_scheduling_publication
(id,"scopeKey","meetingId",generation,method,"protocolUid",sequence,stamp,snapshot,projection,payload,"payloadDigest",recipients,"commandId","actorId","requestDigest","expectedRevision","eventRevision","createdAt","expiresAt",outcome)
VALUES('19000000-0000-4000-8000-000000000004','refresh-upgrade','19000000-0000-4000-8000-000000000003',1,'REQUEST','fixture@example.invalid',1,'2026-11-28',
'fixture snapshot','fixture projection','fixture payload',repeat('1',64),'["mailto:attendee@example.invalid"]','19000000-0000-4000-8000-000000000005',
'fixture',repeat('2',64),1,2,'2026-11-28','2026-12-05','accepted');
CREATE TABLE refresh_upgrade_meeting AS SELECT to_jsonb(m) AS body FROM serverpod_calendar_scheduling_meeting m;
CREATE TABLE refresh_upgrade_publication AS SELECT to_jsonb(p) AS body FROM serverpod_calendar_scheduling_publication p;
""")
    sql(database, (refresh / "migration.sql").read_text(encoding="utf-8"))
    verify_refresh_schema(database)
    sql(database, """
DO $preserved$
BEGIN
 IF (SELECT body FROM refresh_upgrade_meeting) IS DISTINCT FROM
     (SELECT to_jsonb(m) FROM serverpod_calendar_scheduling_meeting m)
 OR (SELECT body FROM refresh_upgrade_publication) IS DISTINCT FROM
     (SELECT to_jsonb(p) FROM serverpod_calendar_scheduling_publication p)
 THEN RAISE EXCEPTION 'REFRESH migration changed organizer publication history'; END IF;
END;
$preserved$;
""")
    fresh = f"{database}_refresh_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_refresh_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (refresh / "definition.sql").read_text(encoding="utf-8"))
        verify_refresh_schema(fresh)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: REFRESH upgrade preserves the organizer binding and publication. Fresh and upgraded schemas start with three empty tables and their source references.")


def verify_attendee_refresh_upgrade(database):
    migrations = SERVER / "migrations"
    prior = migrations / "20261128121233666-authenticated-event-refresh"
    current = migrations / "20261128151901836-attendee-event-refresh"
    verify = """
DO $refresh$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_attendee_refresh)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_attendee_refresh_attempt)
 THEN RAISE EXCEPTION 'Migration invented attendee delivery work'; END IF;
 IF (SELECT count(*) FROM pg_constraint WHERE contype='f'
 AND conrelid IN ('serverpod_calendar_attendee_refresh'::regclass,
                  'serverpod_calendar_attendee_refresh_attempt'::regclass)) <> 3
 THEN RAISE EXCEPTION 'Attendee source or attempt references are missing'; END IF;
END;
$refresh$;
"""
    sql(database, (prior / "definition.sql").read_text(encoding="utf-8"))
    sql(database, """
INSERT INTO serverpod_calendar_invitation
(id,"scopeKey","recipientKey","correlationDigest",uid,organizer,revision,
 stamp,digest,"createdAt","updatedAt")
VALUES ('19100000-0000-4000-8000-000000000001','attendee-upgrade','fixture',
 repeat('1',64),'synthetic@example.invalid','mailto:organizer@example.invalid',
 1,'2026-11-28',repeat('2',64),'2026-11-28','2026-11-28');
INSERT INTO serverpod_calendar_invitation_source
(id,"entryId","normalizedSource","byteCount",digest,stamp,outcome,"receivedAt")
VALUES ('19100000-0000-4000-8000-000000000002','19100000-0000-4000-8000-000000000001',
 'synthetic',9,repeat('2',64),'2026-11-28','applied','2026-11-28');
UPDATE serverpod_calendar_invitation
SET "currentSourceId"='19100000-0000-4000-8000-000000000002'
WHERE id='19100000-0000-4000-8000-000000000001';
CREATE TABLE previous_invitation AS SELECT to_jsonb(i) AS body FROM serverpod_calendar_invitation i;
CREATE TABLE previous_source AS SELECT to_jsonb(s) AS body FROM serverpod_calendar_invitation_source s;
""")
    sql(database, (current / "migration.sql").read_text(encoding="utf-8"))
    sql(database, verify)
    sql(database, """
DO $preserved$
BEGIN
 IF (SELECT body FROM previous_invitation) IS DISTINCT FROM
    (SELECT to_jsonb(i) FROM serverpod_calendar_invitation i)
 OR (SELECT body FROM previous_source) IS DISTINCT FROM
    (SELECT to_jsonb(s) FROM serverpod_calendar_invitation_source s)
 THEN RAISE EXCEPTION 'Attendee REFRESH upgrade changed invitation or source history'; END IF;
END;
$preserved$;
""")
    fresh = f"{database}_attendee_refresh_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_attendee_refresh_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (current / "definition.sql").read_text(encoding="utf-8"))
        sql(fresh, verify)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: attendee REFRESH fresh and populated upgrade schemas preserve invitation history and include both empty delivery tables with three references.")


def verify_known_series_add_upgrade(database):
    migrations = SERVER / "migrations"
    prior = migrations / "20261128151901836-attendee-event-refresh"
    current = migrations / "20261128201237239-known-series-event-add"
    check = """
DO $add$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_invitation_add)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_invitation_add_ingress)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_invitation_added_original)
 THEN RAISE EXCEPTION 'Migration invented ADD notice or application history'; END IF;
 IF (SELECT count(*) FROM pg_constraint WHERE contype='f'
 AND conrelid IN ('serverpod_calendar_invitation_add'::regclass,
 'serverpod_calendar_invitation_add_ingress'::regclass,
 'serverpod_calendar_invitation_added_original'::regclass)) <> 7
 THEN RAISE EXCEPTION 'ADD private source, link or notice references are missing'; END IF;
END;
$add$;
"""
    sql(database, (prior / "definition.sql").read_text(encoding="utf-8"))
    sql(database, """
INSERT INTO serverpod_calendar_identity(id,"scopeKey",revision)
VALUES ('19200000-0000-4000-8000-000000000001','add-upgrade',1);
INSERT INTO serverpod_calendar_event(id,"calendarId",revision)
VALUES ('19200000-0000-4000-8000-000000000002','19200000-0000-4000-8000-000000000001',1);
INSERT INTO serverpod_calendar_invitation
(id,recurring,"scopeKey","recipientKey","correlationDigest",uid,organizer,revision,
 stamp,digest,"createdAt","updatedAt")
VALUES ('19200000-0000-4000-8000-000000000003',true,'add-upgrade','fixture',
 repeat('1',64),'synthetic@example.invalid','mailto:organizer@example.invalid',
 2,'2026-11-28',repeat('2',64),'2026-11-28','2026-11-28');
INSERT INTO serverpod_calendar_invitation_source
(id,"entryId","normalizedSource","byteCount",digest,stamp,outcome,"receivedAt")
VALUES ('19200000-0000-4000-8000-000000000004','19200000-0000-4000-8000-000000000003',
 'synthetic',9,repeat('2',64),'2026-11-28','selected','2026-11-28');
UPDATE serverpod_calendar_invitation
SET "currentSourceId"='19200000-0000-4000-8000-000000000004'
WHERE id='19200000-0000-4000-8000-000000000003';
INSERT INTO serverpod_calendar_invitation_link
(id,"scopeKey","recipientKey",uid,organizer,"correlationDigest","invitationId","sourceId","sourceDigest",
 stamp,"calendarId","eventId","requestDigest","eventRevision","invitationRevision","adoptedAt")
VALUES ('19200000-0000-4000-8000-000000000005','add-upgrade','fixture','synthetic@example.invalid',
 'mailto:organizer@example.invalid',repeat('1',64),'19200000-0000-4000-8000-000000000003',
 '19200000-0000-4000-8000-000000000004',repeat('2',64),'2026-11-28',
 '19200000-0000-4000-8000-000000000001','19200000-0000-4000-8000-000000000002',
 repeat('3',64),1,2,'2026-11-28');
CREATE VIEW add_upgrade_history AS SELECT jsonb_build_array(
 (SELECT to_jsonb(i) FROM serverpod_calendar_invitation i),
 (SELECT to_jsonb(s) FROM serverpod_calendar_invitation_source s),
 (SELECT to_jsonb(l) FROM serverpod_calendar_invitation_link l)) AS history;
CREATE TABLE before_add_upgrade AS TABLE add_upgrade_history;
""")
    sql(database, (current / "migration.sql").read_text(encoding="utf-8"))
    sql(database, check)
    sql(database, """
DO $preserved$
BEGIN
 IF (SELECT history FROM before_add_upgrade) IS DISTINCT FROM
    (SELECT history FROM add_upgrade_history)
 THEN RAISE EXCEPTION 'ADD upgrade changed invitation, source or permanent link history'; END IF;
END;
$preserved$;
""")
    fresh = f"{database}_known_add_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_known_add_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (current / "definition.sql").read_text(encoding="utf-8"))
        sql(fresh, check)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: ADD fresh and upgrade schemas include three empty private tables and preserve invitation, source and permanent link history.")


def verify_organizer_counter_upgrade(database):
    migrations = SERVER / "migrations"
    prior = migrations / "20261128201237239-known-series-event-add"
    current = migrations / "20261128204846660-organizer-event-counter"
    check = """
DO $counter$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_counter_proposal)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_counter_ingress)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_counter_decline)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_counter_attempt)
 THEN RAISE EXCEPTION 'Migration invented counterproposal or delivery state'; END IF;
 IF (SELECT count(*) FROM pg_constraint WHERE contype='f'
 AND conrelid IN ('serverpod_calendar_counter_proposal'::regclass,
 'serverpod_calendar_counter_ingress'::regclass,
 'serverpod_calendar_counter_decline'::regclass,
 'serverpod_calendar_counter_attempt'::regclass)) <> 7
 THEN RAISE EXCEPTION 'Counter publication, proposal or attempt references are missing'; END IF;
END;
$counter$;
"""
    sql(database, (prior / "definition.sql").read_text(encoding="utf-8"))
    sql(database, """
INSERT INTO serverpod_calendar_identity(id,"scopeKey",revision)
VALUES ('19300000-0000-4000-8000-000000000001','counter-upgrade',1);
INSERT INTO serverpod_calendar_event(id,"calendarId",revision)
VALUES ('19300000-0000-4000-8000-000000000002','19300000-0000-4000-8000-000000000001',2);
INSERT INTO serverpod_calendar_scheduling_meeting
(id,"scopeKey","calendarId","eventId","organizerAddress","authorityRef",revision,generation,"latestPublicationId","createdAt","updatedAt")
VALUES ('19300000-0000-4000-8000-000000000003','counter-upgrade','19300000-0000-4000-8000-000000000001',
 '19300000-0000-4000-8000-000000000002','mailto:organizer@example.invalid','fixture',2,1,
 '19300000-0000-4000-8000-000000000004','2026-11-28','2026-11-28');
INSERT INTO serverpod_calendar_scheduling_publication
(id,"scopeKey","meetingId",generation,method,"protocolUid",sequence,stamp,snapshot,projection,payload,
 "payloadDigest",recipients,"commandId","actorId","requestDigest","expectedRevision","eventRevision","createdAt","expiresAt",outcome)
VALUES ('19300000-0000-4000-8000-000000000004','counter-upgrade','19300000-0000-4000-8000-000000000003',
 1,'REQUEST','fixture@example.invalid',0,'2026-11-28','fixture snapshot','fixture projection','fixture payload',
 repeat('1',64),'["mailto:attendee@example.invalid"]','19300000-0000-4000-8000-000000000005',
 'fixture',repeat('2',64),1,2,'2026-11-28','2026-12-05','accepted');
CREATE VIEW counter_upgrade_history AS SELECT jsonb_build_array(
 (SELECT to_jsonb(b) FROM serverpod_calendar_scheduling_meeting b),
 (SELECT to_jsonb(p) FROM serverpod_calendar_scheduling_publication p)) AS history;
CREATE TABLE before_counter_upgrade AS TABLE counter_upgrade_history;
""")
    sql(database, (current / "migration.sql").read_text(encoding="utf-8"))
    sql(database, check)
    sql(database, """
DO $preserved$
BEGIN
 IF (SELECT history FROM before_counter_upgrade) IS DISTINCT FROM
    (SELECT history FROM counter_upgrade_history)
 THEN RAISE EXCEPTION 'COUNTER upgrade changed organizer binding or publication history'; END IF;
END;
$preserved$;
""")
    fresh = f"{database}_counter_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_counter_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (current / "definition.sql").read_text(encoding="utf-8"))
        sql(fresh, check)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: COUNTER fresh and upgrade schemas include four empty private tables and preserve organizer binding and REQUEST history.")


def verify_attendee_counter_upgrade(database):
    migrations = SERVER / "migrations"
    prior = migrations / "20261128204846660-organizer-event-counter"
    current = migrations / "20261129114534190-attendee-event-counter"
    check = """
DO $counter$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_attendee_counter)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_attendee_counter_attempt)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_attendee_counter_decline)
 THEN RAISE EXCEPTION 'Migration invented private negotiation state'; END IF;
 IF (SELECT count(*) FROM pg_constraint WHERE contype='f'
 AND conrelid IN ('serverpod_calendar_attendee_counter'::regclass,
 'serverpod_calendar_attendee_counter_attempt'::regclass,
 'serverpod_calendar_attendee_counter_decline'::regclass)) <> 4
 THEN RAISE EXCEPTION 'Attendee COUNTER source or proposal references are missing'; END IF;
END;
$counter$;
"""
    sql(database, (prior / "definition.sql").read_text(encoding="utf-8"))
    sql(database, """
INSERT INTO serverpod_calendar_invitation
 (id,"scopeKey","recipientKey","correlationDigest",uid,organizer,revision,kind,stamp,"targetKey",
  digest,"createdAt","updatedAt")
VALUES ('19400000-0000-4000-8000-000000000001','upgrade-counter','fixture',
 repeat('1',64),'fixture@example.invalid','mailto:organizer@example.invalid',
 1,'request','2026-11-29','master',repeat('2',64),'2026-11-29','2026-11-29');
INSERT INTO serverpod_calendar_invitation_source
 (id,"entryId",stamp,digest,"normalizedSource","byteCount",outcome,"receivedAt")
VALUES ('19400000-0000-4000-8000-000000000002','19400000-0000-4000-8000-000000000001',
 '2026-11-29',repeat('2',64),'fixture source',14,'selected','2026-11-29');
UPDATE serverpod_calendar_invitation
 SET "currentSourceId"='19400000-0000-4000-8000-000000000002';
CREATE VIEW attendee_counter_upgrade_history AS SELECT jsonb_build_array(
 (SELECT to_jsonb(i) FROM serverpod_calendar_invitation i),
 (SELECT to_jsonb(s) FROM serverpod_calendar_invitation_source s)) AS history;
CREATE TABLE before_attendee_counter_upgrade AS TABLE attendee_counter_upgrade_history;
""")
    sql(database, (current / "migration.sql").read_text(encoding="utf-8"))
    sql(database, check)
    sql(database, """
DO $preserved$
BEGIN
 IF (SELECT history FROM before_attendee_counter_upgrade) IS DISTINCT FROM
    (SELECT history FROM attendee_counter_upgrade_history)
 THEN RAISE EXCEPTION 'Attendee COUNTER upgrade changed invitation or source'; END IF;
END;
$preserved$;
""")
    fresh = f"{database}_attendee_counter_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_attendee_counter_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (current / "definition.sql").read_text(encoding="utf-8"))
        sql(fresh, check)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: Attendee COUNTER fresh and upgrade schemas include three empty private tables and preserve invitation source history.")


def verify_organizer_add_upgrade(database):
    migrations = SERVER / "migrations"
    prior = migrations / "20261129114534190-attendee-event-counter"
    current = migrations / "20261129123942051-organizer-event-add"
    check = """
DO $organizer_add$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_organizer_add)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_organizer_add_delivery)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_organizer_add_attempt)
 THEN RAISE EXCEPTION 'Migration invented organizer ADD state'; END IF;
 IF (SELECT count(*) FROM pg_constraint WHERE contype='f'
 AND conrelid IN ('serverpod_calendar_organizer_add'::regclass,
 'serverpod_calendar_organizer_add_delivery'::regclass,
 'serverpod_calendar_organizer_add_attempt'::regclass)) <> 5
 THEN RAISE EXCEPTION 'ADD publication or delivery references are missing'; END IF;
END;
$organizer_add$;
"""
    sql(database, (prior / "definition.sql").read_text(encoding="utf-8"))
    sql(database, """
INSERT INTO serverpod_calendar_identity(id,"scopeKey",revision)
VALUES ('19500000-0000-4000-8000-000000000001','add-upgrade',1);
INSERT INTO serverpod_calendar_event(id,"calendarId",revision)
VALUES ('19500000-0000-4000-8000-000000000002','19500000-0000-4000-8000-000000000001',2);
INSERT INTO serverpod_calendar_scheduling_meeting
(id,"scopeKey","calendarId","eventId","organizerAddress","authorityRef",revision,generation,"latestPublicationId","createdAt","updatedAt")
VALUES ('19500000-0000-4000-8000-000000000003','add-upgrade','19500000-0000-4000-8000-000000000001',
 '19500000-0000-4000-8000-000000000002','mailto:organizer@example.invalid','fixture',2,1,
 '19500000-0000-4000-8000-000000000004','2026-11-29','2026-11-29');
INSERT INTO serverpod_calendar_scheduling_publication
(id,"scopeKey","meetingId",generation,method,"protocolUid",sequence,stamp,snapshot,projection,payload,
 "payloadDigest",recipients,"commandId","actorId","requestDigest","expectedRevision","eventRevision","createdAt","expiresAt",outcome)
VALUES ('19500000-0000-4000-8000-000000000004','add-upgrade','19500000-0000-4000-8000-000000000003',
 1,'REQUEST','fixture@example.invalid',0,'2026-11-29','fixture snapshot','fixture projection','fixture payload',
 repeat('1',64),'["mailto:attendee@example.invalid"]','19500000-0000-4000-8000-000000000005',
 'fixture',repeat('2',64),1,2,'2026-11-29','2026-12-06','accepted');
CREATE VIEW organizer_add_upgrade_history AS SELECT jsonb_build_array(
 (SELECT to_jsonb(m) FROM serverpod_calendar_scheduling_meeting m),
 (SELECT to_jsonb(p) FROM serverpod_calendar_scheduling_publication p)) AS history;
CREATE TABLE before_organizer_add_upgrade AS TABLE organizer_add_upgrade_history;
""")
    sql(database, (current / "migration.sql").read_text(encoding="utf-8"))
    sql(database, check)
    sql(database, """
DO $preserved$
BEGIN
 IF (SELECT history FROM before_organizer_add_upgrade) IS DISTINCT FROM
    (SELECT history FROM organizer_add_upgrade_history)
 THEN RAISE EXCEPTION 'Organizer ADD upgrade changed the meeting or full REQUEST'; END IF;
END;
$preserved$;
""")
    fresh = f"{database}_organizer_add_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_organizer_add_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (current / "definition.sql").read_text(encoding="utf-8"))
        sql(fresh, check)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: organizer ADD fresh and upgraded schemas include three empty tables, five references and preserved REQUEST history.")


def verify_instance_refresh_upgrade(database):
    verify_organizer_add_upgrade(database)
    current = SERVER / "migrations/20261129184242730-single-occurrence-refresh"
    sql(database, """
INSERT INTO serverpod_calendar_refresh_request
(id,"scopeKey","meetingId",namespace,"deliveryKey","originReference","sourceDigest",
 "attendeeAddress","sourceStamp",comments,"receivedAt","expiresAt")
VALUES ('19700000-0000-4000-8000-000000000001','add-upgrade',
 '19500000-0000-4000-8000-000000000003','synthetic','legacy-refresh','fixture',
 repeat('3',64),'mailto:attendee@example.invalid','2026-11-29','[]','2026-11-29','2026-12-06');
INSERT INTO serverpod_calendar_refresh_resend
(id,"scopeKey","meetingId","requestId","commandId","actorId","publicationId",generation,
 "payloadDigest","recipientAddress","routeRef","createdAt","expiresAt","nextAttemptAt")
VALUES ('19700000-0000-4000-8000-000000000002','add-upgrade',
 '19500000-0000-4000-8000-000000000003','19700000-0000-4000-8000-000000000001',
 '19700000-0000-4000-8000-000000000003','fixture','19500000-0000-4000-8000-000000000004',
 1,repeat('1',64),'mailto:attendee@example.invalid','fixture-route','2026-11-29','2026-12-06','2026-11-29');
CREATE TABLE before_instance_refresh AS SELECT
 (SELECT to_jsonb(r) FROM serverpod_calendar_refresh_request r) AS request,
 (SELECT to_jsonb(r) FROM serverpod_calendar_refresh_resend r) AS resend;
""")
    sql(database, (current / "migration.sql").read_text(encoding="utf-8"))
    check = """
DO $instance_refresh$
BEGIN
 IF (SELECT count(*) FROM information_schema.columns
     WHERE table_schema='public' AND is_nullable='YES' AND
       ((table_name='serverpod_calendar_refresh_request' AND
         column_name='originalStart' AND data_type='json') OR
        (table_name='serverpod_calendar_refresh_resend' AND
         column_name IN ('instancePayload','instancePayloadDigest') AND data_type='text'))) <> 3
 THEN RAISE EXCEPTION 'Single occurrence REFRESH fields differ'; END IF;
END;
$instance_refresh$;
"""
    sql(database, check)
    sql(database, """
DO $preserved$
BEGIN
 IF (SELECT count(*) FROM serverpod_calendar_refresh_request) <> 1 OR
    (SELECT count(*) FROM serverpod_calendar_refresh_resend) <> 1 OR
    (SELECT to_jsonb(r)-'originalStart' FROM serverpod_calendar_refresh_request r)
      IS DISTINCT FROM (SELECT request FROM before_instance_refresh) OR
    (SELECT to_jsonb(r)-'instancePayload'-'instancePayloadDigest' FROM serverpod_calendar_refresh_resend r)
      IS DISTINCT FROM (SELECT resend FROM before_instance_refresh) OR
    EXISTS (SELECT 1 FROM serverpod_calendar_refresh_request WHERE "originalStart" IS NOT NULL) OR
    EXISTS (SELECT 1 FROM serverpod_calendar_refresh_resend
      WHERE "instancePayload" IS NOT NULL OR "instancePayloadDigest" IS NOT NULL)
 THEN RAISE EXCEPTION 'Single occurrence REFRESH upgrade altered master history'; END IF;
END;
$preserved$;
""")
    fresh = f"{database}_instance_refresh_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_instance_refresh_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (current / "definition.sql").read_text(encoding="utf-8"))
        sql(fresh, check)
        verify_refresh_schema(fresh)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: Single occurrence REFRESH nullable fields match fresh and populated upgrade schemas and preserve master review and resend rows.")


def verify_instance_counter_upgrade(database):
    verify_instance_refresh_upgrade(database)
    current = SERVER / "migrations/20261129191033955-single-occurrence-counter"
    sql(database, """
INSERT INTO serverpod_calendar_counter_proposal
(id,"scopeKey","meetingId","publicationId",generation,"attendeeAddress","originReference",
 source,"sourceDigest","sourceStamp",timing,"receivedAt","expiresAt")
VALUES ('19800000-0000-4000-8000-000000000001','add-upgrade',
 '19500000-0000-4000-8000-000000000003','19500000-0000-4000-8000-000000000004',
 1,'mailto:attendee@example.invalid','fixture','fixture counter',repeat('4',64),
 '2026-11-29','{"kind":"date","start":{"year":2030,"month":1,"day":1}}',
 '2026-11-29','2026-12-06');
CREATE TABLE before_instance_counter AS SELECT to_jsonb(p) AS proposal
FROM serverpod_calendar_counter_proposal p;
""")
    sql(database, (current / "migration.sql").read_text(encoding="utf-8"))
    check = """
DO $instance_counter$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM information_schema.columns
     WHERE table_schema='public' AND is_nullable='YES'
       AND table_name='serverpod_calendar_counter_proposal'
       AND column_name='originalStart' AND data_type='json')
 THEN RAISE EXCEPTION 'Single occurrence COUNTER original differs'; END IF;
END;
$instance_counter$;
"""
    sql(database, check)
    sql(database, """
DO $preserved$
BEGIN
 IF (SELECT count(*) FROM serverpod_calendar_counter_proposal) <> 1 OR
    (SELECT to_jsonb(p)-'originalStart' FROM serverpod_calendar_counter_proposal p)
      IS DISTINCT FROM (SELECT proposal FROM before_instance_counter) OR
    EXISTS (SELECT 1 FROM serverpod_calendar_counter_proposal WHERE "originalStart" IS NOT NULL)
 THEN RAISE EXCEPTION 'Single occurrence COUNTER upgrade altered scalar history'; END IF;
END;
$preserved$;
""")
    fresh = f"{database}_instance_counter_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_instance_counter_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (current / "definition.sql").read_text(encoding="utf-8"))
        sql(fresh, check)
        sql(fresh, """
DO $empty$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_counter_proposal)
 THEN RAISE EXCEPTION 'Fresh single occurrence COUNTER inventory is populated'; END IF;
END;
$empty$;
""")
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: Single occurrence COUNTER fresh and populated upgrade schemas preserve scalar proposals and use one nullable typed original.")


def verify_reply_batch_upgrade(database):
    migrations = SERVER / "migrations"
    before = migrations / "20261129191033955-single-occurrence-counter"
    after = migrations / "20261130150108049-finite-suffix-reply-intake"
    sql(database, (before / "definition.sql").read_text(encoding="utf-8"))
    seed_scalar_reply_upgrade(database)
    sql(database, (after / "migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_reply_batch$
BEGIN
 IF EXISTS (SELECT 1 FROM instance_source_guard g
    LEFT JOIN serverpod_calendar_scheduling_reply_source s USING(id)
    WHERE s.id IS NULL OR to_jsonb(s)-'batchReceiptId' IS DISTINCT FROM g.payload
       OR s."batchReceiptId" IS NOT NULL)
 OR EXISTS (SELECT 1 FROM instance_response_guard g
    LEFT JOIN serverpod_calendar_scheduling_attendee_response r USING(id)
    WHERE r.id IS NULL OR to_jsonb(r) IS DISTINCT FROM g.payload)
 OR EXISTS (SELECT 1 FROM instance_receipt_guard g
    LEFT JOIN serverpod_calendar_scheduling_reply_receipt r USING(id)
    WHERE r.id IS NULL OR to_jsonb(r) IS DISTINCT FROM g.payload)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_scheduling_reply_batch)
 THEN RAISE EXCEPTION 'Grouped REPLY upgrade altered scalar evidence'; END IF;
END;
$verify_reply_batch$;
""")
    fresh = f"{database}_reply_batch_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_reply_batch_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (after / "definition.sql").read_text(encoding="utf-8"))
        schema = """
DO $reply_batch_schema$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_scheduling_reply_batch)
 OR NOT EXISTS (SELECT 1 FROM information_schema.columns
    WHERE table_name='serverpod_calendar_scheduling_reply_source'
      AND column_name='batchReceiptId' AND data_type='uuid' AND is_nullable='YES')
 OR (SELECT count(*) FROM pg_constraint WHERE lower(conname) IN (
      'serverpod_calendar_scheduling_reply_batch_fk_0',
      'serverpod_calendar_scheduling_reply_batch_fk_1',
      'serverpod_calendar_scheduling_reply_source_fk_1')) <> 3
 THEN RAISE EXCEPTION 'Grouped REPLY private schema differs'; END IF;
END;
$reply_batch_schema$;
"""
        sql(fresh, schema)
        sql(database, schema)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: Grouped REPLY fresh and populated schemas preserve scalar source, response and receipt evidence.")


def seed_task_cutoff_upgrade(database):
    sql(database, """
INSERT INTO serverpod_calendar_identity (id,"scopeKey",revision)
VALUES ('20300000-0000-4000-8000-000000000001','task-cutoff-upgrade',1);
INSERT INTO serverpod_calendar_task (id,"calendarId",revision)
VALUES ('20300000-0000-4000-8000-000000000002','20300000-0000-4000-8000-000000000001',3);
INSERT INTO serverpod_calendar_task_data
("taskId","calendarId","protocolUid","uidDigest","protocolVersion",content,progress,assignees,"createdAt","updatedAt")
VALUES ('20300000-0000-4000-8000-000000000002','20300000-0000-4000-8000-000000000001',
 'synthetic-task',repeat('1',64),'{"sequence":2,"stamp":"2026-03-01T00:00:00Z"}',
 '{"summary":"Synthetic recurring task","timing":{"kind":"date","start":{"year":2026,"month":3,"day":1}}}',
 '{"status":"needsAction","percentComplete":0}','[]','2026-03-01','2026-03-01');
INSERT INTO serverpod_calendar_task_occurrence ("taskId","originalKey","originalStart",progress)
VALUES ('20300000-0000-4000-8000-000000000002','synthetic-original',
 '{"kind":"date","start":{"year":2026,"month":3,"day":1}}',
 '{"status":"completed","percentComplete":100,"completedAt":"2026-03-01T00:00:00Z"}');
""")


def verify_task_cutoff_upgrade(database):
    migrations = SERVER / "migrations"
    before = migrations / "20261130150108049-finite-suffix-reply-intake"
    after = migrations / "20261130203322345-native-task-future-cancellation"
    sql(database, (before / "definition.sql").read_text(encoding="utf-8"))
    seed_task_cutoff_upgrade(database)
    sql(database, """
CREATE TABLE before_task_cutoff AS SELECT to_jsonb(t) AS content FROM serverpod_calendar_task_data t;
CREATE TABLE before_task_cutoff_occ AS SELECT to_jsonb(t) AS content FROM serverpod_calendar_task_occurrence t;
""")
    sql(database, (after / "migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $task_cutoff_preserved$
BEGIN
 IF (SELECT to_jsonb(t)-'cancelledFrom' FROM serverpod_calendar_task_data t)
      IS DISTINCT FROM (SELECT content FROM before_task_cutoff)
 OR (SELECT to_jsonb(t) FROM serverpod_calendar_task_occurrence t)
      IS DISTINCT FROM (SELECT content FROM before_task_cutoff_occ)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_task_data WHERE "cancelledFrom" IS NOT NULL)
 THEN RAISE EXCEPTION 'Task cutoff upgrade changed existing task or progress evidence'; END IF;
END;
$task_cutoff_preserved$;
""")
    fresh = f"{database}_task_cutoff_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_task_cutoff_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (after / "definition.sql").read_text(encoding="utf-8"))
        schema = """
DO $task_cutoff_schema$
BEGIN
 IF to_regclass('serverpod_calendar_scheduling_reply_batch') IS NULL
 OR NOT EXISTS (SELECT 1 FROM information_schema.columns
    WHERE table_name='serverpod_calendar_task_data'
      AND column_name='cancelledFrom' AND data_type='json' AND is_nullable='YES')
 THEN RAISE EXCEPTION 'Task cutoff schema differs from generated definition'; END IF;
END;
$task_cutoff_schema$;
"""
        sql(fresh, schema)
        sql(database, schema)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: task cutoff fresh and populated schemas preserve task and occurrence progress.")


def verify_suffix_response_upgrade(database):
    migrations = SERVER / "migrations"
    before = migrations / "20261130203322345-native-task-future-cancellation"
    after = migrations / "20261201062720972-finite-suffix-attendee-response"
    sql(database, (before / "definition.sql").read_text(encoding="utf-8"))
    seed_task_cutoff_upgrade(database)
    sql(database, """
UPDATE serverpod_calendar_task_data
SET "cancelledFrom"='{"kind":"date","start":{"year":2026,"month":3,"day":1}}';
CREATE TABLE suffix_task_guard AS
SELECT to_jsonb(t) AS task,to_jsonb(o) AS occurrence
FROM serverpod_calendar_task_data t
JOIN serverpod_calendar_task_occurrence o ON o."taskId"=t."taskId";
INSERT INTO serverpod_calendar_invitation
(id,"scopeKey","recipientKey","correlationDigest",uid,organizer,recurring,revision,
 "currentSourceId",kind,sequence,stamp,digest,"createdAt","updatedAt")
VALUES('20400000-0000-4000-8000-000000000001','synthetic-upgrade','alice',
 repeat('1',64),'suffix-upgrade@example.invalid','mailto:organizer@example.invalid',
 true,1,'20400000-0000-4000-8000-000000000002','request',1,'2026-01-01',
 repeat('2',64),'2026-01-01','2026-01-01');
INSERT INTO serverpod_calendar_invitation_source
(id,"entryId","normalizedSource","byteCount",digest,sequence,stamp,outcome,"receivedAt")
VALUES('20400000-0000-4000-8000-000000000002','20400000-0000-4000-8000-000000000001',
 'Synthetic retained REQUEST',26,repeat('2',64),1,'2026-01-01','selected','2026-01-01');
""")
    seed_attendee_response_upgrade(database)
    sql(database, """
DO $snapshot_suffix$
BEGIN
 IF (SELECT count(*) FROM serverpod_calendar_invitation_response_attempt)<>1
 OR (SELECT count(*) FROM serverpod_calendar_invitation_response_state)<>1
 OR (SELECT count(*) FROM serverpod_calendar_invitation_response)<>1
 THEN RAISE EXCEPTION 'Missing scalar fixtures'; END IF;
END;
$snapshot_suffix$;
CREATE TABLE suffix_upgrade_guard AS
SELECT to_jsonb(s) AS state,to_jsonb(r) AS response,to_jsonb(a) AS attempt
FROM serverpod_calendar_invitation_response_attempt a
JOIN serverpod_calendar_invitation_response r ON r.id=a."responseId"
JOIN serverpod_calendar_invitation_response_state s ON s.id=r."stateId";
""")
    sql(database, (after / "migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_suffix$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM suffix_upgrade_guard g
    JOIN serverpod_calendar_invitation_response_attempt a ON a.id=(g.attempt->>'id')::uuid
    JOIN serverpod_calendar_invitation_response r ON r.id=a."responseId"
    JOIN serverpod_calendar_invitation_response_state s ON s.id=r."stateId"
    WHERE to_jsonb(s)=g.state AND to_jsonb(r)=g.response AND to_jsonb(a)=g.attempt)
 THEN RAISE EXCEPTION 'Suffix migration changed retained scalar state, delivery or attempt'; END IF;
 IF NOT EXISTS (SELECT 1 FROM suffix_task_guard g
    JOIN serverpod_calendar_task_data t ON to_jsonb(t)=g.task
    JOIN serverpod_calendar_task_occurrence o ON o."taskId"=t."taskId"
    WHERE to_jsonb(o)=g.occurrence AND t."cancelledFrom" IS NOT NULL)
 THEN RAISE EXCEPTION 'Suffix migration changed the task cutoff or occurrence progress'; END IF;
END;
$verify_suffix$;
""")
    fresh = f"{database}_suffix_fresh"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_suffix_fresh", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (after / "definition.sql").read_text(encoding="utf-8"))
        schema = """
DO $suffix_schema$
BEGIN
 IF EXISTS(SELECT 1 FROM calendar_inv_suffix_response)
 OR EXISTS(SELECT 1 FROM calendar_inv_suffix_attempt)
 OR NOT EXISTS (SELECT 1 FROM information_schema.columns
    WHERE table_name='serverpod_calendar_task_data'
      AND column_name='cancelledFrom' AND data_type='json' AND is_nullable='YES')
 OR (SELECT count(*) FROM pg_constraint WHERE
   conrelid IN ('calendar_inv_suffix_response'::regclass, 'calendar_inv_suffix_attempt'::regclass)
   AND contype='f' AND confdeltype='a' AND convalidated)<>4
 THEN RAISE EXCEPTION 'Suffix migration invented history or lacks retention links'; END IF;
END;
$suffix_schema$;
"""
        sql(fresh, schema)
        sql(database, schema)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: Fresh and populated suffix upgrade preserves saved task cutoffs, occurrence progress and scalar responses and attempts.")

def verify_task_future_content_upgrade(database):
    migrations = SERVER / "migrations"
    before = migrations / "20261201062720972-finite-suffix-attendee-response"
    after = migrations / "20261201112953854-native-task-future-content"
    sql(database, (before / "definition.sql").read_text(encoding="utf-8"))
    seed_task_cutoff_upgrade(database)
    sql(database, """
UPDATE serverpod_calendar_task_data
SET "cancelledFrom"='{"kind":"date","start":{"year":2026,"month":3,"day":1}}';
CREATE TABLE future_task_guard AS SELECT to_jsonb(t) AS payload FROM serverpod_calendar_task_data t;
CREATE TABLE future_occurrence_guard AS SELECT to_jsonb(o) AS payload FROM serverpod_calendar_task_occurrence o;
""")
    sql(database, (after / "migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $future_content_preserved$
BEGIN
 IF (SELECT to_jsonb(t) FROM serverpod_calendar_task_data t)
      IS DISTINCT FROM (SELECT payload FROM future_task_guard)
 OR (SELECT to_jsonb(o)-'futureContentRules' FROM serverpod_calendar_task_occurrence o)
      IS DISTINCT FROM (SELECT payload FROM future_occurrence_guard)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_task_occurrence WHERE "futureContentRules" IS NOT NULL)
 THEN RAISE EXCEPTION 'Future content upgrade changed retained cutoff or progress'; END IF;
END;
$future_content_preserved$;
""")
    fresh = f"{database}_future_content"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_future_content", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (after / "definition.sql").read_text(encoding="utf-8"))
        schema = """
DO $future_content_schema$
BEGIN
 IF to_regclass('calendar_inv_suffix_response') IS NULL
 OR NOT EXISTS (SELECT 1 FROM information_schema.columns
   WHERE table_name='serverpod_calendar_task_occurrence'
     AND column_name='futureContentRules' AND data_type='json' AND is_nullable='YES')
 THEN RAISE EXCEPTION 'Future content schema differs from generated definition'; END IF;
END;
$future_content_schema$;
"""
        sql(fresh, schema)
        sql(database, schema)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: Fresh and populated future-content migrations preserve cutoff and occurrence progress.")



def verify_event_future_content_upgrade(database):
    migrations = SERVER / "migrations"
    before = migrations / "20261201112953854-native-task-future-content"
    after = migrations / "20261202052710063-native-event-future-content"
    sql(database, (before / "definition.sql").read_text(encoding="utf-8"))
    sql(database, """
INSERT INTO serverpod_calendar_identity (id,"scopeKey",revision)
VALUES ('20300000-0000-4000-8000-000000000001','event-future-upgrade',1);
INSERT INTO serverpod_calendar_event (id,"calendarId",revision)
VALUES ('20300000-0000-4000-8000-000000000002','20300000-0000-4000-8000-000000000001',5);
INSERT INTO serverpod_calendar_event_data
("eventId","calendarId","protocolUid","uidDigest","protocolState","timingOverrides",content,"createdAt","updatedAt")
VALUES ('20300000-0000-4000-8000-000000000002','20300000-0000-4000-8000-000000000001',
 'synthetic-event',repeat('1',64),'{"version":{"sequence":3,"stamp":"2026-03-01T00:00:00Z"},"overrides":[]}',
 '{"singles":[],"future":[],"cancelledFrom":{"kind":"date","start":{"year":2026,"month":3,"day":3}}}',
 '{"summary":"Retained event","timing":{"kind":"date","start":{"year":2026,"month":3,"day":1}}}',
 '2026-03-01','2026-03-02');
CREATE TABLE old_event_future_data AS SELECT to_jsonb(e) AS payload FROM serverpod_calendar_event_data e;
CREATE TABLE old_event_future_identity AS SELECT to_jsonb(e) AS payload FROM serverpod_calendar_event e;
""")
    sql(database, (after / "migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $event_future$
BEGIN
 IF (SELECT to_jsonb(e)-'futureContentRules' FROM serverpod_calendar_event_data e)
      IS DISTINCT FROM (SELECT payload FROM old_event_future_data)
 OR (SELECT to_jsonb(e) FROM serverpod_calendar_event e)
      IS DISTINCT FROM (SELECT payload FROM old_event_future_identity)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_event_data WHERE "futureContentRules" IS NOT NULL)
 THEN RAISE EXCEPTION 'Future content upgrade changed the retained event state'; END IF;
END;
$event_future$;
""")
    fresh = f"{database}_event_future"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+_event_future", fresh)
    sql("postgres", f"CREATE DATABASE {fresh};")
    try:
        sql(fresh, (after / "definition.sql").read_text(encoding="utf-8"))
        schema = """
DO $event_future_schema$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM information_schema.columns
   WHERE table_name='serverpod_calendar_event_data'
     AND column_name='futureContentRules' AND data_type='json' AND is_nullable='YES')
 THEN RAISE EXCEPTION 'Missing nullable future content column'; END IF;
END;
$event_future_schema$;
"""
        sql(fresh, schema)
        sql(database, schema)
    finally:
        sql("postgres", f"DROP DATABASE {fresh};")
    print("PASS: Fresh and populated event future-content migrations preserve legacy event state.")


def verify_detached_bundle_upgrade(database):
    previous = SERVER / "migrations/20261219190011691-serverpod-4-2-0"
    migration = SERVER / "migrations/20261220185242068-adr-0210-detached-bundle"
    sql(database, (previous / "definition.sql").read_text(encoding="utf-8"))
    sql(database, """
WITH calendar AS (
 INSERT INTO serverpod_calendar_identity ("scopeKey", revision)
 VALUES ('detached-bundle-upgrade',1) RETURNING id
), event AS (
 INSERT INTO serverpod_calendar_event ("calendarId",revision)
 SELECT id, 2 FROM calendar CROSS JOIN generate_series(1,2)
 RETURNING id,"calendarId"
), link AS (
 INSERT INTO serverpod_calendar_invitation_link (
   "bundledRequest","scopeKey","recipientKey",uid,organizer,"correlationDigest",
   "invitationId","sourceId","sourceDigest",stamp,"calendarId","eventId",
   "requestDigest","eventRevision","invitationRevision","adoptedAt")
 SELECT true,'detached-bundle-upgrade','recipient',id::text,'mailto:organizer@example.invalid',
   id::text,gen_random_uuid(),gen_random_uuid(),repeat('a',64),now(),"calendarId",id,
   repeat('b',64),1,2,now()
 FROM event RETURNING *
)
INSERT INTO serverpod_calendar_invitation_application (
  kind,"scopeKey","recipientKey","linkId",revision,"invitationId","sourceId",digest,
  sequence,stamp,"baselineDigest","creationDigest","eventRevision","invitationRevision",
  "appliedAt","requestDigest","resultId")
SELECT 'requestBundle',"scopeKey","recipientKey",id,1,"invitationId","sourceId",repeat('c',64),
  CASE WHEN row_number() OVER (ORDER BY id)=1 THEN NULL ELSE 0 END,
  stamp,repeat('d',64),repeat('e',64),2,3,now(),repeat('f',64),gen_random_uuid()
FROM link;
CREATE TABLE detached_checkpoint_before AS
 SELECT id,to_jsonb(checkpoint) AS payload FROM serverpod_calendar_invitation_application checkpoint;
""")
    sql(database, (migration / "migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify_detached_checkpoint$
BEGIN
 IF (SELECT count(*) FROM serverpod_calendar_invitation_application) <> 2
 OR EXISTS (
   SELECT FROM detached_checkpoint_before before
   LEFT JOIN serverpod_calendar_invitation_application checkpoint USING (id)
   WHERE checkpoint.id IS NULL OR checkpoint."targetOriginal" IS NOT NULL
     OR (to_jsonb(checkpoint)-'targetOriginal') IS DISTINCT FROM before.payload
 ) THEN
   RAISE EXCEPTION 'Detached checkpoint migration changed existing source or receipt evidence';
 END IF;
END;
$verify_detached_checkpoint$;
""")
    print("PASS: additive detached bundle checkpoint migration preserves both populated records.")


def verify_subject_freebusy_upgrade(database):
    previous = SERVER / "migrations/20261220185242068-adr-0210-detached-bundle"
    migration = SERVER / "migrations/20261221191335819-adr-0208-subject-publish"
    sql(database, (previous / "definition.sql").read_text(encoding="utf-8"))
    sql(database, """
WITH calendar AS (
  INSERT INTO serverpod_calendar_identity ("scopeKey", revision)
  VALUES ('subject-publish-upgrade', 1) RETURNING id
), event AS (
  INSERT INTO serverpod_calendar_event ("calendarId", revision)
  SELECT id, 1 FROM calendar RETURNING id, "calendarId"
), command AS (
  INSERT INTO serverpod_calendar_fb_command (
    "scopeKey","ownerKey","commandId","criteriaDigest",method,action,
    "calendarId",stamp,payload,"payloadDigest","byteCount",generation,receipt,
    "createdAt","expiresAt")
  SELECT 'subject-publish-upgrade','owner',gen_random_uuid(),repeat('a',64),
    'publish','publish',"calendarId",now(),'retained',repeat('b',64),8,1,
    '{}',now(),now()+interval '10 minutes' FROM event RETURNING *
)
INSERT INTO serverpod_calendar_fb_source_ref (
  "scopeKey","ownerKey","commandId","sourceKey","eventId",revision,"contentDigest")
SELECT command."scopeKey",command."ownerKey",command.id,'event:'||event.id,
  event.id,1,repeat('c',64) FROM command CROSS JOIN event;
CREATE TABLE old_freebusy AS
  SELECT to_jsonb(c) AS command, to_jsonb(r) AS reference
  FROM serverpod_calendar_fb_command c
  JOIN serverpod_calendar_fb_source_ref r ON r."commandId" = c.id;
""")
    sql(database, (migration / "migration.sql").read_text(encoding="utf-8"))
    sql(database, """
DO $verify$
BEGIN
 IF NOT EXISTS (
   SELECT FROM old_freebusy old
   JOIN serverpod_calendar_fb_command c ON old.command->>'id'=c.id::text
   JOIN serverpod_calendar_fb_source_ref r ON old.reference->>'id'=r.id::text
   WHERE c."subjectBindingRef" IS NULL AND r."calendarId" IS NULL
     AND to_jsonb(c)-'subjectBindingRef'=old.command
     AND to_jsonb(r)-'calendarId'=old.reference
 ) THEN
   RAISE EXCEPTION 'Nullable subject publication migration changed legacy data';
 END IF;
END;
$verify$;
""")
    print("PASS: additive subject publication migration preserves populated legacy command and source rows.")


def main():
    # Drop only a database this process successfully creates on the test service.
    database = f"calendar_metadata_upgrade_{os.getpid()}"
    assert re.fullmatch(r"calendar_metadata_upgrade_[0-9]+", database)
    sql("postgres", f"CREATE DATABASE {database};")
    try:
        if "--subject-freebusy-upgrade-only" in __import__("sys").argv:
            verify_subject_freebusy_upgrade(database)
            return
        if "--detached-bundle-upgrade-only" in __import__("sys").argv:
            verify_detached_bundle_upgrade(database)
            return
        if "--event-future-content-upgrade-only" in __import__("sys").argv:
            verify_event_future_content_upgrade(database)
            return
        if "--task-future-content-upgrade-only" in __import__("sys").argv:
            verify_task_future_content_upgrade(database)
            return
        if "--task-cutoff-upgrade-only" in __import__("sys").argv:
            verify_task_cutoff_upgrade(database)
            return
        if "--suffix-response-upgrade-only" in __import__("sys").argv:
            verify_suffix_response_upgrade(database)
            return
        if "--reply-batch-upgrade-only" in __import__("sys").argv:
            verify_reply_batch_upgrade(database)
            return
        if "--instance-counter-upgrade-only" in __import__("sys").argv:
            verify_instance_counter_upgrade(database)
            return
        if "--instance-refresh-upgrade-only" in __import__("sys").argv:
            verify_instance_refresh_upgrade(database)
            return
        if "--organizer-add-upgrade-only" in __import__("sys").argv:
            verify_organizer_add_upgrade(database)
            return
        if "--attendee-counter-upgrade-only" in __import__("sys").argv:
            verify_attendee_counter_upgrade(database)
            return
        if "--organizer-counter-upgrade-only" in __import__("sys").argv:
            verify_organizer_counter_upgrade(database)
            return
        if "--known-add-upgrade-only" in __import__("sys").argv:
            verify_known_series_add_upgrade(database)
            return
        if "--attendee-refresh-upgrade-only" in __import__("sys").argv:
            verify_attendee_refresh_upgrade(database)
            return
        if "--refresh-upgrade-only" in __import__("sys").argv:
            verify_refresh_upgrade(database)
            return
        if "--publication-bundles-only" in __import__("sys").argv:
            sql(database, (SERVER / "migrations/20261113083105671-publication-retention-indexes/definition.sql").read_text(encoding="utf-8"))
            verify_publication_bundle_upgrade(database)
            return
        if "--incoming-fresh-only" in __import__("sys").argv:
            sql(database, (SERVER / "migrations/20261113223532209-incoming-publication-bundles/definition.sql").read_text(encoding="utf-8"))
            sql(database, """
DO $verify_fresh_incoming$
BEGIN
 IF (SELECT count(*) FROM information_schema.tables WHERE table_schema='public'
   AND table_name IN ('serverpod_calendar_incoming_publication',
     'serverpod_calendar_incoming_publication_source',
     'serverpod_calendar_incoming_publication_receipt',
     'serverpod_calendar_incoming_publication_link')) <> 4
 THEN RAISE EXCEPTION 'Fresh publication tables are missing'; END IF;
 IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='serverpod_calendar_incoming_publication_source'
   AND column_name='basisSourceId' AND data_type='uuid' AND is_nullable='YES')
 OR NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='serverpod_calendar_cursor'
   AND column_name='incomingPublicationState' AND data_type='json' AND is_nullable='YES')
 THEN RAISE EXCEPTION 'Fresh publication basis/cursor shape differs'; END IF;
 IF (SELECT count(*) FROM information_schema.columns WHERE table_schema='public'
 AND table_name IN ('serverpod_calendar_incoming_publication','serverpod_calendar_incoming_publication_link')
 AND column_name='bundledPublication' AND data_type='boolean' AND is_nullable='NO' AND column_default='false')<>2
 THEN RAISE EXCEPTION 'Fresh bundle profiles differ'; END IF;
 IF EXISTS(SELECT 1 FROM serverpod_calendar_incoming_publication)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_incoming_publication_source)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_incoming_publication_receipt)
 OR EXISTS(SELECT 1 FROM serverpod_calendar_incoming_publication_link)
 THEN RAISE EXCEPTION 'Fresh schema invented incoming publication state'; END IF;
END;
$verify_fresh_incoming$;
""")
            print("PASS: fresh latest generated definition creates the complete incoming-publication schema with nullable separate source basis/private cursor state and no invented data.")
            return
        if "--freebusy-only" in __import__("sys").argv:
            sql(database, (SERVER / "migrations/20261106101331242-recurring-response-proof/definition.sql").read_text(encoding="utf-8"))
            verify_freebusy_exchange_upgrade(database)
            return
        if "--occurrence-applications-only" in __import__("sys").argv:
            sql(database, (SERVER / "migrations/20261031085639016/definition.sql").read_text(encoding="utf-8"))
            verify_occurrence_application_upgrade(database)
            print("PASS: populated invitation/link/master-acceptance rows survive additive occurrence-checkpoint migration; no instance acceptance history is invented.")
            return
        if "--instance-invitations-only" in __import__("sys").argv:
            sql(database, (SERVER / "migrations/20261030180336464/definition.sql").read_text(encoding="utf-8"))
            verify_recurring_invitation_upgrade(database)
            verify_instance_invitation_upgrade(database)
            print("PASS: populated master invitation targets and all prior rows survive target/index refinement; distinct originals coexist and duplicate targets reject.")
            return
        if "--recurring-invitations-only" in __import__("sys").argv:
            sql(database, (SERVER / "migrations/20261030180336464/definition.sql").read_text(encoding="utf-8"))
            verify_recurring_invitation_upgrade(database)
            print("PASS: populated non-recurring invitation markers and prior rows survive the recurring-mode addition without invented history.")
            return
        if "--occurrence-cursors-only" in __import__("sys").argv:
            sql(database, (SERVER / "migrations/20261030125640323/definition.sql").read_text(encoding="utf-8"))
            verify_occurrence_cursor_upgrade(database)
            print("PASS: populated ordinary cursors and prior domain rows survive the additive occurrence cursor upgrade without invented state.")
            return
        if any(arg in __import__("sys").argv for arg in ["--instance-replies-only", "--invitations-only", "--adoption-only", "--applications-only", "--cancellations-only", "--cancellation-applications-only"]):
            sql(database, (SERVER / "migrations/20261027194429192-attendee-replies/definition.sql").read_text(encoding="utf-8"))
            verify_instance_reply_upgrade(database)
            if any(arg in __import__("sys").argv for arg in ["--invitations-only", "--adoption-only", "--applications-only", "--cancellations-only", "--cancellation-applications-only"]):
                verify_invitation_upgrade(database)
                if any(arg in __import__("sys").argv for arg in ["--adoption-only", "--applications-only", "--cancellations-only", "--cancellation-applications-only"]):
                    verify_invitation_adoption_upgrade(database)
                    if any(arg in __import__("sys").argv for arg in ["--applications-only", "--cancellations-only", "--cancellation-applications-only"]):
                        verify_invitation_application_upgrade(database)
                        if any(arg in __import__("sys").argv for arg in ["--cancellations-only", "--cancellation-applications-only"]):
                            verify_invitation_cancellation_upgrade(database)
                            if "--cancellation-applications-only" in __import__("sys").argv:
                                verify_cancellation_application_upgrade(database)
                                print("PASS: accepted-kind upgrade preserves populated REQUEST checkpoints, exact retry digests and results without invented history.")
                                return
                            print("PASS: populated cancellation upgrade preserves all prior rows and classifies legacy REQUEST markers without invented native state.")
                            return
                        print("PASS: populated application upgrade preserves immutable links, invents no history and enforces one bounded checkpoint per link.")
                        return
                    print("PASS: populated invitation adoption upgrade preserves prior rows, invents no links, retains historical references and enforces identity/uniqueness constraints.")
                    return
                print("PASS: invitation upgrade preserves populated prior domain rows, creates no invitation state and enforces bounded digest correlation/delivery keys.")
                return
            print("PASS: populated master reply source/response/receipt rows preserved, master defaults and target uniqueness verified.")
            return
        sql(database, (SERVER / "migrations/20261020142844886-calendar-crud/definition.sql").read_text(encoding="utf-8"))
        sql(database, """
INSERT INTO serverpod_calendar_identity (id, "scopeKey", revision)
VALUES ('11111111-1111-4111-8111-111111111111', 'metadata-upgrade-test', 7);
INSERT INTO serverpod_calendar_data
("calendarId", "displayName", "availabilityZoneId", "noRuleFallback", "createdAt", "updatedAt")
VALUES ('11111111-1111-4111-8111-111111111111', 'Upgrade fixture', 'Europe/Stockholm', 'free',
        '2026-01-01 00:00:00', '2026-01-02 00:00:00');
INSERT INTO serverpod_calendar_subject
("calendarId", namespace, kind, "externalId", "contributesAvailability")
VALUES ('11111111-1111-4111-8111-111111111111', 'fixture', 'room', 'room-1', true);
INSERT INTO serverpod_calendar_scope ("scopeKey", revision) VALUES ('metadata-upgrade-test', 11);
""")
        sql(database, (SERVER / "migrations/20261020150003755-calendar-metadata/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $verify$
BEGIN
  IF (SELECT count(*) FROM serverpod_calendar_identity WHERE
      id = '11111111-1111-4111-8111-111111111111' AND "scopeKey" = 'metadata-upgrade-test'
      AND revision = 7 AND "deletedAt" IS NULL) <> 1 THEN
    RAISE EXCEPTION 'Identity/revision changed during upgrade';
  END IF;
  IF (SELECT count(*) FROM serverpod_calendar_data WHERE
      "calendarId" = '11111111-1111-4111-8111-111111111111'
      AND "displayName" = 'Upgrade fixture' AND "availabilityZoneId" = 'Europe/Stockholm'
      AND "noRuleFallback" = 'free' AND "createdAt" = '2026-01-01 00:00:00'
      AND "updatedAt" = '2026-01-02 00:00:00' AND description IS NULL
      AND color IS NULL AND "protocolMetadata" IS NULL) <> 1 THEN
    RAISE EXCEPTION 'Active content changed or new fields gained defaults';
  END IF;
  IF (SELECT count(*) FROM serverpod_calendar_subject WHERE
      "calendarId" = '11111111-1111-4111-8111-111111111111'
      AND namespace = 'fixture' AND kind = 'room' AND "externalId" = 'room-1'
      AND "contributesAvailability") <> 1 THEN
    RAISE EXCEPTION 'Association changed during upgrade';
  END IF;
  IF (SELECT revision FROM serverpod_calendar_scope WHERE "scopeKey" = 'metadata-upgrade-test') <> 11 THEN
    RAISE EXCEPTION 'Scope generation changed during upgrade';
  END IF;
END;
$verify$;
""")
        sql(database, """
UPDATE serverpod_calendar_data SET description = 'Native before links', color = '#112233',
"protocolMetadata" = '{"__className__":"serverpod_calendar.CalendarProtocolMetadata","names":[{"__className__":"serverpod_calendar.CalendarTextVariant","value":"Preserved protocol"}],"descriptions":[],"color":"red"}';
INSERT INTO serverpod_calendar_cursor
(token,"scopeKey","principalId","policyRevision","dataRevision","afterId","pageSize","fieldGroups","expiresAt")
VALUES (repeat('a',43),'metadata-upgrade-test','fixture','v2',11,'11111111-1111-4111-8111-111111111111',1,'["metadata"]','2026-01-03');
""")
        sql(database, (SERVER / "migrations/20261021051116035-calendar-links-categories/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $links$
BEGIN
  IF (SELECT count(*) FROM serverpod_calendar_data WHERE description = 'Native before links'
      AND color = '#112233' AND "protocolMetadata"->'names'->0->>'value' = 'Preserved protocol'
      AND "supplementalMetadata" IS NULL AND "displayName" = 'Upgrade fixture'
      AND "updatedAt" = '2026-01-02 00:00:00') <> 1 THEN
    RAISE EXCEPTION 'Prior presentation/protocol content changed during links upgrade';
  END IF;
  IF (SELECT count(*) FROM serverpod_calendar_cursor WHERE "categoryFilter" IS NULL
      AND token = repeat('a',43) AND "dataRevision" = 11 AND "pageSize" = 1) <> 1 THEN
    RAISE EXCEPTION 'Old cursor filter or binding changed';
  END IF;
  IF (SELECT revision FROM serverpod_calendar_identity WHERE id = '11111111-1111-4111-8111-111111111111') <> 7 THEN
    RAISE EXCEPTION 'Identity revision changed';
  END IF;
END;
$links$;
""")
        sql(database, """
UPDATE serverpod_calendar_data SET "updatedAt" = '2026-01-02 03:04:05.987654';
INSERT INTO serverpod_calendar_identity (id, "scopeKey", revision)
VALUES ('22222222-2222-4222-8222-222222222222','metadata-upgrade-test',2),
       ('33333333-3333-4333-8333-333333333333','metadata-upgrade-test',3);
UPDATE serverpod_calendar_identity SET "deletedAt" = '2026-01-03'
WHERE id = '33333333-3333-4333-8333-333333333333';
INSERT INTO serverpod_calendar_data
("calendarId", "displayName", "availabilityZoneId", "noRuleFallback", "createdAt", "updatedAt")
VALUES ('22222222-2222-4222-8222-222222222222','Second active fixture','UTC','free','2026-01-01','2026-01-02 03:04:05.987654');
""")
        sql(database, (SERVER / "migrations/20261021061921307-calendar-protocol-identity/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $identity$
DECLARE first_uid uuid;
BEGIN
  IF (SELECT count(DISTINCT "protocolUid") FROM serverpod_calendar_data) <> 2
     OR EXISTS (SELECT 1 FROM serverpod_calendar_data WHERE "protocolUid" = "calendarId") THEN
    RAISE EXCEPTION 'UID backfill is not distinct from other active/API identities';
  END IF;
  IF (SELECT count(*) FROM serverpod_calendar_data WHERE
      "calendarId" = '11111111-1111-4111-8111-111111111111'
      AND description = 'Native before links' AND color = '#112233'
      AND "protocolMetadata"->'names'->0->>'value' = 'Preserved protocol'
      AND "supplementalMetadata" IS NULL AND "displayName" = 'Upgrade fixture'
      AND "updatedAt" = '2026-01-02 03:04:05.987654') <> 1 THEN
    RAISE EXCEPTION 'Content or precise timestamp changed during identity upgrade';
  END IF;
  IF (SELECT revision FROM serverpod_calendar_identity WHERE id = '11111111-1111-4111-8111-111111111111') <> 7
     OR (SELECT revision FROM serverpod_calendar_scope WHERE "scopeKey" = 'metadata-upgrade-test') <> 11
     OR (SELECT count(*) FROM serverpod_calendar_cursor WHERE "categoryFilter" IS NULL AND "dataRevision" = 11) <> 1
     OR (SELECT count(*) FROM serverpod_calendar_data WHERE "calendarId" = '33333333-3333-4333-8333-333333333333') <> 0 THEN
    RAISE EXCEPTION 'Upgrade changed revisions, cursors or deleted payloads';
  END IF;
  SELECT "protocolUid" INTO first_uid FROM serverpod_calendar_data
  WHERE "calendarId" = '11111111-1111-4111-8111-111111111111';
  BEGIN
    UPDATE serverpod_calendar_data SET "protocolUid" = first_uid
    WHERE "calendarId" = '22222222-2222-4222-8222-222222222222';
    RAISE EXCEPTION 'UID unique index is missing';
  EXCEPTION WHEN unique_violation THEN NULL;
  END;
END;
$identity$;
""")
        sql(database, (SERVER / "migrations/20261021064805603-native-single-events/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $events$
BEGIN
  IF (SELECT count(*) FROM serverpod_calendar_event) <> 0
     OR (SELECT count(*) FROM serverpod_calendar_event_data) <> 0
     OR (SELECT count(*) FROM serverpod_calendar_data) <> 2
     OR EXISTS (SELECT 1 FROM serverpod_calendar_cursor WHERE "eventCalendarId" IS NOT NULL OR "eventFieldGroups" IS NOT NULL)
     OR (SELECT revision FROM serverpod_calendar_scope WHERE "scopeKey" = 'metadata-upgrade-test') <> 11
     OR (SELECT count(*) FROM serverpod_calendar_data WHERE "protocolUid" IS NOT NULL AND "updatedAt" = '2026-01-02 03:04:05.987654') <> 2 THEN
    RAISE EXCEPTION 'Event schema upgrade modified existing payloads, time, scopes or cursors';
  END IF;
END;
$events$;
""")
        sql(database, """
INSERT INTO serverpod_calendar_event (id, "calendarId", revision)
VALUES ('55555555-5555-4555-8555-555555555555', '11111111-1111-4111-8111-111111111111', 9);
INSERT INTO serverpod_calendar_event_data ("eventId", "protocolUid", content, "createdAt", "updatedAt")
VALUES ('55555555-5555-4555-8555-555555555555','66666666-6666-4666-8666-666666666666',
'{"summary":"Before timing overrides","timing":{"kind":"date","start":{"year":2026,"month":3,"day":29}},"status":"confirmed","transparency":"opaque"}',
'2026-01-01 00:00:00','2026-01-02 03:04:05.987654');
""")
        sql(database, (SERVER / "migrations/20261021094608490-event-occurrence-timing/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $occurrences$
BEGIN
  IF (SELECT count(*) FROM serverpod_calendar_event_data WHERE "timingOverrides" IS NULL
      AND content->>'summary' = 'Before timing overrides'
      AND content->'timing'->>'kind' = 'date'
      AND "protocolUid" = '66666666-6666-4666-8666-666666666666'
      AND "updatedAt" = '2026-01-02 03:04:05.987654') <> 1
     OR (SELECT revision FROM serverpod_calendar_event WHERE id = '55555555-5555-4555-8555-555555555555') <> 9
     OR (SELECT revision FROM serverpod_calendar_scope WHERE "scopeKey" = 'metadata-upgrade-test') <> 11 THEN
    RAISE EXCEPTION 'Occurrence upgrade changed existing event content/UID/time/revision or added overrides';
  END IF;
END;
$occurrences$;
""")
        sql(database, (SERVER / "migrations/20261021121924598-availability-rules/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $availability$
BEGIN
  IF (SELECT count(*) FROM serverpod_calendar_availability) <> 0
     OR (SELECT count(*) FROM serverpod_calendar_availability_data) <> 0
     OR (SELECT count(*) FROM serverpod_calendar_event_data WHERE
       content->>'summary' = 'Before timing overrides' AND "timingOverrides" IS NULL
       AND "protocolUid" = '66666666-6666-4666-8666-666666666666'
       AND "updatedAt" = '2026-01-02 03:04:05.987654') <> 1
     OR (SELECT revision FROM serverpod_calendar_event WHERE id='55555555-5555-4555-8555-555555555555') <> 9
     OR (SELECT revision FROM serverpod_calendar_scope WHERE "scopeKey"='metadata-upgrade-test') <> 11
     OR (SELECT count(*) FROM serverpod_calendar_data WHERE "protocolUid" IS NOT NULL) <> 2 THEN
    RAISE EXCEPTION 'Availability upgrade changed existing calendars/events, identity, revisions or time';
  END IF;
END;
$availability$;
""")
        sql(database, """
INSERT INTO serverpod_calendar_availability (id,"calendarId",revision)
VALUES ('77777777-7777-4777-8777-777777777777','11111111-1111-4111-8111-111111111111',4);
INSERT INTO serverpod_calendar_availability_data ("availabilityId","protocolUid",content,"createdAt","updatedAt")
VALUES ('77777777-7777-4777-8777-777777777777','88888888-8888-4888-8888-888888888888',
'{"summary":"Before opening edits","priority":0,"closedKind":"unavailable","openings":[]}',
'2026-01-01','2026-01-02 03:04:05.987654');
""")
        sql(database,(SERVER / "migrations/20261021144851473-availability-opening-edits/migration.sql").read_text(encoding="utf-8"))
        sql(database,"""
DO $opening$
BEGIN
  IF (SELECT count(*) FROM serverpod_calendar_availability_data WHERE "timingOverrides" IS NULL
      AND content->>'summary'='Before opening edits' AND "protocolUid"='88888888-8888-4888-8888-888888888888'
      AND "updatedAt"='2026-01-02 03:04:05.987654')<>1
     OR (SELECT revision FROM serverpod_calendar_availability WHERE id='77777777-7777-4777-8777-777777777777')<>4
     OR (SELECT revision FROM serverpod_calendar_scope WHERE "scopeKey"='metadata-upgrade-test')<>11 THEN
    RAISE EXCEPTION 'Opening edit upgrade changed identity, contents, time or revisions';
  END IF;
END;
$opening$;
""")
        sql(database, (SERVER / "migrations/20261021192957814-availability-protocol-state/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $protocol$
BEGIN
  IF (SELECT count(*) FROM serverpod_calendar_availability_data WHERE "protocolState" IS NULL
      AND "timingOverrides" IS NULL AND content->>'summary'='Before opening edits'
      AND "protocolUid"='88888888-8888-4888-8888-888888888888'
      AND "createdAt"='2026-01-01' AND "updatedAt"='2026-01-02 03:04:05.987654')<>1
     OR (SELECT revision FROM serverpod_calendar_availability WHERE id='77777777-7777-4777-8777-777777777777')<>4
     OR (SELECT revision FROM serverpod_calendar_scope WHERE "scopeKey"='metadata-upgrade-test')<>11 THEN
    RAISE EXCEPTION 'Protocol state upgrade changed legacy contents, identity, timestamps or revisions';
  END IF;
END;
$protocol$;
""")
        sql(database, """
UPDATE serverpod_calendar_availability_data SET content = jsonb_set(content::jsonb, '{openings}',
  '[{"uid":"99999999-9999-4999-8999-999999999999","timing":{"kind":"utc","start":{"year":2026,"month":3,"day":29,"hour":9,"minute":0,"second":0,"microsecond":0},"duration":{"weeks":0,"days":0,"hours":1,"minutes":0,"seconds":0,"microsecond":0}},"categories":["Work"],"comments":["Desk"],"textParameters":{"categoryLanguage":"en","comments":[{"language":"sv"}]}}]'::jsonb)::json
WHERE "availabilityId"='77777777-7777-4777-8777-777777777777';
CREATE TABLE availability_before_storage AS SELECT * FROM serverpod_calendar_availability_data;
""")
        sql(database, (SERVER / "migrations/20261022151001963-availability-import-storage/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $storage$
DECLARE item record;
BEGIN
  SELECT * INTO STRICT item FROM serverpod_calendar_availability_data WHERE "availabilityId"='77777777-7777-4777-8777-777777777777';
  IF (SELECT column_default FROM information_schema.columns
      WHERE table_schema='public' AND table_name='serverpod_calendar_availability_data' AND column_name='protocolUid') IS NOT NULL
     OR (SELECT data_type FROM information_schema.columns
      WHERE table_schema='public' AND table_name='serverpod_calendar_availability_data' AND column_name='protocolUid') <> 'text'
     OR EXISTS (SELECT 1 FROM pg_indexes WHERE schemaname='public' AND indexname='calendar_availability_data_uid_unique')
     OR NOT EXISTS (SELECT 1 FROM pg_indexes WHERE schemaname='public' AND indexname='calendar_availability_data_uid_candidates'
       AND indexdef NOT LIKE 'CREATE UNIQUE%') THEN
    RAISE EXCEPTION 'Upgraded protocol UID schema differs from generated target';
  END IF;
  IF item."protocolUid" <> '88888888-8888-4888-8888-888888888888'
     OR item."calendarId" <> '11111111-1111-4111-8111-111111111111'::uuid
     OR item."uidDigest" <> encode(sha256(convert_to(item."protocolUid", 'UTF8')), 'hex')
     OR item.content->'openings'->0->>'protocolUid' <> '99999999-9999-4999-8999-999999999999'
     OR item."protocolState" IS NOT NULL THEN
    RAISE EXCEPTION 'Storage upgrade changed protocol/native identity or fabricated dates';
  END IF;
  IF EXISTS (SELECT 1 FROM availability_before_storage AS old
    JOIN serverpod_calendar_availability_data AS current ON current.id=old.id
    WHERE current."availabilityId" <> old."availabilityId"
      OR current."createdAt" <> old."createdAt" OR current."updatedAt" <> old."updatedAt"
      OR current."timingOverrides"::jsonb IS DISTINCT FROM old."timingOverrides"::jsonb
      OR (current.content::jsonb #- '{openings,0,protocolUid}') IS DISTINCT FROM old.content::jsonb)
     OR (SELECT revision FROM serverpod_calendar_availability WHERE id='77777777-7777-4777-8777-777777777777') <> 4
     OR (SELECT revision FROM serverpod_calendar_scope WHERE "scopeKey"='metadata-upgrade-test') <> 11 THEN
    RAISE EXCEPTION 'Storage upgrade lost native content audit or revision state';
  END IF;
END;
$storage$;
DROP TABLE availability_before_storage;
""")
        sql(database, "CREATE TABLE availability_before_baseline AS SELECT * FROM serverpod_calendar_availability_data;")
        sql(database, (SERVER / "migrations/20261022203640730-availability-replacement/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $baseline$
BEGIN
  IF EXISTS (SELECT 1 FROM serverpod_calendar_availability_data WHERE "importBaseline" IS NOT NULL)
     OR EXISTS (SELECT 1 FROM serverpod_calendar_availability_data current
       JOIN availability_before_baseline old ON current.id=old.id
       WHERE (to_jsonb(current)-'importBaseline') IS DISTINCT FROM to_jsonb(old))
     OR (SELECT is_nullable FROM information_schema.columns WHERE table_schema='public'
       AND table_name='serverpod_calendar_availability_data' AND column_name='importBaseline') <> 'YES' THEN
    RAISE EXCEPTION 'Baseline upgrade invented history or changed existing data';
  END IF;
END;
$baseline$;
DROP TABLE availability_before_baseline;
""")
        sql(database, "CREATE TABLE event_before_storage AS SELECT * FROM serverpod_calendar_event_data;")
        sql(database, (SERVER / "migrations/20261023050029245-event-source-storage/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $event_storage$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_event_data current
   JOIN event_before_storage old ON current.id=old.id
   WHERE (to_jsonb(current)-'calendarId'-'uidDigest'-'protocolState'-'importBaseline')
      IS DISTINCT FROM (to_jsonb(old)-'protocolUid') || jsonb_build_object('protocolUid',old."protocolUid"::text))
 OR EXISTS (SELECT 1 FROM serverpod_calendar_event_data d JOIN serverpod_calendar_event i ON i.id=d."eventId"
   WHERE d."calendarId"<>i."calendarId" OR d."uidDigest"<>encode(sha256(convert_to(d."protocolUid",'UTF8')),'hex')
   OR d."protocolState" IS NOT NULL OR d."importBaseline" IS NOT NULL)
 OR (SELECT count(*) FROM serverpod_calendar_event_data)<>(SELECT count(*) FROM event_before_storage)
 OR (SELECT data_type FROM information_schema.columns WHERE table_schema='public'
   AND table_name='serverpod_calendar_event_data' AND column_name='protocolUid')<>'text'
 OR (SELECT column_default FROM information_schema.columns WHERE table_schema='public'
   AND table_name='serverpod_calendar_event_data' AND column_name='protocolUid') IS NOT NULL
 OR EXISTS (SELECT 1 FROM pg_indexes WHERE indexname='calendar_event_data_uid_unique')
 OR NOT EXISTS (SELECT 1 FROM pg_indexes WHERE indexname='calendar_event_data_uid_candidates' AND indexdef NOT LIKE 'CREATE UNIQUE%')
 THEN RAISE EXCEPTION 'Event storage upgrade lost data or invented source history'; END IF;
END;
$event_storage$;
DROP TABLE event_before_storage;
""")
        preserved = ["serverpod_calendar_identity", "serverpod_calendar_data", "serverpod_calendar_event", "serverpod_calendar_event_data", "serverpod_calendar_availability_data", "serverpod_calendar_cursor", "serverpod_calendar_scope"]
        for table in preserved:
            sql(database, f"CREATE TABLE {table}_before_tasks AS SELECT * FROM {table};")
        sql(database, (SERVER / "migrations/20261023065425278-native-tasks/migration.sql").read_text(encoding="utf-8"))
        for table in preserved:
            strip = "-'taskCalendarId'-'taskFieldGroups'" if table == "serverpod_calendar_cursor" else ""
            sql(database, f"""
DO $tasks$
BEGIN
 IF (SELECT count(*) FROM {table}) <> (SELECT count(*) FROM {table}_before_tasks)
 OR EXISTS (SELECT 1 FROM {table} current JOIN {table}_before_tasks old ON current.id=old.id
   WHERE (to_jsonb(current){strip}) IS DISTINCT FROM to_jsonb(old))
 THEN RAISE EXCEPTION 'Task upgrade changed existing {table} state'; END IF;
END;
$tasks$;
DROP TABLE {table}_before_tasks;
""")
        sql(database, """
DO $task_schema$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_task) OR EXISTS (SELECT 1 FROM serverpod_calendar_task_data)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_cursor WHERE "taskCalendarId" IS NOT NULL OR "taskFieldGroups" IS NOT NULL)
 OR NOT EXISTS (SELECT 1 FROM pg_indexes WHERE indexname='calendar_task_data_identity_unique' AND indexdef LIKE 'CREATE UNIQUE%')
 OR NOT EXISTS (SELECT 1 FROM pg_indexes WHERE indexname='calendar_task_data_uid_candidates' AND indexdef NOT LIKE 'CREATE UNIQUE%')
 THEN RAISE EXCEPTION 'Task upgrade invented tasks/history/cursor bindings or differs from generated indexes'; END IF;
END;
$task_schema$;
""")
        sql(database, """
INSERT INTO serverpod_calendar_task (id, "calendarId", revision)
VALUES ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', '11111111-1111-4111-8111-111111111111', 8);
INSERT INTO serverpod_calendar_task_data ("taskId","calendarId","protocolUid","uidDigest","protocolVersion",content,progress,assignees,"createdAt","updatedAt")
VALUES ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa','11111111-1111-4111-8111-111111111111','legacy-task',encode(sha256(convert_to('legacy-task','UTF8')),'hex'),
'{"sequence":2,"stamp":"2026-03-01T00:00:00.000Z"}', '{"summary":"Legacy task","timing":{"kind":"undated"}}',
'{"status":"completed","percentComplete":100,"completedAt":"2026-03-01T00:00:00.000Z"}', '[]', '2026-02-01','2026-03-01');
""")
        task_preserved = [*preserved, "serverpod_calendar_task", "serverpod_calendar_task_data"]
        for table in task_preserved:
            sql(database, f"CREATE TABLE {table}_before_recurrence AS SELECT * FROM {table};")
        sql(database, (SERVER / "migrations/20261023101136436-task-recurrence/migration.sql").read_text(encoding="utf-8"))
        for table in task_preserved:
            strip = "-'taskHistoryTaskId'-'taskHistoryOriginalKey'-'taskHistoryAfterRevision'" if table == "serverpod_calendar_cursor" else "-'hasRecordedProgress'" if table == "serverpod_calendar_task_data" else ""
            sql(database, f"""
DO $task_recurrence$
BEGIN
 IF (SELECT count(*) FROM {table}) <> (SELECT count(*) FROM {table}_before_recurrence)
 OR EXISTS (SELECT 1 FROM {table} current JOIN {table}_before_recurrence old ON current.id=old.id
 WHERE (to_jsonb(current){strip}) IS DISTINCT FROM to_jsonb(old))
 THEN RAISE EXCEPTION 'Recurring task migration changed {table}'; END IF;
END;
$task_recurrence$;
DROP TABLE {table}_before_recurrence;
""")
        sql(database, """
DO $task_history$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_task_occurrence) OR EXISTS (SELECT 1 FROM serverpod_calendar_task_history)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_task_data WHERE "hasRecordedProgress" IS NOT NULL)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_cursor WHERE "taskHistoryTaskId" IS NOT NULL OR "taskHistoryOriginalKey" IS NOT NULL OR "taskHistoryAfterRevision" IS NOT NULL)
 THEN RAISE EXCEPTION 'Recurring task migration invented checkpoint, occurrence history or cursor state'; END IF;
END;
$task_history$;
""")
        source_preserved = [*task_preserved, "serverpod_calendar_task_occurrence", "serverpod_calendar_task_history"]
        for table in source_preserved:
            sql(database, f"CREATE TABLE {table}_before_task_source AS SELECT * FROM {table};")
        sql(database, (SERVER / "migrations/20261023152631227/migration.sql").read_text(encoding="utf-8"))
        for table in source_preserved:
            strip = "-'sourceState'-'importBaseline'" if table == "serverpod_calendar_task_data" else "-'protocolVersion'" if table == "serverpod_calendar_task_occurrence" else ""
            sql(database, f"""
DO $task_source$
BEGIN
 IF (SELECT count(*) FROM {table}) <> (SELECT count(*) FROM {table}_before_task_source)
 OR EXISTS (SELECT 1 FROM {table} current JOIN {table}_before_task_source old ON current.id=old.id
 WHERE (to_jsonb(current){strip}) IS DISTINCT FROM to_jsonb(old))
 THEN RAISE EXCEPTION 'Task source migration changed {table}'; END IF;
END;
$task_source$;
DROP TABLE {table}_before_task_source;
""")
        sql(database, """
DO $task_source_absence$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_task_data WHERE "sourceState" IS NOT NULL OR "importBaseline" IS NOT NULL OR "hasRecordedProgress" IS NOT NULL)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_task_occurrence WHERE "protocolVersion" IS NOT NULL)
 THEN RAISE EXCEPTION 'Task source migration invented source/protocol/history state'; END IF;
END;
$task_source_absence$;
""")
        sql(database, """
INSERT INTO serverpod_calendar_task_occurrence ("taskId", "originalKey", "originalStart", progress)
VALUES ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'synthetic-upgrade-original', '{"kind":"date","start":{"year":2026,"month":3,"day":1}}', '{"status":"completed","percentComplete":100,"completedAt":"2026-03-01T00:00:00Z"}');
""")
        for table in source_preserved:
            sql(database, f"CREATE TABLE {table}_before_task_timing AS SELECT * FROM {table};")
        sql(database, (SERVER / "migrations/20261023170429702-task-occurrence-timing/migration.sql").read_text(encoding="utf-8"))
        for table in source_preserved:
            strip = "-'replacementTiming'" if table == "serverpod_calendar_task_occurrence" else ""
            sql(database, f"""
DO $task_timing$
BEGIN
 IF (SELECT count(*) FROM {table}) <> (SELECT count(*) FROM {table}_before_task_timing)
 OR EXISTS (SELECT 1 FROM {table} current JOIN {table}_before_task_timing old ON current.id=old.id
 WHERE (to_jsonb(current){strip}) IS DISTINCT FROM to_jsonb(old))
 THEN RAISE EXCEPTION 'Task timing migration changed {table}'; END IF;
END;
$task_timing$;
DROP TABLE {table}_before_task_timing;
""")
        for table in source_preserved:
            sql(database, f"CREATE TABLE {table}_before_task_future AS SELECT * FROM {table};")
        sql(database, (SERVER / "migrations/20261023203819827-task-future-timing/migration.sql").read_text(encoding="utf-8"))
        for table in source_preserved:
            strip = "-'futureTiming'" if table == "serverpod_calendar_task_occurrence" else ""
            sql(database, f"""
DO $task_timing$
BEGIN
 IF (SELECT count(*) FROM {table}) <> (SELECT count(*) FROM {table}_before_task_future)
 OR EXISTS (SELECT 1 FROM {table} current JOIN {table}_before_task_future old ON current.id=old.id
 WHERE (to_jsonb(current){strip}) IS DISTINCT FROM to_jsonb(old))
 THEN RAISE EXCEPTION 'Task future migration changed {table}'; END IF;
END;
$task_timing$;
DROP TABLE {table}_before_task_future;
""")
        sql(database, """
DO $task_future_absence$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_task_occurrence WHERE "futureTiming" IS NOT NULL)
 THEN RAISE EXCEPTION 'Task future migration invented range timing'; END IF;
END;
$task_future_absence$;
""")
        for table in source_preserved:
            sql(database, f"CREATE TABLE {table}_before_task_content AS SELECT * FROM {table};")
        sql(database, (SERVER / "migrations/20261023211410837-task-occurrence-content/migration.sql").read_text(encoding="utf-8"))
        for table in source_preserved:
            strip = "-'contentOverrides'" if table == "serverpod_calendar_task_occurrence" else ""
            sql(database, f"""
DO $task_timing$
BEGIN
 IF (SELECT count(*) FROM {table}) <> (SELECT count(*) FROM {table}_before_task_content)
 OR EXISTS (SELECT 1 FROM {table} current JOIN {table}_before_task_content old ON current.id=old.id
 WHERE (to_jsonb(current){strip}) IS DISTINCT FROM to_jsonb(old))
 THEN RAISE EXCEPTION 'Task content migration changed {table}'; END IF;
END;
$task_timing$;
DROP TABLE {table}_before_task_content;
""")
        sql(database, """
DO $task_future_absence$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_task_occurrence WHERE "contentOverrides" IS NOT NULL)
 THEN RAISE EXCEPTION 'Task content migration invented content overrides'; END IF;
END;
$task_future_absence$;
""")
        # This increment adds one empty private table. Every pre-existing row
        # must survive byte-equivalent JSON projection, including source state.
        sql(database, """
CREATE TABLE personal_alarm_upgrade_guard (table_name text PRIMARY KEY, rows jsonb NOT NULL);
DO $snapshot$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
   AND tablename NOT IN ('serverpod_migrations', 'personal_alarm_upgrade_guard') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO personal_alarm_upgrade_guard VALUES (item.tablename, contents);
 END LOOP;
END;
$snapshot$;
""")
        sql(database, (SERVER / "migrations/20261024195955583-personal-alarm-definitions/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $verify_personal$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT * FROM personal_alarm_upgrade_guard LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Personal alarm migration changed %', item.table_name; END IF;
 END LOOP;
 IF (SELECT count(*) FROM serverpod_calendar_alarm) <> 0 THEN RAISE EXCEPTION 'Invented personal alarms'; END IF;
END;
$verify_personal$;
DROP TABLE personal_alarm_upgrade_guard;
""")
        # Additive worker storage must not arm existing definitions or invent
        # any work/action history, and must preserve every previous row.
        sql(database, """
INSERT INTO serverpod_calendar_alarm
(id, "scopeKey", "calendarId", "parentKind", "parentId", "recipientNamespace", "recipientKey",
 revision, definition, "createdAt", "updatedAt")
VALUES ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa', 'metadata-upgrade-test',
 '11111111-1111-4111-8111-111111111111', 'event', '55555555-5555-4555-8555-555555555555',
 'fixture', 'recipient', 7, '{"absoluteUtc":"2026-03-29T12:00:00.000Z"}', '2026-01-01', '2026-01-02');
CREATE TABLE alarm_work_upgrade_guard (table_name text PRIMARY KEY, rows jsonb NOT NULL);
DO $snapshot_work$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
   AND tablename NOT IN ('serverpod_migrations', 'alarm_work_upgrade_guard') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO alarm_work_upgrade_guard VALUES (item.tablename, contents);
 END LOOP;
END;
$snapshot_work$;
""")
        sql(database, (SERVER / "migrations/20261025064233961-alarm-work/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $verify_work$
DECLARE item record; contents jsonb; strip text;
BEGIN
 FOR item IN SELECT * FROM alarm_work_upgrade_guard LOOP
  strip := CASE WHEN item.table_name='serverpod_calendar_alarm' THEN '-''armed''-''generation''' ELSE '' END;
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t)%s AS v FROM %I t) s', strip, item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Alarm work migration changed %', item.table_name; END IF;
 END LOOP;
 IF EXISTS (SELECT 1 FROM serverpod_calendar_alarm WHERE armed OR generation<>1)
 OR (SELECT count(*) FROM serverpod_calendar_alarm_plan)<>0
 OR (SELECT count(*) FROM serverpod_calendar_alarm_firing)<>0
 OR (SELECT count(*) FROM serverpod_calendar_alarm_action)<>0
 THEN RAISE EXCEPTION 'Migration armed alarms or invented work/action state'; END IF;
END;
$verify_work$;
DROP TABLE alarm_work_upgrade_guard;
""")
        sql(database, """
INSERT INTO serverpod_calendar_alarm_action
(id, "alarmId", "originalKey", revision, "acknowledgedAt", "snoozeRevision", "createdAt", "updatedAt")
SELECT '33333333-3333-4333-8333-333333333333', id, 'item', 3, '2026-10-25 08:00:00', 2,
 '2026-10-25 07:00:00', '2026-10-25 08:00:00' FROM serverpod_calendar_alarm LIMIT 1;
CREATE TABLE action_upgrade_guard AS SELECT to_jsonb(a) AS content FROM serverpod_calendar_alarm_action a;
""")
        sql(database, (SERVER / "migrations/20261025083029145-alarm-actions/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $verify_actions$
BEGIN
 IF EXISTS (SELECT 1 FROM serverpod_calendar_alarm_action WHERE "resetAt" IS NOT NULL)
 OR EXISTS (SELECT 1 FROM serverpod_calendar_cursor WHERE "alarmActivityId" IS NOT NULL OR "alarmActivityKind" IS NOT NULL)
 THEN RAISE EXCEPTION 'Action migration invented reset or cursor context'; END IF;
 IF (SELECT jsonb_agg(content ORDER BY content::text) FROM action_upgrade_guard) IS DISTINCT FROM
 (SELECT jsonb_agg(to_jsonb(a)-'resetAt' ORDER BY (to_jsonb(a)-'resetAt')::text) FROM serverpod_calendar_alarm_action a)
 THEN RAISE EXCEPTION 'Action migration changed retained private state'; END IF;
END;
$verify_actions$;
DROP TABLE action_upgrade_guard;
""")
        sql(database, """
CREATE TABLE notification_upgrade_guard (table_name text PRIMARY KEY, rows jsonb NOT NULL);
DO $snapshot_notification$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
   AND tablename NOT IN ('serverpod_migrations', 'notification_upgrade_guard') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO notification_upgrade_guard VALUES (item.tablename, contents);
 END LOOP;
END;
$snapshot_notification$;
""")
        sql(database, (SERVER / "migrations/20261025122511973-live-notifications/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $verify_notification$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT * FROM notification_upgrade_guard LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Notification migration changed %', item.table_name; END IF;
 END LOOP;
 IF (SELECT count(*) FROM serverpod_notifications_delivery)<>0
 OR (SELECT count(*) FROM serverpod_notifications_scope)<>0
 OR (SELECT count(*) FROM serverpod_notifications_cursor)<>0
 THEN RAISE EXCEPTION 'Notification migration invented deliveries or identities'; END IF;
END;
$verify_notification$;
DROP TABLE notification_upgrade_guard;
""")
        sql(database, """
CREATE TABLE feed_upgrade_guard (table_name text PRIMARY KEY, rows jsonb NOT NULL);
DO $snapshot_feed$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT tablename FROM pg_tables WHERE schemaname='public'
   AND tablename NOT IN ('serverpod_migrations', 'feed_upgrade_guard') LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.tablename) INTO contents;
  INSERT INTO feed_upgrade_guard VALUES (item.tablename, contents);
 END LOOP;
END;
$snapshot_feed$;
""")
        sql(database, (SERVER / "migrations/20261025165457443/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $verify_feed$
DECLARE item record; contents jsonb;
BEGIN
 FOR item IN SELECT * FROM feed_upgrade_guard LOOP
  EXECUTE format('SELECT COALESCE(jsonb_agg(v ORDER BY v::text), ''[]''::jsonb) FROM (SELECT to_jsonb(t) AS v FROM %I t) s', item.table_name) INTO contents;
  IF contents IS DISTINCT FROM item.rows THEN RAISE EXCEPTION 'Feed migration changed %', item.table_name; END IF;
 END LOOP;
 IF (SELECT count(*) FROM serverpod_calendar_feed_identity)<>0
 OR (SELECT count(*) FROM serverpod_calendar_feed_data)<>0
 OR (SELECT count(*) FROM serverpod_calendar_feed_selection)<>0
 OR (SELECT count(*) FROM serverpod_calendar_feed_credential)<>0
 THEN RAISE EXCEPTION 'Feed migration invented publication or credential state'; END IF;
END;
$verify_feed$;
DROP TABLE feed_upgrade_guard;
""")
        sql(database, "CREATE TABLE scheduling_upgrade_guard AS SELECT id, to_jsonb(t) AS payload FROM serverpod_calendar_event_data t;")
        sql(database, (SERVER / "migrations/20261026092959392/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $verify_scheduling$
BEGIN
 IF EXISTS (SELECT 1 FROM scheduling_upgrade_guard g LEFT JOIN serverpod_calendar_event_data e USING(id)
   WHERE e.id IS NULL OR to_jsonb(e)-'origin' IS DISTINCT FROM g.payload OR e.origin <> 'unknown')
 THEN RAISE EXCEPTION 'Scheduling migration changed event data or invented provenance'; END IF;
 IF (SELECT count(*) FROM serverpod_calendar_scheduling_meeting) <> 0
 OR (SELECT count(*) FROM serverpod_calendar_scheduling_publication) <> 0
 OR (SELECT count(*) FROM serverpod_calendar_scheduling_delivery) <> 0
 OR (SELECT count(*) FROM serverpod_calendar_scheduling_attempt) <> 0
 THEN RAISE EXCEPTION 'Scheduling migration invented organizer or outbound state'; END IF;
END;
$verify_scheduling$;
DROP TABLE scheduling_upgrade_guard;
""")
        sql(database, "CREATE TABLE reply_upgrade_guard AS SELECT id, to_jsonb(t) AS payload FROM serverpod_calendar_event_data t;")
        sql(database, (SERVER / "migrations/20261027194429192-attendee-replies/migration.sql").read_text(encoding="utf-8"))
        sql(database, """
DO $verify_replies$
BEGIN
 IF EXISTS (SELECT 1 FROM reply_upgrade_guard g LEFT JOIN serverpod_calendar_event_data e USING(id)
   WHERE e.id IS NULL OR to_jsonb(e) IS DISTINCT FROM g.payload)
 THEN RAISE EXCEPTION 'Reply migration changed event data'; END IF;
 IF (SELECT count(*) FROM serverpod_calendar_scheduling_reply_source) <> 0
 OR (SELECT count(*) FROM serverpod_calendar_scheduling_reply_receipt) <> 0
 OR (SELECT count(*) FROM serverpod_calendar_scheduling_attendee_response) <> 0
 THEN RAISE EXCEPTION 'Reply migration invented attendee state'; END IF;
END;
$verify_replies$;
DROP TABLE reply_upgrade_guard;
""")
        verify_instance_reply_upgrade(database)
        verify_invitation_upgrade(database)
        verify_invitation_adoption_upgrade(database)
        verify_invitation_application_upgrade(database)
        verify_invitation_cancellation_upgrade(database)
        verify_cancellation_application_upgrade(database)
        verify_invitation_response_upgrade(database)
        verify_occurrence_cursor_upgrade(database)
        verify_recurring_invitation_upgrade(database)
        verify_instance_invitation_upgrade(database)
        verify_occurrence_application_upgrade(database)
        verify_serverpod_41_upgrade(database)
        verify_bundled_invitation_upgrade(database)
        verify_bundle_response_target_upgrade(database)
        verify_recurring_response_proof_upgrade(database)
        verify_freebusy_exchange_upgrade(database)
        verify_information_publication_upgrade(database)
        verify_incoming_publication_upgrade(database)
        verify_publication_bundle_upgrade(database)
        print("PASS: populated schema upgrades preserve prior rows, initialize feed/scheduling/reply tables without invented state, retain unknown legacy provenance, and preserve populated replies/invitations/links/checkpoints through instance, adoption, cancellation and private attendee-response upgrades; no personal response history is invented and ordinary cursor rows survive the occurrence-state addition without invented query state; known old invitation modes remain false without invented recurrence history.")
    finally:
        sql("postgres", f"DROP DATABASE {database} WITH (FORCE);")


if __name__ == "__main__":
    main()

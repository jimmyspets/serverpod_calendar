BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "calendar_inv_suffix_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "responseId" uuid NOT NULL,
    "attemptNumber" bigint NOT NULL,
    "leaseToken" uuid NOT NULL,
    "leaseFence" bigint NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone,
    "outcome" text NOT NULL,
    "adapterReceipt" text
);

-- Indexes
CREATE UNIQUE INDEX "cal_inv_suffix_attempt_number" ON "calendar_inv_suffix_attempt" USING btree ("responseId", "attemptNumber");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "calendar_inv_suffix_response" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "entryId" uuid NOT NULL,
    "sourceId" uuid NOT NULL,
    "evidenceId" uuid,
    "commandId" uuid NOT NULL,
    "criteriaDigest" text NOT NULL,
    "request" json NOT NULL,
    "receipt" json NOT NULL,
    "recipientAddress" text NOT NULL,
    "organizerAddress" text NOT NULL,
    "authorityRef" text NOT NULL,
    "routeRef" text NOT NULL,
    "payload" text NOT NULL,
    "payloadDigest" text NOT NULL,
    "byteCount" bigint NOT NULL,
    "state" text NOT NULL DEFAULT 'queued'::text,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "expiresAt" timestamp without time zone NOT NULL,
    "nextAttemptAt" timestamp without time zone NOT NULL,
    "leaseOwner" uuid,
    "leaseToken" uuid,
    "leaseFence" bigint NOT NULL DEFAULT 0,
    "leaseUntil" timestamp without time zone,
    "terminalAt" timestamp without time zone,
    "resultCode" text
);

-- Indexes
CREATE UNIQUE INDEX "cal_inv_suffix_response_command" ON "calendar_inv_suffix_response" USING btree ("scopeKey", "recipientKey", "commandId");
CREATE INDEX "cal_inv_suffix_response_due" ON "calendar_inv_suffix_response" USING btree ("terminalAt", "nextAttemptAt", "leaseUntil");
CREATE INDEX "cal_inv_suffix_response_scope" ON "calendar_inv_suffix_response" USING btree ("scopeKey", "recipientKey", "entryId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "calendar_inv_suffix_attempt"
    ADD CONSTRAINT "calendar_inv_suffix_attempt_fk_0"
    FOREIGN KEY("responseId")
    REFERENCES "calendar_inv_suffix_response"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "calendar_inv_suffix_response"
    ADD CONSTRAINT "calendar_inv_suffix_response_fk_0"
    FOREIGN KEY("entryId")
    REFERENCES "serverpod_calendar_invitation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "calendar_inv_suffix_response"
    ADD CONSTRAINT "calendar_inv_suffix_response_fk_1"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_invitation_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "calendar_inv_suffix_response"
    ADD CONSTRAINT "calendar_inv_suffix_response_fk_2"
    FOREIGN KEY("evidenceId")
    REFERENCES "calendar_inv_response_selection_evidence"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR calendar_example
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('calendar_example', '20261201052825755-finite-suffix-attendee-response', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261201052825755-finite-suffix-attendee-response', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261015164015382', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261015164015382', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_calendar
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_calendar', '20261201052816695-finite-suffix-attendee-response', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261201052816695-finite-suffix-attendee-response', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_calendar_feed
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_calendar_feed', '20261103113431434-serverpod-4-1', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261103113431434-serverpod-4-1', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_notifications
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_notifications', '20261025122205313-live-notifications', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261025122205313-live-notifications', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260924105232991', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105232991', "timestamp" = now();


COMMIT;

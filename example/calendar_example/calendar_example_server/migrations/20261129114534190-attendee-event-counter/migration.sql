BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_attendee_counter" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "entryId" uuid NOT NULL,
    "commandId" uuid NOT NULL,
    "actorId" text NOT NULL,
    "sourceId" uuid NOT NULL,
    "sourceRevision" bigint NOT NULL,
    "sourceDigest" text NOT NULL,
    "sourceSequence" bigint,
    "sourceStamp" timestamp without time zone NOT NULL,
    "attendeeAddress" text NOT NULL,
    "organizerAddress" text NOT NULL,
    "authorityRef" text NOT NULL,
    "routeRef" text NOT NULL,
    "timing" json NOT NULL,
    "comment" text,
    "payload" text NOT NULL,
    "payloadDigest" text NOT NULL,
    "stamp" timestamp without time zone NOT NULL,
    "state" text NOT NULL DEFAULT 'queued'::text,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "nextAttemptAt" timestamp without time zone NOT NULL,
    "leaseToken" uuid,
    "leaseUntil" timestamp without time zone,
    "terminalAt" timestamp without time zone,
    "declinedAt" timestamp without time zone,
    "resultCode" text
);

-- Indexes
CREATE UNIQUE INDEX "calendar_attendee_counter_command_unique" ON "serverpod_calendar_attendee_counter" USING btree ("scopeKey", "recipientKey", "commandId");
CREATE INDEX "calendar_attendee_counter_owner_idx" ON "serverpod_calendar_attendee_counter" USING btree ("scopeKey", "recipientKey", "entryId");
CREATE INDEX "calendar_attendee_counter_due_idx" ON "serverpod_calendar_attendee_counter" USING btree ("terminalAt", "nextAttemptAt", "leaseUntil");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_attendee_counter_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "deliveryId" uuid NOT NULL,
    "attemptNumber" bigint NOT NULL,
    "leaseToken" uuid NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "submissionEligibleAt" timestamp without time zone,
    "finishedAt" timestamp without time zone,
    "outcome" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_attendee_counter_attempt_unique" ON "serverpod_calendar_attendee_counter_attempt" USING btree ("deliveryId", "attemptNumber");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_attendee_counter_decline" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "proposalId" uuid NOT NULL,
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "ingressKey" text NOT NULL,
    "authorityRef" text NOT NULL,
    "originRouteRef" text NOT NULL,
    "correlationRef" text NOT NULL,
    "payload" text NOT NULL,
    "payloadDigest" text NOT NULL,
    "stamp" timestamp without time zone NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_attendee_counter_decline_proposal_unique" ON "serverpod_calendar_attendee_counter_decline" USING btree ("proposalId");
CREATE UNIQUE INDEX "calendar_attendee_counter_decline_ingress_unique" ON "serverpod_calendar_attendee_counter_decline" USING btree ("scopeKey", "recipientKey", "ingressKey");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_attendee_counter"
    ADD CONSTRAINT "serverpod_calendar_attendee_counter_fk_0"
    FOREIGN KEY("entryId")
    REFERENCES "serverpod_calendar_invitation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_attendee_counter"
    ADD CONSTRAINT "serverpod_calendar_attendee_counter_fk_1"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_invitation_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_attendee_counter_attempt"
    ADD CONSTRAINT "serverpod_calendar_attendee_counter_attempt_fk_0"
    FOREIGN KEY("deliveryId")
    REFERENCES "serverpod_calendar_attendee_counter"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_attendee_counter_decline"
    ADD CONSTRAINT "serverpod_calendar_attendee_counter_decline_fk_0"
    FOREIGN KEY("proposalId")
    REFERENCES "serverpod_calendar_attendee_counter"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR calendar_example
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('calendar_example', '20261129114534190-attendee-event-counter', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261129114534190-attendee-event-counter', "timestamp" = now();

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
    VALUES ('serverpod_calendar', '20261129114322262-attendee-event-counter', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261129114322262-attendee-event-counter', "timestamp" = now();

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

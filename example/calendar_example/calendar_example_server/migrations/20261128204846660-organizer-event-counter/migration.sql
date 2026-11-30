BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_counter_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "declineId" uuid NOT NULL,
    "attemptNumber" bigint NOT NULL,
    "leaseToken" uuid NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone,
    "outcome" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_counter_attempt_number_unique" ON "serverpod_calendar_counter_attempt" USING btree ("declineId", "attemptNumber");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_counter_decline" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "proposalId" uuid NOT NULL,
    "publicationId" uuid NOT NULL,
    "generation" bigint NOT NULL,
    "organizerAddress" text NOT NULL,
    "organizerAuthorityRef" text NOT NULL,
    "attendeeAddress" text NOT NULL,
    "routeRef" text NOT NULL,
    "payload" text NOT NULL,
    "payloadDigest" text NOT NULL,
    "stamp" timestamp without time zone NOT NULL,
    "state" text NOT NULL DEFAULT 'pending'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "nextAttemptAt" timestamp without time zone NOT NULL,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "leaseToken" uuid,
    "leaseUntil" timestamp without time zone,
    "terminalAt" timestamp without time zone,
    "resultCode" text
);

-- Indexes
CREATE UNIQUE INDEX "calendar_counter_decline_proposal_unique" ON "serverpod_calendar_counter_decline" USING btree ("proposalId");
CREATE INDEX "calendar_counter_decline_due_idx" ON "serverpod_calendar_counter_decline" USING btree ("terminalAt", "nextAttemptAt", "leaseUntil");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_counter_ingress" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "proposalId" uuid NOT NULL,
    "deliveryDigest" text NOT NULL,
    "originDigest" text NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_counter_ingress_delivery_unique" ON "serverpod_calendar_counter_ingress" USING btree ("scopeKey", "deliveryDigest");
CREATE INDEX "calendar_counter_ingress_proposal_idx" ON "serverpod_calendar_counter_ingress" USING btree ("proposalId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_counter_proposal" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "meetingId" uuid NOT NULL,
    "publicationId" uuid NOT NULL,
    "generation" bigint NOT NULL,
    "attendeeAddress" text NOT NULL,
    "originReference" text NOT NULL,
    "source" text NOT NULL,
    "sourceDigest" text NOT NULL,
    "sourceSequence" bigint,
    "sourceStamp" timestamp without time zone NOT NULL,
    "timing" json NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "disposition" text NOT NULL DEFAULT 'pending'::text,
    "resolvedAt" timestamp without time zone,
    "commandId" uuid,
    "actorId" text,
    "commandDigest" text,
    "decisionId" uuid,
    "resultEventRevision" bigint,
    "resultPublicationId" uuid,
    "declineId" uuid
);

-- Indexes
CREATE INDEX "calendar_counter_proposal_meeting_idx" ON "serverpod_calendar_counter_proposal" USING btree ("scopeKey", "meetingId");
CREATE INDEX "calendar_counter_proposal_publication_idx" ON "serverpod_calendar_counter_proposal" USING btree ("scopeKey", "publicationId");
CREATE INDEX "calendar_counter_proposal_result_idx" ON "serverpod_calendar_counter_proposal" USING btree ("scopeKey", "resultPublicationId");
CREATE UNIQUE INDEX "calendar_counter_proposal_source_unique" ON "serverpod_calendar_counter_proposal" USING btree ("meetingId", "publicationId", "attendeeAddress", "sourceDigest");
CREATE UNIQUE INDEX "calendar_counter_proposal_command_unique" ON "serverpod_calendar_counter_proposal" USING btree ("scopeKey", "commandId");
CREATE INDEX "calendar_counter_proposal_expiry_idx" ON "serverpod_calendar_counter_proposal" USING btree ("expiresAt", "resolvedAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_counter_attempt"
    ADD CONSTRAINT "serverpod_calendar_counter_attempt_fk_0"
    FOREIGN KEY("declineId")
    REFERENCES "serverpod_calendar_counter_decline"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_counter_decline"
    ADD CONSTRAINT "serverpod_calendar_counter_decline_fk_0"
    FOREIGN KEY("proposalId")
    REFERENCES "serverpod_calendar_counter_proposal"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_counter_decline"
    ADD CONSTRAINT "serverpod_calendar_counter_decline_fk_1"
    FOREIGN KEY("publicationId")
    REFERENCES "serverpod_calendar_scheduling_publication"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_counter_ingress"
    ADD CONSTRAINT "serverpod_calendar_counter_ingress_fk_0"
    FOREIGN KEY("proposalId")
    REFERENCES "serverpod_calendar_counter_proposal"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_counter_proposal"
    ADD CONSTRAINT "serverpod_calendar_counter_proposal_fk_0"
    FOREIGN KEY("meetingId")
    REFERENCES "serverpod_calendar_scheduling_meeting"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_counter_proposal"
    ADD CONSTRAINT "serverpod_calendar_counter_proposal_fk_1"
    FOREIGN KEY("publicationId")
    REFERENCES "serverpod_calendar_scheduling_publication"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_counter_proposal"
    ADD CONSTRAINT "serverpod_calendar_counter_proposal_fk_2"
    FOREIGN KEY("resultPublicationId")
    REFERENCES "serverpod_calendar_scheduling_publication"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR calendar_example
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('calendar_example', '20261128204846660-organizer-event-counter', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261128204846660-organizer-event-counter', "timestamp" = now();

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
    VALUES ('serverpod_calendar', '20261128204839957-organizer-event-counter', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261128204839957-organizer-event-counter', "timestamp" = now();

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

BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_organizer_add" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "meetingId" uuid NOT NULL,
    "basisId" uuid NOT NULL,
    "absorbedId" uuid,
    "absorbedAt" timestamp without time zone,
    "generation" bigint NOT NULL,
    "commandId" uuid NOT NULL,
    "actorId" text NOT NULL,
    "expectedRevision" bigint NOT NULL,
    "eventRevision" bigint NOT NULL,
    "eventUpdatedAt" timestamp without time zone NOT NULL,
    "original" json NOT NULL,
    "originalKey" text NOT NULL,
    "sequence" bigint NOT NULL,
    "stamp" timestamp without time zone NOT NULL,
    "payload" text NOT NULL,
    "payloadDigest" text NOT NULL,
    "basisDigest" text NOT NULL,
    "routeDigest" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_organizer_add_command_unique" ON "serverpod_calendar_organizer_add" USING btree ("scopeKey", "meetingId", "commandId");
CREATE INDEX "calendar_organizer_add_meeting_idx" ON "serverpod_calendar_organizer_add" USING btree ("meetingId", "absorbedAt");
CREATE INDEX "calendar_organizer_add_basis_idx" ON "serverpod_calendar_organizer_add" USING btree ("basisId");
CREATE INDEX "calendar_organizer_add_absorption_idx" ON "serverpod_calendar_organizer_add" USING btree ("absorbedId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_organizer_add_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "deliveryId" uuid NOT NULL,
    "attemptNumber" bigint NOT NULL,
    "leaseToken" uuid NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone,
    "outcome" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_organizer_add_attempt_number_unique" ON "serverpod_calendar_organizer_add_attempt" USING btree ("deliveryId", "attemptNumber");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_organizer_add_delivery" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "additionId" uuid NOT NULL,
    "recipientAddress" text NOT NULL,
    "routeRef" text NOT NULL,
    "state" text NOT NULL DEFAULT 'pending'::text,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "nextAttemptAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "leaseToken" uuid,
    "leaseUntil" timestamp without time zone,
    "terminalAt" timestamp without time zone,
    "resultCode" text
);

-- Indexes
CREATE UNIQUE INDEX "calendar_organizer_add_delivery_route_unique" ON "serverpod_calendar_organizer_add_delivery" USING btree ("additionId", "recipientAddress");
CREATE INDEX "calendar_organizer_add_delivery_due_idx" ON "serverpod_calendar_organizer_add_delivery" USING btree ("terminalAt", "nextAttemptAt", "leaseUntil");
CREATE INDEX "calendar_organizer_add_delivery_scope_idx" ON "serverpod_calendar_organizer_add_delivery" USING btree ("scopeKey", "terminalAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_organizer_add"
    ADD CONSTRAINT "serverpod_calendar_organizer_add_fk_0"
    FOREIGN KEY("meetingId")
    REFERENCES "serverpod_calendar_scheduling_meeting"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_organizer_add"
    ADD CONSTRAINT "serverpod_calendar_organizer_add_fk_1"
    FOREIGN KEY("basisId")
    REFERENCES "serverpod_calendar_scheduling_publication"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_organizer_add"
    ADD CONSTRAINT "serverpod_calendar_organizer_add_fk_2"
    FOREIGN KEY("absorbedId")
    REFERENCES "serverpod_calendar_scheduling_publication"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_organizer_add_attempt"
    ADD CONSTRAINT "serverpod_calendar_organizer_add_attempt_fk_0"
    FOREIGN KEY("deliveryId")
    REFERENCES "serverpod_calendar_organizer_add_delivery"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_organizer_add_delivery"
    ADD CONSTRAINT "serverpod_calendar_organizer_add_delivery_fk_0"
    FOREIGN KEY("additionId")
    REFERENCES "serverpod_calendar_organizer_add"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR calendar_example
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('calendar_example', '20261129123942051-organizer-event-add', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261129123942051-organizer-event-add', "timestamp" = now();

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
    VALUES ('serverpod_calendar', '20261129123814613-organizer-event-add', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261129123814613-organizer-event-add', "timestamp" = now();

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

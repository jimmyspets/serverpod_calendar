BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_scheduling_reply_batch" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "meetingId" uuid NOT NULL,
    "publicationId" uuid NOT NULL,
    "publicationDigest" text NOT NULL,
    "ingressDigest" text NOT NULL,
    "wireDigest" text NOT NULL,
    "originDigest" text NOT NULL,
    "sourceDigest" text NOT NULL,
    "normalizedSource" text NOT NULL,
    "attendeeAddress" text NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "decisionVector" text NOT NULL,
    "decisionDigest" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_reply_batch_ingress_unique" ON "serverpod_calendar_scheduling_reply_batch" USING btree ("scopeKey", "meetingId", "ingressDigest");
CREATE INDEX "calendar_reply_batch_scope_received_idx" ON "serverpod_calendar_scheduling_reply_batch" USING btree ("scopeKey", "receivedAt");
CREATE INDEX "calendar_reply_batch_publication_idx" ON "serverpod_calendar_scheduling_reply_batch" USING btree ("publicationId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "serverpod_calendar_scheduling_reply_source" ADD COLUMN "batchReceiptId" uuid;
CREATE INDEX "calendar_reply_source_batch_idx" ON "serverpod_calendar_scheduling_reply_source" USING btree ("batchReceiptId");
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_scheduling_reply_batch"
    ADD CONSTRAINT "serverpod_calendar_scheduling_reply_batch_fk_0"
    FOREIGN KEY("meetingId")
    REFERENCES "serverpod_calendar_scheduling_meeting"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_scheduling_reply_batch"
    ADD CONSTRAINT "serverpod_calendar_scheduling_reply_batch_fk_1"
    FOREIGN KEY("publicationId")
    REFERENCES "serverpod_calendar_scheduling_publication"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_scheduling_reply_source"
    ADD CONSTRAINT "serverpod_calendar_scheduling_reply_source_fk_1"
    FOREIGN KEY("batchReceiptId")
    REFERENCES "serverpod_calendar_scheduling_reply_batch"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- MIGRATION VERSION FOR calendar_example
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('calendar_example', '20261130150108049-finite-suffix-reply-intake', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261130150108049-finite-suffix-reply-intake', "timestamp" = now();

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
    VALUES ('serverpod_calendar', '20261130145906564-finite-suffix-reply-intake', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261130145906564-finite-suffix-reply-intake', "timestamp" = now();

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

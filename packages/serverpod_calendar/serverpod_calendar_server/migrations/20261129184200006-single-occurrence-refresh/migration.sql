BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "serverpod_calendar_refresh_request" ADD COLUMN "originalStart" json;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "serverpod_calendar_refresh_resend" ADD COLUMN "instancePayload" text;
ALTER TABLE "serverpod_calendar_refresh_resend" ADD COLUMN "instancePayloadDigest" text;

--
-- MIGRATION VERSION FOR serverpod_calendar
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_calendar', '20261129184200006-single-occurrence-refresh', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261129184200006-single-occurrence-refresh', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_notifications
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_notifications', '20261025122205313-live-notifications', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261025122205313-live-notifications', "timestamp" = now();


COMMIT;

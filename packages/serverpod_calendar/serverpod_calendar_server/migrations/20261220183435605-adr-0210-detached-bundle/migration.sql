BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "serverpod_calendar_invitation_application" ADD COLUMN "targetOriginal" json;

--
-- MIGRATION VERSION FOR serverpod_calendar
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_calendar', '20261220183435605-adr-0210-detached-bundle', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261220183435605-adr-0210-detached-bundle', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_notifications
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_notifications', '20261219185445264-serverpod-4-2-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219185445264-serverpod-4-2-0', "timestamp" = now();


COMMIT;

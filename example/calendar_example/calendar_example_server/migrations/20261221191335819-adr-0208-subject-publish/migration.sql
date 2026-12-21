BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "serverpod_calendar_fb_command" ADD COLUMN "subjectBindingRef" text;
CREATE INDEX "calendar_fb_command_subject_binding" ON "serverpod_calendar_fb_command" USING btree ("scopeKey", "ownerKey", "subjectBindingRef");
--
-- ACTION ALTER TABLE
--
ALTER TABLE "serverpod_calendar_fb_source_ref" ADD COLUMN "calendarId" uuid;
CREATE INDEX "calendar_fb_ref_calendar" ON "serverpod_calendar_fb_source_ref" USING btree ("calendarId");
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_fb_source_ref"
    ADD CONSTRAINT "serverpod_calendar_fb_source_ref_fk_3"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- MIGRATION VERSION FOR calendar_example
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('calendar_example', '20261221191335819-adr-0208-subject-publish', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261221191335819-adr-0208-subject-publish', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_calendar
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_calendar', '20261221191331248-adr-0208-subject-publish', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261221191331248-adr-0208-subject-publish', "timestamp" = now();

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
    VALUES ('serverpod_notifications', '20261219185445264-serverpod-4-2-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219185445264-serverpod-4-2-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;

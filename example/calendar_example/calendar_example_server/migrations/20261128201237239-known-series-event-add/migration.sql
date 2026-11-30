BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_invitation_add" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "linkId" uuid NOT NULL,
    "invitationId" uuid NOT NULL,
    "basisSourceId" uuid NOT NULL,
    "basisApplicationRevision" bigint NOT NULL,
    "source" text NOT NULL,
    "digest" text NOT NULL,
    "originReference" text NOT NULL,
    "original" json NOT NULL,
    "sequence" bigint NOT NULL,
    "stamp" timestamp without time zone NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "resolvedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_add_source_unique" ON "serverpod_calendar_invitation_add" USING btree ("linkId", "digest");
CREATE INDEX "calendar_invitation_add_recipient_idx" ON "serverpod_calendar_invitation_add" USING btree ("scopeKey", "recipientKey");
CREATE INDEX "calendar_invitation_add_retention_idx" ON "serverpod_calendar_invitation_add" USING btree ("resolvedAt", "id");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_invitation_add_ingress" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "keyDigest" text NOT NULL,
    "originDigest" text NOT NULL,
    "noticeId" uuid NOT NULL,
    "linkId" uuid NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_add_ingress_key_unique" ON "serverpod_calendar_invitation_add_ingress" USING btree ("scopeKey", "recipientKey", "keyDigest");
CREATE INDEX "calendar_invitation_add_ingress_link_idx" ON "serverpod_calendar_invitation_add_ingress" USING btree ("linkId", "receivedAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "serverpod_calendar_invitation_added_original" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "linkId" uuid NOT NULL,
    "noticeId" uuid NOT NULL,
    "commandId" uuid NOT NULL,
    "actorId" text NOT NULL,
    "criteriaDigest" text NOT NULL,
    "effectiveDigest" text NOT NULL,
    "eventRevision" bigint NOT NULL,
    "appliedAt" timestamp without time zone NOT NULL,
    "absorbedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_added_original_notice_unique" ON "serverpod_calendar_invitation_added_original" USING btree ("noticeId");
CREATE UNIQUE INDEX "calendar_invitation_added_original_command_unique" ON "serverpod_calendar_invitation_added_original" USING btree ("scopeKey", "recipientKey", "commandId");
CREATE INDEX "calendar_invitation_added_original_link_idx" ON "serverpod_calendar_invitation_added_original" USING btree ("linkId", "absorbedAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_invitation_add"
    ADD CONSTRAINT "serverpod_calendar_invitation_add_fk_0"
    FOREIGN KEY("linkId")
    REFERENCES "serverpod_calendar_invitation_link"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_invitation_add"
    ADD CONSTRAINT "serverpod_calendar_invitation_add_fk_1"
    FOREIGN KEY("invitationId")
    REFERENCES "serverpod_calendar_invitation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_invitation_add"
    ADD CONSTRAINT "serverpod_calendar_invitation_add_fk_2"
    FOREIGN KEY("basisSourceId")
    REFERENCES "serverpod_calendar_invitation_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_invitation_add_ingress"
    ADD CONSTRAINT "serverpod_calendar_invitation_add_ingress_fk_0"
    FOREIGN KEY("noticeId")
    REFERENCES "serverpod_calendar_invitation_add"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_invitation_add_ingress"
    ADD CONSTRAINT "serverpod_calendar_invitation_add_ingress_fk_1"
    FOREIGN KEY("linkId")
    REFERENCES "serverpod_calendar_invitation_link"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "serverpod_calendar_invitation_added_original"
    ADD CONSTRAINT "serverpod_calendar_invitation_added_original_fk_0"
    FOREIGN KEY("linkId")
    REFERENCES "serverpod_calendar_invitation_link"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_invitation_added_original"
    ADD CONSTRAINT "serverpod_calendar_invitation_added_original_fk_1"
    FOREIGN KEY("noticeId")
    REFERENCES "serverpod_calendar_invitation_add"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR calendar_example
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('calendar_example', '20261128201237239-known-series-event-add', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261128201237239-known-series-event-add', "timestamp" = now();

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
    VALUES ('serverpod_calendar', '20261128200852262-known-series-event-add', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261128200852262-known-series-event-add', "timestamp" = now();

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

BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Class AnonymousAccount as table serverpod_auth_idp_anonymous_account
--
CREATE TABLE "serverpod_auth_idp_anonymous_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class AppleAccount as table serverpod_auth_idp_apple_account
--
CREATE TABLE "serverpod_auth_idp_apple_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_apple_account_identifier" ON "serverpod_auth_idp_apple_account" USING btree ("userIdentifier");

--
-- Class EmailAccount as table serverpod_auth_idp_email_account
--
CREATE TABLE "serverpod_auth_idp_email_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_email" ON "serverpod_auth_idp_email_account" USING btree ("email");

--
-- Class EmailAccountOtpLoginRequest as table serverpod_auth_idp_email_account_otp_login_request
--
CREATE TABLE "serverpod_auth_idp_email_account_otp_login_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "completeChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_otp_login_request_email" ON "serverpod_auth_idp_email_account_otp_login_request" USING btree ("email");

--
-- Class EmailAccountPasswordResetRequest as table serverpod_auth_idp_email_account_password_reset_request
--
CREATE TABLE "serverpod_auth_idp_email_account_password_reset_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);

--
-- Class EmailAccountRequest as table serverpod_auth_idp_email_account_request
--
CREATE TABLE "serverpod_auth_idp_email_account_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_request_email" ON "serverpod_auth_idp_email_account_request" USING btree ("email");

--
-- Class FacebookAccount as table serverpod_auth_idp_facebook_account
--
CREATE TABLE "serverpod_auth_idp_facebook_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "fullName" text,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_facebook_account_user_identifier" ON "serverpod_auth_idp_facebook_account" USING btree ("userIdentifier");

--
-- Class FirebaseAccount as table serverpod_auth_idp_firebase_account
--
CREATE TABLE "serverpod_auth_idp_firebase_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text,
    "phone" text,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_firebase_account_user_identifier" ON "serverpod_auth_idp_firebase_account" USING btree ("userIdentifier");

--
-- Class GitHubAccount as table serverpod_auth_idp_github_account
--
CREATE TABLE "serverpod_auth_idp_github_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_github_account_user_identifier" ON "serverpod_auth_idp_github_account" USING btree ("userIdentifier");

--
-- Class GoogleAccount as table serverpod_auth_idp_google_account
--
CREATE TABLE "serverpod_auth_idp_google_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_google_account_user_identifier" ON "serverpod_auth_idp_google_account" USING btree ("userIdentifier");

--
-- Class MicrosoftAccount as table serverpod_auth_idp_microsoft_account
--
CREATE TABLE "serverpod_auth_idp_microsoft_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_microsoft_account_user_identifier" ON "serverpod_auth_idp_microsoft_account" USING btree ("userIdentifier");

--
-- Class PasskeyAccount as table serverpod_auth_idp_passkey_account
--
CREATE TABLE "serverpod_auth_idp_passkey_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_passkey_account_key_id_base64" ON "serverpod_auth_idp_passkey_account" USING btree ("keyIdBase64");

--
-- Class PasskeyChallenge as table serverpod_auth_idp_passkey_challenge
--
CREATE TABLE "serverpod_auth_idp_passkey_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "challenge" bytea NOT NULL
);

--
-- Class RateLimitedRequestAttempt as table serverpod_auth_idp_rate_limited_request_attempt
--
CREATE TABLE "serverpod_auth_idp_rate_limited_request_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "domain" text NOT NULL,
    "source" text NOT NULL,
    "key" text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);

-- Indexes
CREATE INDEX "serverpod_auth_idp_rate_limited_request_attempt_composite" ON "serverpod_auth_idp_rate_limited_request_attempt" USING btree ("domain", "source", "key", "attemptedAt");

--
-- Class SecretChallenge as table serverpod_auth_idp_secret_challenge
--
CREATE TABLE "serverpod_auth_idp_secret_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "challengeCodeHash" text NOT NULL
);

--
-- Class CalendarInvitationResponseSelectionEvidenceRecord as table calendar_inv_response_selection_evidence
--
CREATE TABLE "calendar_inv_response_selection_evidence" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "headId" uuid NOT NULL,
    "revision" bigint NOT NULL,
    "evidenceJson" text NOT NULL,
    "digest" text NOT NULL,
    "byteCount" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "retiredAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "inv_response_selection_evidence_unique" ON "calendar_inv_response_selection_evidence" USING btree ("headId", "revision");

--
-- Class CalendarInvitationResponseSelectionHeadRecord as table calendar_inv_response_selection_head
--
CREATE TABLE "calendar_inv_response_selection_head" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "correlationDigest" text NOT NULL,
    "masterEntryId" uuid NOT NULL,
    "revision" bigint NOT NULL,
    "currentEvidenceId" uuid,
    "state" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "inactiveAt" timestamp without time zone,
    "purgedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "inv_response_selection_head_unique" ON "calendar_inv_response_selection_head" USING btree ("scopeKey", "recipientKey", "correlationDigest");
CREATE INDEX "inv_response_selection_head_scope" ON "calendar_inv_response_selection_head" USING btree ("scopeKey", "recipientKey");

--
-- Class CalendarInvitationResponseSelectionSourcePinRecord as table calendar_inv_response_selection_pin
--
CREATE TABLE "calendar_inv_response_selection_pin" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "evidenceId" uuid NOT NULL,
    "sourceId" uuid NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "inv_response_selection_pin_unique" ON "calendar_inv_response_selection_pin" USING btree ("evidenceId", "sourceId");
CREATE INDEX "inv_response_selection_pin_source" ON "calendar_inv_response_selection_pin" USING btree ("sourceId");

--
-- Class CalendarInvitationSuffixAttemptRecord as table calendar_inv_suffix_attempt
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
-- Class CalendarInvitationSuffixResponseRecord as table calendar_inv_suffix_response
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
-- Class CalendarAlarmRecord as table serverpod_calendar_alarm
--
CREATE TABLE "serverpod_calendar_alarm" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "calendarId" uuid NOT NULL,
    "parentKind" text NOT NULL,
    "parentId" uuid NOT NULL,
    "recipientNamespace" text NOT NULL,
    "recipientKey" text NOT NULL,
    "revision" bigint NOT NULL,
    "armed" boolean NOT NULL DEFAULT false,
    "generation" bigint NOT NULL DEFAULT 1,
    "definition" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "calendar_alarm_private_parent_idx" ON "serverpod_calendar_alarm" USING btree ("scopeKey", "parentKind", "parentId", "recipientNamespace", "recipientKey");

--
-- Class CalendarAlarmActionRecord as table serverpod_calendar_alarm_action
--
CREATE TABLE "serverpod_calendar_alarm_action" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "alarmId" uuid NOT NULL,
    "originalKey" text NOT NULL,
    "revision" bigint NOT NULL,
    "resetAt" timestamp without time zone,
    "acknowledgedAt" timestamp without time zone,
    "dismissedAt" timestamp without time zone,
    "pendingSnoozeAt" timestamp without time zone,
    "snoozeRevision" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_alarm_action_identity_unique" ON "serverpod_calendar_alarm_action" USING btree ("alarmId", "originalKey");

--
-- Class CalendarAlarmFiringRecord as table serverpod_calendar_alarm_firing
--
CREATE TABLE "serverpod_calendar_alarm_firing" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "alarmId" uuid NOT NULL,
    "generation" bigint NOT NULL,
    "originalKey" text NOT NULL,
    "kind" text NOT NULL,
    "repeatOrdinal" bigint NOT NULL,
    "snoozeRevision" bigint NOT NULL DEFAULT 0,
    "dueAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "state" text NOT NULL DEFAULT 'pending'::text,
    "reason" text,
    "nextAttemptAt" timestamp without time zone NOT NULL,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "acceptedAt" timestamp without time zone,
    "terminalAt" timestamp without time zone,
    "leaseOwner" uuid,
    "leaseUntil" timestamp without time zone,
    "leaseFence" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_alarm_firing_identity_unique" ON "serverpod_calendar_alarm_firing" USING btree ("alarmId", "generation", "originalKey", "kind", "repeatOrdinal", "snoozeRevision");
CREATE INDEX "calendar_alarm_firing_due_idx" ON "serverpod_calendar_alarm_firing" USING btree ("state", "nextAttemptAt", "leaseUntil");
CREATE INDEX "calendar_alarm_firing_terminal_idx" ON "serverpod_calendar_alarm_firing" USING btree ("terminalAt");

--
-- Class CalendarAlarmPlanRecord as table serverpod_calendar_alarm_plan
--
CREATE TABLE "serverpod_calendar_alarm_plan" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "alarmId" uuid NOT NULL,
    "scopeKey" text NOT NULL,
    "generation" bigint NOT NULL,
    "timingDigest" text,
    "windowStart" timestamp without time zone,
    "windowEnd" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "reason" text,
    "dirty" boolean NOT NULL DEFAULT true,
    "nextScanAt" timestamp without time zone NOT NULL,
    "lastCompletedAt" timestamp without time zone,
    "leaseOwner" uuid,
    "leaseUntil" timestamp without time zone,
    "leaseFence" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE UNIQUE INDEX "calendar_alarm_plan_alarm_unique" ON "serverpod_calendar_alarm_plan" USING btree ("alarmId");
CREATE INDEX "calendar_alarm_plan_due_idx" ON "serverpod_calendar_alarm_plan" USING btree ("nextScanAt", "leaseUntil");
CREATE INDEX "calendar_alarm_plan_scope_idx" ON "serverpod_calendar_alarm_plan" USING btree ("scopeKey");

--
-- Class CalendarAttendeeCounterRecord as table serverpod_calendar_attendee_counter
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
-- Class CalendarAttendeeCounterAttemptRecord as table serverpod_calendar_attendee_counter_attempt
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
-- Class CalendarAttendeeCounterDeclineRecord as table serverpod_calendar_attendee_counter_decline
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
-- Class CalendarAttendeeRefreshRecord as table serverpod_calendar_attendee_refresh
--
CREATE TABLE "serverpod_calendar_attendee_refresh" (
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
    "resultCode" text
);

-- Indexes
CREATE UNIQUE INDEX "calendar_attendee_refresh_command_unique" ON "serverpod_calendar_attendee_refresh" USING btree ("scopeKey", "recipientKey", "commandId");
CREATE INDEX "calendar_attendee_refresh_owner_idx" ON "serverpod_calendar_attendee_refresh" USING btree ("scopeKey", "recipientKey", "entryId");
CREATE INDEX "calendar_attendee_refresh_due_idx" ON "serverpod_calendar_attendee_refresh" USING btree ("terminalAt", "nextAttemptAt", "leaseUntil");

--
-- Class CalendarAttendeeRefreshAttemptRecord as table serverpod_calendar_attendee_refresh_attempt
--
CREATE TABLE "serverpod_calendar_attendee_refresh_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "deliveryId" uuid NOT NULL,
    "attemptNumber" bigint NOT NULL,
    "leaseToken" uuid NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone,
    "outcome" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_attendee_refresh_attempt_unique" ON "serverpod_calendar_attendee_refresh_attempt" USING btree ("deliveryId", "attemptNumber");

--
-- Class CalendarAvailabilityRecord as table serverpod_calendar_availability
--
CREATE TABLE "serverpod_calendar_availability" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "calendarId" uuid NOT NULL,
    "revision" bigint NOT NULL,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "calendar_availability_parent_idx" ON "serverpod_calendar_availability" USING btree ("calendarId", "id");

--
-- Class CalendarAvailabilityDataRecord as table serverpod_calendar_availability_data
--
CREATE TABLE "serverpod_calendar_availability_data" (
    "id" bigserial PRIMARY KEY,
    "availabilityId" uuid NOT NULL,
    "protocolUid" text NOT NULL,
    "calendarId" uuid NOT NULL,
    "uidDigest" text NOT NULL,
    "protocolState" json,
    "importBaseline" json,
    "timingOverrides" json,
    "content" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_availability_data_identity_unique" ON "serverpod_calendar_availability_data" USING btree ("availabilityId");
CREATE INDEX "calendar_availability_data_uid_candidates" ON "serverpod_calendar_availability_data" USING btree ("calendarId", "uidDigest");

--
-- Class CalendarCounterAttemptRecord as table serverpod_calendar_counter_attempt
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
-- Class CalendarCounterDeclineRecord as table serverpod_calendar_counter_decline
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
-- Class CalendarCounterIngressRecord as table serverpod_calendar_counter_ingress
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
-- Class CalendarCounterProposalRecord as table serverpod_calendar_counter_proposal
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
    "originalStart" json,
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
-- Class CalendarCursorRecord as table serverpod_calendar_cursor
--
CREATE TABLE "serverpod_calendar_cursor" (
    "id" bigserial PRIMARY KEY,
    "token" text NOT NULL,
    "scopeKey" text NOT NULL,
    "principalId" text NOT NULL,
    "policyRevision" text NOT NULL,
    "dataRevision" bigint NOT NULL,
    "afterId" uuid NOT NULL,
    "pageSize" bigint NOT NULL,
    "fieldGroups" json NOT NULL,
    "taskCalendarId" uuid,
    "taskFieldGroups" json,
    "eventCalendarId" uuid,
    "eventFieldGroups" json,
    "eventOccurrenceState" json,
    "freeBusyExchangeState" json,
    "incomingPublicationState" json,
    "categoryFilter" json,
    "alarmActivityId" uuid,
    "alarmActivityKind" text,
    "expiresAt" timestamp without time zone NOT NULL,
    "taskHistoryTaskId" uuid,
    "taskHistoryOriginalKey" text,
    "taskHistoryAfterRevision" bigint
);

-- Indexes
CREATE UNIQUE INDEX "calendar_cursor_token_unique" ON "serverpod_calendar_cursor" USING btree ("token");
CREATE INDEX "calendar_cursor_expiry_idx" ON "serverpod_calendar_cursor" USING btree ("expiresAt");

--
-- Class CalendarDataRecord as table serverpod_calendar_data
--
CREATE TABLE "serverpod_calendar_data" (
    "id" bigserial PRIMARY KEY,
    "calendarId" uuid NOT NULL,
    "protocolUid" uuid NOT NULL DEFAULT gen_random_uuid(),
    "displayName" text NOT NULL,
    "description" text,
    "color" text,
    "availabilityZoneId" text NOT NULL,
    "noRuleFallback" text NOT NULL,
    "protocolMetadata" json,
    "supplementalMetadata" json,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_data_protocol_uid_unique" ON "serverpod_calendar_data" USING btree ("protocolUid");
CREATE UNIQUE INDEX "calendar_data_identity_unique" ON "serverpod_calendar_data" USING btree ("calendarId");

--
-- Class CalendarEventRecord as table serverpod_calendar_event
--
CREATE TABLE "serverpod_calendar_event" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "calendarId" uuid NOT NULL,
    "revision" bigint NOT NULL,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "calendar_event_parent_idx" ON "serverpod_calendar_event" USING btree ("calendarId", "id");

--
-- Class CalendarEventDataRecord as table serverpod_calendar_event_data
--
CREATE TABLE "serverpod_calendar_event_data" (
    "id" bigserial PRIMARY KEY,
    "eventId" uuid NOT NULL,
    "calendarId" uuid NOT NULL,
    "origin" text NOT NULL DEFAULT 'unknown'::text,
    "protocolUid" text NOT NULL,
    "uidDigest" text NOT NULL,
    "protocolState" json,
    "importBaseline" json,
    "timingOverrides" json,
    "futureContentRules" json,
    "content" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_event_data_identity_unique" ON "serverpod_calendar_event_data" USING btree ("eventId");
CREATE INDEX "calendar_event_data_uid_candidates" ON "serverpod_calendar_event_data" USING btree ("calendarId", "uidDigest");

--
-- Class CalendarFreeBusyAttemptRecord as table serverpod_calendar_fb_attempt
--
CREATE TABLE "serverpod_calendar_fb_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "ownerKey" text NOT NULL,
    "deliveryId" uuid NOT NULL,
    "generation" bigint NOT NULL,
    "ordinal" bigint NOT NULL,
    "leaseOwner" uuid NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone,
    "outcome" text,
    "reasonCode" text,
    "payloadDigest" text NOT NULL,
    "mimeDigest" text
);

-- Indexes
CREATE UNIQUE INDEX "calendar_fb_attempt_ordinal" ON "serverpod_calendar_fb_attempt" USING btree ("deliveryId", "generation", "ordinal");
CREATE INDEX "calendar_fb_attempt_owner" ON "serverpod_calendar_fb_attempt" USING btree ("scopeKey", "ownerKey");

--
-- Class CalendarFreeBusyCommandRecord as table serverpod_calendar_fb_command
--
CREATE TABLE "serverpod_calendar_fb_command" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "ownerKey" text NOT NULL,
    "commandId" uuid NOT NULL,
    "criteriaDigest" text NOT NULL,
    "method" text NOT NULL,
    "action" text NOT NULL,
    "sourceId" uuid,
    "calendarId" uuid,
    "subjectBindingRef" text,
    "stamp" timestamp without time zone NOT NULL,
    "timezoneIdentity" text,
    "calculationProfile" bigint,
    "parentSettingsDigest" text,
    "arguments" text,
    "payload" text,
    "payloadDigest" text NOT NULL,
    "byteCount" bigint NOT NULL,
    "generation" bigint NOT NULL,
    "receipt" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "correlatableUntil" timestamp without time zone,
    "terminalAt" timestamp without time zone,
    "scrubbedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "calendar_fb_command_identity" ON "serverpod_calendar_fb_command" USING btree ("scopeKey", "ownerKey", "commandId");
CREATE INDEX "calendar_fb_command_calendar" ON "serverpod_calendar_fb_command" USING btree ("calendarId");
CREATE INDEX "calendar_fb_command_subject_binding" ON "serverpod_calendar_fb_command" USING btree ("scopeKey", "ownerKey", "subjectBindingRef");
CREATE INDEX "calendar_fb_command_source" ON "serverpod_calendar_fb_command" USING btree ("sourceId");
CREATE INDEX "calendar_fb_command_expiry" ON "serverpod_calendar_fb_command" USING btree ("expiresAt");

--
-- Class CalendarFreeBusyDeliveryRecord as table serverpod_calendar_fb_delivery
--
CREATE TABLE "serverpod_calendar_fb_delivery" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "ownerKey" text NOT NULL,
    "commandId" uuid NOT NULL,
    "recipientAddress" text,
    "routeRef" text,
    "authorityRef" text,
    "generation" bigint NOT NULL,
    "state" text NOT NULL,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "nextAttemptAt" timestamp without time zone NOT NULL,
    "leaseOwner" uuid,
    "leaseToken" uuid,
    "leaseFence" bigint NOT NULL DEFAULT 0,
    "leaseUntil" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "terminalAt" timestamp without time zone,
    "providerReceipt" text
);

-- Indexes
CREATE INDEX "calendar_fb_delivery_command" ON "serverpod_calendar_fb_delivery" USING btree ("commandId");
CREATE INDEX "calendar_fb_delivery_due" ON "serverpod_calendar_fb_delivery" USING btree ("terminalAt", "nextAttemptAt", "leaseUntil");
CREATE INDEX "calendar_fb_delivery_owner" ON "serverpod_calendar_fb_delivery" USING btree ("scopeKey", "ownerKey");

--
-- Class CalendarFreeBusyIngressReceiptRecord as table serverpod_calendar_fb_ingress
--
CREATE TABLE "serverpod_calendar_fb_ingress" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "ownerKey" text NOT NULL,
    "namespace" text NOT NULL,
    "deliveryKey" text NOT NULL,
    "inputDigest" text NOT NULL,
    "sourceId" uuid NOT NULL,
    "result" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_fb_ingress_identity" ON "serverpod_calendar_fb_ingress" USING btree ("scopeKey", "ownerKey", "namespace", "deliveryKey");
CREATE INDEX "calendar_fb_ingress_source" ON "serverpod_calendar_fb_ingress" USING btree ("sourceId");
CREATE INDEX "calendar_fb_ingress_expiry" ON "serverpod_calendar_fb_ingress" USING btree ("expiresAt");

--
-- Class CalendarFreeBusyRequestHeadRecord as table serverpod_calendar_fb_request_head
--
CREATE TABLE "serverpod_calendar_fb_request_head" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "ownerKey" text NOT NULL,
    "correlationDigest" text NOT NULL,
    "calendarId" uuid,
    "mailboxAddress" text,
    "bindingRef" text,
    "requesterAddress" text,
    "fromUtc" timestamp without time zone,
    "untilUtc" timestamp without time zone,
    "currentSourceId" uuid,
    "sourceRevision" bigint NOT NULL,
    "replyRevision" bigint NOT NULL,
    "lastReplyStamp" timestamp without time zone,
    "latestCommandId" uuid,
    "conflicted" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "purgedAt" timestamp without time zone,
    "expiresAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_fb_head_correlation" ON "serverpod_calendar_fb_request_head" USING btree ("scopeKey", "ownerKey", "correlationDigest");
CREATE INDEX "calendar_fb_head_owner" ON "serverpod_calendar_fb_request_head" USING btree ("scopeKey", "ownerKey");
CREATE INDEX "calendar_fb_head_calendar" ON "serverpod_calendar_fb_request_head" USING btree ("calendarId");

--
-- Class CalendarFreeBusySourceRecord as table serverpod_calendar_fb_source
--
CREATE TABLE "serverpod_calendar_fb_source" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "ownerKey" text NOT NULL,
    "method" text NOT NULL,
    "headId" uuid,
    "requestCommandId" uuid,
    "payloadDigest" text NOT NULL,
    "byteCount" bigint NOT NULL,
    "payload" text,
    "header" text,
    "originRef" text,
    "bindingRef" text,
    "mailboxAddress" text,
    "sourceStamp" timestamp without time zone NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "dismissedAt" timestamp without time zone,
    "purgedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "calendar_fb_source_owner" ON "serverpod_calendar_fb_source" USING btree ("scopeKey", "ownerKey");
CREATE INDEX "calendar_fb_source_head" ON "serverpod_calendar_fb_source" USING btree ("headId");
CREATE INDEX "calendar_fb_source_request" ON "serverpod_calendar_fb_source" USING btree ("requestCommandId");
CREATE INDEX "calendar_fb_source_expiry" ON "serverpod_calendar_fb_source" USING btree ("expiresAt");

--
-- Class CalendarFreeBusySourceReferenceRecord as table serverpod_calendar_fb_source_ref
--
CREATE TABLE "serverpod_calendar_fb_source_ref" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "ownerKey" text NOT NULL,
    "commandId" uuid NOT NULL,
    "sourceKey" text NOT NULL,
    "eventId" uuid,
    "availabilityId" uuid,
    "calendarId" uuid,
    "revision" bigint NOT NULL,
    "contentDigest" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_fb_ref_unique" ON "serverpod_calendar_fb_source_ref" USING btree ("commandId", "sourceKey");
CREATE INDEX "calendar_fb_ref_event" ON "serverpod_calendar_fb_source_ref" USING btree ("eventId");
CREATE INDEX "calendar_fb_ref_availability" ON "serverpod_calendar_fb_source_ref" USING btree ("availabilityId");
CREATE INDEX "calendar_fb_ref_calendar" ON "serverpod_calendar_fb_source_ref" USING btree ("calendarId");
CREATE INDEX "calendar_fb_ref_owner" ON "serverpod_calendar_fb_source_ref" USING btree ("scopeKey", "ownerKey");

--
-- Class CalendarIdentityRecord as table serverpod_calendar_identity
--
CREATE TABLE "serverpod_calendar_identity" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "revision" bigint NOT NULL,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "calendar_identity_scope_idx" ON "serverpod_calendar_identity" USING btree ("scopeKey", "id");

--
-- Class CalendarIncomingPublicationRecord as table serverpod_calendar_incoming_publication
--
CREATE TABLE "serverpod_calendar_incoming_publication" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "bundledPublication" boolean NOT NULL DEFAULT false,
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "correlationDigest" text NOT NULL,
    "uid" text NOT NULL,
    "organizer" text NOT NULL,
    "recurring" boolean NOT NULL,
    "revision" bigint NOT NULL,
    "currentSourceId" uuid NOT NULL,
    "kind" text NOT NULL,
    "sequence" bigint,
    "stamp" timestamp without time zone NOT NULL,
    "digest" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "dismissedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "cal_incoming_publication_correlation_unique" ON "serverpod_calendar_incoming_publication" USING btree ("scopeKey", "recipientKey", "correlationDigest");
CREATE INDEX "cal_incoming_publication_recipient_idx" ON "serverpod_calendar_incoming_publication" USING btree ("scopeKey", "recipientKey");

--
-- Class CalendarIncomingPublicationLinkRecord as table serverpod_calendar_incoming_publication_link
--
CREATE TABLE "serverpod_calendar_incoming_publication_link" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "bundledPublication" boolean NOT NULL DEFAULT false,
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "entryId" uuid NOT NULL,
    "correlationDigest" text NOT NULL,
    "calendarId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "creationSourceId" uuid,
    "creationActorId" text NOT NULL,
    "creationCommandId" uuid NOT NULL,
    "creationDigest" text NOT NULL,
    "creationReceipt" text NOT NULL,
    "acceptedSourceId" uuid,
    "basisSourceId" uuid,
    "baselineDigest" text,
    "acceptedAt" timestamp without time zone,
    "lastActorId" text,
    "lastCommandId" uuid,
    "lastCommandDigest" text,
    "lastReceipt" text,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "cal_incoming_publication_link_entry_unique" ON "serverpod_calendar_incoming_publication_link" USING btree ("scopeKey", "recipientKey", "entryId");
CREATE UNIQUE INDEX "cal_incoming_publication_link_event_unique" ON "serverpod_calendar_incoming_publication_link" USING btree ("eventId");
CREATE UNIQUE INDEX "cal_incoming_publication_link_creation_unique" ON "serverpod_calendar_incoming_publication_link" USING btree ("scopeKey", "recipientKey", "creationCommandId");
CREATE UNIQUE INDEX "cal_incoming_publication_link_latest_unique" ON "serverpod_calendar_incoming_publication_link" USING btree ("scopeKey", "recipientKey", "lastCommandId");
CREATE INDEX "cal_incoming_publication_link_creation_source_idx" ON "serverpod_calendar_incoming_publication_link" USING btree ("creationSourceId");
CREATE INDEX "cal_incoming_publication_link_accepted_source_idx" ON "serverpod_calendar_incoming_publication_link" USING btree ("acceptedSourceId");
CREATE INDEX "cal_incoming_publication_link_basis_source_idx" ON "serverpod_calendar_incoming_publication_link" USING btree ("basisSourceId");

--
-- Class CalendarIncomingPublicationReceiptRecord as table serverpod_calendar_incoming_publication_receipt
--
CREATE TABLE "serverpod_calendar_incoming_publication_receipt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "ingressDigest" text NOT NULL,
    "originDigest" text NOT NULL,
    "sourceId" uuid NOT NULL,
    "entryId" uuid NOT NULL,
    "outcome" text NOT NULL,
    "entryRevision" bigint NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "cal_incoming_publication_receipt_unique" ON "serverpod_calendar_incoming_publication_receipt" USING btree ("scopeKey", "recipientKey", "ingressDigest");
CREATE INDEX "cal_incoming_publication_receipt_source_idx" ON "serverpod_calendar_incoming_publication_receipt" USING btree ("sourceId");
CREATE INDEX "cal_incoming_publication_receipt_expiry_idx" ON "serverpod_calendar_incoming_publication_receipt" USING btree ("scopeKey", "recipientKey", "expiresAt");
CREATE INDEX "cal_incoming_publication_receipt_entry_idx" ON "serverpod_calendar_incoming_publication_receipt" USING btree ("entryId");
CREATE INDEX "cal_incoming_publication_receipt_due_idx" ON "serverpod_calendar_incoming_publication_receipt" USING btree ("expiresAt");

--
-- Class CalendarIncomingPublicationSourceRecord as table serverpod_calendar_incoming_publication_source
--
CREATE TABLE "serverpod_calendar_incoming_publication_source" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "entryId" uuid NOT NULL,
    "normalizedSource" text,
    "byteCount" bigint NOT NULL,
    "digest" text NOT NULL,
    "basisSourceId" uuid,
    "kind" text NOT NULL,
    "sequence" bigint,
    "stamp" timestamp without time zone NOT NULL,
    "outcome" text NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "inactiveAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "cal_incoming_publication_source_digest_unique" ON "serverpod_calendar_incoming_publication_source" USING btree ("entryId", "digest");
CREATE INDEX "cal_incoming_publication_source_time_idx" ON "serverpod_calendar_incoming_publication_source" USING btree ("entryId", "inactiveAt");
CREATE INDEX "cal_incoming_publication_source_basis_idx" ON "serverpod_calendar_incoming_publication_source" USING btree ("basisSourceId");
CREATE INDEX "cal_incoming_publication_source_expiry_idx" ON "serverpod_calendar_incoming_publication_source" USING btree ("inactiveAt");

--
-- Class CalendarInvitationRecord as table serverpod_calendar_invitation
--
CREATE TABLE "serverpod_calendar_invitation" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "kind" text NOT NULL DEFAULT 'request'::text,
    "recurring" boolean NOT NULL DEFAULT false,
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "correlationDigest" text NOT NULL,
    "targetKey" text NOT NULL DEFAULT 'master'::text,
    "originalStart" json,
    "uid" text NOT NULL,
    "organizer" text NOT NULL,
    "revision" bigint NOT NULL,
    "currentSourceId" uuid,
    "sequence" bigint,
    "stamp" timestamp without time zone NOT NULL,
    "digest" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "dismissedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_correlation_unique" ON "serverpod_calendar_invitation" USING btree ("scopeKey", "recipientKey", "correlationDigest", "targetKey");
CREATE INDEX "calendar_invitation_recipient_idx" ON "serverpod_calendar_invitation" USING btree ("scopeKey", "recipientKey");

--
-- Class CalendarInvitationAddRecord as table serverpod_calendar_invitation_add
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
-- Class CalendarInvitationAddIngressRecord as table serverpod_calendar_invitation_add_ingress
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
-- Class CalendarInvitationAddedOriginalRecord as table serverpod_calendar_invitation_added_original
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
-- Class CalendarInvitationApplicationRecord as table serverpod_calendar_invitation_application
--
CREATE TABLE "serverpod_calendar_invitation_application" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "kind" text NOT NULL DEFAULT 'request'::text,
    "targetOriginal" json,
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "linkId" uuid NOT NULL,
    "revision" bigint NOT NULL,
    "invitationId" uuid NOT NULL,
    "sourceId" uuid NOT NULL,
    "digest" text NOT NULL,
    "sequence" bigint,
    "stamp" timestamp without time zone NOT NULL,
    "baselineDigest" text NOT NULL,
    "creationDigest" text NOT NULL,
    "eventRevision" bigint NOT NULL,
    "invitationRevision" bigint NOT NULL,
    "appliedAt" timestamp without time zone NOT NULL,
    "requestDigest" text NOT NULL,
    "resultId" uuid NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_application_link_unique" ON "serverpod_calendar_invitation_application" USING btree ("linkId");

--
-- Class CalendarInvitationLinkRecord as table serverpod_calendar_invitation_link
--
CREATE TABLE "serverpod_calendar_invitation_link" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "bundledRequest" boolean NOT NULL DEFAULT false,
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "uid" text NOT NULL,
    "organizer" text NOT NULL,
    "correlationDigest" text NOT NULL,
    "invitationId" uuid NOT NULL,
    "sourceId" uuid NOT NULL,
    "sourceDigest" text NOT NULL,
    "sequence" bigint,
    "stamp" timestamp without time zone NOT NULL,
    "calendarId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "requestDigest" text NOT NULL,
    "eventRevision" bigint NOT NULL,
    "invitationRevision" bigint NOT NULL,
    "adoptedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_link_correlation_unique" ON "serverpod_calendar_invitation_link" USING btree ("scopeKey", "recipientKey", "correlationDigest");
CREATE UNIQUE INDEX "calendar_invitation_link_original_unique" ON "serverpod_calendar_invitation_link" USING btree ("scopeKey", "recipientKey", "invitationId");
CREATE UNIQUE INDEX "calendar_invitation_link_event_unique" ON "serverpod_calendar_invitation_link" USING btree ("eventId");

--
-- Class CalendarInvitationOccurrenceApplicationRecord as table serverpod_calendar_invitation_occurrence_application
--
CREATE TABLE "serverpod_calendar_invitation_occurrence_application" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "linkId" uuid NOT NULL,
    "revision" bigint NOT NULL,
    "stateJson" text NOT NULL,
    "eventRevision" bigint NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_occurrence_application_link_unique" ON "serverpod_calendar_invitation_occurrence_application" USING btree ("linkId");

--
-- Class CalendarInvitationReceiptRecord as table serverpod_calendar_invitation_receipt
--
CREATE TABLE "serverpod_calendar_invitation_receipt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "ingressDigest" text NOT NULL,
    "sourceId" uuid NOT NULL,
    "originDigest" text NOT NULL,
    "outcome" text NOT NULL,
    "entryRevision" bigint NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_receipt_key_unique" ON "serverpod_calendar_invitation_receipt" USING btree ("scopeKey", "recipientKey", "ingressDigest");
CREATE INDEX "calendar_invitation_receipt_source_idx" ON "serverpod_calendar_invitation_receipt" USING btree ("sourceId");
CREATE INDEX "calendar_invitation_receipt_expiry_idx" ON "serverpod_calendar_invitation_receipt" USING btree ("scopeKey", "recipientKey", "expiresAt");

--
-- Class CalendarInvitationResponseRecord as table serverpod_calendar_invitation_response
--
CREATE TABLE "serverpod_calendar_invitation_response" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "stateId" uuid NOT NULL,
    "entryId" uuid NOT NULL,
    "targetKey" text NOT NULL DEFAULT 'entry'::text,
    "responseOriginalStart" json,
    "selectionEvidenceId" uuid,
    "commandId" uuid NOT NULL,
    "criteriaDigest" text NOT NULL,
    "request" json NOT NULL,
    "receipt" json NOT NULL,
    "sourceId" uuid NOT NULL,
    "sourceRevision" bigint NOT NULL,
    "sourceDigest" text NOT NULL,
    "sourceSequence" bigint,
    "sourceStamp" timestamp without time zone NOT NULL,
    "recipientAddress" text NOT NULL,
    "organizerAddress" text NOT NULL,
    "authorityRef" text NOT NULL,
    "routeRef" text NOT NULL,
    "generation" bigint NOT NULL,
    "choice" text NOT NULL,
    "stamp" timestamp without time zone NOT NULL,
    "payload" text NOT NULL,
    "payloadDigest" text NOT NULL,
    "byteCount" bigint NOT NULL,
    "state" text NOT NULL DEFAULT 'queued'::text,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL,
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
CREATE UNIQUE INDEX "calendar_invitation_response_command_unique" ON "serverpod_calendar_invitation_response" USING btree ("scopeKey", "recipientKey", "commandId");
CREATE INDEX "calendar_invitation_response_due_idx" ON "serverpod_calendar_invitation_response" USING btree ("terminalAt", "nextAttemptAt", "leaseUntil");
CREATE INDEX "calendar_invitation_response_recipient_idx" ON "serverpod_calendar_invitation_response" USING btree ("scopeKey", "recipientKey", "stateId");

--
-- Class CalendarInvitationResponseAttemptRecord as table serverpod_calendar_invitation_response_attempt
--
CREATE TABLE "serverpod_calendar_invitation_response_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "responseId" uuid NOT NULL,
    "attemptNumber" bigint NOT NULL,
    "leaseToken" uuid NOT NULL,
    "leaseFence" bigint NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone,
    "outcome" text NOT NULL,
    "adapterReceipt" text,
    "resultCode" text
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_response_attempt_number_unique" ON "serverpod_calendar_invitation_response_attempt" USING btree ("responseId", "attemptNumber");

--
-- Class CalendarInvitationResponseStateRecord as table serverpod_calendar_invitation_response_state
--
CREATE TABLE "serverpod_calendar_invitation_response_state" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientKey" text NOT NULL,
    "entryId" uuid NOT NULL,
    "targetKey" text NOT NULL DEFAULT 'entry'::text,
    "responseOriginalStart" json,
    "recipientAddress" text NOT NULL,
    "revision" bigint NOT NULL,
    "latestResponseId" uuid NOT NULL,
    "lastStamp" timestamp without time zone NOT NULL,
    "choice" text NOT NULL,
    "sourceId" uuid NOT NULL,
    "sourceRevision" bigint NOT NULL,
    "sourceDigest" text NOT NULL,
    "sourceSequence" bigint,
    "sourceStamp" timestamp without time zone NOT NULL,
    "outcome" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_response_state_unique" ON "serverpod_calendar_invitation_response_state" USING btree ("scopeKey", "recipientKey", "entryId", "targetKey");
CREATE INDEX "calendar_invitation_response_state_scope_idx" ON "serverpod_calendar_invitation_response_state" USING btree ("scopeKey", "recipientKey");

--
-- Class CalendarInvitationSourceRecord as table serverpod_calendar_invitation_source
--
CREATE TABLE "serverpod_calendar_invitation_source" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "entryId" uuid NOT NULL,
    "normalizedSource" text NOT NULL,
    "byteCount" bigint NOT NULL,
    "digest" text NOT NULL,
    "sequence" bigint,
    "stamp" timestamp without time zone NOT NULL,
    "outcome" text NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "inactiveAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "calendar_invitation_source_digest_unique" ON "serverpod_calendar_invitation_source" USING btree ("entryId", "digest");
CREATE INDEX "calendar_invitation_source_entry_time_idx" ON "serverpod_calendar_invitation_source" USING btree ("entryId", "inactiveAt");

--
-- Class CalendarOrganizerAddRecord as table serverpod_calendar_organizer_add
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
-- Class CalendarOrganizerAddAttemptRecord as table serverpod_calendar_organizer_add_attempt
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
-- Class CalendarOrganizerAddDeliveryRecord as table serverpod_calendar_organizer_add_delivery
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
-- Class CalendarRefreshAttemptRecord as table serverpod_calendar_refresh_attempt
--
CREATE TABLE "serverpod_calendar_refresh_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "resendId" uuid NOT NULL,
    "attemptNumber" bigint NOT NULL,
    "leaseToken" uuid NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone,
    "outcome" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_refresh_attempt_number_unique" ON "serverpod_calendar_refresh_attempt" USING btree ("resendId", "attemptNumber");

--
-- Class CalendarRefreshRequestRecord as table serverpod_calendar_refresh_request
--
CREATE TABLE "serverpod_calendar_refresh_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "meetingId" uuid NOT NULL,
    "namespace" text NOT NULL,
    "deliveryKey" text NOT NULL,
    "originReference" text NOT NULL,
    "sourceDigest" text NOT NULL,
    "attendeeAddress" text NOT NULL,
    "originalStart" json,
    "sourceStamp" timestamp without time zone NOT NULL,
    "comments" json NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "dismissedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "calendar_refresh_request_delivery_unique" ON "serverpod_calendar_refresh_request" USING btree ("scopeKey", "namespace", "deliveryKey");
CREATE INDEX "calendar_refresh_request_review_idx" ON "serverpod_calendar_refresh_request" USING btree ("scopeKey", "meetingId", "id");
CREATE INDEX "calendar_refresh_request_retention_idx" ON "serverpod_calendar_refresh_request" USING btree ("expiresAt");

--
-- Class CalendarRefreshResendRecord as table serverpod_calendar_refresh_resend
--
CREATE TABLE "serverpod_calendar_refresh_resend" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "meetingId" uuid NOT NULL,
    "requestId" uuid NOT NULL,
    "commandId" uuid NOT NULL,
    "actorId" text NOT NULL,
    "publicationId" uuid NOT NULL,
    "generation" bigint NOT NULL,
    "payloadDigest" text NOT NULL,
    "instancePayload" text,
    "instancePayloadDigest" text,
    "recipientAddress" text NOT NULL,
    "routeRef" text NOT NULL,
    "state" text NOT NULL DEFAULT 'pending'::text,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "nextAttemptAt" timestamp without time zone NOT NULL,
    "leaseToken" uuid,
    "leaseUntil" timestamp without time zone,
    "terminalAt" timestamp without time zone,
    "resultCode" text
);

-- Indexes
CREATE UNIQUE INDEX "calendar_refresh_resend_request_unique" ON "serverpod_calendar_refresh_resend" USING btree ("requestId");
CREATE UNIQUE INDEX "calendar_refresh_resend_command_unique" ON "serverpod_calendar_refresh_resend" USING btree ("scopeKey", "commandId");
CREATE INDEX "calendar_refresh_resend_due_idx" ON "serverpod_calendar_refresh_resend" USING btree ("terminalAt", "nextAttemptAt", "leaseUntil");
CREATE INDEX "calendar_refresh_resend_published_idx" ON "serverpod_calendar_refresh_resend" USING btree ("publicationId");
CREATE INDEX "calendar_refresh_resend_scope_idx" ON "serverpod_calendar_refresh_resend" USING btree ("scopeKey", "meetingId");

--
-- Class CalendarSchedulingAttemptRecord as table serverpod_calendar_scheduling_attempt
--
CREATE TABLE "serverpod_calendar_scheduling_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "deliveryId" uuid NOT NULL,
    "attemptNumber" bigint NOT NULL,
    "leaseToken" uuid NOT NULL,
    "leaseFence" bigint NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone,
    "outcome" text NOT NULL,
    "adapterReceipt" text,
    "resultCode" text
);

-- Indexes
CREATE UNIQUE INDEX "calendar_scheduling_attempt_number_unique" ON "serverpod_calendar_scheduling_attempt" USING btree ("deliveryId", "attemptNumber");

--
-- Class CalendarSchedulingAttendeeResponseRecord as table serverpod_calendar_scheduling_attendee_response
--
CREATE TABLE "serverpod_calendar_scheduling_attendee_response" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "meetingId" uuid NOT NULL,
    "attendeeAddress" text NOT NULL,
    "targetKey" text NOT NULL DEFAULT 'master'::text,
    "revision" bigint NOT NULL,
    "sourceId" uuid NOT NULL,
    "sequence" bigint NOT NULL,
    "stamp" timestamp without time zone NOT NULL,
    "sourceParticipation" text,
    "effectiveParticipation" text NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_attendee_response_address_unique" ON "serverpod_calendar_scheduling_attendee_response" USING btree ("meetingId", "attendeeAddress", "targetKey");
CREATE INDEX "calendar_attendee_response_source_idx" ON "serverpod_calendar_scheduling_attendee_response" USING btree ("sourceId");
CREATE INDEX "calendar_attendee_response_scope_idx" ON "serverpod_calendar_scheduling_attendee_response" USING btree ("scopeKey");

--
-- Class CalendarSchedulingDeliveryRecord as table serverpod_calendar_scheduling_delivery
--
CREATE TABLE "serverpod_calendar_scheduling_delivery" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "publicationId" uuid NOT NULL,
    "recipientAddress" text NOT NULL,
    "routeRef" text NOT NULL,
    "deliveryKey" uuid NOT NULL DEFAULT gen_random_uuid(),
    "state" text NOT NULL DEFAULT 'pending'::text,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "nextAttemptAt" timestamp without time zone NOT NULL,
    "leaseOwner" uuid,
    "leaseToken" uuid,
    "leaseFence" bigint NOT NULL DEFAULT 0,
    "leaseUntil" timestamp without time zone,
    "terminalAt" timestamp without time zone,
    "resultCode" text
);

-- Indexes
CREATE UNIQUE INDEX "calendar_scheduling_delivery_recipient_unique" ON "serverpod_calendar_scheduling_delivery" USING btree ("publicationId", "recipientAddress");
CREATE UNIQUE INDEX "calendar_scheduling_delivery_key_unique" ON "serverpod_calendar_scheduling_delivery" USING btree ("deliveryKey");
CREATE INDEX "calendar_scheduling_delivery_due_idx" ON "serverpod_calendar_scheduling_delivery" USING btree ("state", "nextAttemptAt", "leaseUntil");
CREATE INDEX "calendar_scheduling_delivery_scope_idx" ON "serverpod_calendar_scheduling_delivery" USING btree ("scopeKey", "terminalAt");

--
-- Class CalendarSchedulingMeetingRecord as table serverpod_calendar_scheduling_meeting
--
CREATE TABLE "serverpod_calendar_scheduling_meeting" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "purpose" text NOT NULL DEFAULT 'invitation'::text,
    "scopeKey" text NOT NULL,
    "calendarId" uuid NOT NULL,
    "eventId" uuid NOT NULL,
    "organizerAddress" text NOT NULL,
    "authorityRef" text NOT NULL,
    "revision" bigint NOT NULL,
    "generation" bigint NOT NULL,
    "latestPublicationId" uuid,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_scheduling_meeting_event_unique" ON "serverpod_calendar_scheduling_meeting" USING btree ("eventId");
CREATE INDEX "calendar_scheduling_meeting_scope_idx" ON "serverpod_calendar_scheduling_meeting" USING btree ("scopeKey");

--
-- Class CalendarSchedulingPublicationRecord as table serverpod_calendar_scheduling_publication
--
CREATE TABLE "serverpod_calendar_scheduling_publication" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "meetingId" uuid NOT NULL,
    "generation" bigint NOT NULL,
    "method" text NOT NULL,
    "protocolUid" text NOT NULL,
    "sequence" bigint NOT NULL,
    "stamp" timestamp without time zone NOT NULL,
    "snapshot" text NOT NULL,
    "projection" text NOT NULL,
    "payload" text NOT NULL,
    "payloadDigest" text NOT NULL,
    "recipients" json NOT NULL,
    "commandId" uuid NOT NULL,
    "actorId" text NOT NULL,
    "requestDigest" text NOT NULL,
    "expectedRevision" bigint NOT NULL,
    "eventRevision" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "completedAt" timestamp without time zone,
    "outcome" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_scheduling_publication_generation_unique" ON "serverpod_calendar_scheduling_publication" USING btree ("meetingId", "generation");
CREATE UNIQUE INDEX "calendar_scheduling_publication_command_unique" ON "serverpod_calendar_scheduling_publication" USING btree ("scopeKey", "commandId");
CREATE INDEX "calendar_scheduling_publication_cleanup_idx" ON "serverpod_calendar_scheduling_publication" USING btree ("completedAt");

--
-- Class CalendarSchedulingReplyBatchRecord as table serverpod_calendar_scheduling_reply_batch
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
-- Class CalendarSchedulingReplyReceiptRecord as table serverpod_calendar_scheduling_reply_receipt
--
CREATE TABLE "serverpod_calendar_scheduling_reply_receipt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "meetingId" uuid NOT NULL,
    "sourceId" uuid NOT NULL,
    "ingressDigest" text NOT NULL,
    "outcome" text NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_reply_receipt_key_unique" ON "serverpod_calendar_scheduling_reply_receipt" USING btree ("scopeKey", "meetingId", "ingressDigest");
CREATE INDEX "calendar_reply_receipt_source_idx" ON "serverpod_calendar_scheduling_reply_receipt" USING btree ("sourceId");
CREATE INDEX "calendar_reply_receipt_scope_time_idx" ON "serverpod_calendar_scheduling_reply_receipt" USING btree ("scopeKey", "receivedAt");

--
-- Class CalendarSchedulingReplySourceRecord as table serverpod_calendar_scheduling_reply_source
--
CREATE TABLE "serverpod_calendar_scheduling_reply_source" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "meetingId" uuid NOT NULL,
    "attendeeAddress" text NOT NULL,
    "targetKey" text NOT NULL DEFAULT 'master'::text,
    "originalStart" json,
    "targetBasisKey" text NOT NULL DEFAULT 'master'::text,
    "digest" text NOT NULL,
    "normalizedSource" text NOT NULL,
    "sequence" bigint,
    "stamp" timestamp without time zone NOT NULL,
    "sourceParticipation" text,
    "effectiveParticipation" text NOT NULL,
    "outcome" text NOT NULL,
    "publishedSequence" bigint NOT NULL,
    "publishedCancelled" boolean NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "inactiveAt" timestamp without time zone,
    "batchReceiptId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "calendar_reply_source_message_unique" ON "serverpod_calendar_scheduling_reply_source" USING btree ("meetingId", "attendeeAddress", "digest");
CREATE INDEX "calendar_reply_source_scope_inactive_idx" ON "serverpod_calendar_scheduling_reply_source" USING btree ("scopeKey", "inactiveAt");
CREATE INDEX "calendar_reply_source_batch_idx" ON "serverpod_calendar_scheduling_reply_source" USING btree ("batchReceiptId");

--
-- Class CalendarScopeRecord as table serverpod_calendar_scope
--
CREATE TABLE "serverpod_calendar_scope" (
    "id" bigserial PRIMARY KEY,
    "scopeKey" text NOT NULL,
    "revision" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_scope_key_unique" ON "serverpod_calendar_scope" USING btree ("scopeKey");

--
-- Class CalendarSubjectRecord as table serverpod_calendar_subject
--
CREATE TABLE "serverpod_calendar_subject" (
    "id" bigserial PRIMARY KEY,
    "calendarId" uuid NOT NULL,
    "namespace" text NOT NULL,
    "kind" text NOT NULL,
    "externalId" text NOT NULL,
    "contributesAvailability" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_subject_tuple_unique" ON "serverpod_calendar_subject" USING btree ("calendarId", "namespace", "kind", "externalId");

--
-- Class CalendarTaskRecord as table serverpod_calendar_task
--
CREATE TABLE "serverpod_calendar_task" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "calendarId" uuid NOT NULL,
    "revision" bigint NOT NULL,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "calendar_task_parent_idx" ON "serverpod_calendar_task" USING btree ("calendarId", "id");

--
-- Class CalendarTaskDataRecord as table serverpod_calendar_task_data
--
CREATE TABLE "serverpod_calendar_task_data" (
    "id" bigserial PRIMARY KEY,
    "taskId" uuid NOT NULL,
    "calendarId" uuid NOT NULL,
    "protocolUid" text NOT NULL,
    "uidDigest" text NOT NULL,
    "protocolVersion" json NOT NULL,
    "content" json NOT NULL,
    "progress" json NOT NULL,
    "assignees" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "hasRecordedProgress" boolean,
    "sourceState" json,
    "importBaseline" json,
    "cancelledFrom" json
);

-- Indexes
CREATE UNIQUE INDEX "calendar_task_data_identity_unique" ON "serverpod_calendar_task_data" USING btree ("taskId");
CREATE INDEX "calendar_task_data_uid_candidates" ON "serverpod_calendar_task_data" USING btree ("calendarId", "uidDigest");

--
-- Class CalendarTaskHistoryRecord as table serverpod_calendar_task_history
--
CREATE TABLE "serverpod_calendar_task_history" (
    "id" bigserial PRIMARY KEY,
    "taskId" uuid NOT NULL,
    "originalKey" text NOT NULL,
    "originalStart" json NOT NULL,
    "revision" bigint NOT NULL,
    "action" text NOT NULL,
    "before" json NOT NULL,
    "after" json NOT NULL,
    "recordedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_task_history_revision_unique" ON "serverpod_calendar_task_history" USING btree ("taskId", "revision");
CREATE INDEX "calendar_task_history_original_idx" ON "serverpod_calendar_task_history" USING btree ("taskId", "originalKey", "revision");

--
-- Class CalendarTaskOccurrenceRecord as table serverpod_calendar_task_occurrence
--
CREATE TABLE "serverpod_calendar_task_occurrence" (
    "id" bigserial PRIMARY KEY,
    "taskId" uuid NOT NULL,
    "originalKey" text NOT NULL,
    "originalStart" json NOT NULL,
    "replacementTiming" json,
    "futureTiming" json,
    "contentOverrides" json,
    "futureContentRules" json,
    "progress" json NOT NULL,
    "protocolVersion" json
);

-- Indexes
CREATE UNIQUE INDEX "calendar_task_occurrence_identity_unique" ON "serverpod_calendar_task_occurrence" USING btree ("taskId", "originalKey");

--
-- Class CalendarFeedCredentialRecord as table serverpod_calendar_feed_credential
--
CREATE TABLE "serverpod_calendar_feed_credential" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "feedId" uuid NOT NULL,
    "digestVersion" bigint NOT NULL,
    "digest" text NOT NULL,
    "label" text,
    "revision" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "revokedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "calendar_feed_credential_digest_unique" ON "serverpod_calendar_feed_credential" USING btree ("digestVersion", "digest");
CREATE INDEX "calendar_feed_credential_parent_idx" ON "serverpod_calendar_feed_credential" USING btree ("feedId");

--
-- Class CalendarFeedDataRecord as table serverpod_calendar_feed_data
--
CREATE TABLE "serverpod_calendar_feed_data" (
    "id" bigserial PRIMARY KEY,
    "feedId" uuid NOT NULL,
    "displayName" text NOT NULL,
    "protocolUid" uuid NOT NULL DEFAULT gen_random_uuid(),
    "protocolMetadata" json,
    "supplementalMetadata" json,
    "protocolModifiedAt" timestamp without time zone NOT NULL,
    "authorityReference" text NOT NULL,
    "profileVersion" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_feed_data_identity_unique" ON "serverpod_calendar_feed_data" USING btree ("feedId");
CREATE UNIQUE INDEX "calendar_feed_protocol_uid_unique" ON "serverpod_calendar_feed_data" USING btree ("protocolUid");

--
-- Class CalendarFeedIdentityRecord as table serverpod_calendar_feed_identity
--
CREATE TABLE "serverpod_calendar_feed_identity" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "revision" bigint NOT NULL,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "calendar_feed_identity_scope_idx" ON "serverpod_calendar_feed_identity" USING btree ("scopeKey", "id");

--
-- Class CalendarFeedSelectionRecord as table serverpod_calendar_feed_selection
--
CREATE TABLE "serverpod_calendar_feed_selection" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "feedId" uuid NOT NULL,
    "calendarId" uuid NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "calendar_feed_selection_unique" ON "serverpod_calendar_feed_selection" USING btree ("feedId", "calendarId");
CREATE INDEX "calendar_feed_selection_calendar_idx" ON "serverpod_calendar_feed_selection" USING btree ("calendarId");

--
-- Class NotificationCursorRecord as table serverpod_notifications_cursor
--
CREATE TABLE "serverpod_notifications_cursor" (
    "id" bigserial PRIMARY KEY,
    "token" text NOT NULL,
    "scopeKey" text NOT NULL,
    "principalId" text NOT NULL,
    "policyRevision" text NOT NULL,
    "recipientNamespace" text NOT NULL,
    "recipientKey" text NOT NULL,
    "afterId" uuid NOT NULL,
    "pageSize" bigint NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "notification_cursor_token_unique" ON "serverpod_notifications_cursor" USING btree ("token");
CREATE INDEX "notification_cursor_expiry_idx" ON "serverpod_notifications_cursor" USING btree ("expiresAt");

--
-- Class NotificationDeliveryRecord as table serverpod_notifications_delivery
--
CREATE TABLE "serverpod_notifications_delivery" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL,
    "recipientNamespace" text NOT NULL,
    "recipientKey" text NOT NULL,
    "sourceNamespace" text NOT NULL,
    "sourceVersion" bigint NOT NULL,
    "sourceRequestId" text NOT NULL,
    "requestDigest" text NOT NULL,
    "sourceReference" text NOT NULL,
    "dueAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "state" text NOT NULL DEFAULT 'queued'::text,
    "reason" text,
    "nextAttemptAt" timestamp without time zone NOT NULL,
    "attemptCount" bigint NOT NULL DEFAULT 0,
    "leaseOwner" uuid,
    "leaseUntil" timestamp without time zone,
    "leaseFence" bigint NOT NULL DEFAULT 0,
    "publishedAt" timestamp without time zone,
    "terminalAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "notification_request_unique" ON "serverpod_notifications_delivery" USING btree ("scopeKey", "sourceNamespace", "sourceRequestId");
CREATE INDEX "notification_due_idx" ON "serverpod_notifications_delivery" USING btree ("state", "nextAttemptAt", "leaseUntil");
CREATE INDEX "notification_recipient_idx" ON "serverpod_notifications_delivery" USING btree ("scopeKey", "recipientNamespace", "recipientKey", "expiresAt", "id");
CREATE INDEX "notification_terminal_idx" ON "serverpod_notifications_delivery" USING btree ("terminalAt", "expiresAt");

--
-- Class NotificationScopeRecord as table serverpod_notifications_scope
--
CREATE TABLE "serverpod_notifications_scope" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "scopeKey" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "notification_scope_key_unique" ON "serverpod_notifications_scope" USING btree ("scopeKey");

--
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_anonymous_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_anonymous_account"
    ADD CONSTRAINT "serverpod_auth_idp_anonymous_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_apple_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_apple_account"
    ADD CONSTRAINT "serverpod_auth_idp_apple_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_otp_login_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_1"
    FOREIGN KEY("completeChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_password_reset_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_0"
    FOREIGN KEY("emailAccountId")
    REFERENCES "serverpod_auth_idp_email_account"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_2"
    FOREIGN KEY("setPasswordChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_1"
    FOREIGN KEY("createAccountChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_facebook_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_facebook_account"
    ADD CONSTRAINT "serverpod_auth_idp_facebook_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_firebase_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_firebase_account"
    ADD CONSTRAINT "serverpod_auth_idp_firebase_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_github_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_github_account"
    ADD CONSTRAINT "serverpod_auth_idp_github_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_google_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_google_account"
    ADD CONSTRAINT "serverpod_auth_idp_google_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_microsoft_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_microsoft_account"
    ADD CONSTRAINT "serverpod_auth_idp_microsoft_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_passkey_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_passkey_account"
    ADD CONSTRAINT "serverpod_auth_idp_passkey_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "calendar_inv_response_selection_evidence" table
--
ALTER TABLE ONLY "calendar_inv_response_selection_evidence"
    ADD CONSTRAINT "calendar_inv_response_selection_evidence_fk_0"
    FOREIGN KEY("headId")
    REFERENCES "calendar_inv_response_selection_head"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "calendar_inv_response_selection_head" table
--
ALTER TABLE ONLY "calendar_inv_response_selection_head"
    ADD CONSTRAINT "calendar_inv_response_selection_head_fk_0"
    FOREIGN KEY("masterEntryId")
    REFERENCES "serverpod_calendar_invitation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "calendar_inv_response_selection_pin" table
--
ALTER TABLE ONLY "calendar_inv_response_selection_pin"
    ADD CONSTRAINT "calendar_inv_response_selection_pin_fk_0"
    FOREIGN KEY("evidenceId")
    REFERENCES "calendar_inv_response_selection_evidence"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "calendar_inv_response_selection_pin"
    ADD CONSTRAINT "calendar_inv_response_selection_pin_fk_1"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_invitation_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "calendar_inv_suffix_attempt" table
--
ALTER TABLE ONLY "calendar_inv_suffix_attempt"
    ADD CONSTRAINT "calendar_inv_suffix_attempt_fk_0"
    FOREIGN KEY("responseId")
    REFERENCES "calendar_inv_suffix_response"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "calendar_inv_suffix_response" table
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
-- Foreign relations for "serverpod_calendar_alarm" table
--
ALTER TABLE ONLY "serverpod_calendar_alarm"
    ADD CONSTRAINT "serverpod_calendar_alarm_fk_0"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_alarm_action" table
--
ALTER TABLE ONLY "serverpod_calendar_alarm_action"
    ADD CONSTRAINT "serverpod_calendar_alarm_action_fk_0"
    FOREIGN KEY("alarmId")
    REFERENCES "serverpod_calendar_alarm"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_alarm_firing" table
--
ALTER TABLE ONLY "serverpod_calendar_alarm_firing"
    ADD CONSTRAINT "serverpod_calendar_alarm_firing_fk_0"
    FOREIGN KEY("alarmId")
    REFERENCES "serverpod_calendar_alarm"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_alarm_plan" table
--
ALTER TABLE ONLY "serverpod_calendar_alarm_plan"
    ADD CONSTRAINT "serverpod_calendar_alarm_plan_fk_0"
    FOREIGN KEY("alarmId")
    REFERENCES "serverpod_calendar_alarm"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_attendee_counter" table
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
-- Foreign relations for "serverpod_calendar_attendee_counter_attempt" table
--
ALTER TABLE ONLY "serverpod_calendar_attendee_counter_attempt"
    ADD CONSTRAINT "serverpod_calendar_attendee_counter_attempt_fk_0"
    FOREIGN KEY("deliveryId")
    REFERENCES "serverpod_calendar_attendee_counter"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_attendee_counter_decline" table
--
ALTER TABLE ONLY "serverpod_calendar_attendee_counter_decline"
    ADD CONSTRAINT "serverpod_calendar_attendee_counter_decline_fk_0"
    FOREIGN KEY("proposalId")
    REFERENCES "serverpod_calendar_attendee_counter"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_attendee_refresh" table
--
ALTER TABLE ONLY "serverpod_calendar_attendee_refresh"
    ADD CONSTRAINT "serverpod_calendar_attendee_refresh_fk_0"
    FOREIGN KEY("entryId")
    REFERENCES "serverpod_calendar_invitation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_attendee_refresh"
    ADD CONSTRAINT "serverpod_calendar_attendee_refresh_fk_1"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_invitation_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_attendee_refresh_attempt" table
--
ALTER TABLE ONLY "serverpod_calendar_attendee_refresh_attempt"
    ADD CONSTRAINT "serverpod_calendar_attendee_refresh_attempt_fk_0"
    FOREIGN KEY("deliveryId")
    REFERENCES "serverpod_calendar_attendee_refresh"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_availability" table
--
ALTER TABLE ONLY "serverpod_calendar_availability"
    ADD CONSTRAINT "serverpod_calendar_availability_fk_0"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_availability_data" table
--
ALTER TABLE ONLY "serverpod_calendar_availability_data"
    ADD CONSTRAINT "serverpod_calendar_availability_data_fk_0"
    FOREIGN KEY("availabilityId")
    REFERENCES "serverpod_calendar_availability"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_availability_data"
    ADD CONSTRAINT "serverpod_calendar_availability_data_fk_1"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_counter_attempt" table
--
ALTER TABLE ONLY "serverpod_calendar_counter_attempt"
    ADD CONSTRAINT "serverpod_calendar_counter_attempt_fk_0"
    FOREIGN KEY("declineId")
    REFERENCES "serverpod_calendar_counter_decline"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_counter_decline" table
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
-- Foreign relations for "serverpod_calendar_counter_ingress" table
--
ALTER TABLE ONLY "serverpod_calendar_counter_ingress"
    ADD CONSTRAINT "serverpod_calendar_counter_ingress_fk_0"
    FOREIGN KEY("proposalId")
    REFERENCES "serverpod_calendar_counter_proposal"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_counter_proposal" table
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
-- Foreign relations for "serverpod_calendar_data" table
--
ALTER TABLE ONLY "serverpod_calendar_data"
    ADD CONSTRAINT "serverpod_calendar_data_fk_0"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_event" table
--
ALTER TABLE ONLY "serverpod_calendar_event"
    ADD CONSTRAINT "serverpod_calendar_event_fk_0"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_event_data" table
--
ALTER TABLE ONLY "serverpod_calendar_event_data"
    ADD CONSTRAINT "serverpod_calendar_event_data_fk_0"
    FOREIGN KEY("eventId")
    REFERENCES "serverpod_calendar_event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_fb_attempt" table
--
ALTER TABLE ONLY "serverpod_calendar_fb_attempt"
    ADD CONSTRAINT "serverpod_calendar_fb_attempt_fk_0"
    FOREIGN KEY("deliveryId")
    REFERENCES "serverpod_calendar_fb_delivery"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_fb_command" table
--
ALTER TABLE ONLY "serverpod_calendar_fb_command"
    ADD CONSTRAINT "serverpod_calendar_fb_command_fk_0"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_fb_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_fb_command"
    ADD CONSTRAINT "serverpod_calendar_fb_command_fk_1"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_fb_delivery" table
--
ALTER TABLE ONLY "serverpod_calendar_fb_delivery"
    ADD CONSTRAINT "serverpod_calendar_fb_delivery_fk_0"
    FOREIGN KEY("commandId")
    REFERENCES "serverpod_calendar_fb_command"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_fb_ingress" table
--
ALTER TABLE ONLY "serverpod_calendar_fb_ingress"
    ADD CONSTRAINT "serverpod_calendar_fb_ingress_fk_0"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_fb_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_fb_request_head" table
--
ALTER TABLE ONLY "serverpod_calendar_fb_request_head"
    ADD CONSTRAINT "serverpod_calendar_fb_request_head_fk_0"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_fb_source" table
--
ALTER TABLE ONLY "serverpod_calendar_fb_source"
    ADD CONSTRAINT "serverpod_calendar_fb_source_fk_0"
    FOREIGN KEY("headId")
    REFERENCES "serverpod_calendar_fb_request_head"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_fb_source"
    ADD CONSTRAINT "serverpod_calendar_fb_source_fk_1"
    FOREIGN KEY("requestCommandId")
    REFERENCES "serverpod_calendar_fb_command"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_fb_source_ref" table
--
ALTER TABLE ONLY "serverpod_calendar_fb_source_ref"
    ADD CONSTRAINT "serverpod_calendar_fb_source_ref_fk_0"
    FOREIGN KEY("commandId")
    REFERENCES "serverpod_calendar_fb_command"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_fb_source_ref"
    ADD CONSTRAINT "serverpod_calendar_fb_source_ref_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "serverpod_calendar_event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_fb_source_ref"
    ADD CONSTRAINT "serverpod_calendar_fb_source_ref_fk_2"
    FOREIGN KEY("availabilityId")
    REFERENCES "serverpod_calendar_availability"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_fb_source_ref"
    ADD CONSTRAINT "serverpod_calendar_fb_source_ref_fk_3"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_incoming_publication_link" table
--
ALTER TABLE ONLY "serverpod_calendar_incoming_publication_link"
    ADD CONSTRAINT "serverpod_calendar_incoming_publication_link_fk_0"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_incoming_publication_link"
    ADD CONSTRAINT "serverpod_calendar_incoming_publication_link_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "serverpod_calendar_event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_incoming_publication_receipt" table
--
ALTER TABLE ONLY "serverpod_calendar_incoming_publication_receipt"
    ADD CONSTRAINT "serverpod_calendar_incoming_publication_receipt_fk_0"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_incoming_publication_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_incoming_publication_source" table
--
ALTER TABLE ONLY "serverpod_calendar_incoming_publication_source"
    ADD CONSTRAINT "serverpod_calendar_incoming_publication_source_fk_0"
    FOREIGN KEY("entryId")
    REFERENCES "serverpod_calendar_incoming_publication"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_invitation_add" table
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
-- Foreign relations for "serverpod_calendar_invitation_add_ingress" table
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
-- Foreign relations for "serverpod_calendar_invitation_added_original" table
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
-- Foreign relations for "serverpod_calendar_invitation_application" table
--
ALTER TABLE ONLY "serverpod_calendar_invitation_application"
    ADD CONSTRAINT "serverpod_calendar_invitation_application_fk_0"
    FOREIGN KEY("linkId")
    REFERENCES "serverpod_calendar_invitation_link"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_invitation_link" table
--
ALTER TABLE ONLY "serverpod_calendar_invitation_link"
    ADD CONSTRAINT "serverpod_calendar_invitation_link_fk_0"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_invitation_link"
    ADD CONSTRAINT "serverpod_calendar_invitation_link_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "serverpod_calendar_event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_invitation_occurrence_application" table
--
ALTER TABLE ONLY "serverpod_calendar_invitation_occurrence_application"
    ADD CONSTRAINT "serverpod_calendar_invitation_occurrence_application_fk_0"
    FOREIGN KEY("linkId")
    REFERENCES "serverpod_calendar_invitation_link"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_invitation_receipt" table
--
ALTER TABLE ONLY "serverpod_calendar_invitation_receipt"
    ADD CONSTRAINT "serverpod_calendar_invitation_receipt_fk_0"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_invitation_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_invitation_response" table
--
ALTER TABLE ONLY "serverpod_calendar_invitation_response"
    ADD CONSTRAINT "serverpod_calendar_invitation_response_fk_0"
    FOREIGN KEY("stateId")
    REFERENCES "serverpod_calendar_invitation_response_state"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_invitation_response"
    ADD CONSTRAINT "serverpod_calendar_invitation_response_fk_1"
    FOREIGN KEY("entryId")
    REFERENCES "serverpod_calendar_invitation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_invitation_response"
    ADD CONSTRAINT "serverpod_calendar_invitation_response_fk_2"
    FOREIGN KEY("selectionEvidenceId")
    REFERENCES "calendar_inv_response_selection_evidence"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_invitation_response"
    ADD CONSTRAINT "serverpod_calendar_invitation_response_fk_3"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_invitation_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_invitation_response_attempt" table
--
ALTER TABLE ONLY "serverpod_calendar_invitation_response_attempt"
    ADD CONSTRAINT "serverpod_calendar_invitation_response_attempt_fk_0"
    FOREIGN KEY("responseId")
    REFERENCES "serverpod_calendar_invitation_response"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_invitation_response_state" table
--
ALTER TABLE ONLY "serverpod_calendar_invitation_response_state"
    ADD CONSTRAINT "serverpod_calendar_invitation_response_state_fk_0"
    FOREIGN KEY("entryId")
    REFERENCES "serverpod_calendar_invitation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_invitation_source" table
--
ALTER TABLE ONLY "serverpod_calendar_invitation_source"
    ADD CONSTRAINT "serverpod_calendar_invitation_source_fk_0"
    FOREIGN KEY("entryId")
    REFERENCES "serverpod_calendar_invitation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_organizer_add" table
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
-- Foreign relations for "serverpod_calendar_organizer_add_attempt" table
--
ALTER TABLE ONLY "serverpod_calendar_organizer_add_attempt"
    ADD CONSTRAINT "serverpod_calendar_organizer_add_attempt_fk_0"
    FOREIGN KEY("deliveryId")
    REFERENCES "serverpod_calendar_organizer_add_delivery"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_organizer_add_delivery" table
--
ALTER TABLE ONLY "serverpod_calendar_organizer_add_delivery"
    ADD CONSTRAINT "serverpod_calendar_organizer_add_delivery_fk_0"
    FOREIGN KEY("additionId")
    REFERENCES "serverpod_calendar_organizer_add"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_refresh_attempt" table
--
ALTER TABLE ONLY "serverpod_calendar_refresh_attempt"
    ADD CONSTRAINT "serverpod_calendar_refresh_attempt_fk_0"
    FOREIGN KEY("resendId")
    REFERENCES "serverpod_calendar_refresh_resend"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_refresh_request" table
--
ALTER TABLE ONLY "serverpod_calendar_refresh_request"
    ADD CONSTRAINT "serverpod_calendar_refresh_request_fk_0"
    FOREIGN KEY("meetingId")
    REFERENCES "serverpod_calendar_scheduling_meeting"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_refresh_resend" table
--
ALTER TABLE ONLY "serverpod_calendar_refresh_resend"
    ADD CONSTRAINT "serverpod_calendar_refresh_resend_fk_0"
    FOREIGN KEY("meetingId")
    REFERENCES "serverpod_calendar_scheduling_meeting"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_refresh_resend"
    ADD CONSTRAINT "serverpod_calendar_refresh_resend_fk_1"
    FOREIGN KEY("requestId")
    REFERENCES "serverpod_calendar_refresh_request"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_refresh_resend"
    ADD CONSTRAINT "serverpod_calendar_refresh_resend_fk_2"
    FOREIGN KEY("publicationId")
    REFERENCES "serverpod_calendar_scheduling_publication"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_scheduling_attempt" table
--
ALTER TABLE ONLY "serverpod_calendar_scheduling_attempt"
    ADD CONSTRAINT "serverpod_calendar_scheduling_attempt_fk_0"
    FOREIGN KEY("deliveryId")
    REFERENCES "serverpod_calendar_scheduling_delivery"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_scheduling_attendee_response" table
--
ALTER TABLE ONLY "serverpod_calendar_scheduling_attendee_response"
    ADD CONSTRAINT "serverpod_calendar_scheduling_attendee_response_fk_0"
    FOREIGN KEY("meetingId")
    REFERENCES "serverpod_calendar_scheduling_meeting"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_scheduling_attendee_response"
    ADD CONSTRAINT "serverpod_calendar_scheduling_attendee_response_fk_1"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_scheduling_reply_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_scheduling_delivery" table
--
ALTER TABLE ONLY "serverpod_calendar_scheduling_delivery"
    ADD CONSTRAINT "serverpod_calendar_scheduling_delivery_fk_0"
    FOREIGN KEY("publicationId")
    REFERENCES "serverpod_calendar_scheduling_publication"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_scheduling_meeting" table
--
ALTER TABLE ONLY "serverpod_calendar_scheduling_meeting"
    ADD CONSTRAINT "serverpod_calendar_scheduling_meeting_fk_0"
    FOREIGN KEY("eventId")
    REFERENCES "serverpod_calendar_event"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_scheduling_publication" table
--
ALTER TABLE ONLY "serverpod_calendar_scheduling_publication"
    ADD CONSTRAINT "serverpod_calendar_scheduling_publication_fk_0"
    FOREIGN KEY("meetingId")
    REFERENCES "serverpod_calendar_scheduling_meeting"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_scheduling_reply_batch" table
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
-- Foreign relations for "serverpod_calendar_scheduling_reply_receipt" table
--
ALTER TABLE ONLY "serverpod_calendar_scheduling_reply_receipt"
    ADD CONSTRAINT "serverpod_calendar_scheduling_reply_receipt_fk_0"
    FOREIGN KEY("meetingId")
    REFERENCES "serverpod_calendar_scheduling_meeting"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_scheduling_reply_receipt"
    ADD CONSTRAINT "serverpod_calendar_scheduling_reply_receipt_fk_1"
    FOREIGN KEY("sourceId")
    REFERENCES "serverpod_calendar_scheduling_reply_source"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_scheduling_reply_source" table
--
ALTER TABLE ONLY "serverpod_calendar_scheduling_reply_source"
    ADD CONSTRAINT "serverpod_calendar_scheduling_reply_source_fk_0"
    FOREIGN KEY("meetingId")
    REFERENCES "serverpod_calendar_scheduling_meeting"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_calendar_scheduling_reply_source"
    ADD CONSTRAINT "serverpod_calendar_scheduling_reply_source_fk_1"
    FOREIGN KEY("batchReceiptId")
    REFERENCES "serverpod_calendar_scheduling_reply_batch"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_subject" table
--
ALTER TABLE ONLY "serverpod_calendar_subject"
    ADD CONSTRAINT "serverpod_calendar_subject_fk_0"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_task" table
--
ALTER TABLE ONLY "serverpod_calendar_task"
    ADD CONSTRAINT "serverpod_calendar_task_fk_0"
    FOREIGN KEY("calendarId")
    REFERENCES "serverpod_calendar_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_task_data" table
--
ALTER TABLE ONLY "serverpod_calendar_task_data"
    ADD CONSTRAINT "serverpod_calendar_task_data_fk_0"
    FOREIGN KEY("taskId")
    REFERENCES "serverpod_calendar_task"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_task_history" table
--
ALTER TABLE ONLY "serverpod_calendar_task_history"
    ADD CONSTRAINT "serverpod_calendar_task_history_fk_0"
    FOREIGN KEY("taskId")
    REFERENCES "serverpod_calendar_task"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_task_occurrence" table
--
ALTER TABLE ONLY "serverpod_calendar_task_occurrence"
    ADD CONSTRAINT "serverpod_calendar_task_occurrence_fk_0"
    FOREIGN KEY("taskId")
    REFERENCES "serverpod_calendar_task"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_feed_credential" table
--
ALTER TABLE ONLY "serverpod_calendar_feed_credential"
    ADD CONSTRAINT "serverpod_calendar_feed_credential_fk_0"
    FOREIGN KEY("feedId")
    REFERENCES "serverpod_calendar_feed_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_feed_data" table
--
ALTER TABLE ONLY "serverpod_calendar_feed_data"
    ADD CONSTRAINT "serverpod_calendar_feed_data_fk_0"
    FOREIGN KEY("feedId")
    REFERENCES "serverpod_calendar_feed_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_calendar_feed_selection" table
--
ALTER TABLE ONLY "serverpod_calendar_feed_selection"
    ADD CONSTRAINT "serverpod_calendar_feed_selection_fk_0"
    FOREIGN KEY("feedId")
    REFERENCES "serverpod_calendar_feed_identity"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
    DEFERRABLE INITIALLY DEFERRED;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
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

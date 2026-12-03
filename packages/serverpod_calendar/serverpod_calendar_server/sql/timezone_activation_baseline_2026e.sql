-- Apply once with the host's schema owner on the unchanged 2026e artifact.
-- Serverpod's managed migration definition cannot represent these checks.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_activation (
    id bigserial PRIMARY KEY CHECK (id = 1),
    "activeIanaRelease" text NOT NULL CHECK ("activeIanaRelease" ~ '^[0-9]{4}[a-z]{1,3}$'),
    "activeArtifactDigest" text NOT NULL CHECK ("activeArtifactDigest" ~ '^[0-9a-f]{64}$'),
    "activeCalculationProfile" bigint NOT NULL CHECK ("activeCalculationProfile" > 0),
    generation bigint NOT NULL CHECK (generation BETWEEN 1 AND 9007199254740991),
    mode text NOT NULL CHECK (mode IN ('active', 'maintenance')),
    "pendingUpgradeId" uuid,
    "candidateIanaRelease" text CHECK ("candidateIanaRelease" ~ '^[0-9]{4}[a-z]{1,3}$'),
    "candidateArtifactDigest" text CHECK ("candidateArtifactDigest" ~ '^[0-9a-f]{64}$'),
    "candidateCalculationProfile" bigint CHECK ("candidateCalculationProfile" > 0),
    "updatedAt" timestamp without time zone NOT NULL,
    CHECK (
        num_nonnulls(
            "pendingUpgradeId", "candidateIanaRelease",
            "candidateArtifactDigest", "candidateCalculationProfile"
        ) IN (0, 4)
        AND (mode = 'maintenance' OR "pendingUpgradeId" IS NULL)
    )
);

INSERT INTO public.serverpod_calendar_timezone_activation (
    id, "activeIanaRelease", "activeArtifactDigest", "activeCalculationProfile",
    generation, mode, "updatedAt"
) VALUES (
    1, '2026e', '3ed7e4f36fd34974f521be79c96f1effece3ac8de83432c70fd6fc021764cae9',
    2, 1, 'active', clock_timestamp() AT TIME ZONE 'UTC'
);

COMMIT;

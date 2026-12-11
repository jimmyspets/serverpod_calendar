-- Apply as schema owner after timezone_final_activation_receipt_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_guard_timezone_upgrade_identity()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $guard$
BEGIN
    IF EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_activation_receipt
        WHERE id = 1 AND upgrade_id = NEW."pendingUpgradeId"
    ) THEN
        RAISE EXCEPTION 'A new timezone preparation requires a new upgrade identity';
    END IF;
    RETURN NEW;
END;
$guard$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_guard_timezone_upgrade_identity() FROM PUBLIC;

CREATE TRIGGER serverpod_calendar_timezone_upgrade_identity
BEFORE UPDATE OF "pendingUpgradeId" ON public.serverpod_calendar_timezone_activation
FOR EACH ROW
WHEN (NEW."pendingUpgradeId" IS NOT NULL AND NEW."pendingUpgradeId" IS DISTINCT FROM OLD."pendingUpgradeId")
EXECUTE FUNCTION public.serverpod_calendar_guard_timezone_upgrade_identity();

COMMIT;

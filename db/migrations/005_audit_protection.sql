BEGIN;
CREATE FUNCTION public.finops_audit_reject_mutation() RETURNS trigger
LANGUAGE plpgsql SET search_path=pg_catalog AS $$
BEGIN
 RAISE EXCEPTION 'Financial audit is append-only';
END;
$$;
CREATE TRIGGER finops_audit_no_mutation BEFORE UPDATE OR DELETE ON public.finops_audit
FOR EACH STATEMENT EXECUTE FUNCTION public.finops_audit_reject_mutation();
CREATE TRIGGER finops_audit_no_truncate BEFORE TRUNCATE ON public.finops_audit
FOR EACH STATEMENT EXECUTE FUNCTION public.finops_audit_reject_mutation();
REVOKE ALL ON FUNCTION public.finops_audit_reject_mutation() FROM PUBLIC;
COMMIT;

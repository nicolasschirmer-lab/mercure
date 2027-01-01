BEGIN;
CREATE TABLE public.finops_audit (
 event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 occurred_at timestamptz NOT NULL DEFAULT clock_timestamp(),
 event_type text NOT NULL,
 project_id text NOT NULL,
 request_id text NOT NULL,
 approval_id text NOT NULL,
 reservation_id text,
 sponsor_id text NOT NULL,
 currency text NOT NULL,
 amount_micros numeric(38,0) NOT NULL,
 overrun boolean NOT NULL DEFAULT false
);
REVOKE ALL ON public.finops_audit FROM PUBLIC;
CREATE FUNCTION public.finops_audit_change() RETURNS trigger
LANGUAGE plpgsql SET search_path=pg_catalog,public AS $$
DECLARE sponsor text;
BEGIN
 IF TG_TABLE_NAME='finops_approval' THEN
 INSERT INTO public.finops_audit(event_type,project_id,request_id,approval_id,sponsor_id,currency,amount_micros)
 VALUES('APPROVAL_RECORDED',NEW.project_id,NEW.request_id,NEW.approval_id,NEW.sponsor_id,NEW.currency,NEW.maximum_micros);
 ELSE
 IF TG_OP='UPDATE' THEN
 IF OLD.state=NEW.state AND OLD.actual_micros IS NOT DISTINCT FROM NEW.actual_micros THEN RETURN NEW; END IF;
 END IF;
 SELECT sponsor_id INTO STRICT sponsor FROM public.finops_approval WHERE approval_id=NEW.approval_id;
 INSERT INTO public.finops_audit(event_type,project_id,request_id,approval_id,reservation_id,sponsor_id,currency,amount_micros,overrun)
 VALUES(NEW.state,NEW.project_id,NEW.request_id,NEW.approval_id,NEW.reservation_id,sponsor,NEW.currency,coalesce(NEW.actual_micros,NEW.amount_micros),coalesce(NEW.actual_micros>NEW.amount_micros,false));
 END IF;
 RETURN NEW;
END $$;
CREATE TRIGGER finops_approval_audit AFTER INSERT ON public.finops_approval FOR EACH ROW EXECUTE FUNCTION public.finops_audit_change();
CREATE TRIGGER finops_reservation_audit AFTER INSERT OR UPDATE ON public.finops_reservation FOR EACH ROW EXECUTE FUNCTION public.finops_audit_change();
REVOKE ALL ON FUNCTION public.finops_audit_change() FROM PUBLIC;
COMMIT;

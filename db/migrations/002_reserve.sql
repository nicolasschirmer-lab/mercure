BEGIN;
CREATE FUNCTION finops_reserve(p_reservation text,p_approval text,p_request text,p_project text,p_currency text,p_action text,p_amount numeric)
RETURNS text LANGUAGE plpgsql SET search_path=pg_catalog,public AS $$
DECLARE b numeric; a public.finops_approval%ROWTYPE; used numeric;
BEGIN
 IF p_amount IS NULL OR p_amount<=0 OR p_amount<>trunc(p_amount) OR p_amount>=10^38::numeric THEN RAISE EXCEPTION 'Invalid amount'; END IF;
 SELECT limit_micros INTO STRICT b FROM public.finops_budget WHERE project_id=p_project AND currency=p_currency FOR UPDATE;
 SELECT * INTO STRICT a FROM public.finops_approval WHERE approval_id=p_approval FOR UPDATE;
 IF a.request_id IS DISTINCT FROM p_request OR a.project_id IS DISTINCT FROM p_project OR a.currency IS DISTINCT FROM p_currency OR a.action IS DISTINCT FROM p_action OR a.expires_at<=clock_timestamp() OR a.approved_at>clock_timestamp() OR a.maximum_micros<p_amount THEN RAISE EXCEPTION 'Invalid approval'; END IF;
 IF EXISTS(SELECT 1 FROM public.finops_reservation WHERE approval_id=p_approval OR request_id=p_request) THEN RAISE EXCEPTION 'Approval already consumed'; END IF;
 SELECT coalesce(sum(CASE WHEN state='RESERVED' THEN amount_micros WHEN state='SETTLED' THEN actual_micros ELSE 0 END),0) INTO used FROM public.finops_reservation WHERE project_id=p_project AND currency=p_currency;
 IF used+p_amount>b THEN RAISE EXCEPTION 'Budget exceeded'; END IF;
 INSERT INTO public.finops_reservation(reservation_id,approval_id,request_id,project_id,currency,action,amount_micros,state) VALUES(p_reservation,p_approval,p_request,p_project,p_currency,p_action,p_amount,'RESERVED');
 RETURN p_reservation;
END;
$$;
REVOKE ALL ON FUNCTION finops_reserve(text,text,text,text,text,text,numeric) FROM PUBLIC;
COMMIT;

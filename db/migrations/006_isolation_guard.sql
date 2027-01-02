BEGIN;
-- Budget row locks serialize writers; READ COMMITTED refreshes the aggregate snapshot.
-- Higher isolation levels are refused rather than relying on stale snapshots.
CREATE OR REPLACE FUNCTION finops_reserve(p_reservation text,p_approval text,p_request text,p_project text,p_currency text,p_action text,p_amount numeric)
RETURNS text LANGUAGE plpgsql SET search_path=pg_catalog,public AS $$
DECLARE b numeric; a public.finops_approval%ROWTYPE; used numeric;
BEGIN
 IF current_setting('transaction_isolation') <> 'read committed' THEN RAISE EXCEPTION 'Unsupported financial transaction isolation' USING ERRCODE='0A000'; END IF;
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

CREATE OR REPLACE FUNCTION finops_finalize(p_reservation text,p_state text,p_actual numeric DEFAULT NULL)
RETURNS text LANGUAGE plpgsql SET search_path=pg_catalog,public AS $$
DECLARE r public.finops_reservation%ROWTYPE;
BEGIN
 IF current_setting('transaction_isolation') <> 'read committed' THEN RAISE EXCEPTION 'Unsupported financial transaction isolation' USING ERRCODE='0A000'; END IF;
 IF p_state IS NULL OR p_state NOT IN ('SETTLED','RELEASED') THEN RAISE EXCEPTION 'Invalid transition'; END IF;
 IF p_state='SETTLED' AND (p_actual IS NULL OR p_actual<0 OR p_actual<>trunc(p_actual) OR p_actual>=10^38::numeric) THEN RAISE EXCEPTION 'Invalid actual amount'; END IF;
 IF p_state='RELEASED' AND p_actual IS NOT NULL THEN RAISE EXCEPTION 'Unexpected actual amount'; END IF;
 SELECT * INTO STRICT r FROM public.finops_reservation WHERE reservation_id=p_reservation;
 PERFORM 1 FROM public.finops_budget WHERE project_id=r.project_id AND currency=r.currency FOR UPDATE;
 SELECT * INTO STRICT r FROM public.finops_reservation WHERE reservation_id=p_reservation FOR UPDATE;
 IF r.state=p_state AND r.actual_micros IS NOT DISTINCT FROM p_actual THEN RETURN r.state; END IF;
 IF r.state<>'RESERVED' THEN RAISE EXCEPTION 'Invalid transition'; END IF;
 -- Actual costs must be recorded even when an external provider exceeds the reservation.
 -- Such overruns require separate incident handling; subsequent reservations are blocked by budget checks.
 UPDATE public.finops_reservation SET state=p_state,actual_micros=p_actual WHERE reservation_id=p_reservation;
 RETURN p_state;
END;
$$;
REVOKE ALL ON FUNCTION finops_finalize(text,text,numeric) FROM PUBLIC;

COMMIT;

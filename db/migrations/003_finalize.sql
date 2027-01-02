BEGIN;
CREATE FUNCTION finops_finalize(p_reservation text,p_state text,p_actual numeric DEFAULT NULL)
RETURNS text LANGUAGE plpgsql SET search_path=pg_catalog,public AS $$
DECLARE r public.finops_reservation%ROWTYPE;
BEGIN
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

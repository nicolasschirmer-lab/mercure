BEGIN;
INSERT INTO finops_budget VALUES ('audit-test','EUR',100);
INSERT INTO finops_approval(approval_id,request_id,project_id,action,sponsor_id,currency,maximum_micros,approved_at,expires_at)
VALUES ('aa1','aq1','audit-test','api','fixture','EUR',60,now(),now()+interval '1 hour');
SELECT finops_reserve('ar1','aa1','aq1','audit-test','EUR','api',50);
SELECT finops_finalize('ar1','SETTLED',65);
SELECT finops_finalize('ar1','SETTLED',65);
DO $$
BEGIN
 IF (SELECT array_agg(event_type ORDER BY event_id) FROM finops_audit WHERE project_id='audit-test') IS DISTINCT FROM ARRAY['APPROVAL_RECORDED','RESERVED','SETTLED'] THEN RAISE EXCEPTION 'Invalid audit sequence'; END IF;
 IF NOT EXISTS(SELECT 1 FROM finops_audit WHERE project_id='audit-test' AND event_type='SETTLED' AND overrun AND amount_micros=65 AND sponsor_id='fixture' AND request_id='aq1' AND approval_id='aa1' AND reservation_id='ar1' AND currency='EUR') THEN RAISE EXCEPTION 'Missing overrun evidence'; END IF;
END $$;
ROLLBACK;

BEGIN;
INSERT INTO finops_budget VALUES ('final-test','EUR',100);
INSERT INTO finops_approval(approval_id,request_id,project_id,action,sponsor_id,currency,maximum_micros,approved_at,expires_at)
SELECT 'fa'||i,'fq'||i,'final-test','api','fixture','EUR',60,now(),now()+interval '1 hour' FROM generate_series(1,3) i;
DO $$
BEGIN
 PERFORM finops_reserve('fr1','fa1','fq1','final-test','EUR','api',60);
 IF finops_finalize('fr1','RELEASED') <> 'RELEASED' THEN RAISE EXCEPTION 'Release failed'; END IF;
 PERFORM finops_finalize('fr1','RELEASED');
 PERFORM finops_reserve('fr2','fa2','fq2','final-test','EUR','api',60);
 IF finops_finalize('fr2','SETTLED',110) <> 'SETTLED' THEN RAISE EXCEPTION 'Settlement failed'; END IF;
 PERFORM finops_finalize('fr2','SETTLED',110);
 BEGIN
 PERFORM finops_finalize('fr2','SETTLED',100);
 RAISE EXCEPTION 'TEST FAILED: changed actual';
 EXCEPTION WHEN raise_exception THEN IF SQLERRM <> 'Invalid transition' THEN RAISE; END IF; END;
 BEGIN
 PERFORM finops_finalize('fr1','SETTLED',10);
 RAISE EXCEPTION 'TEST FAILED: released settlement';
 EXCEPTION WHEN raise_exception THEN IF SQLERRM <> 'Invalid transition' THEN RAISE; END IF; END;
 BEGIN
 PERFORM finops_reserve('fr3','fa3','fq3','final-test','EUR','api',1);
 RAISE EXCEPTION 'TEST FAILED: overrun ignored';
 EXCEPTION WHEN raise_exception THEN IF SQLERRM <> 'Budget exceeded' THEN RAISE; END IF; END;
 IF (SELECT actual_micros FROM finops_reservation WHERE reservation_id='fr2') IS DISTINCT FROM 110::numeric THEN RAISE EXCEPTION 'Actual not recorded'; END IF;
END $$;
ROLLBACK;

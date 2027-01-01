BEGIN;
INSERT INTO finops_budget VALUES ('test-project','EUR',100);
INSERT INTO finops_approval(approval_id,request_id,project_id,action,sponsor_id,currency,maximum_micros,approved_at,expires_at) VALUES
('a1','q1','test-project','api','sponsor','EUR',70,now()-interval '1 minute',now()+interval '1 hour'),
('a2','q2','test-project','api','sponsor','EUR',50,now()-interval '1 minute',now()+interval '1 hour'),
('a3','q3','test-project','api','sponsor','EUR',10,now()-interval '2 hours',now()-interval '1 hour');
DO $$
BEGIN
 IF finops_reserve('r1','a1','q1','test-project','EUR','api',70) <> 'r1' THEN RAISE EXCEPTION 'Unexpected result'; END IF;
 BEGIN
 PERFORM finops_reserve('r2','a1','q1','test-project','EUR','api',1);
 RAISE EXCEPTION 'TEST FAILED: replay accepted';
 EXCEPTION WHEN raise_exception THEN IF SQLERRM <> 'Approval already consumed' THEN RAISE; END IF; END;
 BEGIN
 PERFORM finops_reserve('r2','a2','q2','test-project','EUR','api',50);
 RAISE EXCEPTION 'TEST FAILED: budget exceeded';
 EXCEPTION WHEN raise_exception THEN IF SQLERRM <> 'Budget exceeded' THEN RAISE; END IF; END;
 BEGIN
 PERFORM finops_reserve('r3','a3','q3','test-project','EUR','api',1);
 RAISE EXCEPTION 'TEST FAILED: expired approval accepted';
 EXCEPTION WHEN raise_exception THEN IF SQLERRM <> 'Invalid approval' THEN RAISE; END IF; END;
 BEGIN
 PERFORM finops_reserve('r2','a2','q2','test-project','EUR','other',1);
 RAISE EXCEPTION 'TEST FAILED: scope mismatch accepted';
 EXCEPTION WHEN raise_exception THEN IF SQLERRM <> 'Invalid approval' THEN RAISE; END IF; END;
 IF (SELECT count(*) FROM finops_reservation WHERE project_id='test-project')<>1 THEN RAISE EXCEPTION 'Unexpected reservation count'; END IF;
END $$;
ROLLBACK;

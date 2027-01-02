BEGIN;
DO $$
BEGIN
 BEGIN
 UPDATE finops_audit SET amount_micros=0;
 RAISE EXCEPTION 'TEST FAILED: update accepted';
 EXCEPTION WHEN raise_exception THEN IF SQLERRM <> 'Financial audit is append-only' THEN RAISE; END IF; END;
 BEGIN
 DELETE FROM finops_audit;
 RAISE EXCEPTION 'TEST FAILED: delete accepted';
 EXCEPTION WHEN raise_exception THEN IF SQLERRM <> 'Financial audit is append-only' THEN RAISE; END IF; END;
 BEGIN
 TRUNCATE finops_audit;
 RAISE EXCEPTION 'TEST FAILED: truncate accepted';
 EXCEPTION WHEN raise_exception THEN IF SQLERRM <> 'Financial audit is append-only' THEN RAISE; END IF; END;
END $$;
ROLLBACK;

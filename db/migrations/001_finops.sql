BEGIN;
CREATE TABLE finops_budget (
 project_id text NOT NULL CHECK (length(trim(project_id))>0),
 currency text NOT NULL CHECK (currency ~ '^[A-Z]{3}$'),
 limit_micros numeric(38,0) NOT NULL CHECK (limit_micros>=0),
 PRIMARY KEY(project_id,currency)
);
CREATE TABLE finops_approval (
 approval_id text PRIMARY KEY CHECK(length(trim(approval_id))>0),
 request_id text NOT NULL UNIQUE CHECK(length(trim(request_id))>0),
 project_id text NOT NULL,
 action text NOT NULL CHECK(length(trim(action))>0),
 sponsor_id text NOT NULL CHECK(length(trim(sponsor_id))>0),
 currency text NOT NULL,
 maximum_micros numeric(38,0) NOT NULL CHECK(maximum_micros>0),
 approved_at timestamptz NOT NULL,
 expires_at timestamptz NOT NULL CHECK(expires_at>approved_at),
 FOREIGN KEY(project_id,currency) REFERENCES finops_budget(project_id,currency),
 UNIQUE(approval_id,request_id,project_id,currency,action)
);
CREATE TABLE finops_reservation (
 reservation_id text PRIMARY KEY CHECK(length(trim(reservation_id))>0),
 approval_id text NOT NULL UNIQUE,
 request_id text NOT NULL UNIQUE,
 project_id text NOT NULL,
 currency text NOT NULL,
 action text NOT NULL,
 amount_micros numeric(38,0) NOT NULL CHECK(amount_micros>0),
 state text NOT NULL CHECK(state IN ('RESERVED','SETTLED','RELEASED')),
 actual_micros numeric(38,0) CHECK(actual_micros>=0),
 created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
 CHECK((state='SETTLED')=(actual_micros IS NOT NULL)),
 FOREIGN KEY(approval_id,request_id,project_id,currency,action)
 REFERENCES finops_approval(approval_id,request_id,project_id,currency,action)
);
CREATE INDEX finops_reservation_budget_idx ON finops_reservation(project_id,currency,state);
REVOKE ALL ON finops_budget,finops_approval,finops_reservation FROM PUBLIC;
COMMIT;

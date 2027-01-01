BEGIN;
CREATE SCHEMA mercure_commercial;
REVOKE ALL ON SCHEMA mercure_commercial FROM PUBLIC;
CREATE TABLE mercure_commercial.quote_series (
 tenant_id uuid NOT NULL,
 quote_id uuid NOT NULL,
 PRIMARY KEY (tenant_id,quote_id)
);
CREATE TABLE mercure_commercial.quote_version (
 tenant_id uuid NOT NULL,
 quote_id uuid NOT NULL,
 version integer NOT NULL CHECK (version > 0),
 currency text NOT NULL CHECK (currency ~ '^[A-Z]{3}$'),
 ceiling_minor numeric NOT NULL CHECK (ceiling_minor >= 0 AND ceiling_minor < 1000000000000000000 AND ceiling_minor = trunc(ceiling_minor)),
 terms_digest text NOT NULL CHECK (terms_digest ~ '^[a-f0-9]{64}$'),
 offered_at timestamptz NOT NULL,
 expires_at timestamptz NOT NULL CHECK (expires_at > offered_at),
 PRIMARY KEY (tenant_id,quote_id,version),
 FOREIGN KEY (tenant_id,quote_id) REFERENCES mercure_commercial.quote_series(tenant_id,quote_id)
);
CREATE TABLE mercure_commercial.quote_acceptance (
 tenant_id uuid NOT NULL,
 quote_id uuid NOT NULL,
 version integer NOT NULL,
 actor_id text NOT NULL CHECK (length(trim(actor_id)) BETWEEN 1 AND 256),
 accepted_at timestamptz NOT NULL,
 PRIMARY KEY (tenant_id,quote_id,version),
 UNIQUE (tenant_id,quote_id),
 FOREIGN KEY (tenant_id,quote_id,version) REFERENCES mercure_commercial.quote_version(tenant_id,quote_id,version)
);
REVOKE ALL ON ALL TABLES IN SCHEMA mercure_commercial FROM PUBLIC;
-- Owner-only foundation; no runtime grants. Acceptance service and immutable
-- version guards are required before exposure. No financial reservation here.
COMMIT;

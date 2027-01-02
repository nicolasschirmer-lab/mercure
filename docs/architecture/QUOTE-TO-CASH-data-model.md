# Quote-to-Cash — modèle logique et contraintes physiques proposées
Statut: conception, aucune migration exécutée. PostgreSQL cible centrale sous réserve de qualification.
| Table | Clé primaire | Données principales |
|---|---|---|
| commercial_contract | tenant_id, contract_id, version | mode, currency, valid_from, valid_until, terms_digest |
| intervention | tenant_id, intervention_id | external_incident_id, contract_id, contract_version, state |
| quote | tenant_id, quote_id, version | intervention_id, currency, ceiling_minor, expires_at, terms_digest |
| quote_acceptance | tenant_id, quote_id, version | actor_id, accepted_at, terms_digest, evidence_id |
| amendment | tenant_id, amendment_id, version | intervention_id, base_quote_version, additional_ceiling_minor, terms_digest |
| amendment_acceptance | tenant_id, amendment_id, version | actor_id, accepted_at, evidence_id |
| commercial_reservation_link | tenant_id, intervention_id, reservation_id | sponsor_approval_id, approved_quote_version |
| invoice | tenant_id, invoice_id | intervention_id, legal_entity_id, invoice_number, currency, total_minor, issued_at |
| credit_note | tenant_id, credit_note_id | invoice_id, amount_minor, reason |
| settlement | tenant_id, settlement_id | invoice_id, amount_minor, provider_reference |
| commercial_outbox | tenant_id, event_id | aggregate_id, sequence, type, payload, occurred_at |
| idempotency | tenant_id, operation, key | request_digest, result_reference |
All local references include tenant_id; no cross-database foreign keys. External identifiers verified by authorized adapters. Amounts integer minor units with currency-specific scale, bounded numeric(18,0); explicit rounding and tax policy. Immutable offered terms and issued invoices; unique acceptance per version; lock current quote before acceptance; expiry checked using trusted DB clock. Amendment acceptance never substitutes for sponsor approval. Reuse existing Mercure reservation ledger rather than duplicate financial authority; integration and tenant scope require ADR and tests. Unique invoice issuance key per billable contractual event, legal numbering policy to qualify. Credit notes and settlements reconciled transactionally. RLS and least privilege design pending. No real payment integration or spending.

# MERCURE — Modèle de données logique

Proposition S0, non exécutée.

- tenant : identifiant externe CITADEL.
- project : PK (tenant_id, project_id).
- tariff : PK (tenant_id, meter, version), currency, unit_price_micros, valid_from, valid_to ; périodes non chevauchantes par compteur et devise.
- budget : PK (tenant_id, budget_id), project_id, currency, period_start, period_end, limit_micros ; FK composite projet ; périodes non chevauchantes par projet et devise.
- reservation : PK (tenant_id, reservation_id), budget_id, estimated_micros, state, created_at ; FK composite budget.
- usage_event : PK (tenant_id, event_id), project_id, meter, quantity, occurred_at, tariff_version, cost_micros, currency ; FK composites projet et tarif ; immuable.
- audit_event : PK (tenant_id, audit_id), event_type, correlation_id, occurred_at, métadonnées non sensibles.

Contraintes : montants non négatifs, quantité strictement positive, fin après début, devises explicites, clés étrangères tenant-scoped. PostgreSQL NUMERIC(38,0) proposé pour montants ; bornes identiques dans le moteur. RLS et rôles sans BYPASSRLS à qualifier. Aucune migration appliquée.

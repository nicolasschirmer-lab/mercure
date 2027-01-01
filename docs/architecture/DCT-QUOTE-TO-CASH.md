# MERCURE Quote-to-Cash — DCT cible
## Périmètre
Module autonome réutilisable, sans nouveau dépôt. Garantie, devis, abonnement et Enterprise. Prédiagnostic borné sous autorisation préalable.
## Modèle
Tenant, contrat versionné, intervention, devis immuable/version, acceptation authentifiée et horodatée, avenant, autorisation sponsor distincte, réservation, consommation, facture, avoir, règlement. Montants exacts en unités monétaires entières, devise explicite, fiscalité versionnée. Aucun tarif validé.
## Cycle
DRAFT → OFFERED → ACCEPTED/REJECTED/EXPIRED. ACCEPTED ne permet pas de dépense sans autorisation sponsor et réservation atomique. RUNNING → PAUSED_BUDGET avant dépassement → reprise sur avenant et autorisations valides. Livraison qualifiée → calcul contractuel → facture → règlement/rapprochement. Garantie sans facturation supplémentaire. Avoir plutôt que mutation de facture émise.
## Invariants
Isolation tenant, clés idempotentes liées au contenu, acceptation de la version exacte, contrôle concurrence, journal append-only, outbox transactionnelle, consommation plafonnée, refus si coût inconnu. Pas de double facturation ni de double réservation. Reprise sans duplication. Autorisation client ne vaut jamais autorisation sponsor. Aucun paiement réel ni fournisseur payant sans accord préalable.
## API cible
POST /v1/quotes; POST /v1/quotes/{id}/acceptances; POST /v1/interventions/{id}/amendments; GET /v1/interventions/{id}/cost; GET /v1/interventions/{id}/billing; GET /v1/interventions/{id}/roi. Contrat OpenAPI à détailler. Authentification CITADEL ou fournisseur compatible qualifié. Aucun accès interbases.
## Qualification
Sentinelle: devis périmé, concurrence acceptation, dépassement, avenant refusé, absence sponsor, panne/reprise, doublon facture, garantie, avoir, isolation, arrondis, rapprochement. IQC mesure latence, maintenabilité et coût. Facturation électronique selon juridiction et règles vérifiées avant production. Aucun résultat de test revendiqué.

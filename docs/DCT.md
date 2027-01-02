# MERCURE — Conception technique S0

Candidat non qualifié. Node.js 24 LTS, TypeScript strict. Console Angular séparée du moteur pur. API REST versionnée, contexte tenant issu de CITADEL et jamais accepté sur simple déclaration client.

## Contrats
UsageEvent : tenantId, eventId, projectId, meter, quantity entière positive, occurredAt UTC. Tarif : meter, version, devise ISO 4217, prix entier en millionièmes de devise par unité, période de validité. Calcul exact avec bigint ; sérialisation décimale en chaîne. Budget : tenant, projet, devise, période UTC, plafond. Réservation : identifiant idempotent, montant estimé, état RESERVED/SETTLED/RELEASED. Refus si tarif absent, devise incompatible ou plafond dépassé.

## Transactions
Verrouiller la ligne budget avant réservation ; vérifier consommation et réservations actives dans la même transaction. Rapprochement atomique et idempotent. Un coût réel supérieur à la réservation est enregistré et déclenche une anomalie ; aucune nouvelle réservation si plafond atteint. Pas de suppression des événements audités. Pas de données personnelles ni secrets dans les événements.

## Tests
Calcul exact, rejet entrées invalides, isolation tenant, doublons, limites de période, concurrence, échec fermé, rapprochement et libération. Tests PostgreSQL et Angular à réaliser. Aucune intégration payante.

## Incrément frontend et qualification
Angular 22.3.2 et TypeScript 6.0 candidats : build et audit high réussis au run 53081850983. ADR-001 documente la migration. Console locale sans API, simulation EUR uniquement, calcul entier partagé avec le moteur. Quatre scénarios Playwright Chromium couvrent refus, autorisation, limite exacte et saisie invalide ; run 53082003294 en cours. Lock candidat archivé mais non versionné ; npm ci et qualification indépendante restent bloquants. Le registre mémoire ne fournit ni persistance ni isolation tenant ni atomicité interprocessus.

## Reproductibilité des dépendances
Manifestes console et Playwright versionnés après validation du run 53082235722 et transfert 53082340982. Le pipeline de qualification utilise npm ci sans correction automatique des dépendances (commit 5e638a8cb2ef32355e774eb4c5aaba1587fa4d90). Audit high bloquant. La qualification indépendante reste requise. Le workflow de transfert possède une permission d’écriture limitée par son déclencheur et sa destination à la branche candidate ; il devra être retiré après usage.

## ROI & Value Management (S1)
ADR-ROI-001 accepté. Modèle cible : investissement, flux daté, scénario versionné, hypothèse, observation et résultat de calcul ; tenant, projet, devise et provenance obligatoires. Moteur pur déterministe, précision monétaire entière, actualisation avec convention documentée ; résultats indéfinis explicites. API versionnée et console Angular. Contrats ATLAS/MAESTRO en lecture ; aucune autorisation de dépense issue du ROI. Qualification Sentinelle indépendante et intégrée. Conception détaillée et migrations à réaliser.

## Simulation décisionnelle — ADR-ROI-002
Bibliothèque de modèles versionnés, référence statu quo, scénarios paramétrables et moteur déterministe de flux incrémentaux. Sensibilité, seuil inverse, comparaison multicritère, historique immuable (entrées, hypothèses, version moteur, résultats), exports PDF/Excel. API autonome et console Angular ; isolation tenant, provenance, devise, horizon et audit. Monte-Carlo reproductible et recommandations explicables en S2 sous réserve de données suffisantes. ATLAS et MAESTRO consommateurs en lecture ; aucun engagement financier automatique. Tests Sentinelle : cas de référence, coût nul, seuil impossible, double comptage, isolation, reproductibilité, cohérence exports et refus de dépense. Conception détaillée et implémentation à réaliser.

## Alignement technique R93 candidat
Conserver unités FinOps millionièmes NUMERIC(38,0) et Quote-to-Cash unités mineures NUMERIC(18,0); conversions exactes explicites, devise, bornes et arrondis qualifiés, aucun flottant implicite. Contrats FINELION versionnés avec provenance et parité; règles fiscales REGULA/INGENELION, indéterminé si source absente. Enrichir OpenAPI existant après audit: émission/avoir/réception/statuts/e-reporting, schémas de réponse, autorisation CITADELLE, idempotence, erreurs et reprise. Aucun accès interbases. Adaptateur plateforme agréée avec sandbox fictive, déduplication et rapprochement avant rejeu incertain. Aucun envoi réel en REC. Propriété du rapprochement mutualisé à arbitrer. Aucun contrat opérationnel validé, aucun test exécuté, NO_GO.

# MERCURE — Conception technique S0

Candidat non qualifié. Node.js 24 LTS, TypeScript strict. Console Angular séparée du moteur pur. API REST versionnée, contexte tenant issu de CITADEL et jamais accepté sur simple déclaration client.

## Contrats
UsageEvent : tenantId, eventId, projectId, meter, quantity entière positive, occurredAt UTC. Tarif : meter, version, devise ISO 4217, prix entier en millionièmes de devise par unité, période de validité. Calcul exact avec bigint ; sérialisation décimale en chaîne. Budget : tenant, projet, devise, période UTC, plafond. Réservation : identifiant idempotent, montant estimé, état RESERVED/SETTLED/RELEASED. Refus si tarif absent, devise incompatible ou plafond dépassé.

## Transactions
Verrouiller la ligne budget avant réservation ; vérifier consommation et réservations actives dans la même transaction. Rapprochement atomique et idempotent. Un coût réel supérieur à la réservation est enregistré et déclenche une anomalie ; aucune nouvelle réservation si plafond atteint. Pas de suppression des événements audités. Pas de données personnelles ni secrets dans les événements.

## Tests
Calcul exact, rejet entrées invalides, isolation tenant, doublons, limites de période, concurrence, échec fermé, rapprochement et libération. Tests PostgreSQL et Angular à réaliser. Aucune intégration payante.

# MERCURE — Dossier candidat Sentinelle S0

Verdict proposé : NON QUALIFIÉ ; revue indépendante non exécutée.

| Contrôle | Preuve / état |
|---|---|
| Moteur mémoire | npm test réussi, run 53081653225 |
| Angular | build réussi, même run |
| Sécurité npm | KO : 19 modérées, 5 élevées, ANOM-MER-001 |
| Remédiation compatible | run 53081785575 en cours lors de la rédaction |
| Lock versionné et npm ci | absent |
| Playwright | à réaliser |
| Isolation tenant et concurrence PostgreSQL | non implémentées |
| DA/DCT | rédigés, revue indépendante à réaliser |
| Registre BA | commit e47a7f0d2b6bdb85f9bc8a1266f287b591df893a ; statut sécurité à actualiser |

Critères de sortie : audit bloquant réussi, lock versionné, build reproductible, tests navigateur, revue indépendante des limites S0. Les fonctionnalités de persistance et isolation doivent être explicitement exclues du périmètre qualifié tant que non réalisées. Aucun appel payant, déploiement ou fusion autorisé.

## Preuves actualisées — 2027-01-01
Run 53082075012, commit 105fb1ca7229b33a7be8eeafb568b43593b5df02 : engine, console, browser tous success. Audit high bloquant réussi. Backlog actualisé au commit 8f7e7ea1aee193cfd3753884b28e2b1712f0d937. Verdict candidat : CI positive, NON QUALIFIÉ pour promotion. Restent lock versionné incluant Playwright, npm ci sans mutation, revue indépendante, contrôle de la documentation et des écarts. Aucun déploiement.

## Preuves complémentaires
Run 53082396056 : moteur, console et navigateur success sur SHA 5e638a8cb2ef32355e774eb4c5aaba1587fa4d90 ; npm ci sur manifestes versionnés. Workflow temporaire à droits d’écriture supprimé par e68e6000f9e55b6a0089584b3cede692d0473c51. Rejouer CI sur candidat final et obtenir revue indépendante ; aucune promotion autorisée.

## Plan de qualification R93 — extension candidate, distincte du verdict S0
Sources STD ef98000b4b8217571675d788940a23a8f4346494, checklist 0592eab6d09dc5d8fd3f07cb6a4efea57230eb33, ANOM-MER-001 32a9fb48a790a35956e115c8eae7df082e41cc17. Checklist indique run 53082396056 en cours, dossier le rapporte success; vérifier directement CI et SHA final avant mise à jour. Anomalie npm reste ouverte, modérées résiduelles inconnues. Aucun verdict historique promu.
| Lot de recette proposé | Références | Critère de réussite |
|---|---|---|
| Socle CI | MER-007/009/018 | npm ci immuable, audit, build, navigateur, SHA et preuves |
| Usage et tarifs | MER-010/011/012 | tarif daté exact, doublon identique, conflit rejeté, coût rapproché |
| Budget et concurrence | MER-014/015; SH-005; SH-TEC-05 | aucun dépassement autorisé par course, coût réel excédentaire tracé, libération exacte |
| Devis | SH-TEC-04/05 | expiration, version, acceptation concurrente, sponsor distinct |
| Facture et avoir | SH-TEC-14; MER-FE collectif | unicité, immutabilité, numérotation concurrente, avoir lié, arrondis |
| Transmission | SH-TEC-14; MER-FE collectif | formats qualifiés, rejet, accusé dupliqué, résultat inconnu rapproché avant rejeu |
| Réception et reporting | SH-TEC-14; MER-FE collectif | applicabilité sourcée, intégrité archive, aucun envoi réel |
| ROI déterministe | MER-ROI-001–019/021/022 | oracle indépendant, coût nul, TRI ambigu, non-double comptage, export cohérent |
| Monte-Carlo | MER-ROI-020 | graine/version reproductibles, distribution justifiée, refus si absente |
| Fiscalité | MER-TAX-001–005; MER-FIS-001–006 | règles datées qualifiées, plafonds, reports, conflits et contexte manquant |
| Isolation et droits | MER-013/017; MER-009/018 | refus intertenant API/DB, séparation tâches, absence de secrets dans logs |
| Intégrations | MER-008/017; MER-ROI-009/010; SH-TEC-15 | contrats versionnés, indisponibilité, aucun contournement autorisation |
| Résilience | MER-007/018 | crash transaction/outbox, restauration et rollback vérifiés, seuils à définir |
Éclaireur prépare/exécute la recette; Architecte corrige; Sentinelle reproduit indépendamment sur SHA immuable, avec preuves horodatées, données fictives, résultats attendus/observés, environnement, versions et anomalies. Aucun agent effectivement exécuté ici. Critères bloquants proposés: zéro anomalie critique/majeure ouverte dans périmètre, aucune violation tenant, aucun calcul réglementaire sans règle qualifiée, contrats et traçabilité validés, CI finale vérifiée. MER-FE individuel à rapprocher, aucun nouvel ID ni doublon de plan. Tous lots R93 NON_EXECUTES; verdict candidat NO_GO. Aucune fusion, dépense ou promotion.

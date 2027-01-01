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

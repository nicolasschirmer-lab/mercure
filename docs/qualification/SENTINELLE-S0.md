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

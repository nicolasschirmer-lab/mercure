# ANOM-MER-001 — Échec audit npm

Statut : ouverte, bloquante pour qualification S0. Cause précise non confirmée (vulnérabilité ou erreur audit).
Preuve : https://github.com/nicolasschirmer-lab/mercure/actions/runs/53081653225
Build Angular et tests moteur réussis ; npm audit échoue ; aucun artefact.
Action : conserver le contrôle bloquant, collecter rapport JSON et lock candidat, analyser les avis et corriger sans mise à niveau forcée. Rejouer CI et tests fonctionnels avant Sentinelle. Aucun déploiement.

## Remédiation vérifiée
Run 53081850983 : installation, build Angular 22.3.2, npm test et audit seuil high réussis ; artefacts build et lock archivés. Statut courant : correction candidate vérifiée par CI, clôture en attente du lock versionné, npm ci et revue indépendante. Nombre de vulnérabilités modérées résiduelles non vérifié.

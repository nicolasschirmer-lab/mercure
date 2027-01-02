# ADR-001 — Migration Angular pour sécurité

Statut : candidat, non accepté avant CI et revue indépendante.
Contexte : audit Angular 21 bloquant (run 53081653225), remédiation compatible insuffisante (53081785575). npm recommande Angular CLI/build 22.3.2.
Décision candidate : aligner les paquets Angular sur 22.3.2 et tester TypeScript 6.0 avec Node 24. Vérifier les peer dependencies, adapter le code si nécessaire, conserver audit bloquant, versionner le lock puis utiliser npm ci. Aucun audit forcé ni dérogation.
Preuve candidate : run 53081850983, commit 15dede852cf9cc87b72b658f7e4ba4505ccca950.
Alternatives : version maintenue corrigée compatible ou remplacement ciblé documenté des dépendances ; pas de contournement du seuil de sécurité. Aucun déploiement.

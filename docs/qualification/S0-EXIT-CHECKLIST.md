# MERCURE — Critères de sortie S0

- [x] Moteur, build Angular, audit high et navigateur : run 53082075012.
- [x] Registre BA : da73fb1b3441a049004dbb34e9f49bce5c3d94aa.
- [ ] Manifestes complets incluant Playwright : run candidat 53082235722.
- [ ] Versionner les deux manifestes validés sur la branche candidate.
- [ ] CI finale avec npm ci sans modification des manifestes, audit et tests.
- [ ] Revue indépendante Sentinelle sur le SHA final et contrôle des écarts DA/DCT.
- [ ] Actualiser backlog et registre BA avec verdict réel.

S0 ne livre ni persistance, ni isolation multi-tenant effective, ni appels payants. Aucun déploiement, aucune fusion. Les cinq environnements restent une cible documentaire.

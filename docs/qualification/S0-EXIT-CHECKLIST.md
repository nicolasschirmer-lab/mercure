# MERCURE — Critères de sortie S0

- [x] Moteur, build Angular, audit high et navigateur : run 53082075012.
- [x] Registre BA : da73fb1b3441a049004dbb34e9f49bce5c3d94aa.
- [x] Manifestes complets incluant Playwright : run 53082235722 success.
- [x] Manifestes versionnés : run 53082340982 success, lock blob a2f1a7aa868f160dc9d88c2409d3bb97134eed39.
- [ ] CI finale avec npm ci sans modification des manifestes, audit et tests : run 53082396056 en cours.
- [ ] Revue indépendante Sentinelle sur le SHA final et contrôle des écarts DA/DCT.
- [ ] Actualiser backlog et registre BA avec verdict réel.

S0 ne livre ni persistance, ni isolation multi-tenant effective, ni appels payants. Aucun déploiement, aucune fusion. Les cinq environnements restent une cible documentaire.

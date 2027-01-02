# MERCURE — Audit documentaire R93 candidat
Inventaire différentiel main / feature/s0-foundation et recherche paginée des branches (2 branches). Sources lues : backlog/mercure.json blob b1f2e8180b65734ce7d10e953b2e8b2fa9ec3e56 (56 références), docs/ARCHITECTURE.md 8fcf558de047c2328e570e88c58fd6873a58bcb2, docs/DCT.md c08ed208858656cc481c3d0e59f02ab3eec77052, docs/architecture/DCT-QUOTE-TO-CASH.md 609a8ee5baf29e1c071f73beb9ec375becf89b53, issue #2.
## Rapprochements candidats
| Domaine | Références existantes | Décision proposée |
|---|---|---|
| Facturation électronique | SH-TEC-14; MER-FE-001–015 | Parent et subdivisions à réconcilier; pas de comptage additionnel |
| Devis et acceptation | SH-TEC-04; DCT Quote-to-Cash | Conserver émission canonique MERCURE, suivi commercial FACTELIA |
| Autorisation et réservation | SH-005; SH-TEC-05; MER-014 | Contrôles distincts et réutilisation transactionnelle |
| Tarifs, consommation, rapprochement coûts | MER-010–013 | FinOps distinct du recouvrement client FACTELIA |
| ROI et fiscalité | MER-ROI-001–022; MER-TAX-001–005; MER-FIS-001–006 | Orchestration MERCURE, primitives FINELION qualifiées, REGULA/INGENELION |
| API autonome | MER-ROI-009; MER-FIS-004 | Privée par défaut dans BABA; dérogation ADR pour offre autonome |
| Qualification | MER-009/018; MER-ROI-011; MER-TAX-005; MER-FIS-006 | Mutualiser preuves et contrôles, préserver périmètres |
## Patrimoine à lire avant modification
DATA-MODEL, ADR-001/ROI-001/ROI-002/TAX-001, DA/DCT-FISCAL-INTELLIGENCE, QUOTE-TO-CASH-data-model/state-machine, OpenAPI quote-to-cash, PQC-READY, dossiers qualification. Migrations, sources et tests repérés mais non audités. EDB/SFG/SFD/STG/STD non identifiés dans le différentiel, absence globale non démontrée.
## Limites
MER-FE : le ticket #2 fournit les thèmes collectifs, pas de correspondance individuelle certaine; ne pas inventer. Les résultats CI cités dans les documents historiques ne sont pas revérifiés. Aucun test exécuté. Audit sémantique exhaustif restant, aucune suppression, aucun nouveau PBI, NO_GO.
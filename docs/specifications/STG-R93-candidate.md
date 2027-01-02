# MERCURE — STG R93 candidate
Sources SFD cf0be936f04a7a904ce3cfdc5dec9b9b45cb2cce; DA 3bcb48415ad49cd7935c8c4d896a025d16c8c6ff; DCT 52879df37a504b8ded340672d753db3fa081fcb1. Cible documentaire, aucun nouvel ID.
## Architecture logique
BABA Angular/TypeScript et design system commun, passerelle /api/v1, CITADELLE identité et droits; MERCURE backend privé Node.js 24 LTS modulaire, PostgreSQL isolé. Console historique à intégrer sans duplication; offre autonome uniquement par ADR. Ports/adaptateurs et moteur pur, pas d'accès interbases.
| Module candidat | Responsabilité | Références |
|---|---|---|
| finops | Usage, tarifs, budgets, réservations, rapprochement coûts | MER-010–016 |
| quote-to-cash | Devis, acceptation, avenants, autorisation distincte, événement facturable | SH-005; SH-TEC-04/05 |
| billing | Factures, avoirs, abonnements, numérotation et registre canonique | SH-TEC-14; MER-FE collectif |
| e-billing adapters | Formats, réception, transmission, statuts, reporting, archives | SH-TEC-14; MER-FE collectif |
| value-management | Scénarios, TCO/ROI, historique, recommandations et exports | MER-ROI-001–022; SH-TEC-15 |
| fiscal | Contexte, simulation et comparaison selon règles qualifiées | MER-TAX-001–005; MER-FIS-001–006 |
| platform | Sécurité, intégration, CI, observabilité, qualification | MER-001–009/013/017/018 |
## Interfaces et responsabilités
FINELION primitives financières versionnées; REGULA sources datées, INGENELION règles déclaratives qualifiées; FACTELIA suivi et recouvrement, pas d'émission fiscale concurrente; NOVA consommation, CITADELLE identité, ATLAS/MAESTRO indicateurs et orchestration sans autorisation financière implicite. Plateforme agréée externe via adaptateur interchangeable, aucun fournisseur choisi. OpenAPI Quote-to-Cash existant à enrichir sans rupture silencieuse. Propriété rapprochement mutualisé à arbitrer.
## Monnaie et cohérence
FinOps millionièmes NUMERIC(38,0), facturation unités mineures NUMERIC(18,0); devise et échelle explicites, chaînes décimales en API, conversions bornées et arrondis qualifiés. Réutiliser registre de réservations atomiques; concurrence, idempotence liée au contenu, outbox transactionnelle, audit append-only, états fiscaux/transmission/règlement séparés. Résultat externe inconnu à rapprocher avant rejeu; aucune garantie exactly-once externe.
## Sécurité et exploitation
Tenant issu identité vérifiée, RBAC/ABAC à réconcilier, clés composites, RLS en défense supplémentaire à qualifier; minimisation, secrets séparés, aucun contenu de prompt dans logs. DEV/INT/REC/PPD/PROD isolés; trois clusters initiaux proposés DEV+INT, REC+PPD, PROD indépendant sous ADR; bases, rôles, secrets distincts. Aucun envoi réel en REC, aucun appel payant sans autorisation explicite. CI artefact immuable, promotion et rollback après qualification, observabilité OpenTelemetry proposée; RPO/RTO et SLA à définir.
## Qualification et limites
Tests contrats, calculs différentiels, concurrence, isolation, arrondis, reprise, formats, intégrité, navigateur et non-régression; Éclaireur prépare, Sentinelle indépendante. STD détaillera routes, schémas, états, permissions et transactions. MER-FE non ventilés individuellement; audit code/migrations et règles non exhaustif. Aucun test exécuté; NO_GO; aucune fusion/dépense/déploiement.

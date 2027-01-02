# MERCURE — SFG R93 candidate
Sources EDB df62e7fc3f18046acba97721d1d89abb8d5f0424, backlog b1f2e8180b65734ce7d10e953b2e8b2fa9ec3e56, audit R93 a0cf362. Vue fonctionnelle candidate, aucun nouvel identifiant.
## Acteurs proposés
Gestionnaire facturation, contrôleur FinOps, analyste économique, référent fiscal, administrateur client, auditeur, sponsor habilité. Droits CITADELLE à réconcilier.
## Parcours
| Domaine | Fonction et résultat | Références |
|---|---|---|
| FinOps | Collecter consommation, appliquer tarif daté, rapprocher coûts, surveiller budget, réserver atomiquement, alerter et restituer | MER-010–016 |
| Facturation | Préparer, contrôler et émettre facture/avoir canonique; réception, statuts, e-reporting, archivage via adaptateur agréé proposé | SH-TEC-14; MER-FE-001–015 non ventilés |
| Quote-to-Cash | Devis versionné, acceptation exacte, autorisation sponsor distincte, réservation, qualification, livraison et événement facturable | SH-005; SH-TEC-04/05 |
| Rentabilité | Référentiel investissements, TCO, ROI réel/prévisionnel, productivité séparée, VAN/TRI/payback, scénarios, sensibilité, seuil inverse, comparaison, historique, export, recommandations | MER-ROI-001–022; SH-TEC-15 |
| Fiscalité | Éligibilité, réduction, plafonds, simulation après fiscalité, comparaison et restitution; indéterminé si règle absente | MER-TAX-001–005; MER-FIS-001–006 |
| Administration et intégrations | Console Angular, droits, contrats CITADEL/NOVA, intégration BABA/ATLAS/MAESTRO, audit et qualification | MER-001–009/013/017/018 |
## Règles transverses
FACTELIA possède suivi et recouvrement opérationnel; MERCURE conserve registre canonique et statuts de règlement; propriété du rapprochement mutualisé à arbitrer. FINELION fournit primitives qualifiées, REGULA sources et INGENELION règles. Aucune dépense automatique; acceptation commerciale distincte de l'autorisation sponsor. ROI indéfini si coût nul; TRI ambigu explicite; aucune donnée manquante assimilée à zéro. Simulation Monte-Carlo uniquement avec distributions justifiées et reproductibilité. Refus intertenant, idempotence, provenance, états fiscaux et paiement distincts. Aucun envoi réel en REC.
## Limites
Les 56 références sont couvertes par regroupements, pas par critères atomiques. MER-FE individuel non vérifié; abonnements et avoirs à rapprocher du ticket #2. Contrats, règles fiscales, habilitations, audit sémantique exhaustif et qualification restent ouverts. Aucun test exécuté; NO_GO.

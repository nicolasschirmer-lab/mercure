# MERCURE — STD R93 candidate
Sources STG 48df0dc24e1aaa59a7fba89a79319ca0b668eb86, OpenAPI historique 16b58c6cca13b85531020d97bd8c09eee90d689c, DCT R93 52879df37a504b8ded340672d753db3fa081fcb1. Contrats candidats, aucun nouvel ID canonique.
## Interfaces
Conserver les six opérations historiques /v1/quotes, /v1/quotes/{id}/acceptances, /v1/interventions/{id}/amendments, /v1/interventions/{id}/cost, /billing et /roi (ces deux derniers sous intervention). Préfixe externe BABA /api/v1/mercure à mapper par passerelle, sans rupture silencieuse.
| Route indicative relative au préfixe | Méthode | Références |
|---|---|---|
| /usage-events | POST | MER-010/012 |
| /tariffs | GET/POST | MER-011 |
| /budgets | GET | MER-014/016 |
| /reservations | POST | MER-014; SH-TEC-05 |
| /reservations/{id}/settlement | POST | MER-012/014 |
| /reservations/{id}/release | POST | MER-014 |
| /invoices | GET/POST | SH-TEC-14; MER-FE collectif |
| /invoices/{id}/credit-notes | POST | SH-TEC-14; MER-FE collectif |
| /subscriptions | GET/POST | MER-FE collectif |
| /transmissions/{id} | GET | MER-FE collectif |
| /incoming-invoices | GET | MER-FE collectif |
| /reporting-runs | POST | MER-FE collectif |
| /roi/simulations | POST | MER-ROI-001–022 |
| /fiscal/simulations | POST | MER-TAX/MER-FIS |
Routes non implémentées ni OpenAPI validé. Contrats de callbacks plateforme à définir après choix fournisseur.
## Modèle et transactions
Réutiliser modèles DATA-MODEL et QUOTE-TO-CASH-data-model: tenant/project/tariff/budget/reservation/usage_event/audit_event, commercial_contract/intervention/quote/acceptance/amendment/invoice/credit_note/settlement/outbox/idempotency. Extensions candidates abonnement versionné, ligne facture, événement facturable, transmission, accusé, archive, reporting, scénario et résultat fiscal; audit anti-doublons physique avant migration. Clés composites tenant/id; aucune FK interservice. FinOps NUMERIC(38,0) millionièmes; facturation NUMERIC(18,0) unités mineures; chaînes décimales, devise et échelle explicites. Conversion exacte ou arrondi selon règle versionnée, dépassement rejeté.
Réservation: verrou budget, vérifier autorisation sponsor indépendante et plafond, enregistrer atomiquement; règlement réel supérieur enregistré avec anomalie, pas de masquage. Rejeu même clé et digest => même résultat; digest divergent => 409. Acceptation devis: verrou version courante, horloge serveur, expiration, preuve; aucune autorisation de dépense implicite.
Émission: verrou événement facturable et séquence légale contextualisée; contrôler règle qualifiée, identité, devise, totaux; numéro et document immuable dans transaction avec outbox. Avoir séparé; contraintes cumul selon règle applicable. Pas de numérotation fiscale locale concurrente FACTELIA. Transmission: préparée/à transmettre/transmise/acceptée/rejetée/inconnue (états internes candidats, mapping plateforme à qualifier); statut fiscal et règlement séparés. Résultat inconnu: rapprochement avant rejeu, pas de garantie exactly-once externe. REC adaptateurs fictifs exclusivement.
## Sécurité et erreurs
Tenant dérivé identité vérifiée; permissions candidates usage.write, tariffs.manage, budgets.read, reservations.authorize, invoices.issue, creditnotes.issue, reporting.submit, simulations.run, audit.read; réconciliation CITADELLE, séparation des tâches, refus par défaut. 400 syntaxe, 401 identité, 403 droit, 404 non visible, 409 conflit, 422 métier, 429 quota, 503 dépendance. Audit minimisé, secrets exclus, RLS à qualifier. Règle fiscale absente => indéterminé, FINELION indisponible => aucun calcul réglementaire de substitution.
## Qualification
Tests candidats: concurrence budget/numérotation, rejeu divergent, dépassement réel, devis expiré, absence sponsor, arrondis et bornes, avoir, rejet/reprise plateforme, intégrité archive, isolation, ROI nul/TRI ambigu, règles fiscales datées, export sécurisé. MER-FE individuel non ventilé; contrats, seuils, schémas physiques, rétention, rapprochement mutualisé et audit sémantique exhaustif ouverts. Aucun test exécuté; NO_GO; aucune fusion/dépense/déploiement.

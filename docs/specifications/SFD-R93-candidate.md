# MERCURE — SFD R93 candidate
Sources SFG b9c5bd019430ab093ff30b8ab65192f8fd5969ec; backlog b1f2e8180b65734ce7d10e953b2e8b2fa9ec3e56; audit R93. Cas d'utilisation regroupés, aucun nouvel ID canonique.

| Références | Acteur proposé | Nominal | Exceptions |
|---|---|---|---|
| MER-010/011 | FinOps | Valider événement et sélectionner tarif à date | Tarif absent/ambigu : refus; doublon identique : rejeu |
| MER-012 | FinOps | Rapprocher coût réel et estimation | Écart conservé et signalé; devise incompatible : rejet |
| MER-014; SH-005; SH-TEC-05 | Sponsor/FinOps | Vérifier autorisation et réserver budget atomiquement | Budget insuffisant ou autorisation absente : refus |
| MER-015/016 | FinOps | Calculer seuils et restituer consommation | Données incomplètes : indicateur incomplet; dédupliquer alertes |
| SH-TEC-04 | Facturation | Offrir devis versionné et enregistrer acceptation exacte | Expiré, remplacé ou acteur non habilité : refus |
| SH-TEC-05/14 | Facturation | Après livraison qualifiée vérifier événement contractuel facturable | Garantie : sans frais selon contrat; échec : pas de facture automatique |
| SH-TEC-14; MER-FE collectif | Facturation | Préparer facture, contrôler fiscalité, numéro et unicité, émettre | Règle absente ou doublon divergent : blocage |
| SH-TEC-14; MER-FE collectif | Facturation | Créer avoir lié à facture émise | Montant ou motif invalide : refus; facture initiale immuable |
| SH-TEC-14; MER-FE collectif | Facturation | Calculer période abonnement et usage contractuel | Tarif/version inconnus : suspendre; aucun double comptage |
| SH-TEC-14; MER-FE collectif | Facturation | Transmettre format qualifié et suivre accusés | Rejet : correction selon état; résultat inconnu : vérifier avant rejeu |
| SH-TEC-14; MER-FE collectif | Facturation | Réception, e-reporting, archivage et export selon applicabilité | Source ou intégrité manquante : anomalie; aucun succès fictif |
| MER-ROI-001–004/022 | Analyste | Saisir investissement, flux, gains et rapprocher réel/prévisionnel | Coût nul : ROI indéfini; productivité séparée des économies |
| MER-ROI-005/016 | Analyste | Calculer VAN/TRI/payback et seuil inverse via primitives qualifiées | TRI multiple/absent, seuil impossible : résultat explicite |
| MER-ROI-006/007/013–017 | Analyste | Comparer scénarios à référence, sensibilité et critères | Hypothèses incompatibles : avertir; pas de classement trompeur |
| MER-ROI-018–021 | Analyste | Historiser, exporter, simuler Monte-Carlo et expliquer | Distributions non justifiées : refus probabiliste; preuve/version manquante : non reproductible |
| MER-ROI-008/012; SH-TEC-15 | Analyste | Restituer indicateurs, dérives et satisfaction sourcée | Donnée absente : inconnue; aucune dépense déclenchée |
| MER-TAX-001–004 | Référent fiscal | Évaluer éligibilité et simuler réduction, plafond, report et ROI fiscal | Règle non qualifiée : indéterminé; pas de conseil définitif |
| MER-FIS-001–005 | Référent fiscal | Sélectionner juridiction, date, régime et comparer scénarios | Contexte incomplet ou conflit de règles : blocage |

## Invariants
Tenant et droits vérifiés côté serveur; provenance, date, devise, unité et version explicites. Réservation avant dépense, acceptation commerciale distincte de l'autorisation sponsor. Coût réel supérieur à réservation enregistré et anomalie; bloquer nouvelles réservations selon budget. Facture émise immuable; avoir séparé. Statuts fiscaux, transmission et règlement distincts. FACTELIA recouvrement opérationnel; rapprochement mutualisé à arbitrer. FINELION primitives qualifiées, REGULA sources, INGENELION règles. Aucun envoi réel en REC, aucun fournisseur choisi.
## Traçabilité socle
MER-001–009/013/017/018, MER-ROI-009/010/011, MER-TAX-005, MER-FIS-006 : architecture, interfaces, sécurité, CI, qualification et packaging à détailler STG/STD et plan de qualification. MER-FE-001–015 non ventilés individuellement; aucune attribution inventée. Acteurs, droits, règles fiscales, contrats et critères atomiques à valider; audit sémantique exhaustif restant. Aucun test exécuté; NO_GO; aucune fusion/dépense/déploiement.

# MERCURE — Dossier d’architecture

Référence ARCH-2027-008. Candidat S0, non qualifié.

## Périmètre
Moteur FinOps mutualisé : événements de consommation, tarifs versionnés, budgets, réservations avant appels payants, rapprochement des coûts réels et alertes. Aucun appel externe payant autorisé en S0.

## Architecture cible
Console Angular/TypeScript, API REST Node.js 24 LTS, PostgreSQL central. Moteur métier pur, indépendant des adaptateurs. CITADEL fournit identité et contexte organisationnel vérifié côté serveur. NOVA transmet les consommations ; Maestro orchestre les traitements ; BA Assistant suit le backlog ; Sentinelle qualifie indépendamment.

## Sécurité et cohérence
Isolation par tenant, autorisations serveur, audit append-only, idempotence par tenant et identifiant événement. Montants en unités monétaires entières de précision explicite, devise obligatoire, aucune agrégation interdevise sans conversion explicite. Réservation atomique avant appel payant ; refus par défaut si tarif, budget ou contexte absent. Rapprochement et libération des réservations. Aucun secret ni contenu de prompt dans les journaux.

## Environnements
DEV, INT, REC, PREPROD, PROD : cible mutualisée avec isolation des données, identités et secrets par environnement. Aucun environnement distant provisionné. Promotion d’un artefact immuable après qualification ; aucun déploiement ni dépense autorisés.

## Décisions ouvertes
Contrats CITADEL/NOVA, granularité des tarifs, politique de rétention, benchmark PostgreSQL et modalités de rapprochement fournisseur. Aucun choix de fournisseur payant.

## Socle candidat observé
Angular 22.3.2 / TypeScript 6.0 / Node 24 : ADR-001. CI moteur, console et navigateur positive au run 53082075012. Le run 53082235722 confirme npm ci, audit high et build sur manifestes générés ; archivage et versionnement restent à vérifier. Aucun environnement distant ni isolation tenant effective livrés. Qualification indépendante et promotion restent interdites tant que les critères S0-EXIT-CHECKLIST ne sont pas satisfaits.

## Simulation décisionnelle — ADR-ROI-002
Bibliothèque de modèles versionnés, référence statu quo, scénarios paramétrables et moteur déterministe de flux incrémentaux. Sensibilité, seuil inverse, comparaison multicritère, historique immuable (entrées, hypothèses, version moteur, résultats), exports PDF/Excel. API autonome et console Angular ; isolation tenant, provenance, devise, horizon et audit. Monte-Carlo reproductible et recommandations explicables en S2 sous réserve de données suffisantes. ATLAS et MAESTRO consommateurs en lecture ; aucun engagement financier automatique. Tests Sentinelle : cas de référence, coût nul, seuil impossible, double comptage, isolation, reproductibilité, cohérence exports et refus de dépense. Conception détaillée et implémentation à réaliser.

## Alignement R93 candidat
MERCURE possède émission canonique des factures et avoirs, abonnements, FinOps et orchestration ROI/fiscale. FACTELIA possède suivi commercial et recouvrement opérationnel; FINELION fournit primitives financières qualifiées; REGULA référence les obligations et INGENELION les règles déclaratives. Dans BABA, services privés derrière passerelle autorisée; autonomie commerciale ne signifie pas exposition directe, dérogation par ADR. Cible e-billing raccordée à une plateforme agréée, sans statut de plateforme présumé ni fournisseur choisi. SH-TEC-14 et MER-FE-001–015 à réconcilier sans ajout automatique. Réutiliser registre de réservations; acceptation commerciale distincte de l'autorisation sponsor. Voir AUDIT-R93-candidate.md. Candidat non qualifié.

# Détection de Fraude & Fuite Financière — Assurance Maladie

Projet personnel de **Data Analytics & Audit** réalisé par **Nada Aitlarabi** (2026), visant à transformer une détection passive des alertes en pilotage financier actionnable via **SQL Server Management Studio** et **Power BI Desktop**.

## Objectifs métier
- **Combien avons-nous déjà perdu ?** : Identifier les montants payés malgré une alerte de suspicion ou une anomalie.
- **Combien risquons-nous de perdre ?** : Isoler les dossiers en attente d'audit.
- **Qui et quand ?** : Cibler les prestataires récurrents et suivre l'évolution temporelle des indicateurs.

## Chiffres clés (périmètre analysé)
- **Total des réclamations** : 10 000 (7 053 approuvées)
- **Montant total réclamé** : 5,73M DH (montant moyen : 572,80 DH)
- **Montant approuvé payé** : 3,35M DH
- **Fuite financière totale** : 0,97M DH (dont 0,94M DH payés sur anomalies à auditer)
- **Fraude suspectée payée** : 93K DH (38,57 %) vs **en attente** : 148K DH (61,43 %)
- **Anomalies ambulatoires** : 2 743 dossiers
- **Séjours en cours** : 135,14K DH payés (68,4 %) et 62,44K DH en attente (31,6 %)

## Définitions & règle anti-double comptage
- Les indicateurs de suivi sont structurés dans une vue maître dédiée afin d'éviter tout double comptage entre fraude suspectée, anomalies et séjours en cours.

## Structure du dépôt
- `01_Clean_Update_Provider_Specialty.sql` à `06_VW_Master_Analyse_Fraude.sql` : préparation, règles métier et vues analytiques SQL Server.
- `Analyse Réclamations Santé.pbix` : modèle en étoile, mesures DAX et rapport Power BI.
- `Dashboard_Fraude_Assurance_Santé.pdf` : export visuel du tableau de bord.
- `Rapport d'accompagnement_Fraude_Assurance.pdf` : note méthodologique et synthèse d'audit.
-

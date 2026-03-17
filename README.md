# Analyse des incidents du métro de Montréal – SQL / Oracle

## Aperçu du projet
Ce projet consiste à analyser un jeu de données public sur les incidents du réseau du métro de Montréal.

L’objectif était de reproduire un petit pipeline de données réaliste :
- charger un fichier CSV dans Oracle à l’aide de SQL Loader ;
- créer la structure de table nécessaire ;
- exécuter plusieurs requêtes SQL pour analyser les incidents.

Source du jeu de données : https://donnees.montreal.ca/fr/dataset/incidents-du-reseau-du-metro

---

## Technologies utilisées
- Oracle SQL
- SQL Loader
- CSV
- Git

---

## Pipeline de données
CSV → SQL Loader → Table Oracle → Requêtes SQL

---

## Structure de la base de données
La table `incidents_metro` contient 26 colonnes, dont notamment :

- `numero_incident`
- `type_incident`
- `cause_primaire`
- `cause_secondaire`
- `symptome`
- `ligne`
- `heure_incident`
- `heure_reprise`
- `incident_minutes`
- `annee_civile`
- `mois_calendrier`
- `jour_semaine`

La majorité des colonnes ont été définies en texte, puisque le fichier CSV source ne précise pas clairement les types de données pour plusieurs champs.

---

## Analyse de la qualité des données
Lors de l’analyse du fichier, plusieurs points ont été observés :

- certaines valeurs manquantes sont représentées par `#` ou `0` ;
- les heures sont stockées sous forme de texte ;
- certaines heures dépassent 24, ce qui indique des erreurs ou incohérences de saisie ;
- la durée des incidents est exprimée sous forme textuelle plutôt qu’en valeur numérique standardisée.

Malgré ces limites, le jeu de données demeure exploitable pour des analyses descriptives et des agrégations SQL.

---

## Contenu du projet
- Script SQL de création de la table
- Chargement des données avec SQL Loader
- Requêtes d’analyse (agrégations, filtres, groupements)

---

## Structure du projet
analyse-incidents-metro-montreal
│
├── data/
│   └── incidents_metro.csv
├── sql/
│   └── analysis.sql
└── README.md

---

## Notes
La première ligne du fichier CSV (en-têtes) a été retirée pour permettre l’utilisation avec SQL Loader.

---

## Auteur
Elie Adem
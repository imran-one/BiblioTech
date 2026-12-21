# BiblioTech — Gestion de médiathèque

## Description

BiblioTech est un projet de base de données SQL pour gérer une médiathèque.

Il permet de gérer :
- Les ouvrages et leurs catégories.
- Les adhérents.
- Les emprunts et les retours.
- Les statistiques de la médiathèque.

## Technologies utilisées

- MySQL 8.4
- Docker
- SQL

## Structure du projet

```text
BiblioTech/
├── sql/
│   ├── schema.sql
│   ├── seed.sql
│   └── queries.sql
├── docs/
│   └── journal-tests.md
└── README.md
```

## Installation et lancement

### 1. Démarrer le conteneur Docker

```bash
docker start mysql-db
```

### 2. Créer la structure de la base de données

Depuis le dossier du projet, exécuter :

```powershell
Get-Content .\sql\schema.sql | docker exec -i mysql-db mysql -u root -p123456
```

### 3. Insérer les données de test

```powershell
Get-Content .\sql\seed.sql | docker exec -i mysql-db mysql -u root -p123456 mediatheque
```

### 4. Exécuter les requêtes SQL

```powershell
Get-Content .\sql\queries.sql | docker exec -i mysql-db mysql -u root -p123456 mediatheque
```

## Tests d'intégrité

Les contraintes suivantes ont été testées :

- PRIMARY KEY : empêcher les doublons d'identifiants.
- UNIQUE : empêcher les emails en double.
- CHECK : contrôler les quantités et les dates.
- FOREIGN KEY : protéger les relations entre les tables.

Les résultats sont disponibles dans `docs/journal-tests.md`.

## Auteur

Projet réalisé dans le cadre d'un exercice de conception et de gestion de base de données SQL.
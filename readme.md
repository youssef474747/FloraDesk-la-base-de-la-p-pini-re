# FloraDesk – Base de données de gestion de pépinière

## 1. Présentation du projet

FloraDesk est un projet de conception et de développement d'une base de données relationnelle destinée à la gestion d'une pépinière.

L'objectif est de centraliser et d'organiser les informations concernant les plantes, les catégories, les fournisseurs, les clients et les commandes.

La base de données est conçue avec MySQL afin de garantir la cohérence, l'intégrité et la fiabilité des données.

## 2. Objectifs du projet

Ce projet consiste à :

- Concevoir un modèle conceptuel de données (ERD).
- Identifier les entités, les attributs et les relations.
- Définir les cardinalités entre les entités.
- Transformer le modèle ERD en tables relationnelles.
- Appliquer les principes de normalisation jusqu'à la troisième forme normale (3FN).
- Créer les tables avec leurs clés primaires et étrangères.
- Ajouter les contraintes nécessaires à l'intégrité des données.
- Insérer des données de test.
- Réaliser des requêtes SQL pour exploiter les données.

## 3. Diagramme Entité-Relation (ERD)

Le diagramme ERD représente les entités de la base de données, leurs attributs, leurs relations et leurs cardinalités.

![Diagramme ERD](docs/erd.png)

Fichier source du diagramme : `docs/erd.drawio`

## 4. Modèle relationnel

La base de données est composée de sept tables.

### 4.1 categorie

Contient les catégories de plantes.

| Attribut | Description |
|---|---|
| id | Identifiant de la catégorie (PK) |
| nom | Nom unique de la catégorie |

### 4.2 plante

Contient les informations relatives aux plantes.

| Attribut | Description |
|---|---|
| id | Identifiant de la plante (PK) |
| nom | Nom de la plante |
| prix_vente | Prix de vente |
| stock | Quantité disponible |
| seuil_alerte | Seuil minimum de stock |
| categorie_id | Référence vers la catégorie (FK) |

### 4.3 fournisseur

Contient les informations des fournisseurs.

| Attribut | Description |
|---|---|
| id | Identifiant du fournisseur (PK) |
| nom | Nom du fournisseur |
| ville | Ville du fournisseur |
| telephone | Numéro de téléphone |

### 4.4 fournisseur_plante

Table d'association entre les fournisseurs et les plantes. Elle permet de représenter une relation plusieurs-à-plusieurs et de stocker le prix d'achat.

| Attribut | Description |
|---|---|
| fournisseur_id | Référence vers le fournisseur (PK, FK) |
| plante_id | Référence vers la plante (PK, FK) |
| prix_achat | Prix d'achat proposé |

La clé primaire est composée de `fournisseur_id` et `plante_id`.

### 4.5 client

Contient les informations des clients.

| Attribut | Description |
|---|---|
| id | Identifiant du client (PK) |
| nom | Nom du client |
| ville | Ville du client |
| telephone | Numéro de téléphone |
| email | Adresse e-mail unique |

### 4.6 commande

Contient les informations des commandes passées par les clients.

| Attribut | Description |
|---|---|
| id | Identifiant de la commande (PK) |
| date_commande | Date de la commande |
| statut | État de la commande |
| client_id | Référence vers le client (FK) |

Les statuts autorisés sont :

- en attente
- livrée
- annulée

### 4.7 ligne_commande

Table d'association entre les commandes et les plantes. Elle permet de stocker les détails de chaque plante commandée.

| Attribut | Description |
|---|---|
| commande_id | Référence vers la commande (PK, FK) |
| plante_id | Référence vers la plante (PK, FK) |
| quantite | Quantité commandée |
| prix_unitaire | Prix de vente au moment de la commande |

La clé primaire est composée de `commande_id` et `plante_id`.

## 5. Relations et cardinalités

Les relations entre les tables sont les suivantes :

- Une catégorie peut contenir zéro ou plusieurs plantes. Chaque plante appartient à une seule catégorie.
- Un fournisseur fournit une ou plusieurs plantes.
- Une plante peut être associée à plusieurs fournisseurs.
- Un client peut passer zéro ou plusieurs commandes. Chaque commande appartient à un seul client.
- Une commande contient une ou plusieurs lignes de commande.
- Chaque ligne de commande concerne une seule plante.
- Une plante peut apparaître dans plusieurs lignes de commande.

Les relations plusieurs-à-plusieurs (N:N) sont représentées par les tables d'association :

- `fournisseur_plante`
- `ligne_commande`

## 6. Normalisation

La conception de la base de données suit les principes de normalisation afin de limiter la redondance et d'améliorer la cohérence des données.

### Première forme normale (1FN)

Chaque colonne contient une valeur atomique. Chaque table possède une clé primaire permettant d'identifier chaque enregistrement.

### Deuxième forme normale (2FN)

Chaque attribut non-clé dépend de toute la clé primaire. Les tables d'association utilisent des clés primaires composées lorsque cela est nécessaire.

### Troisième forme normale (3FN)

Les attributs non-clés dépendent uniquement de la clé primaire et ne présentent pas de dépendances transitives.

Les informations concernant les catégories, les fournisseurs et les clients sont séparées dans leurs propres tables.

## 7. Contraintes et règles de gestion

La base de données doit respecter les règles suivantes :

- Le nom d'une catégorie doit être unique.
- L'adresse e-mail d'un client doit être unique.
- Le prix de vente d'une plante doit être strictement supérieur à zéro.
- Le stock d'une plante doit être supérieur ou égal à zéro.
- La quantité commandée doit être supérieure ou égale à un.
- Une commande doit avoir un statut autorisé.
- Chaque plante doit appartenir à une catégorie.
- Chaque commande doit appartenir à un client.
- Une catégorie utilisée par des plantes ne peut pas être supprimée.

Les contraintes SQL utilisées comprennent :

- `PRIMARY KEY`
- `FOREIGN KEY`
- `NOT NULL`
- `UNIQUE`
- `CHECK`
- `AUTO_INCREMENT`

## 8. Requêtes SQL

Le projet comprend des requêtes permettant notamment de :

- Afficher les plantes avec leurs catégories.
- Identifier les plantes dont le stock est critique.
- Compter les plantes par catégorie.
- Calculer la valeur du stock.
- Identifier les plantes et les clients sans commandes.
- Afficher les détails et les totaux des commandes.
- Calculer le chiffre d'affaires par ville.
- Identifier les plantes les plus vendues.
- Trouver le fournisseur le moins cher pour chaque plante.
- Calculer la marge par plante.
- Identifier le meilleur client en termes de dépenses.
- Créer une vue du stock critique.
- Effectuer des opérations INSERT, UPDATE et DELETE.

Les requêtes sont regroupées dans `database/requetes.sql`.

## 9. Technologies utilisées

- MySQL 8.4 : système de gestion de base de données relationnelle.
- Docker : environnement d'exécution des services.
- phpMyAdmin 5.2 : interface de gestion de MySQL.
- SQL : langage de définition, manipulation et interrogation des données.
- Draw.io : création du diagramme ERD.
- Git et GitHub : gestion et partage du projet.

## 10. Installation et utilisation

### Prérequis

- Docker installé et démarré.
- Docker Compose disponible.

### Démarrage de l'environnement

Depuis la racine du projet, exécuter :

```bash
docker compose up -d
```

### Importation de la base de données

Les scripts SQL doivent être exécutés dans l'ordre suivant :

1. `database/schema.sql` : création de la base de données, des tables et des contraintes.
2. `database/data.sql` : insertion des données de test.
3. `database/requetes.sql` : exécution des requêtes SQL.

### Accès aux services

- Base de données : `floradesk`
- Serveur MySQL : `localhost`
- Port MySQL : `3307`
- Interface phpMyAdmin : `http://localhost:8080`

## 11. Structure du projet

```text
FloraDesk-la-base-de-la-p-pini-re/
│
├── database/
│   ├── schema.sql
│   ├── data.sql
│   └── requetes.sql
│
├── docs/
│   ├── erd.png
│   └── erd.drawio
│
├── docker-compose.yml
└── readme.md
```

## 12. Livrables

Le projet comprend les livrables suivants :

- `docs/erd.png` : diagramme Entité-Relation.
- `docs/erd.drawio` : fichier source du diagramme.
- `database/schema.sql` : création du schéma relationnel.
- `database/data.sql` : insertion des données de test.
- `database/requetes.sql` : requêtes SQL commentées.
- `readme.md` : documentation du projet et instructions d'installation.

Le jeu de données doit contenir au minimum :

- 5 catégories.
- 15 plantes.
- 4 fournisseurs.
- 8 clients.
- 10 commandes.

## 13. Auteur

Projet réalisé individuellement dans le cadre du Sprint 4 – FloraDesk.
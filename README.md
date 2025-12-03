# BlogCMS – Base de Données pour un Blog

Ce dépôt contient la conception et l’implémentation d’une base de données relationnelle pour un système de gestion de blog (BlogCMS).

## Contenu du dépôt

- `MCD & MLD BlogCMS.drawio --NT.pdf` 
  Modèle conceptuel de données (MCD) du blog, avec les entités principales :
  - Utilisateurs
  - Articles
  - Catégories
  - Commentaires  

- `blogcms.sql` 
  Script SQL de création de la base de données et des tables, incluant :
  - Clés primaires et étrangères
  - Contraintes d’unicité (username, email)
  - Relations entre utilisateurs, articles, catégories et commentaires

- `resultat.sql`  
  Ensemble de requêtes SQL correspondant aux exercices :
  - Opérations CRUD de base (INSERT, SELECT, UPDATE, DELETE)
  - Filtres, tris, LIMIT, DISTINCT
  - Opérateurs logiques (AND, OR, BETWEEN, IN, LIKE)
  - Fonctions d’agrégation (COUNT, AVG, MAX, MIN, SUM)

## Objectifs pédagogiques

Ce projet permet de :

- Identifier les entités, attributs et relations à partir d’un scénario métier.
- Concevoir un MCD.
- Écrire des scripts SQL avec contraintes et relations appropriées.



## Instructions rapides

1. Exécuter `blogcms.sql` pour créer la base et les tables.
2. Exécuter `resultat.sql` pour tester les requêtes et exercices.
3. Consulter `MCD & MLD BlogCMS.drawio --NT.pdf` pour comprendre la structure globale des données.

Réaliser par : TAJAT Nourelhouda

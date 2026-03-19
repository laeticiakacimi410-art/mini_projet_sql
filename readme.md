# Mini projet SQL - Gestion d'étudiants

## Description
Ce projet présente une base de données simple permettant de gérer des étudiants et leurs
 inscriptions à des cours.

## Structure
- Etudiant : liste des étudiants
- Cours : liste des cours
- Inscription : relation entre étudiants et cours

## Objectifs
- Créer des tables avec des clés primaires et étrangères
- Insérer des données
- Utiliser des requêtes SQL avec jointures


## Comment tester le projet


## Pourquoi SQLite ?

Pour ce mini-projet, nous avons utilisé **SQLite** pour plusieurs raisons :

1. **Simple et léger** : SQLite ne nécessite pas de serveur ni de configuration compliquée.  
2. **Portable** : la base de données est stockée dans un seul fichier (`projet.db`), facile à partager.  
3. **Pratique pour l’apprentissage** : parfait pour tester rapidement les tables, les données et les requêtes 
SQL sans installer MySQL ou PostgreSQL.  
4. **Compatible avec Git** : le fichier `.db` peut être versionné ou recréé facilement à partir des scripts SQL
 (`create.sql` et `insert.sql`).  

 En résumé, SQLite est idéal pour un projet pédagogique : il permet de se concentrer sur **la logique SQL** 
et les **relations entre tables**, sans se compliquer la vie avec un serveur de base de données complet.

Pour vérifier que le projet fonctionne correctement :

1. **Ouvrir le terminal** et aller dans le dossier du projet :

```bash
cd mini-projet-sql

.read create.sql      -- crée les tables
.read insert.sql      -- insère les données
.mode column          -- mode tableau lisible
.headers on           -- afficher les noms de colonnes
.read queries.sql     -- exécuter les requêtes


Pour voir toutes les tables :  

.tables

Pour vérifier les données :

SELECT * FROM Etudiant;
SELECT * FROM Cours;
SELECT * FROM Inscription;

Pour tester les requêtes principales :

SELECT e.nom, c.nom
FROM Etudiant e
JOIN Inscription i ON e.id = i.etudiant_id
JOIN Cours c ON c.id = i.cours_id;

Quitter SQLite :
.exit
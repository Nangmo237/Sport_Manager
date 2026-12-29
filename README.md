# Sport Manager – Propulse ton équipe virtuelle

> Projet Expérientiel Collaboratif – CESI École d’Ingénieurs  
> Module : **INFETPP3**

## Description

**Sport Manager** est une application de gestion d’une équipe de sport collectif.  
L’utilisateur incarne un coach/sélectionneur et gère :

- les **équipes** ;
- les **joueurs** ;
- les **postes** et les **compétences** requises ;
- les **matchs** et les scores ;
- les **performances** des joueurs ;
- les **blessures aléatoires**.

Chaque joueur possède quatre compétences principales évaluées de **0 à 100 %** :

- Vitesse
- Endurance
- Force
- Technique

Ces compétences déterminent les postes auxquels un joueur peut prétendre. Après chaque match, le coach saisit manuellement le score et évalue la performance des joueurs afin de faire évoluer leurs compétences.

## Objectif du projet

Concevoir et développer une application permettant de suivre et gérer efficacement :

- le recrutement et l’évolution des joueurs ;
- la composition de l’équipe ;
- les rencontres ;
- les événements imprévus, notamment les blessures.

## Fonctionnalités principales

### Gestion des équipes
- Création, consultation, modification et suppression d’équipes.
- Association des joueurs à une équipe.

### Gestion des joueurs
- CRUD complet des joueurs.
- Gestion du poste occupé.
- Gestion des compétences : vitesse, endurance, force, technique.
- Évaluation des compétences sur une échelle de 0 à 100 %.

### Gestion des postes
- Définition des postes disponibles.
- Définition des compétences nécessaires pour chaque poste.
- Vérification de l’adéquation entre un joueur et un poste.

### Gestion des matchs
- Organisation des rencontres.
- Saisie manuelle du score.
- Évaluation manuelle de la performance des joueurs après match.
- Évolution des compétences des joueurs.
- Gestion des blessures aléatoires : un joueur blessé peut être absent pour les **trois prochains matchs**.

### Données et base de données
- Modèle Conceptuel de Données cohérent avec la version livrée.
- Requêtes SQL fonctionnelles.
- Jeu de données cohérent pour tester l’application.
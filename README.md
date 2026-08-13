# Gestion d’une Mobile Money (Mvola Style) - JSP Java

Ce projet est une application web réalisée en JSP/Java pour la gestion des transactions de mobile money.

## Fonctionnalités
- CRUD complet pour les Clients, Frais (Envoi/Retrait), Envois et Retraits.
- Recherche de clients par nom (LIKE).
- Recherche d'opérations par date.
- Calcul automatique des frais et mise à jour des soldes.
- Génération de relevés d'opérations mensuels en PDF.
- Notifications par Email lors des envois d'argent.
- Calcul de la recette totale de l'opérateur.

## Prérequis
1. **JDK 17** ou supérieur.
2. **PostgreSQL** installé localement.
3. **Apache Tomcat 9** ou supérieur.
4. **IntelliJ IDEA Community** (ou tout autre IDE).

## Déplacement/Déploiement vers Tomcat
1. Compiler le projet en utilisant Maven : `mvn clean package`.
2. Récupérer le fichier `.war` généré dans le dossier `target/`.
3. Copier ce fichier dans le dossier `webapps` de l'installation Tomcat.
4. Démarrez Tomcat (`bin/startup.bat` ou `bin/startup.sh`).
5. Accédez à l'application via `http://localhost:8080/le_nom_de_war`.

## Structure du Code
- `com.mobilemoney.model` : Classes Java représentant les tables.
- `com.mobilemoney.dao` : Gestion des accès à la base de données.
- `com.mobilemoney.controller` : Servlets gérant les requêtes HTTP.
- `com.mobilemoney.util` : Utilitaires (DB, Email, PDF).
- `webapp/` : Pages JSP et ressources statiques (Tailwind CSS utilisé pour le design).

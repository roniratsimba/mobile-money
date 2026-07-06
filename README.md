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

## Configuration de la Base de Données
1. Lancez `pgAdmin` ou `psql`.
2. Exécutez le script contenu dans `JavaApp/sql/schema.sql`.
   - Utilisateur : `postgres`
   - Mot de passe : `roni123`
   - Base de données : `mobile_money`

## Configuration du Projet
### Envoi d'Email
La configuration de l'email se trouve dans `src/main/java/com/mobilemoney/util/EmailUtil.java` :
- Email : `roniraz.mr@gmail.com`
- Mot de passe : `ddfhigerwsppmfot` (Mot de passe d'application)

### Exportation PDF
Le projet utilise la bibliothèque `iText` ou `OpenPDF`. Les JARs nécessaires doivent être inclus dans le dossier `WEB-INF/lib` ou gérés via Maven (`pom.xml`).

## Déplacement/Déploiement vers Tomcat (Manuel)
Comme IntelliJ Community ne gère pas directement Tomcat :
1. Compilez le projet en utilisant Maven : `mvn clean package`.
2. Récupérez le fichier `.war` généré dans le dossier `target/`.
3. Copiez ce fichier dans le dossier `webapps` de votre installation Tomcat.
4. Démarrez Tomcat (`bin/startup.bat` ou `bin/startup.sh`).
5. Accédez à l'application via `http://localhost:8080/votre-nom-de-war`.

## Structure du Code
- `com.mobilemoney.model` : Classes Java représentant les tables.
- `com.mobilemoney.dao` : Gestion des accès à la base de données.
- `com.mobilemoney.controller` : Servlets gérant les requêtes HTTP.
- `com.mobilemoney.util` : Utilitaires (DB, Email, PDF).
- `webapp/` : Pages JSP et ressources statiques (Tailwind CSS utilisé pour le design).

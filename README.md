# Gestion des Salles - Application de Réservation

**Membres du binôme :** 
- HOUNSINOU Isac
- ALOHOUTADE Harry

---

## 📋 Description du Projet

Application web de gestion de réservation de salles construite avec **Spring Boot 3.2.0**. Cette application permet la gestion complète des salles, utilisateurs et réservations avec un système d'authentification par rôles (ADMIN/CLIENT).

### Fonctionnalités principales :
- ✅ Authentication utilisateur avec BCrypt et Spring Security
- ✅ Contrôle d'accès basé sur les rôles (ROLE_ADMIN, ROLE_CLIENT)
- ✅ CRUD complet pour Salles, Utilisateurs et Réservations
- ✅ Validation métier : prévention des chevauchements de réservations
- ✅ Interface web responsive avec JSP et Bootstrap-like CSS
- ✅ Base de données MySQL avec ORM Hibernate

---

## 🛠️ Prérequis

Avant de lancer le projet, veuillez installer les éléments suivants :

### 1. **Java Development Kit (JDK)**
- **Version requise :** JDK 17 ou supérieur (testé avec Java 23.0.1)
- **Télécharger :** https://www.oracle.com/java/technologies/downloads/
- **Vérification :**
  ```powershell
  java -version
  ```

### 2. **Maven**
- **Version requise :** Maven 3.8.1 ou supérieur
- **Télécharger :** https://maven.apache.org/download.cgi
- **Installation :** Ajouter le répertoire `bin` de Maven au PATH système
- **Vérification :**
  ```powershell
  mvn -v
  ```

### 3. **MySQL Server**
- **Version requise :** MySQL 8.0 ou supérieur
- **Télécharger :** https://dev.mysql.com/downloads/mysql/ ou utiliser **Laragon**
- **Important :** MySQL doit être en cours d'exécution (le service must be active)
- ⚠️ **Pas besoin de pré-créer la base de données** → Elle sera créée automatiquement au démarrage !
- **Vérification :**
  ```powershell
  mysql -u root -p
  SHOW DATABASES;
  ```

### 4. **Git (optionnel)**
- Pour cloner/gérer le dépôt
- **Télécharger :** https://git-scm.com/

---

## 📦 Configuration de la Base de Données

### ✨ Création et Population Automatiques
**Avantage majeur :** Pas besoin d'exporter ou d'importer la base de données !

À chaque démarrage de l'application :
1. **La base de données `gestion_salles` est créée automatiquement** (si elle n'existe pas)
2. **Les tables sont générées automatiquement** par Hibernate
3. **Les données de base sont insérées automatiquement** par le composant `DataLoader` :
   - ✅ **3 Utilisateurs pré-créés** (1 ADMIN + 2 CLIENT)
   - ✅ **3 Salles pré-créées** (A, B, C avec capacités différentes)
   - ✅ **2 Réservations d'exemple** pour tester

### 📋 Données Initiales Fournies Automatiquement

**Utilisateurs :**
| Nom | Email | Rôle | Mot de passe |
|---|---|---|---|
| Jean Dupont | jean.dupont@example.com | ADMIN | `adminpass` |
| Marie Martin | marie.martin@example.com | CLIENT | `clientpass` |
| Pierre Bernard | pierre.bernard@example.com | CLIENT | `clientpass` |

**Salles :**
| Nom | Capacité | Localisation | Disponibile |
|---|---|---|---|
| Salle A | 10 | Étage 2 | ✅ |
| Salle B | 20 | Étage 2 | ✅ |
| Salle C | 5 | Étage 1 | ❌ |

**Réservations d'exemple :**
- Salle A : Demain 9h-10h30 (Jean Dupont)
- Salle B : Après-demain 14h-15h (Marie Martin)

### 🚀 Implications pour les Binômes

Chaque membre du binôme peut :
1. **Cloner le projet** uniquement (pas besoin de BD pré-existante)
2. **Exécuter `mvn spring-boot:run`**
3. **Avoir immédiatement** une base de données fonctionnelle avec données de test

Aucun dump SQL ou export/import nécessaire ! 🎉

### Configuration Manual (optionnel, pour déboguer)
Si vous voulez créer manuellement la base :
```sql
CREATE DATABASE IF NOT EXISTS gestion_salles CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Vérifier la connectivité :
```powershell
mysql -u root -p
SELECT * FROM information_schema.SCHEMATA WHERE SCHEMA_NAME = 'gestion_salles';
```

---

## 🚀 Instructions de Lancement

### Étape 1 : Cloner ou ouvrir le projet
```powershell
cd c:\Users\HOUSINOU\eclipse-workspace\gestion-salles
```

### Étape 2 : Adapter la Configuration MySQL
**Fichier à modifier :** `src/main/resources/application.properties`

Éditer les lignes suivantes avec vos identifiants MySQL :
```properties
spring.datasource.username=root              # ← Adapter si nécessaire
spring.datasource.password=                  # ← Adapter si vous avez un mot de passe
spring.datasource.url=jdbc:mysql://localhost:3306/gestion_salles  # ← Adapter si port différent
```

### Étape 3 : Nettoyer et compiler le projet
```powershell
mvn clean compile
```

### Étape 4 : Lancer l'application
```powershell
mvn -DskipTests spring-boot:run
```

**Sortie attendue :**
```
HikariPool-1 - Added connection com.mysql.cj.jdbc.ConnectionImpl
Tomcat started on port 8080 (http) with context path ''
Started GestionSallesApplication in X.XXX seconds
```

### Étape 5 : Accéder à l'application
Ouvrir votre navigateur et aller à :
```
http://localhost:8080
```

🎉 **La base de données et les données initiales sont créées automatiquement !**

---

## 🔐 Identifiants de Connexion par Défaut

L'application crée automatiquement deux utilisateurs au démarrage :

### Administrateur
```
Email : jean.dupont@example.com
Mot de passe : adminpass
Rôle : ADMIN
```
**Accès :** Gestion des salles, utilisateurs, et réservations

### Client
```
Email : marie.martin@example.com
Mot de passe : clientpass
Rôle : CLIENT
```
**Accès :** Créer et gérer ses propres réservations

---

## 📋 Routes Protégées par Rôle

### Routes ADMIN uniquement
- `GET /salles` - Lister les salles
- `GET /salles/formulaire` - Créer une salle
- `POST /salles/save` - Sauvegarder une salle
- `GET /salles/{id}/edit` - Éditer une salle
- `POST /salles/{id}/update` - Modifier une salle
- `POST /salles/{id}/delete` - Supprimer une salle
- `GET /utilisateurs` - Lister les utilisateurs
- `GET /utilisateurs/formulaire` - Créer un utilisateur
- `POST /utilisateurs/save` - Sauvegarder un utilisateur
- `GET /utilisateurs/{id}/edit` - Éditer un utilisateur
- `POST /utilisateurs/{id}/update` - Modifier un utilisateur
- `POST /utilisateurs/{id}/delete` - Supprimer un utilisateur

### Routes CLIENT (ou ADMIN)
- `GET /reservations` - Lister les réservations
- `GET /reservations/formulaire` - Créer une réservation
- `POST /reservations/save` - Sauvegarder une réservation (avec validation)
- `GET /reservations/{id}/edit` - Éditer une réservation
- `POST /reservations/{id}/update` - Modifier une réservation (avec validation)
- `POST /reservations/{id}/delete` - Supprimer une réservation

### Routes Publiques
- `GET /` - Page d'accueil
- `GET /signup` - Formulaire d'inscription
- `POST /signup/save` - Créer un compte CLIENT
- `GET /login` - Page de connexion

---

## 🛠️ Troubleshooting

### ❌ Erreur : "Port 8080 already in use"
```powershell
# Tuer le processus utilisant le port 8080
Get-NetTcpConnection -LocalPort 8080 | Select-Object -ExpandProperty OwningProcess | foreach {Stop-Process -Id $_ -Force}
```

### ❌ Erreur : "Unable to connect to MySQL"
1. Vérifier que MySQL est démarré
2. Vérifier les identifiants dans `application.properties`
3. Vérifier que la base `gestion_salles` existe

### ❌ Erreur : "password cannot be null"
- Redémarrer l'application (DataLoader encode les mots de passe automatiquement)

### ❌ Erreur : "Validation passed for overlapping reservations"
- C'est normal si vous créez deux réservations qui se chevauchent : le système reject l'action avec un message d'erreur

---

## 📁 Structure du Projet

```
gestion-salles/
├── src/
│   ├── main/
│   │   ├── java/com/reservation/
│   │   │   ├── controller/
│   │   │   │   ├── HomeController.java
│   │   │   │   ├── SalleController.java
│   │   │   │   ├── ReservationController.java
│   │   │   │   ├── UtilisateurController.java
│   │   │   │   └── RegistrationController.java
│   │   │   ├── model/
│   │   │   │   ├── Salle.java
│   │   │   │   ├── Reservation.java
│   │   │   │   └── Utilisateur.java
│   │   │   ├── repository/
│   │   │   │   ├── SalleRepository.java
│   │   │   │   ├── ReservationRepository.java
│   │   │   │   └── UtilisateurRepository.java
│   │   │   ├── service/
│   │   │   │   └── CustomUserDetailsService.java
│   │   │   ├── config/
│   │   │   │   └── SecurityConfig.java
│   │   │   ├── component/
│   │   │   │   └── DataLoader.java
│   │   │   └── GestionSallesApplication.java
│   │   ├── resources/
│   │   │   ├── application.properties
│   │   │   └── css/app.css
│   │   └── webapp/
│   │       └── WEB-INF/jsp/
│   │           ├── index.jsp
│   │           ├── salles.jsp
│   │           ├── formulaire-salle.jsp
│   │           ├── reservations.jsp
│   │           ├── formulaire-reservation.jsp
│   │           ├── utilisateurs.jsp
│   │           ├── formulaire-utilisateur.jsp
│   │           └── signup.jsp
├── pom.xml
└── README.md
```

---

## 📦 Dépendances Clés

| Dépendance | Version | Usage |
|---|---|---|
| Spring Boot | 3.2.0 | Framework web |
| Spring Security | 6.2.0 | Authentification & autorisation |
| Spring Data JPA | 3.2.0 | ORM Hibernate |
| MySQL Connector | 8.0.33 | Driver MySQL |
| Lombok | 1.18.30 | Annotations Java |
| JSP | 4.0 | Templating |
| Tomcat | 10.1.16 | Servlet container |

---

## 🔄 Flux d'Utilisation

### Pour un Administrateur
1. Se connecter avec `jean.dupont@example.com` / `adminpass`
2. Gérer les salles (Ajouter, Modifier, Supprimer)
3. Gérer les utilisateurs (Ajouter, Modifier, Supprimer)
4. Consulter les réservations

### Pour un Client
1. Se connecter avec `marie.martin@example.com` / `clientpass` (ou s'inscrire)
2. Créer une nouvelle réservation (salle + date + horaires)
3. Le système valide automatiquement qu'il n'y a pas de chevauchement
4. Consulter, modifier ou annuler ses réservations

---

## 🔍 Validation Métier

### Prévention des Chevauchements de Réservations
- **Logique :** Une même salle ne peut pas avoir deux réservations qui se chevauchent sur la même date
- **Exemple :** 
  - ❌ Rejet : Salle A réservée 9h-11h, tentative 10h-12h = ERREUR
  - ✅ Accepté : Salle A réservée 9h-11h, tentative 11h-13h = OK
- **Message d'erreur :** "Cette salle est déjà réservée à cette date et heure."

---

## 📝 Fichier de Configuration

**Fichier :** `src/main/resources/application.properties`

### Configuration par Défaut
```properties
spring.application.name=gestion-salles
spring.datasource.url=jdbc:mysql://localhost:3306/gestion_salles
spring.datasource.username=root
spring.datasource.password=
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=false
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect

server.port=8080
```

### ⚙️ Adapter avec Vos Identifiants MySQL

Chaque membre du binôme doit adapter les lignes de connexion selon sa configuration MySQL locale :

**Si vous utilisez Laragon (configuration par défaut) :**
```properties
spring.datasource.username=root
spring.datasource.password=
```

**Si vous avez un mot de passe MySQL :**
```properties
spring.datasource.username=root
spring.datasource.password=votre_mot_de_passe_ici
```

**Si vous utilisez un autre utilisateur :**
```properties
spring.datasource.username=votre_utilisateur
spring.datasource.password=votre_mot_de_passe
```

**Si MySQL est sur un port différent :**
```properties
spring.datasource.url=jdbc:mysql://localhost:3307/gestion_salles
```

### 📌 Exemple de Configuration Complète Personnalisée
```properties
spring.application.name=gestion-salles
spring.datasource.url=jdbc:mysql://localhost:3306/gestion_salles
spring.datasource.username=root
spring.datasource.password=mon_mot_de_passe_123
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=false
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect

server.port=8080
```

### ✅ Vérification de la Configuration
Après modification du fichier `application.properties`, lancer l'application :
```powershell
mvn -DskipTests spring-boot:run
```

**Messages de succès :**
- `HikariPool-1 - Added connection` → Connexion MySQL OK ✅
- `Tomcat started on port 8080` → Application vérifiée ✅
- `Hibernate: select count(*) from utilisateur` → Données créées ✅

---

## 🧪 Tests Manuels Recommandés

1. **Création de Salle**
   - Ouvrir http://localhost:8080/salles
   - Cliquer "Ajouter une salle"
   - Remplir le formulaire → Vérifier redirection vers liste

2. **Création de Réservation Valide**
   - Ouvrir http://localhost:8080/reservations/formulaire
   - Sélectionner salle, utilisateur, date et horaires
   - Soumettre → Vérifier ajout à la liste

3. **Création de Réservation en Conflit**
   - Créer première réservation (9h-11h)
   - Tenter de créer deuxième réservation chevauchante (10h-12h)
   - Vérifier message d'erreur : "Cette salle est déjà réservée..."

---

## 📞 Support

Pour toute question ou problème :
- Vérifier les logs de la console
- Consulter les fichiers `application.properties`
- Vérifier la base de données MySQL
- Redémarrer l'application en cas de doute

---

## 📄 Licence

Projet académique - 2026

**Dernière mise à jour :** 15 février 2026

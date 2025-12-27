# TP PHP : Découverte des cookies

## Panier d'achat persistant sans connexion

## 🐳 Installation avec Docker (Recommandé)

### Prérequis

- Docker et Docker Compose installés sur votre machine

### Démarrage rapide

1. **Lancer l'application avec Docker Compose :**

   ```bash
   docker-compose up -d
   ```

2. **Vérifier que les conteneurs sont en cours d'exécution :**

   ```bash
   docker-compose ps
   ```

3. **Accéder à l'application :**

   - Ouvrir votre navigateur à l'adresse : `http://localhost:8888`
   - La base de données est automatiquement initialisée avec les produits

4. **Arrêter l'application :**

   ```bash
   docker-compose down
   ```

5. **Arrêter et supprimer les volumes (réinitialiser la base de données) :**
   ```bash
   docker-compose down -v
   ```

### Configuration Docker

- **Port web :** `8888` (modifiable dans `docker-compose.yml`)
- **Port MySQL :** `3306` (modifiable dans `docker-compose.yml`)
- **Base de données :** `tp_cookies`
- **Utilisateur MySQL :** `root` / Mot de passe : `rootpassword`

Les variables d'environnement sont définies dans `docker-compose.yml` et utilisées automatiquement par `db.php`.

### Commandes Docker utiles

- **Voir les logs :**

  ```bash
  docker-compose logs -f
  ```

- **Voir les logs d'un service spécifique :**

  ```bash
  docker-compose logs -f web
  docker-compose logs -f db
  ```

- **Rebuild l'image après modification du Dockerfile :**

  ```bash
  docker-compose up -d --build
  ```

- **Accéder au shell du conteneur web :**

  ```bash
  docker-compose exec web bash
  ```

- **Accéder à MySQL :**

  ```bash
  docker-compose exec db mysql -u root -prootpassword tp_cookies
  ```

- **Redémarrer les services :**
  ```bash
  docker-compose restart
  ```

## 📦 Installation manuelle (sans Docker)

1. **Créer la base de données MySQL :**

   - Créer une base de données (ex: `tp_cookies`)
   - Exécuter le script `database.sql` pour créer la table `produits` et insérer les données

2. **Configurer la connexion :**

   - Modifier le fichier `db.php` avec vos identifiants MySQL :
     - Nom de la base de données
     - Nom d'utilisateur (par défaut: `root`)
     - Mot de passe (par défaut: vide)

3. **Lancer le serveur PHP :**

   ```bash
   php -S localhost:8000
   ```

4. **Accéder à l'application :**
   - Ouvrir votre navigateur à l'adresse : `http://localhost:8888` (ou `http://localhost:8000` si vous utilisez l'installation manuelle)

### Fichiers du projet

- `db.php` - Connexion à la base de données (compatible Docker)
- `index.php` - Page d'accueil avec liste des produits
- `ajouter.php` - Ajouter un produit au panier (cookie)
- `panier.php` - Afficher le contenu du panier
- `supprimer.php` - Supprimer un article du panier
- `vider.php` - Vider le panier ou démo expiration
- `database.sql` - Script SQL pour créer la base de données
- `Dockerfile` - Configuration Docker pour PHP/Apache
- `docker-compose.yml` - Configuration Docker Compose (PHP + MySQL)
- `.dockerignore` - Fichiers à ignorer lors du build Docker

### Fonctionnalités

- ✅ Ajout de produits au panier
- ✅ Persistance du panier via cookies (30 jours)
- ✅ Suppression d'articles individuels
- ✅ Vidage complet du panier
- ✅ Démonstration d'expiration de cookie (30 secondes)
- ✅ Affichage du cookie brut pour débogage

### Objectifs pédagogiques

- Comprendre le fonctionnement des cookies PHP
- Utiliser `setcookie()` pour créer/modifier/supprimer des cookies
- Utiliser `serialize()` et `unserialize()` pour stocker des tableaux
- Découvrir les paramètres importants (expiration, HttpOnly, durée de vie)

# Configuration Docker pour Laravel

## Prérequis
- Docker installé
- Docker Compose installé

## Étapes de déploiement

### 1. Préparation de l'environnement

```bash
# Copier le fichier .env.docker vers .env
cp .env.docker .env

# Générer une clé d'application (optionnel, sera généré automatiquement)
docker-compose run --rm app php artisan key:generate
```

### 2. Construction et démarrage des conteneurs

```bash
# Construire les images Docker
docker-compose build

# Démarrer les services
docker-compose up -d
```

### 3. Initialisation de la base de données

```bash
# Exécuter les migrations
docker-compose exec app php artisan migrate

# (Optionnel) Remplir la base de données avec des données de test
docker-compose exec app php artisan db:seed
```

### 4. Vérification

- Application Laravel: http://localhost
- PhpMyAdmin: http://localhost:8080
  - Utilisateur: laravel_user
  - Mot de passe: laravel_password

## Commandes utiles

```bash
# Voir les logs
docker-compose logs -f app

# Accéder au shell du conteneur
docker-compose exec app bash

# Exécuter des commandes Artisan
docker-compose exec app php artisan tinker

# Arrêter les services
docker-compose down

# Arrêter et supprimer les volumes
docker-compose down -v

# Reconstruire les images
docker-compose build --no-cache
```

## Configuration personnalisée

Modifiez le fichier `.env` pour adapter:
- `DB_DATABASE`: Nom de la base de données
- `DB_USERNAME`: Utilisateur MySQL
- `DB_PASSWORD`: Mot de passe MySQL
- `APP_URL`: URL de l'application

## Troubleshooting

### Les migrations ne s'exécutent pas
```bash
docker-compose exec app php artisan migrate --force
```

### Permissions sur les fichiers
```bash
docker-compose exec app chown -R www-data:www-data /var/www/html/storage
docker-compose exec app chmod -R 775 /var/www/html/storage
```

### Vider le cache
```bash
docker-compose exec app php artisan cache:clear
docker-compose exec app php artisan config:clear
```

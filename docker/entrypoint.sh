#!/bin/bash

# Attendre que la base de données soit prête
echo "Attente de la base de données..."
while ! nc -z db 3306; do
  sleep 1
done
echo "Base de données prête!"

# Générer la clé d'application si elle n'existe pas
if [ -z "$APP_KEY" ]; then
  php artisan key:generate
fi

# Exécuter les migrations
php artisan migrate --force

# Démarrer Apache
apache2-foreground

# 🧪 Guide Complet de Test du Pipeline CI/CD

## 📋 Table des matières

1. [Test local du CI](#test-local-du-ci)
2. [Test sur GitHub](#test-sur-github)
3. [Test du CD (Docker)](#test-du-cd-docker)
4. [Test du déploiement](#test-du-déploiement)
5. [Debugging](#debugging)

---

## Test local du CI

### Prérequis

```bash
# Vérifier PHP 8.3+
php --version

# Vérifier Composer
composer --version

# Vérifier MySQL (optionnel, pour tests avec DB)
mysql --version
```

### Étape 1 : Installer les dépendances

```bash
composer install
```

### Étape 2 : Préparer l'environnement

```bash
# Copier le fichier .env
cp .env.example .env

# Générer la clé APP_KEY
php artisan key:generate
```

### Étape 3 : Lancer le linting

```bash
# Vérifier le linting (sans corriger)
./vendor/bin/pint --test

# Corriger automatiquement les erreurs
./vendor/bin/pint
```

### Étape 4 : Lancer les tests

```bash
# Tests simples
php artisan test

# Tests avec couverture
php artisan test --coverage

# Tests spécifiques
php artisan test tests/Unit/ExampleTest.php

# Tests avec output détaillé
php artisan test --verbose
```

### Étape 5 : Utiliser le script automatisé

```bash
# Rendre le script exécutable
chmod +x scripts/test-ci-locally.sh

# Lancer le test complet
./scripts/test-ci-locally.sh
```

**Résultat attendu :**
```
✅ Linting OK
✅ Tests OK
✅ Couverture générée
✅ Tous les tests du CI sont passés!
```

---

## Test sur GitHub

### Prérequis

- Compte GitHub avec le repo pushé
- Accès à l'onglet "Actions"

### Étape 1 : Créer une branche de test

```bash
git checkout -b feature/test-pipeline
```

### Étape 2 : Faire un changement

```bash
# Modifier un fichier
echo "# Test Pipeline" >> README.md

# Commit
git add .
git commit -m "test: trigger CI workflow"
```

### Étape 3 : Pousser et créer une PR

```bash
# Pousser la branche
git push origin feature/test-pipeline

# Créer une Pull Request sur GitHub
# → Allez sur GitHub et cliquez "Compare & pull request"
```

### Étape 4 : Vérifier le workflow

1. Allez sur **GitHub → Actions**
2. Vous devriez voir le workflow **"CI - Tests & Code Quality"** en cours
3. Attendez la fin (3-5 minutes)
4. Vérifiez le résultat :
   - ✅ Tous les jobs doivent être verts
   - ✅ La PR affiche "All checks passed"

### Étape 5 : Vérifier les détails

Cliquez sur le workflow pour voir :
- ✅ Setup PHP
- ✅ Cache Composer
- ✅ Install dependencies
- ✅ Run PHP Linting
- ✅ Run Tests
- ✅ Upload coverage

---

## Test du CD (Docker)

### Prérequis

- Docker installé
- Docker Hub account (optionnel)
- GitHub Container Registry (automatique)

### Étape 1 : Configurer les secrets GitHub (optionnel)

Pour publier sur Docker Hub :

1. Allez sur **Settings → Secrets and variables → Actions**
2. Cliquez **"New repository secret"**
3. Ajoutez :
   - `DOCKER_USERNAME` : votre username Docker Hub
   - `DOCKER_PASSWORD` : votre token Docker Hub

### Étape 2 : Créer un tag de version

```bash
# Créer un tag
git tag v1.0.0

# Pousser le tag
git push origin v1.0.0
```

### Étape 3 : Vérifier le workflow CD

1. Allez sur **GitHub → Actions**
2. Vous devriez voir **"CD - Build & Deploy Docker Image"** en cours
3. Attendez la fin (5-10 minutes)
4. Vérifiez les étapes :
   - ✅ Set up Docker Buildx
   - ✅ Log in to registries
   - ✅ Build and push Docker image
   - ✅ Create Release

### Étape 4 : Vérifier l'image Docker

```bash
# Vérifier sur GitHub Container Registry
docker pull ghcr.io/votre-username/laravel-app:v1.0.0

# Vérifier sur Docker Hub (si configuré)
docker pull votre-username/laravel-app:v1.0.0

# Lancer le conteneur
docker run -it ghcr.io/votre-username/laravel-app:v1.0.0 php artisan --version
```

### Étape 5 : Vérifier la release GitHub

1. Allez sur **GitHub → Releases**
2. Vous devriez voir une nouvelle release `v1.0.0`
3. Elle contient les informations de déploiement

---

## Test du déploiement

### Déploiement local avec Docker Compose

#### Étape 1 : Préparer l'environnement

```bash
# Copier le fichier .env
cp .env.example .env

# Générer la clé APP_KEY
php artisan key:generate
```

#### Étape 2 : Lancer le déploiement

```bash
# Rendre le script exécutable
chmod +x scripts/deploy.sh

# Lancer le déploiement
./scripts/deploy.sh
```

**Résultat attendu :**
```
🚀 Démarrage du déploiement...
📦 Construction de l'image Docker...
🔄 Arrêt des conteneurs existants...
🚀 Démarrage des conteneurs...
⏳ Attente du démarrage de la base de données...
🗄️  Exécution des migrations...
🧹 Nettoyage du cache...
📝 Génération de la documentation Swagger...
✅ Déploiement terminé avec succès!
```

#### Étape 3 : Vérifier l'application

```bash
# Vérifier que l'app répond
curl http://localhost

# Vérifier les logs
docker-compose logs -f app

# Vérifier les services
docker-compose ps

# Accéder à PhpMyAdmin
# → http://localhost:8080
# → User: laravel_user
# → Password: laravel_password
```

#### Étape 4 : Tester les commandes

```bash
# Accéder au shell
docker-compose exec app bash

# Lancer les tests
docker-compose exec app php artisan test

# Vérifier le linting
docker-compose exec app ./vendor/bin/pint --test

# Exécuter une commande Artisan
docker-compose exec app php artisan tinker
```

### Déploiement sur serveur (optionnel)

#### Prérequis

- Serveur avec Docker et Docker Compose
- Accès SSH configuré
- Clé SSH générée

#### Étape 1 : Configurer les secrets GitHub

1. Allez sur **Settings → Secrets and variables → Actions**
2. Ajoutez :
   - `DEPLOY_HOST` : IP ou domaine du serveur
   - `DEPLOY_USER` : utilisateur SSH
   - `DEPLOY_KEY` : contenu de la clé privée SSH
   - `DEPLOY_PATH` : chemin du projet sur le serveur
   - `APP_URL` : URL de l'application

#### Étape 2 : Préparer le serveur

```bash
# Sur le serveur
mkdir -p /var/www/laravel-app
cd /var/www/laravel-app

# Cloner le repo
git clone https://github.com/votre-username/laravel-app.git .

# Copier .env
cp .env.example .env

# Générer la clé
php artisan key:generate
```

#### Étape 3 : Déclencher le déploiement

```bash
# Pousser sur main
git push origin main

# Le workflow "Deploy to Server" se déclenche automatiquement
```

#### Étape 4 : Vérifier le déploiement

```bash
# Sur le serveur
docker-compose ps
docker-compose logs -f app

# Vérifier l'application
curl https://votre-domaine.com
```

---

## Debugging

### Les tests échouent localement

```bash
# Vérifier les dépendances
composer install

# Vérifier la configuration
php artisan config:clear

# Vérifier la base de données
php artisan migrate:fresh

# Lancer les tests avec output détaillé
php artisan test --verbose
```

### Le workflow CI échoue sur GitHub

1. Allez sur **Actions → Workflow → Run**
2. Cliquez sur le job qui a échoué
3. Consultez les logs détaillés
4. Cherchez l'erreur spécifique

**Erreurs courantes :**

```
❌ "PHP version not found"
→ Vérifier que PHP 8.3 est disponible

❌ "Composer install failed"
→ Vérifier composer.lock et composer.json

❌ "Tests failed"
→ Lancer les tests localement pour reproduire

❌ "Linting failed"
→ Lancer ./vendor/bin/pint pour corriger
```

### Le workflow CD ne publie pas l'image

```bash
# Vérifier les secrets GitHub
# Settings → Secrets and variables → Actions

# Vérifier les permissions du token
# Settings → Developer settings → Personal access tokens

# Vérifier les logs du workflow
# Actions → CD workflow → Run
```

### Le déploiement échoue

```bash
# Vérifier la connexion SSH
ssh -i deploy_key user@server "docker --version"

# Vérifier les permissions
ssh user@server "ls -la /chemin/vers/app"

# Vérifier Docker sur le serveur
ssh user@server "docker-compose ps"

# Vérifier les logs du déploiement
ssh user@server "docker-compose logs app"
```

### Voir les logs en temps réel

```bash
# Logs de l'app
docker-compose logs -f app

# Logs de la base de données
docker-compose logs -f db

# Logs de tous les services
docker-compose logs -f

# Logs d'un service spécifique avec limite
docker-compose logs --tail=50 app
```

### Accéder au shell du conteneur

```bash
# Bash
docker-compose exec app bash

# PHP CLI
docker-compose exec app php -v

# Artisan
docker-compose exec app php artisan tinker
```

---

## ✅ Checklist de test complet

- [ ] Tests locaux passent : `./scripts/test-ci-locally.sh`
- [ ] Linting OK : `./vendor/bin/pint --test`
- [ ] Workflow CI passe sur GitHub
- [ ] Workflow CD publie l'image Docker
- [ ] Image Docker disponible sur ghcr.io
- [ ] Déploiement local fonctionne : `./scripts/deploy.sh`
- [ ] Application accessible : `http://localhost`
- [ ] PhpMyAdmin accessible : `http://localhost:8080`
- [ ] Tests passent dans le conteneur
- [ ] Migrations s'exécutent correctement
- [ ] Cache se vide correctement

---

## 📚 Ressources utiles

- [GitHub Actions Docs](https://docs.github.com/en/actions)
- [Docker Docs](https://docs.docker.com/)
- [Laravel Testing](https://laravel.com/docs/testing)
- [Laravel Pint](https://laravel.com/docs/pint)
- [Docker Compose](https://docs.docker.com/compose/)

---

## 🆘 Support

Si vous rencontrez des problèmes :

1. Consultez les logs : `docker-compose logs -f app`
2. Vérifiez les secrets GitHub
3. Testez localement d'abord
4. Consultez les ressources ci-dessus

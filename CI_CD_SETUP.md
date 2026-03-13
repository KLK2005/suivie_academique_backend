# Configuration du Pipeline CI/CD

## 📋 Vue d'ensemble

Ce projet dispose d'un pipeline CI/CD complet avec :
- **CI (Continuous Integration)** : Tests automatisés, linting, vérification de code
- **CD (Continuous Deployment)** : Build Docker, publication sur registres, déploiement serveur

## 🔧 Configuration requise

### 1. GitHub Secrets (pour CD/Déploiement)

Allez dans **Settings > Secrets and variables > Actions** et ajoutez :

#### Pour Docker Hub (optionnel)
```
DOCKER_USERNAME    = votre_username_docker_hub
DOCKER_PASSWORD    = votre_token_docker_hub
```

#### Pour déploiement serveur (optionnel)
```
DEPLOY_HOST        = adresse_ip_ou_domaine_serveur
DEPLOY_USER        = utilisateur_ssh
DEPLOY_KEY         = clé_privée_ssh (contenu du fichier id_rsa)
DEPLOY_PORT        = 22 (optionnel)
DEPLOY_PATH        = /chemin/vers/app
APP_URL            = https://votre-domaine.com
```

### 2. Fichier .env.example

Assurez-vous que `.env.example` existe avec les variables de base :

```bash
cp .env .env.example
# Puis éditez .env.example pour supprimer les valeurs sensibles
```

## 🚀 Workflows disponibles

### 1. CI Workflow (`.github/workflows/ci.yml`)

**Déclenché par :** Push ou Pull Request sur `main` ou `develop`

**Actions :**
- ✅ Installation des dépendances PHP
- ✅ Linting du code (Laravel Pint)
- ✅ Exécution des tests
- ✅ Génération de rapports de couverture
- ✅ Upload sur Codecov

**Durée :** ~3-5 minutes

### 2. CD Workflow (`.github/workflows/cd.yml`)

**Déclenché par :** Push sur `main` ou création de tag `v*`

**Actions :**
- 🐳 Build de l'image Docker
- 📤 Publication sur GitHub Container Registry (ghcr.io)
- 📤 Publication sur Docker Hub (si configuré)
- 📦 Création de release GitHub

**Durée :** ~5-10 minutes

### 3. Deploy Workflow (`.github/workflows/deploy.yml`)

**Déclenché par :** Push sur `main` ou après succès du CD workflow

**Actions :**
- 🚀 Déploiement via SSH
- 🔄 Pull du code et image Docker
- 🗄️ Exécution des migrations
- 🧹 Nettoyage du cache

**Durée :** ~2-5 minutes

## 🧪 Comment tester le pipeline

### Test 1 : Vérifier le CI localement

```bash
# Installer les dépendances
composer install

# Lancer le linting
./vendor/bin/pint --test

# Lancer les tests
php artisan test

# Avec couverture
php artisan test --coverage
```

### Test 2 : Simuler le CI avec Docker

```bash
# Construire l'image
docker-compose build

# Lancer les tests dans le conteneur
docker-compose exec app php artisan test

# Vérifier le linting
docker-compose exec app ./vendor/bin/pint --test
```

### Test 3 : Déclencher le CI sur GitHub

```bash
# Créer une branche de test
git checkout -b feature/test-ci

# Faire un changement
echo "# Test" >> README.md

# Commit et push
git add .
git commit -m "test: trigger CI workflow"
git push origin feature/test-ci

# Créer une Pull Request sur GitHub
# → Le workflow CI se déclenche automatiquement
# → Vérifiez l'onglet "Actions" sur GitHub
```

### Test 4 : Déclencher le CD (Build Docker)

```bash
# Créer un tag de version
git tag v1.0.0

# Pousser le tag
git push origin v1.0.0

# → Le workflow CD se déclenche
# → Vérifiez l'onglet "Actions" sur GitHub
# → L'image Docker est publiée sur ghcr.io
```

### Test 5 : Déploiement local

```bash
# Rendre le script exécutable
chmod +x scripts/deploy.sh

# Lancer le déploiement
./scripts/deploy.sh

# Vérifier que tout fonctionne
curl http://localhost
docker-compose logs -f app
```

### Test 6 : Vérifier les images Docker

```bash
# Lister les images locales
docker images | grep laravel

# Lancer un conteneur de test
docker run -it ghcr.io/votre-username/laravel-app:latest php artisan --version

# Vérifier les logs
docker-compose logs app
```

## 📊 Monitoring et Debugging

### Voir les logs des workflows

1. Allez sur GitHub → **Actions**
2. Cliquez sur le workflow qui vous intéresse
3. Cliquez sur le run
4. Consultez les logs détaillés

### Déboguer localement

```bash
# Voir les logs en temps réel
docker-compose logs -f app

# Accéder au shell du conteneur
docker-compose exec app bash

# Exécuter une commande spécifique
docker-compose exec app php artisan tinker

# Vérifier l'état des services
docker-compose ps
```

### Vérifier la couverture de tests

```bash
# Générer un rapport HTML
php artisan test --coverage --coverage-html=coverage

# Ouvrir le rapport
open coverage/index.html  # macOS
xdg-open coverage/index.html  # Linux
start coverage/index.html  # Windows
```

## 🔐 Sécurité

### Bonnes pratiques

1. **Ne jamais commiter les secrets** : Utilisez GitHub Secrets
2. **Clé SSH** : Générez une clé dédiée pour le déploiement
3. **Permissions** : Limitez les accès SSH au strict nécessaire
4. **Tokens** : Utilisez des tokens avec permissions minimales

### Générer une clé SSH pour le déploiement

```bash
# Sur votre machine locale
ssh-keygen -t ed25519 -f deploy_key -N ""

# Copier la clé publique sur le serveur
ssh-copy-id -i deploy_key.pub user@server

# Ajouter la clé privée dans GitHub Secrets (DEPLOY_KEY)
cat deploy_key
```

## 📈 Améliorations futures

- [ ] Ajouter SonarQube pour l'analyse statique
- [ ] Ajouter des tests de performance
- [ ] Ajouter des notifications Slack/Discord
- [ ] Ajouter un rollback automatique en cas d'erreur
- [ ] Ajouter des tests de sécurité (OWASP)
- [ ] Ajouter la validation des commits (Commitlint)

## 🆘 Troubleshooting

### Le workflow CI échoue

```bash
# Vérifier les dépendances localement
composer install
php artisan test

# Vérifier le fichier .env.example
cat .env.example
```

### Le workflow CD ne publie pas l'image

```bash
# Vérifier les secrets GitHub
# Settings > Secrets and variables > Actions

# Vérifier les permissions du token
# Settings > Developer settings > Personal access tokens
```

### Le déploiement échoue

```bash
# Vérifier la connexion SSH
ssh -i deploy_key user@server

# Vérifier les permissions du répertoire
ssh user@server "ls -la /chemin/vers/app"

# Vérifier Docker sur le serveur
ssh user@server "docker --version"
```

## 📚 Ressources

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Docker Documentation](https://docs.docker.com/)
- [Laravel Testing](https://laravel.com/docs/testing)
- [Laravel Pint](https://laravel.com/docs/pint)

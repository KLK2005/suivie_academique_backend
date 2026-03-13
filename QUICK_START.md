# ⚡ Quick Start - Pipeline CI/CD

## 🚀 En 5 minutes

### 1. Préparer l'environnement local

```bash
# Installer les dépendances
composer install

# Copier .env
cp .env.example .env

# Générer la clé
php artisan key:generate
```

### 2. Tester localement

```bash
# Rendre le script exécutable
chmod +x scripts/test-ci-locally.sh

# Lancer le test
./scripts/test-ci-locally.sh
```

**Résultat attendu :**
```
✅ Linting OK
✅ Tests OK
✅ Couverture générée
✅ Tous les tests du CI sont passés!
```

### 3. Pousser sur GitHub

```bash
# Créer une branche
git checkout -b feature/test

# Faire un changement
echo "# Test" >> README.md

# Commit et push
git add .
git commit -m "test: trigger CI"
git push origin feature/test
```

### 4. Vérifier le workflow

1. Allez sur **GitHub → Actions**
2. Vous devriez voir **"CI - Tests & Code Quality"** en cours
3. Attendez ~5 minutes
4. Vérifiez que tout est ✅

### 5. Créer une Pull Request

1. Allez sur GitHub
2. Cliquez **"Compare & pull request"**
3. Attendez que le CI passe
4. Merge sur `main`

---

## 🐳 Déployer localement

```bash
# Rendre le script exécutable
chmod +x scripts/deploy.sh

# Lancer le déploiement
./scripts/deploy.sh
```

**Accès :**
- Application : http://localhost
- PhpMyAdmin : http://localhost:8080
- Logs : `docker-compose logs -f app`

---

## 📦 Publier une version (optionnel)

```bash
# Créer un tag
git tag v1.0.0

# Pousser le tag
git push origin v1.0.0

# Vérifier sur GitHub → Actions
# Le workflow "CD - Build & Deploy Docker Image" se déclenche
```

---

## 🔧 Commandes utiles

### Tests
```bash
php artisan test                    # Lancer les tests
php artisan test --coverage         # Avec couverture
php artisan test --verbose          # Avec détails
```

### Linting
```bash
./vendor/bin/pint --test            # Vérifier
./vendor/bin/pint                   # Corriger automatiquement
```

### Docker
```bash
docker-compose up -d                # Démarrer
docker-compose down                 # Arrêter
docker-compose logs -f app          # Voir les logs
docker-compose exec app bash        # Accéder au shell
```

### Artisan
```bash
php artisan migrate                 # Migrations
php artisan cache:clear             # Vider le cache
php artisan tinker                  # Shell interactif
```

---

## 📋 Checklist

- [ ] `composer install` ✅
- [ ] `cp .env.example .env` ✅
- [ ] `php artisan key:generate` ✅
- [ ] `./scripts/test-ci-locally.sh` ✅
- [ ] Push sur GitHub ✅
- [ ] Vérifier Actions ✅
- [ ] `./scripts/deploy.sh` ✅
- [ ] Accéder à http://localhost ✅

---

## 🆘 Problèmes courants

### Les tests échouent
```bash
composer install
php artisan migrate:fresh
php artisan test --verbose
```

### Linting échoue
```bash
./vendor/bin/pint
```

### Docker ne démarre pas
```bash
docker-compose down -v
docker-compose build --no-cache
./scripts/deploy.sh
```

### Voir les logs
```bash
docker-compose logs -f app
```

---

## 📚 Documentation complète

- **CI_CD_SETUP.md** : Configuration détaillée
- **TESTING_GUIDE.md** : Guide de test complet
- **PIPELINE_SUMMARY.md** : Vue d'ensemble
- **DOCKER_SETUP.md** : Configuration Docker

---

**C'est tout ! Votre pipeline CI/CD est prêt ! 🎉**

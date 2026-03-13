# 📜 Scripts d'automatisation

Ce dossier contient les scripts pour automatiser le déploiement et les tests.

## 🚀 Scripts disponibles

### 1. Déploiement local

#### Linux/macOS
```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh
```

#### Windows (PowerShell)
```powershell
.\scripts\deploy.ps1
```

**Qu'il fait :**
- Construit l'image Docker
- Démarre les conteneurs
- Exécute les migrations
- Nettoie le cache
- Génère la documentation Swagger

**Durée :** ~5 minutes

**Accès après :**
- Application : http://localhost
- PhpMyAdmin : http://localhost:8080

---

### 2. Test du CI localement

#### Linux/macOS
```bash
chmod +x scripts/test-ci-locally.sh
./scripts/test-ci-locally.sh
```

#### Windows (PowerShell)
```powershell
.\scripts\test-ci-locally.ps1
```

**Qu'il fait :**
- Installe les dépendances
- Lance le linting (Pint)
- Exécute les tests
- Génère la couverture

**Durée :** ~3-5 minutes

**Résultat attendu :**
```
✅ Linting OK
✅ Tests OK
✅ Couverture générée
✅ Tous les tests du CI sont passés!
```

---

## 🔧 Commandes manuelles

### Tests
```bash
php artisan test                    # Lancer les tests
php artisan test --coverage         # Avec couverture
php artisan test --verbose          # Avec détails
php artisan test tests/Unit         # Tests spécifiques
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
docker-compose ps                   # État des services
```

### Artisan
```bash
php artisan migrate                 # Migrations
php artisan migrate:fresh           # Reset DB
php artisan cache:clear             # Vider le cache
php artisan config:clear            # Vider config
php artisan tinker                  # Shell interactif
```

---

## 📋 Checklist avant de pousser

```bash
# 1. Installer les dépendances
composer install

# 2. Copier .env
cp .env.example .env

# 3. Générer la clé
php artisan key:generate

# 4. Lancer le test complet
./scripts/test-ci-locally.sh

# 5. Si tout est ✅, pousser
git push origin feature/branch
```

---

## 🆘 Troubleshooting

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

### Accéder au shell
```bash
docker-compose exec app bash
```

---

## 📚 Documentation

- **CI_CD_SETUP.md** : Configuration détaillée
- **TESTING_GUIDE.md** : Guide de test complet
- **QUICK_START.md** : Démarrage rapide
- **PIPELINE_ARCHITECTURE.md** : Architecture du pipeline

---

**Scripts prêts à l'emploi ! 🚀**

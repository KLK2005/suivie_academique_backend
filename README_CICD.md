# 🚀 Pipeline CI/CD - Laravel

Bienvenue ! Ce projet dispose d'un **pipeline CI/CD professionnel** complètement configuré.

## ⚡ Démarrage en 5 minutes

### 1. Préparer l'environnement
```bash
composer install
cp .env.example .env
php artisan key:generate
```

### 2. Tester localement
```bash
# Linux/macOS
./scripts/test-ci-locally.sh

# Windows (PowerShell)
.\scripts\test-ci-locally.ps1
```

### 3. Pousser sur GitHub
```bash
git add .
git commit -m "feat: add CI/CD pipeline"
git push origin main
```

### 4. Vérifier les workflows
Allez sur **GitHub → Actions** et attendez ~5 minutes

### 5. Déployer localement
```bash
# Linux/macOS
./scripts/deploy.sh

# Windows (PowerShell)
.\scripts\deploy.ps1
```

**Accès :**
- Application : http://localhost
- PhpMyAdmin : http://localhost:8080

---

## 📊 Workflows disponibles

### ✅ CI - Tests & Code Quality
- **Déclenché par** : Push ou PR
- **Actions** : Linting, Tests, Couverture
- **Durée** : 3-5 minutes

### ✅ Lint - Code Quality Check
- **Déclenché par** : Push ou PR
- **Actions** : Linting, Audit sécurité
- **Durée** : 2 minutes

### ✅ CD - Build & Deploy Docker Image
- **Déclenché par** : Push sur main ou tag v*
- **Actions** : Build Docker, Publication
- **Durée** : 5-10 minutes

### ⚠️ Deploy to Server (Optionnel)
- **Déclenché par** : Push sur main
- **Actions** : Déploiement SSH
- **Durée** : 2-5 minutes

---

## 📁 Structure créée

```
.github/workflows/
├── ci.yml              # Tests et linting
├── cd.yml              # Build et publication Docker
├── deploy.yml          # Déploiement serveur
└── lint.yml            # Vérification code quality

scripts/
├── deploy.sh           # Déploiement local (Linux/macOS)
├── deploy.ps1          # Déploiement local (Windows)
├── test-ci-locally.sh  # Test CI (Linux/macOS)
├── test-ci-locally.ps1 # Test CI (Windows)
└── README.md           # Documentation

Documentation/
├── QUICK_START.md              # Démarrage rapide
├── CI_CD_SETUP.md              # Configuration
├── TESTING_GUIDE.md            # Guide de test
├── PIPELINE_SUMMARY.md         # Résumé
├── PIPELINE_ARCHITECTURE.md    # Architecture
├── WINDOWS_QUICK_COMMANDS.md   # Commandes Windows
└── INSTALLATION_COMPLETE.md    # Installation complète
```

---

## 🎯 Objectifs atteints

### ✅ CI (Continuous Integration)
- Vérifier le code à chaque push/PR
- Compiler le projet
- Lancer les tests
- Produire un artefact (couverture)

### ✅ CD (Continuous Deployment)
- Construire une image Docker
- La publier (ghcr.io + Docker Hub optionnel)
- Déployer (serveur via SSH, optionnel)

---

## 🔧 Configuration optionnelle

### Pour publier sur Docker Hub
1. GitHub → Settings → Secrets and variables → Actions
2. Ajouter :
   - `DOCKER_USERNAME`
   - `DOCKER_PASSWORD`

### Pour déployer sur serveur
1. GitHub → Settings → Secrets and variables → Actions
2. Ajouter :
   - `DEPLOY_HOST`
   - `DEPLOY_USER`
   - `DEPLOY_KEY`
   - `DEPLOY_PATH`
   - `APP_URL`

---

## 📚 Documentation

| Document | Description |
|----------|-------------|
| **QUICK_START.md** | Démarrage en 5 minutes |
| **CI_CD_SETUP.md** | Configuration détaillée |
| **TESTING_GUIDE.md** | Guide de test complet |
| **PIPELINE_SUMMARY.md** | Résumé du pipeline |
| **PIPELINE_ARCHITECTURE.md** | Architecture visuelle |
| **WINDOWS_QUICK_COMMANDS.md** | Commandes Windows |
| **INSTALLATION_COMPLETE.md** | Installation complète |

---

## 🧪 Commandes utiles

### Tests
```bash
php artisan test                    # Lancer les tests
php artisan test --coverage         # Avec couverture
./vendor/bin/pint --test            # Vérifier linting
./vendor/bin/pint                   # Corriger linting
```

### Docker
```bash
docker-compose up -d                # Démarrer
docker-compose down                 # Arrêter
docker-compose logs -f app          # Voir les logs
docker-compose exec app bash        # Accéder au shell
```

### Scripts
```bash
./scripts/test-ci-locally.sh        # Test CI local
./scripts/deploy.sh                 # Déploiement local
```

---

## ✅ Checklist

- [ ] `composer install` ✅
- [ ] `cp .env.example .env` ✅
- [ ] `php artisan key:generate` ✅
- [ ] `./scripts/test-ci-locally.sh` ✅
- [ ] Push sur GitHub ✅
- [ ] Vérifier Actions ✅
- [ ] `./scripts/deploy.sh` ✅
- [ ] Accéder à http://localhost ✅

---

## 🆘 Besoin d'aide ?

### Test local
```bash
./scripts/test-ci-locally.sh
```

### Déploiement local
```bash
./scripts/deploy.sh
```

### Voir les logs
```bash
docker-compose logs -f app
```

### Consulter la documentation
Voir les fichiers `.md` listés ci-dessus

---

## 🎉 Prochaines étapes

1. Lire **QUICK_START.md**
2. Tester localement : `./scripts/test-ci-locally.sh`
3. Pousser sur GitHub
4. Vérifier les workflows
5. Configurer les secrets (optionnel)
6. Déployer : `./scripts/deploy.sh`

---

**Votre pipeline CI/CD est prêt ! 🚀**

Commencez par **QUICK_START.md** pour les prochaines étapes.

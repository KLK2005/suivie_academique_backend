# 🪟 Commandes rapides pour Windows

## ⚡ Démarrage rapide (5 minutes)

### 1. Préparer l'environnement

```powershell
# Installer les dépendances
composer install

# Copier .env
Copy-Item .env.example .env

# Générer la clé
php artisan key:generate
```

### 2. Tester localement

```powershell
# Lancer le test complet
.\scripts\test-ci-locally.ps1
```

### 3. Pousser sur GitHub

```powershell
# Commit et push
git add .
git commit -m "feat: add CI/CD pipeline"
git push origin main
```

### 4. Déployer localement

```powershell
# Lancer le déploiement
.\scripts\deploy.ps1
```

---

## 🧪 Commandes de test

### Tests
```powershell
php artisan test                    # Lancer les tests
php artisan test --coverage         # Avec couverture
php artisan test --verbose          # Avec détails
php artisan test tests/Unit         # Tests spécifiques
```

### Linting
```powershell
.\vendor\bin\pint --test            # Vérifier
.\vendor\bin\pint                   # Corriger automatiquement
```

---

## 🐳 Commandes Docker

### Démarrage/Arrêt
```powershell
docker-compose up -d                # Démarrer
docker-compose down                 # Arrêter
docker-compose down -v              # Arrêter et supprimer volumes
```

### Logs et monitoring
```powershell
docker-compose logs -f app          # Voir les logs en temps réel
docker-compose logs --tail=50 app   # Dernières 50 lignes
docker-compose ps                   # État des services
```

### Accès au shell
```powershell
docker-compose exec app bash        # Bash
docker-compose exec app cmd         # CMD
docker-compose exec app powershell  # PowerShell
```

### Commandes Artisan dans Docker
```powershell
docker-compose exec app php artisan migrate
docker-compose exec app php artisan cache:clear
docker-compose exec app php artisan tinker
docker-compose exec app php artisan test
```

---

## 🔧 Commandes Artisan

### Base de données
```powershell
php artisan migrate                 # Exécuter les migrations
php artisan migrate:fresh           # Reset DB
php artisan migrate:rollback        # Annuler dernière migration
php artisan db:seed                 # Remplir la DB
```

### Cache et config
```powershell
php artisan cache:clear             # Vider le cache
php artisan config:clear            # Vider la config
php artisan view:clear              # Vider les vues
php artisan route:clear             # Vider les routes
```

### Utilitaires
```powershell
php artisan tinker                  # Shell interactif
php artisan key:generate            # Générer APP_KEY
php artisan storage:link            # Créer lien storage
php artisan serve                   # Serveur de développement
```

---

## 📦 Commandes Composer

### Installation
```powershell
composer install                    # Installer les dépendances
composer update                     # Mettre à jour
composer require package/name       # Ajouter un package
composer require --dev package/name # Ajouter en dev
```

### Maintenance
```powershell
composer dump-autoload              # Regénérer autoload
composer audit                      # Vérifier vulnérabilités
composer validate                   # Valider composer.json
```

---

## 🔍 Commandes Git

### Branches
```powershell
git checkout -b feature/xyz         # Créer une branche
git checkout main                   # Changer de branche
git branch -a                       # Lister les branches
git branch -d feature/xyz           # Supprimer une branche
```

### Commits
```powershell
git add .                           # Ajouter tous les fichiers
git commit -m "message"             # Commit
git push origin feature/xyz         # Pousser
git pull origin main                # Récupérer
```

### Tags
```powershell
git tag v1.0.0                      # Créer un tag
git push origin v1.0.0              # Pousser le tag
git tag -l                          # Lister les tags
git tag -d v1.0.0                   # Supprimer un tag
```

---

## 🆘 Troubleshooting

### Les tests échouent
```powershell
composer install
php artisan migrate:fresh
php artisan test --verbose
```

### Linting échoue
```powershell
.\vendor\bin\pint
```

### Docker ne démarre pas
```powershell
docker-compose down -v
docker-compose build --no-cache
.\scripts\deploy.ps1
```

### Permissions refusées
```powershell
# Exécuter PowerShell en tant qu'administrateur
# Puis relancer le script
```

### Port déjà utilisé
```powershell
# Vérifier quel processus utilise le port
netstat -ano | findstr :80
netstat -ano | findstr :3306

# Arrêter le processus
taskkill /PID <PID> /F
```

---

## 📊 Vérification rapide

### Vérifier l'installation
```powershell
php --version
composer --version
docker --version
docker-compose --version
git --version
```

### Vérifier l'application
```powershell
# Vérifier que l'app répond
curl http://localhost

# Vérifier les services
docker-compose ps

# Vérifier les logs
docker-compose logs app
```

---

## 📁 Navigation rapide

### Fichiers importants
```powershell
# Ouvrir les fichiers de configuration
notepad .env
notepad .env.example
notepad composer.json
notepad docker-compose.yml
```

### Dossiers importants
```powershell
# Naviguer vers les dossiers
cd app                              # Code de l'app
cd tests                            # Tests
cd database                         # Migrations
cd storage                          # Fichiers générés
cd .github/workflows                # Workflows CI/CD
```

---

## 🚀 Workflow complet

```powershell
# 1. Préparer
composer install
Copy-Item .env.example .env
php artisan key:generate

# 2. Tester
.\scripts\test-ci-locally.ps1

# 3. Développer
# ... modifier le code ...

# 4. Commit
git add .
git commit -m "feat: nouvelle fonctionnalité"

# 5. Pousser
git push origin feature/xyz

# 6. Créer PR sur GitHub

# 7. Merge sur main

# 8. Déployer
.\scripts\deploy.ps1

# 9. Vérifier
curl http://localhost
docker-compose logs -f app
```

---

## 💡 Astuces

### Alias PowerShell
```powershell
# Ajouter à votre profil PowerShell
# $PROFILE

function test-ci { .\scripts\test-ci-locally.ps1 }
function deploy { .\scripts\deploy.ps1 }
function logs { docker-compose logs -f app }
function shell { docker-compose exec app bash }
```

### Raccourcis utiles
```powershell
# Copier rapidement
Copy-Item source destination

# Créer un dossier
New-Item -ItemType Directory -Path folder

# Lister les fichiers
Get-ChildItem

# Chercher un fichier
Get-ChildItem -Recurse -Filter "*.php"
```

---

## 📚 Documentation

- **QUICK_START.md** : Démarrage rapide
- **TESTING_GUIDE.md** : Guide de test
- **CI_CD_SETUP.md** : Configuration
- **scripts/README.md** : Documentation des scripts

---

**Vous êtes prêt ! 🚀**

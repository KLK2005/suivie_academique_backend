# 📖 Référence des commandes

## ⚡ Commandes essentielles

### Démarrage
```bash
composer install                    # Installer les dépendances
cp .env.example .env                # Copier .env
php artisan key:generate            # Générer la clé
```

### Tests
```bash
php artisan test                    # Lancer les tests
./vendor/bin/pint --test            # Vérifier linting
./vendor/bin/pint                   # Corriger linting
```

### Scripts
```bash
./scripts/test-ci-locally.sh        # Test CI local
./scripts/deploy.sh                 # Déploiement local
```

---

## 🐳 Commandes Docker

### Démarrage/Arrêt
```bash
docker-compose up -d                # Démarrer
docker-compose down                 # Arrêter
docker-compose down -v              # Arrêter et supprimer volumes
docker-compose restart              # Redémarrer
```

### Logs
```bash
docker-compose logs -f app          # Logs en temps réel
docker-compose logs --tail=50 app   # Dernières 50 lignes
docker-compose logs db              # Logs de la DB
```

### Accès
```bash
docker-compose exec app bash        # Bash
docker-compose exec app php -v      # Version PHP
docker-compose exec app php artisan # Artisan
```

### Build
```bash
docker-compose build                # Construire
docker-compose build --no-cache     # Construire sans cache
docker-compose pull                 # Récupérer les images
```

---

## 🧪 Commandes de test

### Tests
```bash
php artisan test                    # Tous les tests
php artisan test --coverage         # Avec couverture
php artisan test --verbose          # Avec détails
php artisan test tests/Unit         # Tests spécifiques
php artisan test --filter=TestName  # Filtre
```

### Linting
```bash
./vendor/bin/pint --test            # Vérifier
./vendor/bin/pint                   # Corriger
./vendor/bin/pint app               # Dossier spécifique
```

### Sécurité
```bash
composer audit                      # Vérifier vulnérabilités
composer audit --locked             # Vérifier lock file
```

---

## 🗄️ Commandes Artisan

### Base de données
```bash
php artisan migrate                 # Exécuter migrations
php artisan migrate:fresh           # Reset DB
php artisan migrate:rollback        # Annuler dernière
php artisan migrate:refresh         # Refresh
php artisan db:seed                 # Remplir la DB
```

### Cache
```bash
php artisan cache:clear             # Vider le cache
php artisan config:clear            # Vider la config
php artisan view:clear              # Vider les vues
php artisan route:clear             # Vider les routes
php artisan optimize:clear          # Vider tout
```

### Utilitaires
```bash
php artisan tinker                  # Shell interactif
php artisan key:generate            # Générer APP_KEY
php artisan storage:link            # Lien storage
php artisan serve                   # Serveur dev
php artisan list                    # Lister les commandes
```

### Swagger
```bash
php artisan l5-swagger:generate     # Générer docs
php artisan l5-swagger:publish      # Publier assets
```

---

## 📦 Commandes Composer

### Installation
```bash
composer install                    # Installer
composer update                     # Mettre à jour
composer require package/name       # Ajouter
composer require --dev package/name # Ajouter en dev
composer remove package/name        # Supprimer
```

### Maintenance
```bash
composer dump-autoload              # Regénérer autoload
composer validate                   # Valider
composer audit                      # Vérifier vulnérabilités
composer show                       # Lister les packages
composer outdated                   # Packages obsolètes
```

---

## 🔄 Commandes Git

### Branches
```bash
git checkout -b feature/xyz         # Créer une branche
git checkout main                   # Changer de branche
git branch -a                       # Lister les branches
git branch -d feature/xyz           # Supprimer une branche
git branch -m old new               # Renommer une branche
```

### Commits
```bash
git add .                           # Ajouter tous les fichiers
git add file.txt                    # Ajouter un fichier
git commit -m "message"             # Commit
git commit --amend                  # Modifier dernier commit
git push origin feature/xyz         # Pousser
git pull origin main                # Récupérer
```

### Tags
```bash
git tag v1.0.0                      # Créer un tag
git push origin v1.0.0              # Pousser le tag
git tag -l                          # Lister les tags
git tag -d v1.0.0                   # Supprimer un tag
git show v1.0.0                     # Voir un tag
```

### Historique
```bash
git log                             # Voir l'historique
git log --oneline                   # Format court
git log --graph --all               # Graphique
git diff                            # Voir les changements
git status                          # État du repo
```

---

## 🔍 Commandes de debugging

### Logs
```bash
docker-compose logs -f app          # Logs en temps réel
docker-compose logs --tail=100 app  # Dernières 100 lignes
tail -f storage/logs/laravel.log    # Logs Laravel
```

### Vérification
```bash
docker-compose ps                   # État des services
docker ps                           # Tous les conteneurs
docker images                       # Toutes les images
netstat -ano | findstr :80          # Port 80 (Windows)
lsof -i :80                         # Port 80 (Linux/macOS)
```

### Accès
```bash
docker-compose exec app bash        # Shell
docker-compose exec app php artisan tinker  # Tinker
docker-compose exec db mysql -u root -p    # MySQL
```

---

## 🚀 Workflows GitHub

### Déclencher manuellement
```bash
# Push sur main
git push origin main

# Créer un tag
git tag v1.0.0
git push origin v1.0.0

# Créer une PR
# (via GitHub UI)
```

### Vérifier les workflows
```
GitHub → Actions → Workflow → Run
```

---

## 📊 Commandes de monitoring

### Docker
```bash
docker-compose ps                   # État des services
docker-compose stats                # Utilisation ressources
docker logs -f container_name       # Logs en temps réel
```

### Système
```bash
df -h                               # Espace disque
free -h                             # Mémoire
top                                 # Processus
```

---

## 🔐 Commandes de sécurité

### Audit
```bash
composer audit                      # Vérifier vulnérabilités
composer audit --locked             # Vérifier lock file
```

### Clés SSH
```bash
ssh-keygen -t ed25519 -f deploy_key # Générer clé
ssh-copy-id -i deploy_key.pub user@server  # Copier clé
ssh -i deploy_key user@server       # Tester connexion
```

---

## 📝 Commandes npm (Frontend)

### Installation
```bash
npm install                         # Installer
npm install package-name            # Ajouter un package
npm install --save-dev package-name # Ajouter en dev
```

### Build
```bash
npm run build                       # Build production
npm run dev                         # Dev avec watch
```

---

## 🎯 Workflows complets

### Test complet
```bash
composer install
./vendor/bin/pint --test
php artisan test --coverage
```

### Déploiement complet
```bash
./scripts/deploy.sh
docker-compose logs -f app
curl http://localhost
```

### Cycle de développement
```bash
git checkout -b feature/xyz
# ... développer ...
./scripts/test-ci-locally.sh
git add .
git commit -m "feat: description"
git push origin feature/xyz
# Créer PR sur GitHub
# Vérifier CI
# Merge
```

---

## 💡 Astuces

### Alias utiles
```bash
alias test="./scripts/test-ci-locally.sh"
alias deploy="./scripts/deploy.sh"
alias logs="docker-compose logs -f app"
alias shell="docker-compose exec app bash"
```

### Raccourcis Git
```bash
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit
git config --global alias.st status
```

### PowerShell (Windows)
```powershell
function test-ci { .\scripts\test-ci-locally.ps1 }
function deploy { .\scripts\deploy.ps1 }
function logs { docker-compose logs -f app }
function shell { docker-compose exec app bash }
```

---

## 📚 Ressources

- [Laravel Docs](https://laravel.com/docs)
- [Docker Docs](https://docs.docker.com/)
- [Git Docs](https://git-scm.com/doc)
- [GitHub Actions](https://docs.github.com/en/actions)

---

**Référence complète des commandes ! 🚀**

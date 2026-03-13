# 🏗️ Architecture du Pipeline CI/CD

## 📊 Vue d'ensemble

```
┌─────────────────────────────────────────────────────────────────┐
│                    DÉVELOPPEUR LOCAL                             │
│                                                                   │
│  1. Développement                                                │
│     ├─ Modifier le code                                          │
│     ├─ ./scripts/test-ci-locally.sh  (Vérifier localement)      │
│     └─ git push origin feature/branch                            │
└─────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────┐
│                      GITHUB REPOSITORY                           │
│                                                                   │
│  2. Événement: Push ou Pull Request                              │
│     ├─ Branche: main, develop                                    │
│     └─ Déclenche les workflows                                   │
└─────────────────────────────────────────────────────────────────┘
                              ↓
        ┌─────────────────────┴─────────────────────┐
        ↓                                           ↓
┌──────────────────────┐              ┌──────────────────────┐
│   CI WORKFLOW        │              │  LINT WORKFLOW       │
│  (ci.yml)            │              │  (lint.yml)          │
│                      │              │                      │
│ 1. Setup PHP 8.3     │              │ 1. Setup PHP 8.3     │
│ 2. Install Composer  │              │ 2. Install Composer  │
│ 3. Run Pint Linting  │              │ 3. Run Pint Linting  │
│ 4. Run Tests         │              │ 4. Security Audit    │
│ 5. Coverage Report   │              │                      │
│ 6. Upload Codecov    │              │ ✅ ~2 minutes        │
│                      │              │                      │
│ ✅ ~3-5 minutes      │              └──────────────────────┘
└──────────────────────┘
        ↓
    ✅ All checks passed
        ↓
┌─────────────────────────────────────────────────────────────────┐
│                   MERGE TO MAIN                                  │
│                                                                   │
│  3. Événement: Push sur main ou création de tag v*               │
│     └─ Déclenche le workflow CD                                  │
└─────────────────────────────────────────────────────────────────┘
                              ↓
┌──────────────────────────────────────────────────────────────────┐
│              CD WORKFLOW (cd.yml)                                 │
│                                                                   │
│  1. Setup Docker Buildx                                          │
│  2. Login to Registries                                          │
│     ├─ GitHub Container Registry (ghcr.io)                       │
│     └─ Docker Hub (optionnel)                                    │
│  3. Build Docker Image                                           │
│  4. Push to Registries                                           │
│  5. Create GitHub Release                                        │
│                                                                   │
│  ✅ ~5-10 minutes                                                │
└──────────────────────────────────────────────────────────────────┘
        ↓
    ┌───┴───┐
    ↓       ↓
┌─────────────────────┐    ┌──────────────────────┐
│  ghcr.io            │    │  Docker Hub          │
│  (GitHub Registry)  │    │  (optionnel)         │
│                     │    │                      │
│ Image disponible    │    │ Image disponible     │
│ pour déploiement    │    │ pour déploiement     │
└─────────────────────┘    └──────────────────────┘
        ↓
┌──────────────────────────────────────────────────────────────────┐
│              DEPLOY WORKFLOW (deploy.yml)                         │
│              (Optionnel - nécessite secrets)                      │
│                                                                   │
│  1. SSH vers serveur                                             │
│  2. Git pull latest code                                         │
│  3. Docker pull latest image                                     │
│  4. docker-compose down                                          │
│  5. docker-compose up -d                                         │
│  6. php artisan migrate --force                                  │
│  7. php artisan cache:clear                                      │
│                                                                   │
│  ✅ ~2-5 minutes                                                 │
└──────────────────────────────────────────────────────────────────┘
        ↓
┌──────────────────────────────────────────────────────────────────┐
│                  PRODUCTION SERVER                                │
│                                                                   │
│  ✅ Application déployée et en ligne                             │
│  📍 URL: https://votre-domaine.com                               │
└──────────────────────────────────────────────────────────────────┘
```

---

## 📁 Structure des fichiers créés

```
.github/
├── workflows/
│   ├── ci.yml              # Tests et linting
│   ├── cd.yml              # Build et publication Docker
│   ├── deploy.yml          # Déploiement serveur (optionnel)
│   └── lint.yml            # Vérification code quality
│
scripts/
├── deploy.sh               # Déploiement local
└── test-ci-locally.sh      # Test du CI localement
│
.env.example                # Variables d'environnement (sécurisé)
│
Documentation/
├── CI_CD_SETUP.md          # Configuration détaillée
├── TESTING_GUIDE.md        # Guide de test complet
├── PIPELINE_SUMMARY.md     # Résumé du pipeline
├── QUICK_START.md          # Démarrage rapide
└── PIPELINE_ARCHITECTURE.md # Ce fichier
```

---

## 🔄 Flux de travail détaillé

### Phase 1 : Développement local

```
Developer
    ↓
1. Créer une branche
   git checkout -b feature/xyz
    ↓
2. Développer et tester localement
   ./scripts/test-ci-locally.sh
    ↓
3. Commit et push
   git push origin feature/xyz
```

### Phase 2 : Continuous Integration (CI)

```
GitHub Event: Push / Pull Request
    ↓
Workflow: CI - Tests & Code Quality
    ├─ Setup PHP 8.3
    ├─ Install Composer dependencies
    ├─ Run Pint (Linting)
    ├─ Run Tests
    ├─ Generate Coverage
    └─ Upload to Codecov
    ↓
Workflow: Lint - Code Quality Check
    ├─ Run Pint (Linting)
    └─ Security Audit
    ↓
✅ All checks passed
    ↓
Developer reviews and merges PR
```

### Phase 3 : Continuous Deployment (CD)

```
GitHub Event: Push to main / Tag v*
    ↓
Workflow: CD - Build & Deploy Docker Image
    ├─ Setup Docker Buildx
    ├─ Login to Registries
    ├─ Build Docker Image
    ├─ Push to ghcr.io
    ├─ Push to Docker Hub (optionnel)
    └─ Create GitHub Release
    ↓
✅ Image published
    ↓
Workflow: Deploy to Server (optionnel)
    ├─ SSH to server
    ├─ Git pull latest code
    ├─ Docker pull latest image
    ├─ docker-compose up -d
    ├─ Run migrations
    └─ Clear cache
    ↓
✅ Application deployed
```

---

## 🎯 Workflows et leurs responsabilités

### 1. CI Workflow (ci.yml)
```
Responsabilité: Vérifier la qualité du code
Déclenché par: Push / PR sur main, develop
Durée: 3-5 minutes
Actions:
  ✅ Vérifier les dépendances
  ✅ Linter le code PHP
  ✅ Exécuter les tests
  ✅ Générer la couverture
  ✅ Upload sur Codecov
Résultat: ✅ ou ❌ (bloque le merge si ❌)
```

### 2. Lint Workflow (lint.yml)
```
Responsabilité: Vérifier la qualité du code
Déclenché par: Push / PR sur main, develop
Durée: 2 minutes
Actions:
  ✅ Linter le code PHP
  ✅ Vérifier les vulnérabilités
Résultat: ✅ ou ❌ (bloque le merge si ❌)
```

### 3. CD Workflow (cd.yml)
```
Responsabilité: Construire et publier l'image Docker
Déclenché par: Push sur main / Tag v*
Durée: 5-10 minutes
Actions:
  ✅ Construire l'image Docker
  ✅ Publier sur ghcr.io
  ✅ Publier sur Docker Hub (optionnel)
  ✅ Créer une release GitHub
Résultat: Image disponible pour déploiement
```

### 4. Deploy Workflow (deploy.yml)
```
Responsabilité: Déployer sur serveur
Déclenché par: Push sur main / CD success
Durée: 2-5 minutes
Actions:
  ✅ SSH vers serveur
  ✅ Pull code et image
  ✅ Redémarrer conteneurs
  ✅ Exécuter migrations
  ✅ Nettoyer cache
Résultat: Application en production
Prérequis: Secrets GitHub configurés
```

---

## 🔐 Sécurité et secrets

### Secrets GitHub requis

#### Pour CD (optionnel)
```
DOCKER_USERNAME     → Docker Hub username
DOCKER_PASSWORD     → Docker Hub token
```

#### Pour Deploy (optionnel)
```
DEPLOY_HOST         → IP ou domaine du serveur
DEPLOY_USER         → Utilisateur SSH
DEPLOY_KEY          → Clé privée SSH
DEPLOY_PATH         → Chemin du projet
APP_URL             → URL de l'application
```

### Bonnes pratiques
- ✅ Jamais commiter les secrets
- ✅ Utiliser GitHub Secrets
- ✅ Clés SSH dédiées pour déploiement
- ✅ Tokens avec permissions minimales
- ✅ Rotation régulière des secrets

---

## 📊 Métriques et monitoring

### Couverture de code
```
Généré par: CI Workflow
Uploadé sur: Codecov
Accessible: GitHub → Actions → Workflow → Coverage
```

### Logs des workflows
```
Accessible: GitHub → Actions → Workflow → Run
Contient: Tous les détails d'exécution
Utile pour: Debugging et monitoring
```

### Releases GitHub
```
Créé par: CD Workflow
Contient: Informations de déploiement
Accessible: GitHub → Releases
```

---

## 🚀 Déploiement local vs serveur

### Déploiement local
```bash
./scripts/deploy.sh
```
- Utilise docker-compose
- Accès local uniquement
- Parfait pour développement/test
- Durée: ~5 minutes

### Déploiement serveur
```
Déclenché par: GitHub Actions
Utilise: SSH + Docker
Accès: Public (via domaine)
Parfait pour: Production
Durée: ~2-5 minutes
```

---

## 📈 Évolution du pipeline

### Phase 1 (Actuelle)
- ✅ CI : Tests et linting
- ✅ CD : Build et publication Docker
- ✅ Deploy : Déploiement serveur (optionnel)

### Phase 2 (Futur)
- [ ] Analyse statique (SonarQube)
- [ ] Tests de performance
- [ ] Tests de sécurité (OWASP)
- [ ] Notifications Slack/Discord
- [ ] Rollback automatique

---

## 🎓 Apprentissage

### Concepts clés
1. **CI/CD** : Automatisation du build et déploiement
2. **GitHub Actions** : Workflows d'automatisation
3. **Docker** : Conteneurisation de l'application
4. **Secrets** : Gestion sécurisée des données sensibles

### Ressources
- [GitHub Actions Docs](https://docs.github.com/en/actions)
- [Docker Docs](https://docs.docker.com/)
- [Laravel Testing](https://laravel.com/docs/testing)
- [CI/CD Best Practices](https://www.atlassian.com/continuous-delivery/principles/continuous-integration-vs-continuous-delivery)

---

**Pipeline CI/CD complètement configuré et documenté ! 🎉**

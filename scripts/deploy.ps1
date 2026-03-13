# Script de déploiement local avec Docker (PowerShell)

$ErrorActionPreference = "Stop"

Write-Host "🚀 Démarrage du déploiement..." -ForegroundColor Green
Write-Host ""

# Vérifier Docker
try {
    docker --version | Out-Null
} catch {
    Write-Host "❌ Docker n'est pas installé" -ForegroundColor Red
    exit 1
}

Write-Host "📦 Construction de l'image Docker..." -ForegroundColor Yellow
docker-compose build

Write-Host "🔄 Arrêt des conteneurs existants..." -ForegroundColor Yellow
docker-compose down -ErrorAction SilentlyContinue

Write-Host "🚀 Démarrage des conteneurs..." -ForegroundColor Yellow
docker-compose up -d

Write-Host "⏳ Attente du démarrage de la base de données..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

Write-Host "🗄️  Exécution des migrations..." -ForegroundColor Yellow
docker-compose exec -T app php artisan migrate --force

Write-Host "🧹 Nettoyage du cache..." -ForegroundColor Yellow
docker-compose exec -T app php artisan cache:clear
docker-compose exec -T app php artisan config:clear

Write-Host "📝 Génération de la documentation Swagger..." -ForegroundColor Yellow
docker-compose exec -T app php artisan l5-swagger:generate -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "✅ Déploiement terminé avec succès!" -ForegroundColor Green
Write-Host ""
Write-Host "📍 Accès à l'application:" -ForegroundColor Cyan
Write-Host "   - Application: http://localhost"
Write-Host "   - PhpMyAdmin: http://localhost:8080"
Write-Host "   - API Docs: http://localhost/api/documentation"
Write-Host ""
Write-Host "📋 Commandes utiles:" -ForegroundColor Cyan
Write-Host "   - Logs: docker-compose logs -f app"
Write-Host "   - Shell: docker-compose exec app bash"
Write-Host "   - Tests: docker-compose exec app php artisan test"
Write-Host "   - Arrêt: docker-compose down"

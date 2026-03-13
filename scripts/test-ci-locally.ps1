# Script pour tester le pipeline CI localement (PowerShell)

$ErrorActionPreference = "Stop"

Write-Host "🧪 Test du pipeline CI localement..." -ForegroundColor Green
Write-Host ""

# Vérifier PHP
try {
    php --version | Out-Null
} catch {
    Write-Host "❌ PHP n'est pas installé" -ForegroundColor Red
    exit 1
}

Write-Host "PHP Version:" -ForegroundColor Cyan
php --version
Write-Host ""

# Vérifier Composer
try {
    composer --version | Out-Null
} catch {
    Write-Host "❌ Composer n'est pas installé" -ForegroundColor Red
    exit 1
}

Write-Host "📦 Installation des dépendances..." -ForegroundColor Yellow
composer install --no-interaction

Write-Host ""
Write-Host "🔍 Vérification du linting (Pint)..." -ForegroundColor Yellow
if (& .\vendor\bin\pint --test) {
    Write-Host "✅ Linting OK" -ForegroundColor Green
} else {
    Write-Host "❌ Erreurs de linting détectées" -ForegroundColor Red
    Write-Host "💡 Conseil: Lancez '.\vendor\bin\pint' pour corriger automatiquement" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "🧪 Exécution des tests..." -ForegroundColor Yellow
if (& php artisan test) {
    Write-Host "✅ Tests OK" -ForegroundColor Green
} else {
    Write-Host "❌ Certains tests ont échoué" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "📊 Génération du rapport de couverture..." -ForegroundColor Yellow
if (& php artisan test --coverage) {
    Write-Host "✅ Couverture générée" -ForegroundColor Green
} else {
    Write-Host "⚠️  Couverture non disponible (pcov requis)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "✅ Tous les tests du CI sont passés!" -ForegroundColor Green
Write-Host ""
Write-Host "Prochaines étapes:" -ForegroundColor Cyan
Write-Host "  1. Commit et push: git push origin feature/branch"
Write-Host "  2. Créer une Pull Request sur GitHub"
Write-Host "  3. Vérifier les workflows dans l'onglet 'Actions'"

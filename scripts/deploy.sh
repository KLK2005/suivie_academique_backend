#!/bin/bash

# Script de déploiement local avec Docker

set -e

echo "🚀 Démarrage du déploiement..."

# Couleurs
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Vérifier Docker
if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker n'est pas installé${NC}"
    exit 1
fi

echo -e "${YELLOW}📦 Construction de l'image Docker...${NC}"
docker-compose build

echo -e "${YELLOW}🔄 Arrêt des conteneurs existants...${NC}"
docker-compose down || true

echo -e "${YELLOW}🚀 Démarrage des conteneurs...${NC}"
docker-compose up -d

echo -e "${YELLOW}⏳ Attente du démarrage de la base de données...${NC}"
sleep 5

echo -e "${YELLOW}🗄️  Exécution des migrations...${NC}"
docker-compose exec -T app php artisan migrate --force

echo -e "${YELLOW}🧹 Nettoyage du cache...${NC}"
docker-compose exec -T app php artisan cache:clear
docker-compose exec -T app php artisan config:clear

echo -e "${YELLOW}📝 Génération de la documentation Swagger...${NC}"
docker-compose exec -T app php artisan l5-swagger:generate || true

echo -e "${GREEN}✅ Déploiement terminé avec succès!${NC}"
echo ""
echo "📍 Accès à l'application:"
echo "   - Application: http://localhost"
echo "   - PhpMyAdmin: http://localhost:8080"
echo "   - API Docs: http://localhost/api/documentation"
echo ""
echo "📋 Commandes utiles:"
echo "   - Logs: docker-compose logs -f app"
echo "   - Shell: docker-compose exec app bash"
echo "   - Tests: docker-compose exec app php artisan test"
echo "   - Arrêt: docker-compose down"

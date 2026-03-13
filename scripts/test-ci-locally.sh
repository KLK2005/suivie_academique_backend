#!/bin/bash

# Script pour tester le pipeline CI localement

set -e

echo "🧪 Test du pipeline CI localement..."
echo ""

# Couleurs
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Vérifier PHP
if ! command -v php &> /dev/null; then
    echo -e "${RED}❌ PHP n'est pas installé${NC}"
    exit 1
fi

echo -e "${BLUE}PHP Version:${NC}"
php --version
echo ""

# Vérifier Composer
if ! command -v composer &> /dev/null; then
    echo -e "${RED}❌ Composer n'est pas installé${NC}"
    exit 1
fi

echo -e "${YELLOW}📦 Installation des dépendances...${NC}"
composer install --no-interaction

echo ""
echo -e "${YELLOW}🔍 Vérification du linting (Pint)...${NC}"
if ./vendor/bin/pint --test; then
    echo -e "${GREEN}✅ Linting OK${NC}"
else
    echo -e "${RED}❌ Erreurs de linting détectées${NC}"
    echo -e "${YELLOW}💡 Conseil: Lancez './vendor/bin/pint' pour corriger automatiquement${NC}"
    exit 1
fi

echo ""
echo -e "${YELLOW}🧪 Exécution des tests...${NC}"
if php artisan test; then
    echo -e "${GREEN}✅ Tests OK${NC}"
else
    echo -e "${RED}❌ Certains tests ont échoué${NC}"
    exit 1
fi

echo ""
echo -e "${YELLOW}📊 Génération du rapport de couverture...${NC}"
if php artisan test --coverage; then
    echo -e "${GREEN}✅ Couverture générée${NC}"
else
    echo -e "${YELLOW}⚠️  Couverture non disponible (pcov requis)${NC}"
fi

echo ""
echo -e "${GREEN}✅ Tous les tests du CI sont passés!${NC}"
echo ""
echo -e "${BLUE}Prochaines étapes:${NC}"
echo "  1. Commit et push: git push origin feature/branch"
echo "  2. Créer une Pull Request sur GitHub"
echo "  3. Vérifier les workflows dans l'onglet 'Actions'"

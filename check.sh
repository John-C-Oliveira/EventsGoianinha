#!/bin/bash

# Cores
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}╔════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   Verificação do Projeto Completo    ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════╝${NC}"
echo ""

# Contadores
FILES_OK=0
TOTAL_CHECKS=0

# Função para verificar arquivo
check_file() {
    TOTAL_CHECKS=$((TOTAL_CHECKS + 1))
    if [ -f "$1" ]; then
        echo -e "${GREEN}✅${NC} $1"
        FILES_OK=$((FILES_OK + 1))
    else
        echo -e "${RED}❌${NC} $1"
    fi
}

# Função para verificar diretório
check_dir() {
    TOTAL_CHECKS=$((TOTAL_CHECKS + 1))
    if [ -d "$1" ]; then
        echo -e "${GREEN}✅${NC} $1"
        FILES_OK=$((FILES_OK + 1))
    else
        echo -e "${RED}❌${NC} $1"
    fi
}

echo -e "${YELLOW}📂 BACKEND:${NC}"
check_dir "backend"
check_file "backend/package.json"
check_file "backend/.env"
check_file "backend/src/server.js"
check_file "backend/src/config/database.js"
check_file "backend/src/config/jwt.js"
check_file "backend/src/controllers/authController.js"
check_file "backend/src/controllers/eventController.js"
check_file "backend/src/controllers/favoriteController.js"
check_file "backend/src/middleware/auth.js"
check_file "backend/src/routes/authRoutes.js"
check_file "backend/src/routes/eventRoutes.js"
check_file "backend/src/routes/favoriteRoutes.js"

echo ""
echo -e "${YELLOW}📱 FRONTEND:${NC}"
check_dir "frontend"
check_file "frontend/pubspec.yaml"
check_file "frontend/lib/main.dart"
check_file "frontend/lib/models/user.dart"
check_file "frontend/lib/models/event.dart"
check_file "frontend/lib/services/api_service.dart"
check_file "frontend/lib/services/storage_service.dart"
check_file "frontend/lib/screens/login_screen.dart"
check_file "frontend/lib/screens/register_screen.dart"
check_file "frontend/lib/screens/home_screen.dart"
check_file "frontend/lib/screens/calendar_screen.dart"
check_file "frontend/lib/screens/favorites_screen.dart"
check_file "frontend/lib/screens/establishment_screen.dart"
check_file "frontend/lib/screens/create_event_screen.dart"
check_file "frontend/lib/screens/edit_event_screen.dart"
check_file "frontend/lib/screens/event_detail_screen.dart"
check_file "frontend/lib/screens/main_screen.dart"
check_file "frontend/lib/widgets/event_card.dart"
check_file "frontend/lib/widgets/state_widgets.dart"
check_file "frontend/lib/theme/app_theme.dart"
check_file "frontend/lib/utils/date_formatter.dart"

echo ""
echo -e "${YELLOW}📚 DOCUMENTAÇÃO:${NC}"
check_file "SETUP.md"
check_file "API.md"
check_file "RESUMO.md"
check_file "setup.sh"
check_file ".gitignore"

echo ""
echo -e "${BLUE}╔════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║            Resultado Final             ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}✅ Arquivos OK: $FILES_OK / $TOTAL_CHECKS${NC}"
echo ""

if [ $FILES_OK -eq $TOTAL_CHECKS ]; then
    echo -e "${GREEN}🎉 Projeto completo e pronto!${NC}"
    echo ""
    echo -e "${YELLOW}Próximos passos:${NC}"
    echo -e "${BLUE}1. Backend:${NC}"
    echo "   cd backend && npm run dev"
    echo ""
    echo -e "${BLUE}2. Frontend (em outro terminal):${NC}"
    echo "   cd frontend && flutter run"
    echo ""
    exit 0
else
    echo -e "${RED}❌ Alguns arquivos estão faltando!${NC}"
    exit 1
fi

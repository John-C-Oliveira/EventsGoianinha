#!/bin/bash

# Cores para output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}================================${NC}"
echo -e "${BLUE}  🚀 Agenda Cultural - Setup${NC}"
echo -e "${BLUE}================================${NC}"
echo ""

# Verificar Node.js
echo -e "${YELLOW}Verificando Node.js...${NC}"
if ! command -v node &> /dev/null; then
    echo "❌ Node.js não encontrado. Instale em https://nodejs.org"
    exit 1
fi
NODE_VERSION=$(node -v)
echo -e "${GREEN}✅ Node.js ${NODE_VERSION}${NC}"
echo ""

# Setup Backend
echo -e "${YELLOW}Configurando Backend...${NC}"
cd backend
npm install
echo -e "${GREEN}✅ Backend configurado${NC}"
echo ""

# Setup Frontend (informativo)
echo -e "${YELLOW}Frontend Configuration${NC}"
echo "Acesse a pasta frontend e execute:"
echo "  cd ../frontend"
echo "  flutter pub get"
echo "  flutter run"
echo ""

# Instruções finais
echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}  ✨ Tudo pronto!${NC}"
echo -e "${GREEN}================================${NC}"
echo ""
echo -e "${BLUE}Para rodar o projeto:${NC}"
echo ""
echo -e "${YELLOW}Backend:${NC}"
echo "  cd backend"
echo "  npm run dev    # Desenvolvimento"
echo "  npm start      # Produção"
echo ""
echo -e "${YELLOW}Frontend:${NC}"
echo "  cd frontend"
echo "  flutter run"
echo ""
echo -e "${BLUE}Banco de dados:${NC}"
echo "  SQLite (será criado automaticamente)"
echo "  Arquivo: backend/events.db"
echo ""
echo -e "${BLUE}API:${NC}"
echo "  http://localhost:3000"
echo ""

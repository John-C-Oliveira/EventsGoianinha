#!/bin/bash

# Script para testar os endpoints da API

BASE_URL="http://localhost:3000"

echo "🧪 Testando Agenda Cultural API"
echo "================================"
echo ""

# 1. Register User Comum
echo "1️⃣ Registrando usuário comum..."
USER_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "João Silva",
    "email": "joao@test.com",
    "senha": "123456",
    "tipo": "USUARIO_COMUM"
  }')
echo $USER_RESPONSE | jq '.'
TOKEN_USUARIO=$(echo $USER_RESPONSE | jq -r '.token')
echo ""

# 2. Register Estabelecimento
echo "2️⃣ Registrando estabelecimento..."
ESTAB_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "Bar do Fulano",
    "email": "bar@test.com",
    "senha": "123456",
    "tipo": "ESTABELECIMENTO"
  }')
echo $ESTAB_RESPONSE | jq '.'
TOKEN_ESTAB=$(echo $ESTAB_RESPONSE | jq -r '.token')
echo ""

# 3. Login
echo "3️⃣ Fazendo login..."
LOGIN_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/login" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "bar@test.com",
    "senha": "123456"
  }')
echo $LOGIN_RESPONSE | jq '.'
echo ""

# 4. Create Event
echo "4️⃣ Criando evento..."
EVENT_RESPONSE=$(curl -s -X POST "$BASE_URL/events" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN_ESTAB" \
  -d '{
    "titulo": "Show Ao Vivo",
    "descricao": "Um show incrível para toda família",
    "dataHora": "2024-02-15T20:00:00",
    "local": "Parque Central",
    "categoria": "SHOW",
    "destaque": true
  }')
echo $EVENT_RESPONSE | jq '.'
echo ""

# 5. Get Events
echo "5️⃣ Listando eventos..."
EVENTS=$(curl -s -X GET "$BASE_URL/events" \
  -H "Authorization: Bearer $TOKEN_USUARIO")
echo $EVENTS | jq '.'
EVENT_ID=$(echo $EVENTS | jq -r '.[0].id')
echo ""

# 6. Get Event Details
echo "6️⃣ Obtendo detalhes do evento..."
curl -s -X GET "$BASE_URL/events/$EVENT_ID" \
  -H "Authorization: Bearer $TOKEN_USUARIO" | jq '.'
echo ""

# 7. Add Favorite
echo "7️⃣ Adicionando aos favoritos..."
curl -s -X POST "$BASE_URL/favorites" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN_USUARIO" \
  -d "{\"eventoId\": $EVENT_ID}" | jq '.'
echo ""

# 8. Get Favorites
echo "8️⃣ Listando favoritos..."
curl -s -X GET "$BASE_URL/favorites" \
  -H "Authorization: Bearer $TOKEN_USUARIO" | jq '.'
echo ""

# 9. Filter Events by Category
echo "9️⃣ Filtrando por categoria..."
curl -s -X GET "$BASE_URL/events?categoria=SHOW" \
  -H "Authorization: Bearer $TOKEN_USUARIO" | jq '.'
echo ""

# 10. Search Events
echo "🔟 Buscando eventos..."
curl -s -X GET "$BASE_URL/events?busca=Show" \
  -H "Authorization: Bearer $TOKEN_USUARIO" | jq '.'
echo ""

echo "✅ Testes concluídos!"

# 📚 Documentação da API

## Base URL
```
http://localhost:3000
```

## Autenticação

Todas as rotas que requerem autenticação devem incluir o header:
```
Authorization: Bearer <token>
```

---

## 🔐 Autenticação

### Registrar Usuário
```
POST /auth/register
Content-Type: application/json

{
  "nome": "João Silva",
  "email": "joao@test.com",
  "senha": "123456",
  "tipo": "USUARIO_COMUM"  // ou "ESTABELECIMENTO"
}

Response 200:
{
  "mensagem": "Usuário registrado com sucesso",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "usuario": {
    "id": 1,
    "nome": "João Silva",
    "email": "joao@test.com",
    "tipo": "USUARIO_COMUM"
  }
}
```

### Login
```
POST /auth/login
Content-Type: application/json

{
  "email": "joao@test.com",
  "senha": "123456"
}

Response 200:
{
  "mensagem": "Login realizado com sucesso",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "usuario": {
    "id": 1,
    "nome": "João Silva",
    "email": "joao@test.com",
    "tipo": "USUARIO_COMUM"
  }
}

Response 401:
{
  "erro": "Email ou senha incorretos"
}
```

---

## 📅 Eventos

### Listar Eventos
```
GET /events?categoria=SHOW&busca=show&somenteFavoritos=false

Query Parameters (opcionais):
- categoria: SHOW | ESPORTE | RELIGIAO | FEIRA | REUNIAO | OUTROS
- busca: termo de busca (título ou descrição)
- somenteFavoritos: true | false

Response 200:
[
  {
    "id": 1,
    "titulo": "Show Ao Vivo",
    "descricao": "Um show incrível",
    "dataHora": "2024-02-15T20:00:00",
    "local": "Parque Central",
    "categoria": "SHOW",
    "destaque": true,
    "criadoPor": 2,
    "estabelecimento": "Bar do Fulano",
    "isFavorite": false
  }
]
```

### Obter Evento
```
GET /events/:id

Response 200:
{
  "id": 1,
  "titulo": "Show Ao Vivo",
  "descricao": "Um show incrível",
  "dataHora": "2024-02-15T20:00:00",
  "local": "Parque Central",
  "categoria": "SHOW",
  "destaque": true,
  "criadoPor": 2,
  "estabelecimento": "Bar do Fulano",
  "isFavorite": false
}

Response 404:
{
  "erro": "Evento não encontrado"
}
```

### Criar Evento
```
POST /events
Authorization: Bearer <token>
Content-Type: application/json

Requer: tipo = ESTABELECIMENTO

{
  "titulo": "Show Ao Vivo",
  "descricao": "Um show incrível",
  "dataHora": "2024-02-15T20:00:00",
  "local": "Parque Central",
  "categoria": "SHOW",
  "destaque": true
}

Response 201:
{
  "mensagem": "Evento criado com sucesso",
  "eventoId": 1
}

Response 400:
{
  "erro": "Dados obrigatórios faltando"
}

Response 403:
{
  "erro": "Apenas estabelecimentos podem acessar"
}
```

### Editar Evento
```
PUT /events/:id
Authorization: Bearer <token>
Content-Type: application/json

Requer: ser o dono do evento (tipo = ESTABELECIMENTO)

{
  "titulo": "Show Ao Vivo - Edição",
  "descricao": "Um show incrível editado",
  "dataHora": "2024-02-16T20:00:00",
  "local": "Parque Central",
  "categoria": "SHOW",
  "destaque": false
}

Response 200:
{
  "mensagem": "Evento atualizado com sucesso"
}

Response 403:
{
  "erro": "Você não pode editar este evento"
}

Response 404:
{
  "erro": "Evento não encontrado"
}
```

### Deletar Evento
```
DELETE /events/:id
Authorization: Bearer <token>

Requer: ser o dono do evento (tipo = ESTABELECIMENTO)

Response 200:
{
  "mensagem": "Evento deletado com sucesso"
}

Response 403:
{
  "erro": "Você não pode deletar este evento"
}

Response 404:
{
  "erro": "Evento não encontrado"
}
```

### Meus Eventos
```
GET /events/user/my-events
Authorization: Bearer <token>

Requer: tipo = ESTABELECIMENTO

Response 200:
[
  {
    "id": 1,
    "titulo": "Show Ao Vivo",
    "descricao": "Um show incrível",
    "dataHora": "2024-02-15T20:00:00",
    "local": "Parque Central",
    "categoria": "SHOW",
    "destaque": true,
    "criadoPor": 2
  }
]
```

---

## ⭐ Favoritos

### Listar Favoritos
```
GET /favorites
Authorization: Bearer <token>

Response 200:
[
  {
    "id": 1,
    "titulo": "Show Ao Vivo",
    "descricao": "Um show incrível",
    "dataHora": "2024-02-15T20:00:00",
    "local": "Parque Central",
    "categoria": "SHOW",
    "destaque": true,
    "criadoPor": 2,
    "estabelecimento": "Bar do Fulano",
    "isFavorite": true
  }
]
```

### Adicionar Favorito
```
POST /favorites
Authorization: Bearer <token>
Content-Type: application/json

{
  "eventoId": 1
}

Response 201:
{
  "mensagem": "Evento favoritado com sucesso"
}

Response 400:
{
  "erro": "Evento já favoritado"
}
```

### Remover Favorito
```
DELETE /favorites/:eventoId
Authorization: Bearer <token>

Response 200:
{
  "mensagem": "Evento desfavoritado com sucesso"
}

Response 404:
{
  "erro": "Favorito não encontrado"
}
```

---

## 🏥 Health Check

### Verificar Status da API
```
GET /health

Response 200:
{
  "status": "OK",
  "timestamp": "2024-01-28T18:30:00.000Z"
}
```

---

## 📊 Códigos de Status HTTP

| Código | Significado |
|--------|-------------|
| 200 | OK - Requisição bem-sucedida |
| 201 | Created - Recurso criado com sucesso |
| 400 | Bad Request - Dados inválidos ou incompletos |
| 401 | Unauthorized - Token inválido ou não fornecido |
| 403 | Forbidden - Permissão negada |
| 404 | Not Found - Recurso não encontrado |
| 500 | Internal Server Error - Erro interno do servidor |

---

## 🔍 Exemplos com cURL

### Registrar Usuário
```bash
curl -X POST http://localhost:3000/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "João Silva",
    "email": "joao@test.com",
    "senha": "123456",
    "tipo": "USUARIO_COMUM"
  }'
```

### Criar Evento
```bash
curl -X POST http://localhost:3000/events \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer SEU_TOKEN" \
  -d '{
    "titulo": "Show Ao Vivo",
    "descricao": "Um show incrível",
    "dataHora": "2024-02-15T20:00:00",
    "local": "Parque Central",
    "categoria": "SHOW",
    "destaque": true
  }'
```

### Listar Eventos
```bash
curl -X GET "http://localhost:3000/events?categoria=SHOW" \
  -H "Authorization: Bearer SEU_TOKEN"
```

### Adicionar Favorito
```bash
curl -X POST http://localhost:3000/favorites \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer SEU_TOKEN" \
  -d '{"eventoId": 1}'
```

---

## 🛡️ Regras de Negócio

### Autenticação
- Senhas são criptografadas com bcryptjs
- Tokens JWT expiram em 7 dias
- Token deve ser incluído no header `Authorization: Bearer <token>`

### Eventos
- Apenas usuários do tipo `ESTABELECIMENTO` podem criar eventos
- Apenas o criador pode editar ou deletar um evento
- Categorias: SHOW, ESPORTE, RELIGIAO, FEIRA, REUNIAO, OUTROS

### Favoritos
- Usuários comuns podem favoritar eventos
- Cada evento pode ser favoritado apenas uma vez por usuário
- Ao deletar um evento, seus favoritos também são deletados

---

## ⚠️ Erros Comuns

### Token Inválido
```json
{
  "erro": "Token inválido ou expirado"
}
```
**Solução**: Faça login novamente para obter um novo token

### Permissão Negada
```json
{
  "erro": "Apenas estabelecimentos podem acessar"
}
```
**Solução**: Use uma conta do tipo ESTABELECIMENTO

### Email Já Registrado
```json
{
  "erro": "Email já registrado"
}
```
**Solução**: Use um email diferente ou faça login

---

Para mais informações, consulte o README.md do projeto.

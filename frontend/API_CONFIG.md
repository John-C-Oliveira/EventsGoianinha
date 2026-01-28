# Configuração de API - Frontend

## Endpoints Disponíveis

### Autenticação

```
POST /api/auth/login
Body: { email, password }
Response: { token, user }

POST /api/auth/register
Body: { name, email, password, establishmentType }
Response: { message, user }
```

### Eventos

```
GET /api/events
Query params: category, search, ...
Response: Array<Event>

GET /api/events/:id
Response: Event

POST /api/events
Headers: Authorization: Bearer <token>
Body: { title, description, category, date, location, price, capacity }
Response: Event

PUT /api/events/:id
Headers: Authorization: Bearer <token>
Body: { title, description, category, date, location, price, capacity }
Response: Event

DELETE /api/events/:id
Headers: Authorization: Bearer <token>
Response: { message }

GET /api/events/establishment/:establishmentId
Response: Array<Event>
```

### Favoritos

```
GET /api/favorites
Headers: Authorization: Bearer <token>
Response: Array<Favorite>

POST /api/favorites
Headers: Authorization: Bearer <token>
Body: { eventId }
Response: Favorite

DELETE /api/favorites/:eventId
Headers: Authorization: Bearer <token>
Response: { message }
```

## Estrutura de Dados

### User
```javascript
{
  id: UUID,
  name: string,
  email: string,
  establishmentType: 'usuario' | 'estabelecimento',
  createdAt: ISO8601,
  updatedAt: ISO8601
}
```

### Event
```javascript
{
  id: UUID,
  title: string,
  description: string,
  category: string,
  date: ISO8601,
  location: string,
  price: number,
  capacity: number,
  establishment: string,
  establishmentId: UUID,
  createdAt: ISO8601,
  updatedAt: ISO8601
}
```

### Favorite
```javascript
{
  id: UUID,
  userId: UUID,
  eventId: UUID,
  createdAt: ISO8601
}
```

## Tratamento de Erros

### Códigos HTTP

- **200**: Sucesso
- **201**: Criado com sucesso
- **400**: Requisição inválida (validação)
- **401**: Não autenticado (token ausente/inválido)
- **403**: Não autorizado (sem permissão)
- **404**: Recurso não encontrado
- **500**: Erro do servidor

### Formato de Erro

```javascript
{
  message: string,
  status: number,
  errors: Array<{
    field: string,
    message: string
  }> // opcional
}
```

### Tratamento no Frontend

```javascript
try {
  const response = await api.post('/events', eventData);
  // Sucesso
} catch (error) {
  if (error.response?.status === 401) {
    // Redirecionar para login
  } else if (error.response?.status === 400) {
    // Mostrar erros de validação
    console.error(error.response.data.errors);
  } else {
    // Erro genérico
    console.error(error.message);
  }
}
```

## Variáveis de Ambiente

### Desenvolvimento

```env
VITE_API_URL=http://localhost:3000/api
```

### Produção

```env
VITE_API_URL=https://api.eventosgoianinha.com.br/api
```

## Autenticação com JWT

### Token Storage

- Armazenado em `localStorage` chave: `token`
- Enviado em cada requisição no header: `Authorization: Bearer <token>`
- Automaticamente adicionado pelos interceptadores

### Validação de Token

- Backend valida o token em cada requisição
- Se expirado ou inválido: retorna 401
- Frontend intercepta 401 e redireciona para login

### Tempo de Expiração

Definido no backend (verificar `backend/src/config/jwt.js`):
```javascript
{ expiresIn: '24h' } // ou outro valor
```

## Rate Limiting (se implementado)

Se o backend tiver rate limiting:
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 99
X-RateLimit-Reset: 1234567890
```

## Exemplos de Requisições

### Login

```javascript
const response = await authAPI.login('user@example.com', 'senha123');
// Response: { token: 'eyJ...', user: {...} }
localStorage.setItem('token', response.data.token);
```

### Listar Eventos

```javascript
const response = await eventsAPI.getAll({ category: 'Música' });
// Response: Array de eventos
```

### Criar Evento

```javascript
const response = await eventsAPI.create({
  title: 'Show 2025',
  description: 'Um show incrível',
  category: 'Música',
  date: '2025-03-15T20:00:00',
  location: 'Teatro Municipal',
  price: 50.00,
  capacity: 100
});
```

### Adicionar aos Favoritos

```javascript
const response = await favoritesAPI.addFavorite('event-id-123');
// Response: { id, userId, eventId, createdAt }
```

## Monitoramento e Logs

### Ver Requisições em Desenvolvimento

Abra DevTools → Network para ver:
- URL completa
- Headers enviados
- Body da requisição
- Resposta do servidor
- Tempo de resposta

### Adicionar Logs

```javascript
// src/services/api.js
api.interceptors.request.use(config => {
  console.log('[REQUEST]', config.method?.toUpperCase(), config.url);
  console.log('[HEADERS]', config.headers);
  return config;
});

api.interceptors.response.use(
  response => {
    console.log('[RESPONSE]', response.status, response.data);
    return response;
  },
  error => {
    console.error('[ERROR]', error.response?.status, error.response?.data);
    return Promise.reject(error);
  }
);
```

## Migração de Ambiente

### Desenvolvimento → Staging

1. Alterar `.env`:
   ```env
   VITE_API_URL=https://staging-api.eventosgoianinha.com.br/api
   ```

2. Fazer build:
   ```bash
   npm run build
   ```

### Staging → Produção

1. Alterar `.env`:
   ```env
   VITE_API_URL=https://api.eventosgoianinha.com.br/api
   ```

2. Fazer build e deploy

## Cache de Resposta (avançado)

Se quiser implementar cache:

```javascript
const cache = new Map();

export const eventsAPI = {
  getAll: async (filters = {}) => {
    const cacheKey = JSON.stringify(filters);
    if (cache.has(cacheKey)) {
      return cache.get(cacheKey);
    }
    const response = await api.get('/events', { params: filters });
    cache.set(cacheKey, response);
    return response;
  }
};
```

## CORS Configuration

Frontend roda em `http://localhost:5173`
Backend deve permitir:

```javascript
// backend/src/server.js
const cors = require('cors');
app.use(cors({
  origin: ['http://localhost:5173', 'https://eventosgoianinha.com.br'],
  credentials: true
}));
```

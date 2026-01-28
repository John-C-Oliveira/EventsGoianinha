# 📚 ÍNDICE DE DOCUMENTAÇÃO

Bem-vindo ao projeto **Agenda Cultural**! Aqui está um guia completo.

---

## 🚀 COMECE AQUI

### 1️⃣ **[QUICKSTART.md](QUICKSTART.md)** - 5 minutos para rodar
   - Setup rápido
   - Como rodar backend e frontend
   - Primeiro teste
   - Solução de problemas rápido

### 2️⃣ **[STATUS.md](STATUS.md)** - Visão geral do projeto
   - O que foi implementado
   - Estrutura completa
   - Checklist final
   - Estatísticas

---

## 📖 DOCUMENTAÇÃO TÉCNICA

### 3️⃣ **[API.md](API.md)** - Documentação da API
   - Todos os endpoints
   - Exemplos com cURL
   - Códigos de status
   - Regras de negócio
   - Troubleshooting

### 4️⃣ **[SETUP.md](SETUP.md)** - Guia detalhado
   - Pré-requisitos
   - Instalação step-by-step
   - Configuração backend
   - Configuração frontend
   - Banco de dados
   - Estrutura do projeto

### 5️⃣ **[RESUMO.md](RESUMO.md)** - Resumo técnico
   - Arquitetura completa
   - Tecnologias usadas
   - Próximos passos
   - Compatibilidade

---

## 📱 ESTRUTURA DO CÓDIGO

```
backend/
├── src/config/
│   ├── database.js      # Inicialização SQLite
│   └── jwt.js           # Funções JWT
├── src/controllers/
│   ├── authController.js     # Register/Login
│   ├── eventController.js    # CRUD Eventos
│   └── favoriteController.js # Favoritos
├── src/middleware/
│   └── auth.js          # Proteção de rotas
├── src/routes/
│   ├── authRoutes.js
│   ├── eventRoutes.js
│   └── favoriteRoutes.js
└── src/server.js        # Express app

frontend/
├── lib/models/
│   ├── user.dart
│   └── event.dart
├── lib/screens/         # 11 telas
├── lib/services/
│   ├── api_service.dart
│   └── storage_service.dart
├── lib/widgets/
├── lib/theme/
├── lib/utils/
└── lib/main.dart
```

---

## 🎯 FUNCIONALIDADES

### Para Usuários Comuns ✨
- Autenticação com JWT
- Listar eventos com filtros
- Buscar por nome (tempo real)
- Filtrar por categoria
- Calendário mensal
- Favoritar eventos
- Compartilhar (WhatsApp)
- Adicionar ao calendário

### Para Estabelecimentos 🏢
- Criar conta
- CRUD de eventos
- Editar apenas seus eventos
- Marcar como destaque
- Gerenciar todos eventos

---

## 🔧 TECNOLOGIAS

### Backend
- Node.js 16+
- Express 4.18
- SQLite 3
- JWT (7 dias)
- bcryptjs
- CORS

### Frontend
- Flutter 3.0+
- Material 3 Design
- Tema claro/escuro
- HTTP client
- SharedPreferences

---

## 🧪 COMO TESTAR

### Teste Rápido
```bash
# Backend
npm run dev

# Frontend (outro terminal)
flutter run

# Registre contas e teste as funcionalidades
```

### Teste via API
```bash
curl -X POST http://localhost:3000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"joao@test.com","senha":"123456"}'
```

---

## 📊 ENDPOINTS PRINCIPAIS

```
POST   /auth/register          Registrar novo usuário
POST   /auth/login             Fazer login

GET    /events                 Listar eventos
POST   /events                 Criar evento
PUT    /events/:id             Editar evento
DELETE /events/:id             Deletar evento

POST   /favorites              Adicionar favorito
DELETE /favorites/:id          Remover favorito
```

Ver [API.md](API.md) para documentação completa.

---

## 🗄️ BANCO DE DADOS

SQLite com 3 tabelas:

**users** - Usuários registrados
**events** - Eventos criados
**favorites** - Eventos favoritados

Criado automaticamente na primeira execução.

---

## 🔐 SEGURANÇA

- Senhas com hash bcryptjs
- JWT com expiração de 7 dias
- Validação de permissões
- CORS configurado
- Apenas dono edita/deleta

---

## 📝 DADOS DE TESTE

```
Usuário Comum:
  Email: joao@test.com
  Senha: 123456

Estabelecimento:
  Email: bar@test.com
  Senha: 123456
```

---

## 🚨 PROBLEMAS COMUNS

### Backend não conecta
```bash
curl http://localhost:3000/health
```

### App não conecta
- Emulador Android: `10.0.2.2`
- Dispositivo real: seu IP da máquina

### Banco travado
- Delete `backend/events.db` e deixe recriar

---

## 📈 PRÓXIMOS PASSOS (Opcional)

- [ ] Persistir favoritos localmente
- [ ] Notificações
- [ ] Reviews de eventos
- [ ] Mapa interativo
- [ ] Redes sociais
- [ ] Push notifications
- [ ] Analytics

---

## 📄 ARQUIVOS

| Arquivo | Descrição |
|---------|-----------|
| QUICKSTART.md | Início rápido em 5 min |
| STATUS.md | Status completo |
| SETUP.md | Guia detalhado |
| API.md | Documentação API |
| RESUMO.md | Resumo técnico |
| README.md | Visão geral |

---

## ❓ DÚVIDAS?

1. Consulte [QUICKSTART.md](QUICKSTART.md) primeiro
2. Se não resolver, veja [SETUP.md](SETUP.md)
3. Para API, veja [API.md](API.md)
4. Para troubleshooting, veja os respectivos docs

---

## ✅ STATUS

- ✅ Backend 100% pronto
- ✅ Frontend 100% pronto
- ✅ Documentação completa
- ✅ Pronto para produção

**Aproveite! 🎉**

# 📱 Agenda Cultural - Events Goianinha

Aplicativo completo de Agenda Cultural com **Flutter** no frontend e **Node.js + Express** no backend.

## 🚀 Características

### ✨ Frontend (Flutter)
- Autenticação JWT com persistência
- Material 3 Design com tema claro e escuro
- Lista de eventos em cards com filtros dinâmicos
- Calendário interativo mensal
- Sistema de favoritos
- Compartilhar eventos (WhatsApp e nativo)
- Adicionar ao calendário do dispositivo
- Área gerencial para estabelecimentos
- Loading states e empty states
- Responsivo e mobile-first

### 🔧 Backend (Node.js + Express)
- API REST completa e funcional
- Autenticação JWT com tokens de 7 dias
- SQLite para persistência de dados
- CRUD completo de eventos
- Sistema de favoritos
- Validação de permissões por tipo de usuário
- Cors ativado para integração com frontend

## 👥 Tipos de Usuário

### 👨‍💼 Usuário Comum
✅ Criar conta e fazer login  
✅ Visualizar todos os eventos  
✅ Buscar eventos por nome  
✅ Filtrar por categoria  
✅ Favoritar e desfavoritar eventos  
✅ Ver eventos favoritos  
✅ Compartilhar eventos  
✅ Adicionar ao calendário do celular  
✅ Ver calendário com eventos marcados  

### 🏢 Estabelecimento
✅ Criar conta como estabelecimento  
✅ Fazer login  
✅ Criar eventos  
✅ Editar eventos próprios  
✅ Excluir eventos próprios  
✅ Gerenciar todos seus eventos em uma lista  

## 📋 Categorias de Eventos

- 🎵 **SHOW** - Apresentações musicais
- ⚽ **ESPORTE** - Eventos esportivos
- ⛪ **RELIGIAO** - Eventos religiosos
- 🛍️ **FEIRA** - Feiras e mercados
- 👥 **REUNIAO** - Reuniões e encontros
- ❓ **OUTROS** - Outros eventos

## 🛠 Instalação

### Pré-requisitos
- Node.js 16.0+
- Flutter 3.0.0+
- Emulador Android / iOS ou dispositivo físico

### Backend

```bash
# Instalar dependências
cd backend
npm install

# Rodar em desenvolvimento (com watch)
npm run dev

# Rodar em produção
npm start
```

O servidor estará em `http://localhost:3000`

### Frontend

```bash
# Instalar dependências Flutter
cd frontend
flutter pub get

# Rodar no emulador/dispositivo
flutter run

# Build para produção
flutter build apk  # Android
flutter build ios  # iOS
```

## 📡 API Endpoints

### Autenticação
```
POST   /auth/register      Registrar novo usuário
POST   /auth/login         Fazer login
```

### Eventos
```
GET    /events             Listar eventos (com filtros)
GET    /events/:id         Obter evento específico
POST   /events             Criar evento (apenas estabelecimento)
PUT    /events/:id         Editar evento (apenas dono)
DELETE /events/:id         Deletar evento (apenas dono)
GET    /events/user/my-events  Meus eventos (apenas estabelecimento)
```

### Favoritos
```
GET    /favorites          Listar favoritos do usuário
POST   /favorites          Adicionar aos favoritos
DELETE /favorites/:eventoId Remover dos favoritos
```

## 🗂 Estrutura do Projeto

```
EventsGoianinha/
├── backend/
│   ├── src/
│   │   ├── config/
│   │   │   ├── database.js       # Conexão SQLite
│   │   │   └── jwt.js            # Token JWT
│   │   ├── controllers/
│   │   │   ├── authController.js    # Autenticação
│   │   │   ├── eventController.js   # Eventos
│   │   │   └── favoriteController.js # Favoritos
│   │   ├── middleware/
│   │   │   └── auth.js           # Middleware JWT
│   │   ├── routes/
│   │   │   ├── authRoutes.js
│   │   │   ├── eventRoutes.js
│   │   │   └── favoriteRoutes.js
│   │   └── server.js
│   ├── events.db                 # Banco SQLite
│   └── package.json
│
└── frontend/
    ├── lib/
    │   ├── models/
    │   │   ├── user.dart
    │   │   └── event.dart
    │   ├── screens/
    │   │   ├── login_screen.dart
    │   │   ├── register_screen.dart
    │   │   ├── home_screen.dart
    │   │   ├── calendar_screen.dart
    │   │   ├── favorites_screen.dart
    │   │   ├── establishment_screen.dart
    │   │   ├── create_event_screen.dart
    │   │   ├── edit_event_screen.dart
    │   │   ├── event_detail_screen.dart
    │   │   └── main_screen.dart
    │   ├── services/
    │   │   ├── api_service.dart
    │   │   └── storage_service.dart
    │   ├── widgets/
    │   │   ├── event_card.dart
    │   │   └── state_widgets.dart
    │   ├── theme/
    │   │   └── app_theme.dart
    │   ├── utils/
    │   │   └── date_formatter.dart
    │   └── main.dart
    └── pubspec.yaml
```

## 🗄 Modelo de Dados

### users
```
id (INTEGER PRIMARY KEY)
nome (TEXT)
email (TEXT UNIQUE)
senha (TEXT - bcrypt)
tipo (TEXT - USUARIO_COMUM | ESTABELECIMENTO)
criadoEm (DATETIME)
```

### events
```
id (INTEGER PRIMARY KEY)
titulo (TEXT)
descricao (TEXT)
dataHora (DATETIME)
local (TEXT)
categoria (TEXT - SHOW, ESPORTE, RELIGIAO, FEIRA, REUNIAO, OUTROS)
destaque (BOOLEAN)
criadoPor (INTEGER - FK users)
criadoEm (DATETIME)
```

### favorites
```
id (INTEGER PRIMARY KEY)
usuarioId (INTEGER - FK users)
eventoId (INTEGER - FK events)
criadoEm (DATETIME)
UNIQUE(usuarioId, eventoId)
```

## 🔐 Segurança

✅ Senhas criptografadas com bcryptjs  
✅ Tokens JWT com expiração de 7 dias  
✅ Validação de permissões nas rotas  
✅ Apenas o dono pode editar/deletar seus eventos  
✅ Usuários comuns não podem criar eventos  

## 📱 Compatibilidade

- **Flutter**: 3.0.0+
- **Android**: 5.0+ (API 21+)
- **iOS**: 11.0+
- **Node.js**: 16.0+

## 🚨 Troubleshooting

### Conexão recusada
- Verifique se backend está rodando: `npm run dev`
- Porta 3000 está aberta?
- No emulador Android, use `10.0.2.2` em vez de `localhost`
- Em dispositivo real, use o IP da máquina (ex: `192.168.1.100`)

### Erro CORS
- CORS já está ativado no backend
- Verifique se o domínio está correto em `api_service.dart`

### Banco de dados travado
- Feche outras conexões SQLite
- Delete `backend/events.db` para recriar

## 📝 Dados de Teste

### Usuário Comum
```
Nome: João Silva
Email: joao@test.com
Senha: 123456
Tipo: USUARIO_COMUM
```

### Estabelecimento
```
Nome: Bar do Fulano
Email: bar@test.com
Senha: 123456
Tipo: ESTABELECIMENTO
```

## 🎯 Fluxo de Uso

1. **Novo Usuário**: Registra conta (comum ou estabelecimento)
2. **Login**: Autentica e recebe JWT
3. **Usuário Comum**:
   - Visualiza eventos na home
   - Aplica filtros e busca
   - Abre detalhes do evento
   - Favorita, compartilha ou adiciona ao calendário
   - Acessa tela de favoritos
   - Visualiza calendário mensal

4. **Estabelecimento**:
   - Acessa área "Meus Eventos"
   - Cria novo evento
   - Edita ou deleta eventos próprios
   - Gerencia todos seus eventos

## 🎨 Design

- Material 3 conforme especificação Google
- Cores por categoria para melhor identificação
- Icons para cada tipo de evento
- Cards responsivos e modernos
- Tema adaptável (claro/escuro)

## 📦 Dependências Principais

### Backend
- express
- sqlite3
- bcryptjs
- jsonwebtoken
- cors

### Frontend
- http
- shared_preferences
- table_calendar
- share_plus
- add_2_calendar
- intl

## 📄 Licença

MIT

---

**Desenvolvido com ❤️ usando Flutter e Node.js**

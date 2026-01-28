# Arquitetura do Frontend React + Vite

## 📋 Índice
- [Visão Geral](#visão-geral)
- [Estrutura de Diretórios](#estrutura-de-diretórios)
- [Componentes](#componentes)
- [Páginas](#páginas)
- [Serviços](#serviços)
- [Autenticação](#autenticação)
- [Fluxo de Dados](#fluxo-de-dados)

## Visão Geral

O frontend é uma SPA (Single Page Application) built com React + Vite, que oferece:
- Interface moderna e responsiva
- Autenticação JWT com persistência
- Integração total com a API Node.js
- Roteamento client-side com React Router
- CSS Modules para styling isolado

## Estrutura de Diretórios

```
frontend/
├── src/
│   ├── components/              # Componentes reutilizáveis
│   │   ├── Header.jsx          # Cabeçalho da aplicação
│   │   ├── Header.module.css   # Estilos do header
│   │   ├── EventCard.jsx       # Card de evento
│   │   ├── EventCard.module.css # Estilos do card
│   │   └── index.jsx           # Exports de componentes
│   │
│   ├── pages/                   # Páginas da aplicação
│   │   ├── Login.jsx           # Tela de login
│   │   ├── Register.jsx        # Tela de cadastro
│   │   ├── Home.jsx            # Listagem de eventos
│   │   ├── EventDetail.jsx     # Detalhes do evento
│   │   ├── Favorites.jsx       # Eventos favoritos
│   │   ├── MyEvents.jsx        # Meus eventos (estabelecimento)
│   │   ├── CreateEvent.jsx     # Criar evento
│   │   ├── EditEvent.jsx       # Editar evento
│   │   └── *.module.css        # Estilos específicos
│   │
│   ├── services/
│   │   └── api.js              # Configuração Axios + endpoints
│   │
│   ├── main.jsx                # Componente App com routing
│   ├── index.jsx               # Entry point React
│   └── index.css               # Estilos globais
│
├── index.html                  # Template HTML
├── vite.config.js             # Configuração Vite
├── package.json
├── .env                        # Variáveis de ambiente
├── .env.example               # Template de .env
├── .gitignore
└── README.md

## Componentes

### Header
- Renderiza título da aplicação
- Menu de navegação (login/cadastro ou user menu)
- Logout com limpeza de localStorage
- Responsivo para mobile

### EventCard
- Exibe resumo do evento
- Botão para adicionar/remover dos favoritos
- Botão "Ver Detalhes"
- Mostra categoria e data
- Design limpo com hover effects

### Componentes base (index.jsx)
- **Button**: Botão reutilizável com variantes (primary/secondary)
- **Input**: Campo de entrada com validação de erro
- **Card**: Container base para conteúdo
- **Loading**: Spinner de carregamento
- **Modal**: Dialog reutilizável

## Páginas

### Login
- Validação de email e senha
- Mensagens de erro
- Redirecionamento para Home após login bem-sucedido
- Link para cadastro

### Register
- Formulário com nome, email, senha, tipo de estabelecimento
- Validação frontend
- Redirecionamento para Login após sucesso
- Link para login

### Home
- Listagem de todos os eventos
- Busca por nome em tempo real
- Filtro por categoria
- Cards dos eventos com ação favoritar
- Acesso à detalhes do evento
- Botão para criar evento (protegido)

### EventDetail
- Visualização completa do evento
- Informações: titulo, descrição, categoria, data, local
- Preço e capacidade (se disponível)
- Ação de favoritar/desfavoritar
- Botão de contato (placeholder)

### Favorites
- Lista de eventos favoritados pelo usuário
- Mesma estrutura de cards que Home
- Opção de remover dos favoritos

### MyEvents
- Listagem dos eventos criados pelo estabelecimento
- Botões para editar e deletar
- Link para criar novo evento
- Confirmação antes de deletar

### CreateEvent
- Formulário para criar novo evento
- Campos: título, descrição, categoria, data, local, preço, capacidade
- Validação de campos obrigatórios
- Redirecionamento para MyEvents após sucesso

### EditEvent
- Carrega dados do evento via API
- Formulário pré-preenchido
- Atualização de dados
- Redirecionamento para MyEvents após sucesso

## Serviços

### api.js
Configuração centralizada de requisições HTTP com Axios:

```javascript
// Interceptadores automáticos
- Adiciona token JWT em cada requisição
- Redireciona para login em caso de 401 (token expirado)

// Endpoints agrupados
authAPI.login(email, password)
authAPI.register(name, email, password, establishmentType)
authAPI.logout()

eventsAPI.getAll(filters)
eventsAPI.getById(id)
eventsAPI.create(eventData)
eventsAPI.update(id, eventData)
eventsAPI.delete(id)
eventsAPI.getByEstablishment(establishmentId)

favoritesAPI.getAll()
favoritesAPI.addFavorite(eventId)
favoritesAPI.removeFavorite(eventId)
```

## Autenticação

### Fluxo de Autenticação

1. **Login**
   - Usuário entra email/senha
   - API retorna token JWT + dados do usuário
   - Token salvo em localStorage
   - User info salvo em localStorage
   - Redirecionamento para Home

2. **Persistência de Sessão**
   - No carregamento da app, verifica localStorage
   - Se houver token, restaura sessão
   - Usuário continua logado após refresh

3. **Logout**
   - Remove token do localStorage
   - Remove user info do localStorage
   - Redirecionamento para login

4. **Token Expirado**
   - Interceptador de resposta detecta 401
   - Limpa localStorage
   - Redirecionamento para login

### Rotas Protegidas

```javascript
<ProtectedRoute>
  - Verifica se user está logado
  - Se não, redireciona para /login
  - Se sim, renderiza componente
</ProtectedRoute>
```

## Fluxo de Dados

### Componentes com Estado Local
- **Login/Register**: estado de form + validação
- **Home**: estado de eventos, favoritos, filtros, busca
- **EventDetail**: estado de evento, favorito
- **CreateEvent/EditEvent**: estado de formulário

### Armazenamento Global
- Token JWT → localStorage
- User info → localStorage
- Estado da app (user logado) → useState em App.jsx

### Requisições
```
Usuário interage → Componente atualiza estado local
                 → Chama função em api.js
                 → Axios intercepta e adiciona token
                 → API recebe requisição
                 → Resposta atualiza estado local
                 → Re-render do componente
```

## Estilos

### Estratégia CSS
- CSS Modules para estilos específicos de componentes
- Estilos globais em index.css (normalização, temas)
- Variáveis CSS para cores e valores comuns
- Mobile-first com media queries

### Cores Principais
```css
--primary-color: #667eea
--secondary-color: #764ba2
--error-color: #c62828
--success-color: #2e7d32
--text-primary: #333
--text-secondary: #666
```

## Performance

- **Lazy Loading**: React Router permite route-based code splitting
- **CSS Modules**: Estilos encapsulados, sem conflitos
- **Vite**: Bundler ultra-rápido com HMR (Hot Module Replacement)
- **Axios**: Reuso de instância com interceptadores

## Próximos Passos Sugeridos

1. Integrar Material UI para mais componentes prontos
2. Implementar paginação na listagem de eventos
3. Adicionar filtros avançados (data, preço, distância)
4. Implementar sistema de notificações
5. Adicionar tema dark/light mode
6. Melhorar tratamento de erros com toast notifications
7. Implementar infinite scroll ou pagination

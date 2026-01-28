# Events Goianinha - Frontend

Frontend em React + Vite para o projeto Events Goianinha.

## 🚀 Início Rápido

### Pré-requisitos
- Node.js 16+ instalado
- Backend rodando em `http://localhost:3000`

### Instalação

```bash
# Instalar dependências
npm install

# Iniciar servidor de desenvolvimento
npm run dev

# Build para produção
npm run build

# Visualizar build de produção
npm run preview
```

O aplicativo estará disponível em `http://localhost:5173`

## 📁 Estrutura do Projeto

```
frontend/
├── src/
│   ├── components/          # Componentes reutilizáveis
│   │   ├── Header.jsx
│   │   ├── EventCard.jsx
│   │   └── index.js
│   ├── pages/              # Páginas da aplicação
│   │   ├── Login.jsx
│   │   ├── Register.jsx
│   │   ├── Home.jsx
│   │   ├── EventDetail.jsx
│   │   ├── Favorites.jsx
│   │   ├── MyEvents.jsx
│   │   ├── CreateEvent.jsx
│   │   └── EditEvent.jsx
│   ├── services/           # Serviços de API
│   │   └── api.js
│   ├── main.jsx            # Componente principal
│   ├── index.jsx           # Entry point
│   └── index.css           # Estilos globais
├── index.html              # HTML principal
├── vite.config.js          # Configuração Vite
├── package.json
└── README.md
```

## 🎨 Funcionalidades

### Autenticação
- ✅ Login
- ✅ Cadastro
- ✅ Token JWT persistido no localStorage

### Eventos
- ✅ Listar todos os eventos
- ✅ Visualizar detalhes do evento
- ✅ Buscar por nome
- ✅ Filtrar por categoria
- ✅ Favoritar/desfavoritar eventos
- ✅ Ver eventos favoritos
- ✅ Criar novo evento
- ✅ Editar evento
- ✅ Deletar evento
- ✅ Listar meus eventos

## 🔧 Configuração API

A URL base da API é configurada em `src/services/api.js`:
- Desenvolvimento: `http://localhost:3000/api`
- Pode ser alterada via variável de ambiente `VITE_API_URL`

### Interceptadores

O cliente Axios possui:
- ✅ Interceptador de requisição (adiciona token automaticamente)
- ✅ Interceptador de resposta (redireciona para login em caso de 401)

## 🎯 Tecnologias

- **React 18** - UI Framework
- **Vite** - Build tool
- **React Router v6** - Roteamento
- **Axios** - HTTP Client
- **CSS Modules** - Estilos

## 📝 Notas de Desenvolvimento

### Token JWT

O token é automaticamente:
1. Armazenado no localStorage após login
2. Adicionado em cada requisição no header `Authorization: Bearer <token>`
3. Validado automaticamente (redirecionamento em caso de expiração)

### Variáveis de Ambiente

Crie um arquivo `.env` na raiz do projeto:

```env
VITE_API_URL=http://localhost:3000/api
```

## 🐛 Troubleshooting

### Erro "Cannot find module"
Limpe o cache:
```bash
rm -rf node_modules package-lock.json
npm install
```

### CORS Error
Certifique-se de que o backend está rodando e aceita requisições CORS.

### Token expirado
O aplicativo detecta automaticamente e redireciona para login.

## 📞 Suporte

Para problemas com a API, verifique a documentação em `API.md` no diretório raiz.

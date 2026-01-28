# 🚀 Quick Start - Frontend React

## Iniciar em 2 Minutos

### Pré-requisitos
- Node.js 16+
- Backend rodando em `http://localhost:3000`

### Passo 1: Instalar Dependências

```bash
cd frontend
npm install
```

### Passo 2: Iniciar Servidor

```bash
npm run dev
```

### Passo 3: Abrir no Navegador

Acesse: `http://localhost:5173`

## Pronto! 🎉

Agora você pode:

- **Login/Registro** - Criar sua conta
- **Explorar Eventos** - Buscar e filtrar
- **Favoritar** - Salvar seus eventos favoritos
- **Criar Eventos** - Se for um estabelecimento
- **Editar/Deletar** - Gerenciar seus eventos

## Estrutura de Páginas

```
🏠 Home (/)
├── 🔍 Buscar e Filtrar
├── ❤️ Favoritar
└── 📄 Ver Detalhes

🔐 Login (/login)
└── → Cadastro (/register)

👤 Detalhes do Evento (/event/:id)
├── ❤️ Favoritar/Desfavoritar
└── 📞 Contato

⭐ Favoritos (/favorites)
└── 🔄 Ver/Remover

🏢 Meus Eventos (/my-events)
├── ➕ Criar (/create-event)
├── ✏️ Editar (/edit-event/:id)
└── 🗑️ Deletar
```

## Comandos Úteis

```bash
# Desenvolvimento com hot reload
npm run dev

# Build para produção
npm run build

# Visualizar build de produção
npm run preview

# Verificar erros
npm run build -- --mode check
```

## Variáveis de Ambiente

Crie um `.env` na raiz de `frontend/`:

```env
VITE_API_URL=http://localhost:3000/api
```

## Arquivos Importantes

| Arquivo | Descrição |
|---------|-----------|
| `src/main.jsx` | App principal com routing |
| `src/services/api.js` | Configuração de requisições |
| `src/pages/` | Páginas da aplicação |
| `src/components/` | Componentes reutilizáveis |
| `vite.config.js` | Configuração do Vite |
| `package.json` | Dependências do projeto |

## Primeiro Teste

1. Abra `http://localhost:5173/login`
2. Clique em "Cadastro"
3. Preencha o formulário
4. Confirme o cadastro
5. Faça login
6. Explore os eventos!

## Integração com Backend

O frontend se conecta ao backend em `http://localhost:3000/api`

**Endpoints principais**:
- `POST /api/auth/login` - Login
- `POST /api/auth/register` - Cadastro
- `GET /api/events` - Listar eventos
- `POST /api/events` - Criar evento
- `POST /api/favorites` - Adicionar favorito

Veja mais em `API_CONFIG.md`

## Troubleshooting

### ❌ "Cannot GET /"
```bash
# Certifique-se que o servidor está rodando
npm run dev
```

### ❌ "Cannot connect to API"
```bash
# Verifique se o backend está rodando na porta 3000
# Na pasta backend: npm start
```

### ❌ "Port 5173 already in use"
```bash
# Use outra porta
npm run dev -- --port 5174
```

Veja mais em `TROUBLESHOOTING.md`

## Próximas Passos

1. Ler `ARCHITECTURE.md` - Entender a estrutura
2. Ler `API_CONFIG.md` - Conhecer os endpoints
3. Explorar `src/` - Estudar o código
4. Customizar - Adicionar suas features

## Recursos

- 📖 [React Docs](https://react.dev)
- ⚡ [Vite Guide](https://vitejs.dev/guide/)
- 🛣️ [React Router](https://reactrouter.com)
- 📡 [Axios Guide](https://axios-http.com)

---

**Pronto para começar?** Rode `npm run dev` e tenha diversão! 🎉

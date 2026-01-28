# Guia de Troubleshooting - Frontend React

## Problemas Comuns

### 1. "Cannot GET /" ou página branca
**Causa**: Servidor não está rodando ou rota não encontrada

**Solução**:
```bash
# Certifique-se de que o servidor está rodando
npm run dev

# Verifique a URL: deve ser http://localhost:5173
```

### 2. Erro "Failed to fetch" nas requisições de API
**Causa**: Backend não está rodando ou URL incorreta

**Solução**:
```bash
# Verifique se o backend está rodando em :3000
# Na pasta backend:
npm start

# Verifique a URL em src/services/api.js
# Deve estar como: http://localhost:3000/api
```

### 3. CORS Error
**Causa**: Backend não permite requisições CORS do frontend

**Solução**:
Verifique o arquivo `backend/src/server.js` - deve ter CORS habilitado:
```javascript
const cors = require('cors');
app.use(cors());
```

### 4. Token não é persistido
**Causa**: localStorage desabilitado ou erro ao guardar

**Solução**:
```bash
# Abra DevTools (F12)
# Console → localStorage.getItem('token')
# Deve retornar o token se logado

# Se vazio, verifique:
# 1. Login foi bem-sucedido?
# 2. Response contém token?
```

### 5. Redireciona para login mesmo autenticado
**Causa**: Token expirado ou inválido

**Solução**:
```bash
# Abra DevTools → Application → Local Storage
# Verifique:
# - token (deve ter valor)
# - user (deve ser JSON válido)

# Se vazio, faça login novamente
# Se não vazio, verifique se o token é válido na API
```

### 6. "npm install" demora muito ou falha
**Causa**: Problemas de conexão ou cache corrompido

**Solução**:
```bash
# Limpar cache npm
npm cache clean --force

# Deletar node_modules e lock file
rm -rf node_modules package-lock.json

# Reinstalar
npm install
```

### 7. Porta 5173 já está em uso
**Causa**: Outro processo está usando a porta

**Solução**:
```bash
# Opção 1: Matar o processo
lsof -i :5173
kill -9 <PID>

# Opção 2: Usar outra porta
npm run dev -- --port 5174
```

### 8. Erro ao criar/editar evento
**Causa**: Validação do backend ou dados incompletos

**Solução**:
1. Abra DevTools → Network
2. Veja a requisição POST/PUT
3. Verifique se os dados enviados estão corretos
4. Verifique a resposta do servidor (error message)

### 9. Imagens não carregar (se implementado)
**Causa**: URL de imagem incorreta ou servidor não serve estáticos

**Solução**:
```javascript
// Em EventCard.jsx ou similar
<img src={`${process.env.VITE_API_URL}/uploads/${event.image}`} />
```

### 10. Hot Module Replacement (HMR) não funciona
**Causa**: Firewall ou configuração incorreta

**Solução**:
```javascript
// vite.config.js
export default {
  server: {
    hmr: {
      host: 'localhost',
      port: 5173
    }
  }
}
```

## Ferramentas de Debug

### DevTools do Navegador (F12)

**Console** - Ver erros JavaScript
**Network** - Ver requisições HTTP
**Application → Local Storage** - Ver dados persistidos
**Application → Cookies** - Ver tokens se usar cookies

### VS Code Extensions Recomendadas

```json
{
  "recommendations": [
    "dbaeumer.vscode-eslint",
    "esbenp.prettier-vscode",
    "React-dev-tools",
    "thunder-client"
  ]
}
```

### Teste de Requisições

Use Thunder Client ou Postman:
```
GET http://localhost:3000/api/events
Headers: Authorization: Bearer <seu_token>
```

## Performance

### Medir Performance

```javascript
// Em main.jsx
console.time('App Init');
// ... código
console.timeEnd('App Init');
```

### Reduzir Bundle Size

```bash
# Analizar bundle
npm install -g webpack-bundle-analyzer

# Verificar tamanho
npm run build
```

## Logs Úteis

```javascript
// api.js - Adicionar logs
api.interceptors.request.use(config => {
  console.log('Request:', config.url, config.data);
  return config;
});

api.interceptors.response.use(
  response => {
    console.log('Response:', response.url, response.data);
    return response;
  },
  error => {
    console.error('Error:', error.response?.data);
    return Promise.reject(error);
  }
);
```

## Resetar Dados de Desenvolvimento

```bash
# Limpar localStorage
# DevTools Console:
localStorage.clear();
location.reload();

# Ou criar botão de reset:
<button onClick={() => {
  localStorage.clear();
  window.location.href = '/login';
}}>Reset</button>
```

## Contato com Suporte

Se o problema persistir:
1. Verifique os logs do terminal
2. Copie a mensagem de erro completa
3. Verifique a documentação da API em `../API.md`
4. Abra uma issue no GitHub com:
   - OS e versão
   - Node.js versão
   - Versão do navegador
   - Passos para reproduzir
   - Screenshot/log do erro

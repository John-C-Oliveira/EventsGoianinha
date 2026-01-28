# 🚀 Deploy Frontend - React + Vite

## Opções de Deploy

### 1. Vercel (Recomendado)

**Vantagens**: Gratuito, automático, rápido

```bash
# Instalar Vercel CLI
npm install -g vercel

# Deploy
cd frontend
vercel

# Configurar variáveis de ambiente
# No dashboard Vercel → Settings → Environment Variables
VITE_API_URL=https://api.seu-dominio.com/api
```

### 2. Netlify

**Vantagens**: Gratuito, fácil, suporta serverless

```bash
# Instalar Netlify CLI
npm install -g netlify-cli

# Build
npm run build

# Deploy
netlify deploy --prod --dir=dist
```

Ou com git:
```bash
# Push para GitHub/GitLab
git push

# Conectar no Netlify Dashboard
# Settings → Build → CI/CD
```

### 3. GitHub Pages

**Vantagens**: Gratuito, integrado com git

```bash
# Instalar dependência
npm install --save-dev gh-pages

# Adicionar ao package.json
{
  "scripts": {
    "deploy": "npm run build && gh-pages -d dist"
  }
}

# Deploy
npm run deploy
```

### 4. AWS S3 + CloudFront

**Vantagens**: Escalável, CDN global

```bash
# Build
npm run build

# Fazer upload
aws s3 sync dist/ s3://seu-bucket/

# Invalidar cache CloudFront
aws cloudfront create-invalidation --distribution-id ID --paths "/*"
```

### 5. DigitalOcean App Platform

**Vantagens**: Simples, acessível

1. Conectar repositório GitHub
2. Selecionar branch `main`
3. Definir comandos:
   - Build: `npm run build`
   - Output: `dist`
4. Adicionar variáveis de ambiente
5. Deploy!

### 6. Docker + Heroku

```dockerfile
# Dockerfile
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

```bash
# Deploy Heroku
heroku login
heroku create seu-app
git push heroku main
```

## Configuração Pré-Deploy

### 1. Variáveis de Ambiente

Criar `.env.production`:
```env
VITE_API_URL=https://api.seu-dominio.com/api
VITE_APP_TITLE=Events Goianinha
```

### 2. Verificação de Build

```bash
# Build local
npm run build

# Testar build
npm run preview

# Verificar tamanho
ls -lh dist/
```

### 3. Verificar Cors no Backend

Backend deve ter CORS habilitado para seu domínio:

```javascript
// backend/src/server.js
const cors = require('cors');

app.use(cors({
  origin: ['https://seu-frontend.com', 'http://localhost:5173'],
  credentials: true
}));
```

## Configuração por Plataforma

### Vercel

**vercel.json:**
```json
{
  "buildCommand": "npm run build",
  "outputDirectory": "dist",
  "env": {
    "VITE_API_URL": "@api_url"
  }
}
```

**Envs no Dashboard**:
- Aba "Environment Variables"
- Adicionar `VITE_API_URL`
- Selecionar Production

### Netlify

**netlify.toml:**
```toml
[build]
  command = "npm run build"
  publish = "dist"

[env]
  VITE_API_URL = "https://api.seu-dominio.com/api"

[[redirects]]
  from = "/*"
  to = "/index.html"
  status = 200
```

### GitHub Pages

**vite.config.js:**
```javascript
export default {
  base: '/EventsGoianinha/',  // seu-repo
  // ... resto da config
}
```

## SSL/TLS

Todas as plataformas oferecem certificados HTTPS gratuitos.

- Vercel: Automático
- Netlify: Automático
- GitHub Pages: Automático
- AWS: Mediante ACM
- DigitalOcean: Automático

## Otimizações

### 1. Minificação

Já feito pelo Vite automaticamente

### 2. Compressão

```javascript
// vite.config.js
import compression from 'vite-plugin-compression'

export default {
  plugins: [
    compression({
      algorithm: 'brotli',
      threshold: 10240
    })
  ]
}
```

### 3. Cache Busting

Vite já faz isso automaticamente nos filenames

### 4. Image Optimization

```bash
npm install --save-dev vite-plugin-image-optimization
```

## Monitoramento

### Sentry (Error Tracking)

```bash
npm install @sentry/react @sentry/tracing
```

```javascript
// src/main.jsx
import * as Sentry from "@sentry/react";

Sentry.init({
  dsn: "sua-dsn",
  integrations: [
    new Sentry.Replay(),
  ],
  tracesSampleRate: 1.0,
});
```

### Google Analytics

```html
<!-- index.html -->
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_ID');
</script>
```

## CI/CD Pipeline

### GitHub Actions

**.github/workflows/deploy.yml:**
```yaml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: 18
      - run: npm install
      - run: npm run build
      - uses: actions/upload-artifact@v3
        with:
          name: dist
          path: dist/
```

## Checklist Pré-Deploy

- [ ] Variáveis de ambiente configuradas
- [ ] Backend URL corrigida no .env
- [ ] Build local testado com `npm run build`
- [ ] `npm run preview` funciona
- [ ] CORS habilitado no backend
- [ ] Testes passando
- [ ] Sem erros no console
- [ ] Performance testada
- [ ] SSL/TLS habilitado
- [ ] Domínio apontando corretamente

## Troubleshooting Pós-Deploy

### Blank Page

```javascript
// Verificar console (F12)
// Procurar por erros CORS ou JS

// Verificar .env.production
// Certificar que API_URL está correto
```

### API Não Funciona

```bash
# Verificar conectividade
curl https://api.seu-dominio.com/api/events

# Verificar CORS headers
# DevTools → Network → Request Headers
# Deve ter Access-Control-Allow-Origin
```

### Styles não carregam

```bash
# Build novamente
npm run build

# Verificar dist/
# Deve ter arquivos CSS e JS
```

## Rollback Rápido

### Vercel
```bash
vercel rollback
```

### Netlify
Dashboard → Deploys → Selecionar versão anterior

### GitHub Pages
```bash
git revert seu-commit-hash
git push
```

## Performance Monitoring

```bash
# Lighthouse análise
npm install -g lighthouse

# Verificar local
npm run build
npm run preview

# Acessar localhost:5173
# DevTools → Lighthouse → Analyze
```

## Custo Estimado

| Plataforma | Gratuito | Pago |
|-----------|----------|------|
| Vercel | Sim | $20/mês+ |
| Netlify | Sim | $19/mês+ |
| GitHub Pages | Sim | N/A |
| AWS | Não (free tier 1 ano) | Variável |
| DigitalOcean | Sim | $4/mês+ |

---

**Pronto para ir ao ar!** 🚀

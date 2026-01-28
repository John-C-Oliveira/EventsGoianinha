# ⚡ INÍCIO RÁPIDO - 5 MINUTOS

## ✅ Pré-requisitos
- Node.js 16+ instalado
- Flutter 3.0+ instalado
- Um emulador Android/iOS ou dispositivo físico

---

## 🚀 Rodar Backend

### Terminal 1
```bash
cd /workspaces/EventsGoianinha/backend

# Instalar (se necessário)
npm install

# Rodar em desenvolvimento
npm run dev
```

**Esperado:**
```
Servidor rodando em http://localhost:3000
Conectado ao SQLite
Banco de dados inicializado
```

✅ Backend está pronto!

---

## 📱 Rodar Frontend

### Terminal 2
```bash
cd /workspaces/EventsGoianinha/frontend

# Instalar dependências
flutter pub get

# Rodar
flutter run
```

**Aguarde:** O app compilará e abrirá no emulador/dispositivo.

✅ Frontend está pronto!

---

## 🧪 Testar

1. **Registre um usuário comum:**
   - Email: joao@test.com
   - Senha: 123456
   - Tipo: Usuário Comum

2. **Registre um estabelecimento:**
   - Email: bar@test.com
   - Senha: 123456
   - Tipo: Estabelecimento

3. **Com o estabelecimento, crie um evento:**
   - Título: "Show Ao Vivo"
   - Data/Hora: Data futura
   - Local: "Parque Central"
   - Categoria: "SHOW"
   - Destaque: ✓

4. **Com o usuário comum:**
   - Veja o evento na Home
   - Favorite o evento
   - Veja no calendário
   - Compartilhe o evento

---

## 📚 Documentação

- **STATUS.md** - Status completo do projeto
- **API.md** - Endpoints da API
- **SETUP.md** - Setup detalhado
- **RESUMO.md** - Resumo técnico

---

## 🔧 Solução de Problemas

### Backend não conecta
```bash
# Verifique se está rodando
curl http://localhost:3000/health
```

### App Flutter não conecta
- Para emulador Android: IP `10.0.2.2` (já configurado)
- Para dispositivo real: use o IP da sua máquina em `lib/services/api_service.dart`

### Erro de permissão
- Linux/Mac: `chmod +x *.sh`

---

## ✨ Pronto!

Você agora tem um aplicativo completo de Agenda Cultural funcionando!

- 9 telas funcionales
- API REST real
- Banco de dados persistente
- Autenticação JWT
- Sistema de favoritos
- Compartilhamento de eventos
- Calendário interativo

**Divirta-se! 🎉**

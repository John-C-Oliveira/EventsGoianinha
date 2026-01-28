#!/bin/bash

# Script de instalação e inicialização do projeto

echo "🎉 Events Goianinha - Frontend Setup"
echo "===================================="
echo ""

# Verificar se Node.js está instalado
if ! command -v node &> /dev/null; then
    echo "❌ Node.js não está instalado!"
    echo "Por favor, instale Node.js 16+ em https://nodejs.org"
    exit 1
fi

echo "✅ Node.js $(node --version) detectado"
echo "✅ npm $(npm --version) detectado"
echo ""

# Instalação de dependências
echo "📦 Instalando dependências..."
npm install

if [ $? -eq 0 ]; then
    echo "✅ Dependências instaladas com sucesso!"
else
    echo "❌ Erro na instalação de dependências"
    exit 1
fi

echo ""
echo "🚀 Setup completo!"
echo ""
echo "Comandos disponíveis:"
echo "  npm run dev      - Iniciar servidor de desenvolvimento"
echo "  npm run build    - Build para produção"
echo "  npm run preview  - Visualizar build de produção"
echo ""
echo "Para iniciar o desenvolvimento, execute:"
echo "  npm run dev"
echo ""

#!/bin/bash
# Script de compilación para Radio Vivo App
# Ejecutar: chmod +x build.sh && ./build.sh

echo "📱 Radio Vivo - Compilación de App"
echo ""

# Verificar Node.js
echo "Verificando Node.js..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo "✓ Node.js instalado: $NODE_VERSION"
else
    echo "✗ Node.js no encontrado. Instala Node.js desde https://nodejs.org"
    exit 1
fi

# Instalar dependencias
echo ""
echo "Instalando dependencias..."
npm install

# Sincronizar Capacitor
echo ""
echo "Sincronizando con Capacitor..."
npm run sync

echo ""
echo "✓ Configuración completada!"
echo ""
echo "Para compilar la app:"
echo "  Android: npm run android"
echo "  iOS:     npm run ios"
echo ""
echo "NOTA: Para compilar APK sin Android Studio, puedes usar:"
echo "  - Capacitor Cloud (https://capacitor.cloud)"
echo "  - EAS Build (https://expo.dev)"
echo "  - GitHub Actions"


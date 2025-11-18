#!/bin/bash
# Script para compilar APK directamente
# Ejecutar: chmod +x build-apk.sh && ./build-apk.sh

echo "📱 Compilando APK de Radio Vivo..."
echo ""

# Verificar que existe la carpeta android
if [ ! -d "android" ]; then
    echo "⚠ Carpeta 'android' no encontrada. Sincronizando con Capacitor..."
    npm run sync
fi

# Verificar Gradle
echo "Verificando Gradle..."
if [ ! -f "android/gradlew" ]; then
    echo "✗ Gradle no encontrado. Ejecuta primero: npm run sync"
    exit 1
fi

# Sincronizar antes de compilar
echo "Sincronizando archivos..."
npm run sync

# Compilar APK
echo ""
echo "Compilando APK (esto puede tardar varios minutos)..."
echo ""

cd android
chmod +x gradlew
./gradlew assembleDebug

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ APK compilado exitosamente!"
    echo ""
    APK_PATH="app/build/outputs/apk/debug/app-debug.apk"
    if [ -f "$APK_PATH" ]; then
        FULL_PATH=$(realpath $APK_PATH)
        echo "📦 APK generado en:"
        echo "   $FULL_PATH"
        echo ""
        echo "Puedes instalar este APK en tu dispositivo Android."
    fi
else
    echo ""
    echo "✗ Error al compilar el APK"
    echo "Asegúrate de tener Java JDK instalado."
fi

cd ..


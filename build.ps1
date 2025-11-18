# Script de compilación para Radio Vivo App
# Ejecutar en PowerShell: .\build.ps1

Write-Host "📱 Radio Vivo - Compilación de App" -ForegroundColor Cyan
Write-Host ""

# Verificar Node.js
Write-Host "Verificando Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js instalado: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js no encontrado. Instala Node.js desde https://nodejs.org" -ForegroundColor Red
    exit 1
}

# Instalar dependencias
Write-Host ""
Write-Host "Instalando dependencias..." -ForegroundColor Yellow
npm install

# Sincronizar Capacitor
Write-Host ""
Write-Host "Sincronizando con Capacitor..." -ForegroundColor Yellow
npm run sync

Write-Host ""
Write-Host "✓ Configuración completada!" -ForegroundColor Green
Write-Host ""
Write-Host "Para compilar la app:" -ForegroundColor Cyan
Write-Host "  Android: npm run android" -ForegroundColor White
Write-Host "  iOS:     npm run ios" -ForegroundColor White
Write-Host ""
Write-Host "NOTA: Para compilar APK sin Android Studio, puedes usar:" -ForegroundColor Yellow
Write-Host "  - Capacitor Cloud (https://capacitor.cloud)" -ForegroundColor White
Write-Host "  - EAS Build (https://expo.dev)" -ForegroundColor White
Write-Host "  - GitHub Actions" -ForegroundColor White


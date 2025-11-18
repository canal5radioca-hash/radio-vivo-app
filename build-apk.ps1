# Script para compilar APK directamente
# Ejecutar en PowerShell: .\build-apk.ps1

Write-Host "📱 Compilando APK de Radio Vivo..." -ForegroundColor Cyan
Write-Host ""

# Verificar que existe la carpeta android
if (-not (Test-Path "android")) {
    Write-Host "⚠ Carpeta 'android' no encontrada. Sincronizando con Capacitor..." -ForegroundColor Yellow
    npm run sync
}

# Verificar Gradle
Write-Host "Verificando Gradle..." -ForegroundColor Yellow
$gradlePath = "android\gradlew.bat"
if (-not (Test-Path $gradlePath)) {
    Write-Host "✗ Gradle no encontrado. Ejecuta primero: npm run sync" -ForegroundColor Red
    exit 1
}

# Sincronizar antes de compilar
Write-Host "Sincronizando archivos..." -ForegroundColor Yellow
npm run sync

# Compilar APK
Write-Host ""
Write-Host "Compilando APK (esto puede tardar varios minutos)..." -ForegroundColor Yellow
Write-Host ""

Set-Location android
& .\gradlew.bat assembleDebug

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✓ APK compilado exitosamente!" -ForegroundColor Green
    Write-Host ""
    $apkPath = "app\build\outputs\apk\debug\app-debug.apk"
    if (Test-Path $apkPath) {
        $fullPath = (Resolve-Path $apkPath).Path
        Write-Host "📦 APK generado en:" -ForegroundColor Cyan
        Write-Host "   $fullPath" -ForegroundColor White
        Write-Host ""
        Write-Host "Puedes instalar este APK en tu dispositivo Android." -ForegroundColor Green
    }
} else {
    Write-Host ""
    Write-Host "✗ Error al compilar el APK" -ForegroundColor Red
    Write-Host "Asegúrate de tener Java JDK instalado." -ForegroundColor Yellow
}

Set-Location ..


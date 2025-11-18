# 📱 COMANDOS PARA COMPILAR LA APP

## PASO 1: Instalar Node.js (si no lo tienes)
Descarga e instala desde: https://nodejs.org

## PASO 2: Configurar el proyecto

### En Windows (PowerShell):
```powershell
.\build.ps1
```

### En Mac/Linux:
```bash
chmod +x build.sh
./build.sh
```

### O manualmente:
```bash
npm install
npm run sync
```

## PASO 3: Configurar la URL de tu radio

Edita el archivo `app.js` y cambia esta línea (línea 31):
```javascript
const RADIO_URL = 'https://tu-url-de-radio-aqui.com/stream';
```

## PASO 4: Compilar APK para Android

### ✅ OPCIÓN RECOMENDADA: Compilar APK directamente con comandos

#### En Windows (PowerShell):
```powershell
.\build-apk.ps1
```

#### En Mac/Linux:
```bash
chmod +x build-apk.sh
./build-apk.sh
```

#### O con npm:
```bash
npm run build:apk
```

**El APK quedará en:** `android/app/build/outputs/apk/debug/app-debug.apk`

### Opción A: Usar Capacitor CLI (requiere Android Studio instalado)
```bash
npm run android
```

### Opción B: Compilar APK con GitHub Actions (GRATIS - RECOMENDADO)

**📖 Ver guía completa:** `COMPILAR-CON-GITHUB.md`

**Resumen rápido:**
1. Crea un repositorio en GitHub
2. Arrastra y suelta todos los archivos de tu proyecto
3. Ve a la pestaña "Actions" → Se compila automáticamente
4. Descarga el APK desde "Artifacts"

**El archivo `.github/workflows/build.yml` ya está configurado.**

#### Usando Capacitor Cloud:
```bash
npx @capacitor/cli cloud build android
```

#### Usando EAS Build (Expo):
```bash
npm install -g eas-cli
eas build --platform android
```

## PASO 5: Compilar para iOS

```bash
npm run ios
```

Esto abrirá Xcode donde podrás compilar.

---

## COMANDOS RÁPIDOS

```bash
# Instalar dependencias
npm install

# Sincronizar con Capacitor
npm run sync

# Abrir proyecto Android
npm run android

# Abrir proyecto iOS
npm run ios

# Copiar archivos web
npm run copy
```

---

## NOTA IMPORTANTE

Para compilar el APK **sin descargar Android Studio**, puedes usar:

1. **GitHub Actions** (gratis) - Ver ejemplo en `github-actions.yml`
2. **Capacitor Cloud** - Servicio pago de Ionic
3. **EAS Build** - Servicio de Expo (tiene plan gratuito)
4. **AppCenter** - Servicio de Microsoft

La forma más fácil y gratuita es usar GitHub Actions.


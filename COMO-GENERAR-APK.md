# 📦 CÓMO GENERAR EL APK

## ✅ SÍ, SE GENERA UN APK INSTALABLE

Cuando compiles la app, obtendrás un archivo **APK** que puedes instalar directamente en cualquier dispositivo Android.

## 🚀 PASOS PARA GENERAR EL APK

### 1. Instalar dependencias (solo la primera vez)
```bash
npm install
```

### 2. Configurar la URL de tu radio
Edita `app.js` línea 31:
```javascript
const RADIO_URL = 'https://tu-url-de-radio.com/stream';
```

### 3. Sincronizar con Capacitor
```bash
npm run sync
```

### 4. Compilar el APK

#### En Windows (PowerShell):
```powershell
.\build-apk.ps1
```

#### En Mac/Linux:
```bash
chmod +x build-apk.sh
./build-apk.sh
```

#### O directamente con npm:
```bash
npm run build:apk
```

## 📍 DÓNDE ESTÁ EL APK

Una vez compilado, el APK estará en:
```
android/app/build/outputs/apk/debug/app-debug.apk
```

## 📱 INSTALAR EL APK EN TU DISPOSITIVO

1. Transfiere el archivo `app-debug.apk` a tu teléfono Android
2. Abre el archivo desde el administrador de archivos
3. Permite la instalación de fuentes desconocidas si te lo pide
4. ¡Listo! La app se instalará

## ⚠️ REQUISITOS

Para compilar el APK necesitas:
- ✅ Node.js instalado
- ✅ Java JDK 17 o superior
- ✅ Android SDK (se descarga automáticamente con Capacitor)

**NOTA:** Si no tienes Java o Android SDK, puedes usar GitHub Actions para compilar el APK en la nube (gratis).

## 🔄 COMPILAR APK EN LA NUBE (SIN INSTALAR NADA)

Si no quieres instalar Java ni Android SDK, usa GitHub Actions:

1. Crea un repositorio en GitHub
2. Sube tu código
3. El archivo `.github/workflows/build.yml` ya está configurado
4. GitHub compilará el APK automáticamente
5. Descarga el APK desde la pestaña "Actions" de tu repositorio

## 📝 RESUMEN

**SÍ, se genera un APK** que puedes instalar en cualquier Android. Solo ejecuta:
```powershell
.\build-apk.ps1
```

Y el APK quedará listo en la carpeta `android/app/build/outputs/apk/debug/`


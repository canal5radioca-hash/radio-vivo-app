# Radio Vivo - App Móvil

App nativa para iOS y Android con reproductor de radio y video.

## Configuración Inicial

### 1. Instalar dependencias
```bash
npm install
```

### 2. Configurar la URL de tu radio
Edita el archivo `app.js` y cambia la variable `RADIO_URL` con la URL de tu emisora de radio:
```javascript
const RADIO_URL = 'https://tu-url-de-radio.com/stream';
```

### 3. Sincronizar con Capacitor
```bash
npm run sync
```

## Compilar APK para Android

### ✅ Compilar APK directamente (RECOMENDADO)

#### En Windows:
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

### Opción alternativa: Usar Capacitor CLI
```bash
npm run android
```

### Compilar APK manualmente con Gradle:
```bash
cd android
./gradlew assembleDebug  # Linux/Mac
# o
gradlew.bat assembleDebug  # Windows
```
El APK estará en: `android/app/build/outputs/apk/debug/app-debug.apk`

## Compilar para iOS

```bash
npm run ios
```

Esto abrirá Xcode donde podrás compilar la app.

## Estructura del Proyecto

- `index.html` - Interfaz principal
- `styles.css` - Estilos modernos
- `app.js` - Lógica de la aplicación
- `capacitor.config.json` - Configuración de Capacitor

## Características

- ✅ Reproductor de radio en vivo
- ✅ Reproductor de video (soporta YouTube, Vimeo y videos directos)
- ✅ Control de volumen
- ✅ Interfaz moderna y responsiva
- ✅ Compatible con iOS y Android

## Notas

- Para compilar el APK necesitarás tener instalado Android SDK o usar un servicio online como Capacitor Cloud
- La app funciona offline una vez instalada, pero necesita internet para reproducir radio y videos


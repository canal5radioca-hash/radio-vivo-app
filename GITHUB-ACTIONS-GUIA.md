# 🚀 COMPILAR APK CON GITHUB ACTIONS (GRATIS)

## ✅ VENTAJAS
- ✅ **100% GRATIS** - No necesitas instalar nada
- ✅ **Sin Java, sin Android SDK** - Todo se hace en la nube
- ✅ **Automático** - Solo subes el código y GitHub compila
- ✅ **APK listo para descargar** - Directo desde GitHub

## 📋 PASOS PASO A PASO

### PASO 1: Crear cuenta en GitHub (si no tienes)
1. Ve a https://github.com
2. Crea una cuenta gratuita

### PASO 2: Crear un nuevo repositorio
1. Haz clic en el botón **"+"** (arriba derecha) → **"New repository"**
2. Nombre del repositorio: `radio-vivo-app` (o el que quieras)
3. Marca como **Público** o **Privado** (ambos funcionan)
4. **NO marques** "Initialize with README" (ya tienes archivos)
5. Haz clic en **"Create repository"**

### PASO 3: Subir tu código a GitHub

#### Opción A: Desde la terminal (Git)
```bash
# Inicializar Git (si no lo has hecho)
git init

# Agregar todos los archivos
git add .

# Hacer commit
git commit -m "Primera versión de Radio Vivo App"

# Conectar con GitHub (reemplaza TU-USUARIO con tu usuario de GitHub)
git remote add origin https://github.com/TU-USUARIO/radio-vivo-app.git

# Subir código
git branch -M main
git push -u origin main
```

#### Opción B: Desde la interfaz web de GitHub
1. En la página de tu repositorio, verás instrucciones
2. Si ya tienes archivos locales, usa la opción **"uploading an existing file"**
3. Arrastra y suelta TODOS los archivos de tu proyecto
4. Haz clic en **"Commit changes"**

### PASO 4: Verificar que el workflow existe
El archivo `.github/workflows/build.yml` ya está creado en tu proyecto. 
GitHub lo detectará automáticamente.

### PASO 5: Activar GitHub Actions
1. Ve a tu repositorio en GitHub
2. Haz clic en la pestaña **"Actions"** (arriba)
3. Si es la primera vez, haz clic en **"I understand my workflows, enable them"**
4. GitHub comenzará a compilar automáticamente

### PASO 6: Esperar la compilación
1. En la pestaña **"Actions"**, verás un workflow ejecutándose
2. Haz clic en el workflow para ver el progreso
3. Espera 5-10 minutos (la primera vez tarda más)
4. Verás una marca verde ✓ cuando termine

### PASO 7: Descargar el APK
1. Cuando termine la compilación, haz clic en el workflow completado
2. Abajo verás **"Artifacts"** con el nombre **"app-debug"**
3. Haz clic en **"app-debug"** para descargar el APK
4. ¡Listo! Ya tienes tu APK

## 🔄 COMPILAR DE NUEVO (cuando hagas cambios)

### Opción 1: Push automático
Cada vez que subas cambios a GitHub, se compilará automáticamente:
```bash
git add .
git commit -m "Descripción de cambios"
git push
```

### Opción 2: Compilar manualmente
1. Ve a la pestaña **"Actions"**
2. Selecciona el workflow **"Build Android APK"**
3. Haz clic en **"Run workflow"** (botón a la derecha)
4. Selecciona la rama **"main"**
5. Haz clic en **"Run workflow"**

## 📝 CONFIGURAR LA URL DE TU RADIO

Antes de compilar, edita el archivo `app.js` línea 31:
```javascript
const RADIO_URL = 'https://tu-url-de-radio.com/stream';
```

Luego sube los cambios:
```bash
git add app.js
git commit -m "Configurar URL de radio"
git push
```

## 🎯 RESUMEN RÁPIDO

1. **Crear repositorio** en GitHub
2. **Subir código** (arrastrar archivos o usar git)
3. **Ir a Actions** → Se compila automáticamente
4. **Descargar APK** desde Artifacts

## ❓ PREGUNTAS FRECUENTES

### ¿Cuánto cuesta?
**GRATIS** - GitHub Actions tiene 2000 minutos gratis por mes (más que suficiente)

### ¿Necesito instalar algo?
**NO** - Todo se hace en la nube

### ¿Puedo compilar varias veces?
**SÍ** - Puedes compilar todas las veces que quieras

### ¿El código es privado?
Si creas un repositorio **privado**, solo tú puedes verlo

### ¿Cuánto tarda?
Entre 5-10 minutos por compilación

## 🔧 SOLUCIÓN DE PROBLEMAS

### El workflow no aparece
- Verifica que el archivo `.github/workflows/build.yml` existe
- Asegúrate de haberlo subido a GitHub

### Error en la compilación
- Revisa los logs en la pestaña "Actions"
- Verifica que `package.json` tenga todas las dependencias

### No veo el APK en Artifacts
- Espera a que termine completamente la compilación
- Verifica que el workflow terminó con éxito (marca verde)


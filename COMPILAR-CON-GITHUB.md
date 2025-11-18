# 🚀 COMPILAR APK CON GITHUB ACTIONS

## ✅ VENTAJAS
- ✅ **100% GRATIS** - No necesitas instalar Java ni Android SDK
- ✅ **Todo en la nube** - GitHub compila por ti
- ✅ **Automático** - Se compila cada vez que subes cambios
- ✅ **APK listo** - Descarga directa desde GitHub

---

## 📋 PASOS PASO A PASO

### PASO 1: Crear cuenta en GitHub
1. Ve a https://github.com
2. Crea una cuenta (es gratis)

### PASO 2: Crear repositorio nuevo
1. Haz clic en el **"+"** (arriba derecha) → **"New repository"**
2. Nombre: `radio-vivo-app` (o el que quieras)
3. Elige **Público** o **Privado**
4. **NO marques** "Add a README file"
5. Haz clic en **"Create repository"**

### PASO 3: Subir tu código

#### OPCIÓN A: Arrastrar archivos (MÁS FÁCIL)
1. En la página de tu repositorio nuevo
2. Haz clic en **"uploading an existing file"**
3. Arrastra TODOS los archivos de tu carpeta `APP`
4. Escribe un mensaje: "Primera versión"
5. Haz clic en **"Commit changes"**

#### OPCIÓN B: Usar Git (desde terminal)
```bash
# Abre PowerShell en tu carpeta APP
cd "C:\Users\Radio Vivo\Desktop\APP"

# Inicializar Git
git init

# Agregar todos los archivos
git add .

# Hacer commit
git commit -m "Primera versión"

# Conectar con GitHub (reemplaza TU-USUARIO con tu usuario)
git remote add origin https://github.com/TU-USUARIO/radio-vivo-app.git

# Subir código
git branch -M main
git push -u origin main
```

### PASO 4: Activar GitHub Actions
1. Ve a tu repositorio en GitHub
2. Haz clic en la pestaña **"Actions"** (arriba)
3. Si aparece un mensaje, haz clic en **"I understand my workflows, enable them"**
4. GitHub comenzará a compilar automáticamente

### PASO 5: Esperar la compilación
1. En **"Actions"** verás un workflow ejecutándose
2. Haz clic en el workflow para ver el progreso
3. Espera 5-10 minutos (la primera vez tarda más)
4. Verás una marca verde ✓ cuando termine

### PASO 6: Descargar el APK
1. Cuando termine, haz clic en el workflow completado
2. Abajo verás **"Artifacts"** → **"app-debug"**
3. Haz clic en **"app-debug"** para descargar
4. Se descargará un archivo ZIP con el APK dentro
5. ¡Listo! Ya tienes tu APK

---

## 🔄 COMPILAR DE NUEVO

### Automático (cada vez que subes cambios):
```bash
git add .
git commit -m "Descripción de cambios"
git push
```

### Manual (desde GitHub):
1. Ve a **"Actions"**
2. Selecciona **"Build Android APK"**
3. Haz clic en **"Run workflow"** (derecha)
4. Selecciona **"main"**
5. Haz clic en **"Run workflow"**

---

## 📝 ANTES DE COMPILAR

**IMPORTANTE:** Edita `app.js` línea 31 con la URL de tu radio:
```javascript
const RADIO_URL = 'https://tu-url-de-radio.com/stream';
```

Luego sube los cambios a GitHub.

---

## 🎯 RESUMEN RÁPIDO

1. ✅ Crear repositorio en GitHub
2. ✅ Subir código (arrastrar archivos)
3. ✅ Ir a "Actions" → Se compila solo
4. ✅ Descargar APK desde "Artifacts"

---

## ❓ PREGUNTAS FRECUENTES

**¿Cuánto cuesta?**
→ **GRATIS** - 2000 minutos gratis por mes

**¿Necesito instalar algo?**
→ **NO** - Todo se hace en la nube

**¿Cuánto tarda?**
→ 5-10 minutos por compilación

**¿Puedo compilar varias veces?**
→ **SÍ** - Las veces que quieras

**¿El código es privado?**
→ Si creas repositorio privado, solo tú lo ves

---

## 🔧 SI ALGO FALLA

### El workflow no aparece:
- Verifica que el archivo `.github/workflows/build.yml` existe
- Asegúrate de haberlo subido a GitHub

### Error en compilación:
- Revisa los logs en "Actions"
- Verifica que todos los archivos estén subidos

### No veo el APK:
- Espera a que termine completamente
- Verifica que el workflow terminó con éxito (✓ verde)

---

## 📱 INSTALAR EL APK

1. Descarga el ZIP desde GitHub
2. Extrae el archivo `app-debug.apk`
3. Transfiere el APK a tu teléfono Android
4. Abre el APK desde el administrador de archivos
5. Permite instalación de fuentes desconocidas si te lo pide
6. ¡Listo! La app se instalará

---

**¡ESO ES TODO!** Con estos pasos tendrás tu APK compilado en GitHub sin instalar nada.


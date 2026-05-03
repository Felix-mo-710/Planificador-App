# 🚀 TaskMind — Guía de instalación completa
# Todo gratuito. Sigue los pasos en orden.

═══════════════════════════════════════════════
 PASO 1 — Configura la base de datos (Supabase)
═══════════════════════════════════════════════

1. Ve a: https://supabase.com → tu proyecto
2. En el menú lateral → "SQL Editor"
3. Copia TODO el contenido del archivo "supabase-schema.sql"
4. Pégalo en el editor y haz clic en "Run"
5. Deberías ver "Success" — esto crea las tablas tasks y plans

6. Activa login con Google:
   - Ve a Authentication → Providers → Google
   - Activa el toggle
   - Pega tu Client ID y Client Secret de Google Cloud
   - Clic en Save

═══════════════════════════════════════════════
 PASO 2 — Sube el proyecto a GitHub
═══════════════════════════════════════════════

Opción A — Con GitHub Desktop (más fácil):
1. Descarga GitHub Desktop: https://desktop.github.com
2. Instala y conecta tu cuenta GitHub
3. File → New Repository
   - Name: taskmind
   - Local path: elige dónde guardar
4. Copia los archivos de esta carpeta al repositorio
5. Clic en "Commit to main" → "Publish repository"
6. Asegúrate de que sea PUBLIC

Opción B — Con Git en terminal:
git init
git add .
git commit -m "TaskMind inicial"
gh repo create taskmind --public --push

═══════════════════════════════════════════════
 PASO 3 — Despliega en Vercel (web gratuita)
═══════════════════════════════════════════════

1. Ve a: https://vercel.com → Log in with GitHub
2. Clic en "New Project"
3. Importa el repositorio "taskmind"
4. Configuración:
   - Framework Preset: Other
   - Root Directory: ./
   - Build Command: (dejar vacío)
   - Output Directory: ./
5. Clic en "Deploy"
6. En ~1 minuto tendrás una URL tipo: taskmind.vercel.app

7. Agrega esa URL a Google Cloud Console:
   - Ve a tus credenciales OAuth
   - Agrega a "Orígenes autorizados": https://taskmind.vercel.app
   - Agrega a "URIs de redireccionamiento": https://taskmind.vercel.app/auth/v1/callback
   
   IMPORTANTE: También agrégala en Supabase:
   - Authentication → URL Configuration
   - Site URL: https://taskmind.vercel.app
   - Redirect URLs: https://taskmind.vercel.app/*

═══════════════════════════════════════════════
 PASO 4 — Instala como app en tu Android
═══════════════════════════════════════════════

1. Abre Chrome en tu Android
2. Ve a tu URL de Vercel (ej: taskmind.vercel.app)
3. Inicia sesión con Google
4. Chrome mostrará un banner "Agregar a pantalla de inicio"
   - Si no aparece: menú (⋮) → "Agregar a pantalla de inicio"
5. Confirma → La app aparece como ícono en tu pantalla
6. Ábrela desde el ícono → funciona como app completa

Para activar notificaciones en Android:
- Abre la app → pestaña "Alarmas"
- Toca "Activar" → acepta el permiso
- Las alarmas funcionarán aunque Chrome esté en segundo plano

═══════════════════════════════════════════════
 PASO 5 (OPCIONAL) — Generar APK nativo
═══════════════════════════════════════════════

Para notificaciones 100% nativas (aunque la app esté cerrada):

1. Instala en tu PC:
   - Node.js: https://nodejs.org (versión LTS)
   - Android Studio: https://developer.android.com/studio

2. Abre terminal en la carpeta del proyecto:
   npm install
   npx cap add android
   npx cap sync android
   npx cap open android

3. En Android Studio:
   - Build → Build Bundle/APK → Build APK(s)
   - El APK estará en: android/app/build/outputs/apk/debug/

4. Pasa el APK a tu teléfono y toca para instalar
   (Necesitas activar "Fuentes desconocidas" en Ajustes → Seguridad)

═══════════════════════════════════════════════
 RESUMEN DE COSTOS
═══════════════════════════════════════════════

✅ Supabase:        GRATIS (plan free, 500MB, ilimitado para uso personal)
✅ Vercel:          GRATIS (plan hobby, ilimitado para proyectos personales)  
✅ GitHub:          GRATIS
✅ Google OAuth:    GRATIS
✅ La app en sí:    GRATIS
💛 API Anthropic:   Solo cuando uses el chat IA (~$0.01-0.05 por sesión)

Total fijo: $0/mes

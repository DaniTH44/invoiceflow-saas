@echo off
setlocal EnableExtensions EnableDelayedExpansion
title InvoiceFlow SaaS Final - Configuracion

cd /d "%~dp0"

if not exist package.json (
  echo ERROR: Este script debe estar dentro de la carpeta del proyecto.
  pause
  exit /b 1
)

if not exist .env (
  copy .env.example .env >nul
  echo Se ha creado el archivo .env
)

echo ==============================================
echo   INVOICEFLOW SAAS FINAL - CONFIGURACION
echo ==============================================
echo.

set /p DATABASE_URL=DATABASE_URL:
set /p SESSION_SECRET=SESSION_SECRET:
set /p OPENAI_API_KEY=OPENAI_API_KEY:
set /p SUPERADMIN_EMAIL=SUPERADMIN_EMAIL:
set /p SUPERADMIN_PASSWORD=SUPERADMIN_PASSWORD:
set /p APP_BASE_URL=APP_BASE_URL (ej. http://localhost:3000):

(
echo PORT=3000
echo SESSION_SECRET=!SESSION_SECRET!
echo DATABASE_URL=!DATABASE_URL!
echo OPENAI_API_KEY=!OPENAI_API_KEY!
echo APP_BASE_URL=!APP_BASE_URL!
echo SUPERADMIN_EMAIL=!SUPERADMIN_EMAIL!
echo SUPERADMIN_PASSWORD=!SUPERADMIN_PASSWORD!
echo STORAGE_DRIVER=local
echo UPLOAD_DIR=uploads
echo RESET_TOKEN_BASE_URL=!APP_BASE_URL!
echo DEV_SHOW_RESET_LINK=true
) > .env

echo.
where node >nul 2>nul
if errorlevel 1 (
  echo ERROR: Node.js no esta instalado.
  pause
  exit /b 1
)

echo Instalando dependencias...
call npm install
if errorlevel 1 (
  echo ERROR: npm install ha fallado.
  pause
  exit /b 1
)

echo.
where psql >nul 2>nul
if errorlevel 1 (
  echo AVISO: psql no esta instalado en este equipo.
  echo Ejecuta manualmente:
  echo psql "!DATABASE_URL!" -f sql\schema.sql
  pause
  exit /b 0
)

echo Ejecutando esquema SQL...
psql "!DATABASE_URL!" -f sql\schema.sql
if errorlevel 1 (
  echo ERROR: No se pudo ejecutar el esquema.
  pause
  exit /b 1
)

echo.
echo Configuracion completada.
echo Para iniciar la app:
echo npm start
pause

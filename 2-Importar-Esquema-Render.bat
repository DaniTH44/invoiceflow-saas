@echo off
setlocal EnableExtensions EnableDelayedExpansion
title InvoiceFlow - Importar esquema en Render

cd /d "%~dp0"

if not exist "sql\schema.sql" (
  echo ERROR: No se encontro sql\schema.sql
  pause
  exit /b 1
)

where psql >nul 2>nul
if errorlevel 1 (
  echo ERROR: psql no esta instalado en este ordenador.
  echo Instala PostgreSQL o usa el comando manual desde Render Shell.
  pause
  exit /b 1
)

echo ==========================================
echo   IMPORTAR ESQUEMA SQL EN RENDER/POSTGRES
echo ==========================================
echo.
set /p DATABASE_URL=Pegue aqui la DATABASE_URL externa o interna:
if "%DATABASE_URL%"=="" (
  echo ERROR: DATABASE_URL vacia.
  pause
  exit /b 1
)

echo.
echo Ejecutando sql\schema.sql ...
psql "%DATABASE_URL%" -f sql\schema.sql
if errorlevel 1 (
  echo ERROR: No se pudo importar el esquema.
  echo Revise la DATABASE_URL y que la base exista.
  pause
  exit /b 1
)

echo.
echo Esquema importado correctamente.
pause

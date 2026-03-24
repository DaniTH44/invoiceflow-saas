@echo off
setlocal EnableExtensions
cd /d "%~dp0"
if not exist package.json (
  echo ERROR: Ejecuta este script dentro de la carpeta del proyecto.
  pause
  exit /b 1
)
if not exist .env (
  copy .env.example .env >nul
  echo Se ha creado .env. Editalo antes de continuar.
  pause
)
where node >nul 2>nul
if errorlevel 1 (
  echo ERROR: Node.js no esta instalado.
  pause
  exit /b 1
)
call npm install
start "" http://localhost:3000
call npm start
pause

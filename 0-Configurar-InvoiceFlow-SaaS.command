#!/bin/bash
clear
cd "$(dirname "$0")" || exit 1

if [ ! -f "package.json" ]; then
  echo "ERROR: Este script debe estar dentro de la carpeta del proyecto."
  read -n 1 -s -r -p "Pulsa una tecla para cerrar..."
  echo
  exit 1
fi

if [ ! -f ".env" ]; then
  cp .env.example .env
  echo "Se ha creado el archivo .env"
fi

echo "=============================================="
echo "  INVOICEFLOW SAAS FINAL - CONFIGURACION"
echo "=============================================="
echo

read -p "DATABASE_URL: " DATABASE_URL
read -p "SESSION_SECRET: " SESSION_SECRET
read -p "OPENAI_API_KEY: " OPENAI_API_KEY
read -p "SUPERADMIN_EMAIL: " SUPERADMIN_EMAIL
read -p "SUPERADMIN_PASSWORD: " SUPERADMIN_PASSWORD
read -p "APP_BASE_URL (ej. http://localhost:3000): " APP_BASE_URL

cat > .env <<EOF
PORT=3000
SESSION_SECRET=$SESSION_SECRET
DATABASE_URL=$DATABASE_URL
OPENAI_API_KEY=$OPENAI_API_KEY
APP_BASE_URL=$APP_BASE_URL
SUPERADMIN_EMAIL=$SUPERADMIN_EMAIL
SUPERADMIN_PASSWORD=$SUPERADMIN_PASSWORD
STORAGE_DRIVER=local
UPLOAD_DIR=uploads
RESET_TOKEN_BASE_URL=$APP_BASE_URL
DEV_SHOW_RESET_LINK=true
EOF

if ! command -v node >/dev/null 2>&1; then
  echo "ERROR: Node.js no esta instalado."
  read -n 1 -s -r -p "Pulsa una tecla para cerrar..."
  echo
  exit 1
fi

echo "Instalando dependencias..."
npm install || exit 1

if ! command -v psql >/dev/null 2>&1; then
  echo "AVISO: psql no esta instalado."
  echo "Ejecuta manualmente:"
  echo "psql \"$DATABASE_URL\" -f sql/schema.sql"
  read -n 1 -s -r -p "Pulsa una tecla para cerrar..."
  echo
  exit 0
fi

echo "Ejecutando esquema SQL..."
psql "$DATABASE_URL" -f sql/schema.sql || exit 1

echo
echo "Configuracion completada."
echo "Para iniciar la app: npm start"
read -n 1 -s -r -p "Pulsa una tecla para cerrar..."
echo

#!/bin/bash
clear
cd "$(dirname "$0")" || exit 1

if [ ! -f "sql/schema.sql" ]; then
  echo "ERROR: No se encontro sql/schema.sql"
  read -n 1 -s -r -p "Pulsa una tecla para cerrar..."
  echo
  exit 1
fi

if ! command -v psql >/dev/null 2>&1; then
  echo "ERROR: psql no esta instalado."
  read -n 1 -s -r -p "Pulsa una tecla para cerrar..."
  echo
  exit 1
fi

echo "=========================================="
echo "  IMPORTAR ESQUEMA SQL EN RENDER/POSTGRES"
echo "=========================================="
echo
read -p "Pegue aqui la DATABASE_URL externa o interna: " DATABASE_URL

if [ -z "$DATABASE_URL" ]; then
  echo "ERROR: DATABASE_URL vacia."
  read -n 1 -s -r -p "Pulsa una tecla para cerrar..."
  echo
  exit 1
fi

psql "$DATABASE_URL" -f sql/schema.sql || exit 1

echo
echo "Esquema importado correctamente."
read -n 1 -s -r -p "Pulsa una tecla para cerrar..."
echo

# RELEASE FINAL

# InvoiceFlow SaaS Final

Versión funcional más completa del proyecto hasta este punto.

## Incluye
- registro de empresas
- login multiempresa
- roles por empresa
- superadmin global
- dashboard con gráficos configurables
- subida de facturas
- lectura con OpenAI desde backend
- edición de facturas
- exportación a Excel
- alertas de pendientes
- visor PDF
- auditoría
- recuperación de contraseña por token
- configuración por empresa
- logo de empresa
- panel de usuarios

## Arranque local
1. Copia `.env.example` a `.env`
2. Rellena:
   - DATABASE_URL
   - SESSION_SECRET
   - OPENAI_API_KEY
   - SUPERADMIN_EMAIL
   - SUPERADMIN_PASSWORD
   - APP_BASE_URL
3. Ejecuta el esquema:
   - `psql "TU_DATABASE_URL" -f sql/schema.sql`
4. Instala y arranca:
   - `npm install`
   - `npm start`

## Scripts incluidos
- `0-Configurar-InvoiceFlow-SaaS.bat`
- `0-Configurar-InvoiceFlow-SaaS.command`
- `1-Instalar-y-Abrir-InvoiceFlow.bat`

## Despliegue Render
- `render.yaml` incluido
- usa PostgreSQL en Render o Neon
- añade variables de entorno en Render

## Nota importante
Esta es la versión funcional más avanzada generada aquí.
Es usable y está bastante completa, pero no debo llamarla “producción cerrada” porque aún faltan integraciones avanzadas como:
- envío real de emails con Outlook / Microsoft Graph
- almacenamiento cloud de PDFs tipo S3
- rate limiting y monitorización
- tests automáticos

## Recomendación
Usa esta versión como base final funcional y siguiente paso despliegue en Render.

## Estado
Esta carpeta corresponde a la release final funcional generada en esta conversación.

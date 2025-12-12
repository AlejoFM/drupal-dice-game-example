# Script PowerShell para corregir el host de la base de datos en settings.php
# Si instalaste Drupal con "localhost" en lugar de "db", este script lo corrige

Write-Host "🔧 Corrigiendo configuración de base de datos..." -ForegroundColor Cyan

# Verificar que el contenedor esté corriendo
$containerRunning = docker ps | Select-String "drupal_web"
if (-not $containerRunning) {
    Write-Host "❌ Error: El contenedor drupal_web no está corriendo" -ForegroundColor Red
    Write-Host "   Ejecuta: docker-compose up -d" -ForegroundColor Yellow
    exit 1
}

# Verificar que settings.php existe
$settingsExists = docker exec drupal_web test -f /var/www/html/sites/default/settings.php
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error: No se encontró el archivo settings.php" -ForegroundColor Red
    Write-Host "   Asegúrate de que Drupal esté instalado" -ForegroundColor Yellow
    exit 1
}

# Hacer backup del archivo
Write-Host "📦 Creando backup de settings.php..." -ForegroundColor Cyan
docker exec drupal_web cp /var/www/html/sites/default/settings.php /var/www/html/sites/default/settings.php.backup

# Reemplazar 'localhost' por 'db' en la configuración de la base de datos
Write-Host "✏️  Reemplazando 'localhost' por 'db'..." -ForegroundColor Cyan
docker exec drupal_web sed -i "s/'host' => 'localhost'/'host' => 'db'/g" /var/www/html/sites/default/settings.php
docker exec drupal_web sed -i 's/"host" => "localhost"/"host" => "db"/g' /var/www/html/sites/default/settings.php

# También corregir si está en la URL de conexión
docker exec drupal_web sed -i 's|mysql://.*@localhost|mysql://drupal:drupal@db|g' /var/www/html/sites/default/settings.php

Write-Host "✅ Configuración corregida!" -ForegroundColor Green
Write-Host ""
Write-Host "🔄 Limpiando caché de Drupal..." -ForegroundColor Cyan
docker exec drupal_web drush cr

Write-Host ""
Write-Host "✅ ¡Listo! Intenta acceder a tu sitio nuevamente:" -ForegroundColor Green
Write-Host "   http://localhost:8080" -ForegroundColor Yellow
Write-Host ""
Write-Host "📝 Si necesitas restaurar el backup:" -ForegroundColor Cyan
Write-Host "   docker exec drupal_web cp /var/www/html/sites/default/settings.php.backup /var/www/html/sites/default/settings.php" -ForegroundColor Gray


#!/bin/bash

# Script para corregir el host de la base de datos en settings.php
# Si instalaste Drupal con "localhost" en lugar de "db", este script lo corrige

echo "🔧 Corrigiendo configuración de base de datos..."

# Verificar que el contenedor esté corriendo
if ! docker ps | grep -q drupal_web; then
    echo "❌ Error: El contenedor drupal_web no está corriendo"
    echo "   Ejecuta: docker-compose up -d"
    exit 1
fi

# Verificar que settings.php existe
if ! docker exec drupal_web test -f /var/www/html/sites/default/settings.php; then
    echo "❌ Error: No se encontró el archivo settings.php"
    echo "   Asegúrate de que Drupal esté instalado"
    exit 1
fi

# Hacer backup del archivo
echo "📦 Creando backup de settings.php..."
docker exec drupal_web cp /var/www/html/sites/default/settings.php /var/www/html/sites/default/settings.php.backup

# Reemplazar 'localhost' por 'db' en la configuración de la base de datos
echo "✏️  Reemplazando 'localhost' por 'db'..."
docker exec drupal_web sed -i "s/'host' => 'localhost'/'host' => 'db'/g" /var/www/html/sites/default/settings.php
docker exec drupal_web sed -i 's/"host" => "localhost"/"host" => "db"/g' /var/www/html/sites/default/settings.php

# También corregir si está en la URL de conexión
docker exec drupal_web sed -i 's|mysql://.*@localhost|mysql://drupal:drupal@db|g' /var/www/html/sites/default/settings.php

echo "✅ Configuración corregida!"
echo ""
echo "🔄 Limpiando caché de Drupal..."
docker exec drupal_web drush cr

echo ""
echo "✅ ¡Listo! Intenta acceder a tu sitio nuevamente:"
echo "   http://localhost:8080"
echo ""
echo "📝 Si necesitas restaurar el backup:"
echo "   docker exec drupal_web cp /var/www/html/sites/default/settings.php.backup /var/www/html/sites/default/settings.php"


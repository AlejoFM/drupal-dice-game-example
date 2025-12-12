#!/bin/bash

# Script de instalación de Drupal con el módulo dice_game

echo "🚀 Iniciando instalación de Drupal..."

# Esperar a que la base de datos esté lista
echo "⏳ Esperando a que la base de datos esté lista..."
sleep 10

# Instalar Drupal usando Drush
echo "📦 Instalando Drupal..."
docker exec drupal_web drush site:install standard \
  --db-url=mysql://drupal:drupal@db:3306/drupal \
  --account-name=admin \
  --account-pass=admin \
  --account-mail=admin@example.com \
  --site-name="Dice Game Site" \
  --yes

# Habilitar el módulo dice_game
echo "🎲 Habilitando módulo dice_game..."
docker exec drupal_web drush en dice_game --yes

# Limpiar caché
echo "🧹 Limpiando caché..."
docker exec drupal_web drush cr

echo "✅ Instalación completada!"
echo ""
echo "🌐 Accede a tu sitio en: http://localhost:8080"
echo "👤 Usuario: admin"
echo "🔑 Contraseña: admin"
echo "🎲 Módulo: http://localhost:8080/dado-virtual"
echo "⚙️  Configuración: http://localhost:8080/admin/config/development/dice-game"
echo "🗄️  phpMyAdmin: http://localhost:8081"


#!/bin/bash

# Script rápido para iniciar el proyecto

echo "🐳 Iniciando contenedores Docker..."
docker-compose up -d

echo "⏳ Esperando a que los servicios estén listos..."
sleep 15

echo "✅ Contenedores iniciados!"
echo ""
echo "🌐 Drupal: http://localhost:8080"
echo "🗄️  phpMyAdmin: http://localhost:8081"
echo ""
echo "📝 Próximos pasos:"
echo "1. Instalar Drupal: http://localhost:8080"
echo "2. Habilitar módulo: docker exec drupal_web drush en dice_game --yes"
echo "3. Configurar: http://localhost:8080/admin/config/development/dice-game"
echo "4. Probar: http://localhost:8080/dado-virtual"


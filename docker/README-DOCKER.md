# 🐳 Guía de Docker para Drupal Dice Game

Esta configuración de Docker te permite levantar Drupal 10 con el módulo `dice_game` de forma rápida y sencilla.

## 📋 Requisitos Previos

- **Docker Desktop** instalado y corriendo
  - Windows: https://www.docker.com/products/docker-desktop/
  - Mac: https://www.docker.com/products/docker-desktop/
  - Linux: https://docs.docker.com/engine/install/

## 🚀 Inicio Rápido

### 1. Iniciar los contenedores

```bash
docker-compose up -d
```

Este comando:
- Descarga las imágenes necesarias (Drupal, MySQL, phpMyAdmin)
- Crea los contenedores
- Configura la red entre servicios
- Inicia todos los servicios

### 2. Instalar Drupal

Tienes dos opciones:

#### Opción A: Instalación manual (recomendado para primera vez)

1. Abre tu navegador en: **http://localhost:8080**
2. Sigue el asistente de instalación:
   - **Idioma**: Selecciona tu idioma preferido
   - **Perfil**: Selecciona "Estándar"
   - **Configuración de base de datos**:
     - Tipo de base de datos: `MySQL, MariaDB, Percona Server, o similar`
     - Nombre de base de datos: `drupal`
     - Nombre de usuario: `drupal`
     - Contraseña: `drupal`
     - **Host de base de datos: `db`** ⚠️ **IMPORTANTE: NO uses "localhost"**
     - Puerto: `3306`
     
     **⚠️ NOTA CRÍTICA**: Si ves el error "No such file or directory" o "socket file could not be found", es porque ingresaste "localhost" en lugar de "db". En Docker, debes usar el nombre del servicio "db" como host de la base de datos.
   - **Configuración del sitio**:
     - Nombre del sitio: `Dice Game Site` (o el que prefieras)
     - Correo electrónico del sitio: `admin@example.com`
     - Nombre de usuario: `admin`
     - Contraseña: `admin` (o la que prefieras)
     - Correo electrónico: `admin@example.com`

3. Una vez instalado, continúa con el paso 3.

#### Opción B: Instalación automática con script

```bash
# Dar permisos de ejecución al script (Linux/Mac)
chmod +x docker/install.sh

# Ejecutar instalación
./docker/install.sh

# O en Windows PowerShell:
docker exec drupal_web drush site:install standard \
  --db-url=mysql://drupal:drupal@db:3306/drupal \
  --account-name=admin \
  --account-pass=admin \
  --account-mail=admin@example.com \
  --site-name="Dice Game Site" \
  --yes
```

### 3. Habilitar el módulo dice_game

Si usaste la instalación manual, habilita el módulo:

**Desde la UI:**
1. Ve a: **http://localhost:8080/admin/modules**
2. Busca "Dice Game" en la sección "Custom"
3. Marca la casilla
4. Haz clic en "Instalar"

**Desde línea de comandos:**
```bash
docker exec drupal_web drush en dice_game --yes
docker exec drupal_web drush cr
```

### 4. Configurar las consignas

1. Ve a: **http://localhost:8080/admin/config/development/dice-game**
2. Completa las 7 consignas
3. Guarda la configuración

### 5. Probar el módulo

Visita: **http://localhost:8080/dado-virtual**

## 🔧 Comandos Útiles

### Ver logs
```bash
# Logs de todos los servicios
docker-compose logs -f

# Logs solo de Drupal
docker-compose logs -f web

# Logs solo de MySQL
docker-compose logs -f db
```

### Ejecutar comandos Drush
```bash
# Limpiar caché
docker exec drupal_web drush cr

# Listar módulos
docker exec drupal_web drush pm:list

# Actualizar base de datos
docker exec drupal_web drush updb
```

### Acceder al contenedor
```bash
# Acceder al contenedor de Drupal
docker exec -it drupal_web bash

# Acceder a MySQL
docker exec -it drupal_db mysql -u drupal -pdrupal drupal
```

### Detener contenedores
```bash
# Detener sin eliminar datos
docker-compose stop

# Detener y eliminar contenedores (mantiene volúmenes)
docker-compose down

# Detener y eliminar TODO (incluyendo datos)
docker-compose down -v
```

### Reiniciar servicios
```bash
docker-compose restart
```

## 🌐 URLs del Proyecto

- **Drupal**: http://localhost:8080
- **phpMyAdmin**: http://localhost:8081
  - Usuario: `root`
  - Contraseña: `root`
- **Página del dado**: http://localhost:8080/dado-virtual
- **Configuración del módulo**: http://localhost:8080/admin/config/development/dice-game

## 📁 Estructura de Volúmenes

Los datos se persisten en volúmenes de Docker:

- `db_data`: Base de datos MySQL
- `drupal_data`: Archivos de Drupal (sites, themes, etc)
- `./modules`: Módulos custom (montado directamente)

**Importante**: El módulo `dice_game` está montado directamente desde `./modules/custom/dice_game`, por lo que los cambios se reflejan inmediatamente.

## 🔄 Actualizar el Módulo

Como el módulo está montado como volumen, los cambios se reflejan automáticamente. Solo necesitas:

```bash
# Limpiar caché después de cambios
docker exec drupal_web drush cr
```

## 🐛 Solución de Problemas

### Error: "Port already in use"
Si el puerto 8080 o 8081 está ocupado, cambia los puertos en `docker-compose.yml`:
```yaml
ports:
  - "8082:80"  # Cambia 8080 por otro puerto
```

### Error: "Cannot connect to database"

**Error común: "SQLSTATE[HY000] [2002] No such file or directory"**

Este error ocurre cuando usas "localhost" como host de la base de datos. **Solución:**

1. **En el formulario de instalación de Drupal**, usa `db` como host (NO "localhost")
2. Si ya instalaste con "localhost", puedes corregirlo automáticamente:

**Opción A: Script automático (recomendado)**
```bash
# Linux/Mac
chmod +x docker/fix-database-host.sh
./docker/fix-database-host.sh

# Windows PowerShell
.\docker\fix-database-host.ps1
```

**Opción B: Manualmente**
```bash
# Acceder al contenedor
docker exec -it drupal_web bash

# Editar el archivo de configuración
nano /var/www/html/sites/default/settings.php

# Buscar la línea con 'database' y cambiar 'host' de 'localhost' a 'db'
# Debería verse así:
#   'host' => 'db',
```

**Otra opción**: Espera unos segundos a que MySQL termine de iniciar:
```bash
docker-compose logs db
```

### El módulo no aparece
1. Verifica que esté en: `./modules/custom/dice_game`
2. Limpia caché: `docker exec drupal_web drush cr`
3. Verifica permisos del archivo `dice_game.info.yml`

### Reiniciar desde cero
```bash
# Eliminar todo y empezar de nuevo
docker-compose down -v
docker-compose up -d
# Luego seguir con la instalación
```

## 📝 Notas

- Los datos persisten entre reinicios gracias a los volúmenes
- El módulo está montado en tiempo real (cambios inmediatos)
- La configuración PHP está en `docker/php.ini`
- Para producción, ajusta las configuraciones de seguridad

## 🎯 Próximos Pasos

1. ✅ Iniciar contenedores: `docker-compose up -d`
2. ✅ Instalar Drupal (manual o script)
3. ✅ Habilitar módulo: `docker exec drupal_web drush en dice_game -y`
4. ✅ Configurar consignas desde la UI
5. ✅ Probar en: http://localhost:8080/dado-virtual

¡Listo para desarrollar! 🚀


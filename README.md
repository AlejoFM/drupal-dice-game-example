# Módulo Dice Game - Guía de Instalación Local

## 📋 Requisitos Previos

Para ejecutar Drupal 9 o 10 en local necesitas:

### 1. Software Requerido

- **PHP 8.1 o superior** (recomendado PHP 8.2+)
  - Extensiones PHP necesarias: `pdo`, `pdo_mysql`, `gd`, `mbstring`, `xml`, `zip`, `curl`, `opcache`
- **Composer** (gestor de dependencias de PHP)
  - Descargar desde: https://getcomposer.org/
- **Base de datos** (MySQL 5.7+ / MariaDB 10.3+ o PostgreSQL 10+)
  - O usar **XAMPP**, **WAMP**, **MAMP** o **Laragon** (incluyen MySQL y Apache)
- **Servidor web** (Apache o Nginx)
  - O usar **DDEV**, **Docksal**, **Lando** o **Docker** (recomendado para desarrollo)

### 2. Opciones de Entorno Local

#### Opción A: DDEV (Recomendado - Más fácil)
DDEV incluye todo lo necesario (PHP, MySQL, servidor web).

#### Opción B: XAMPP/WAMP/MAMP + Composer
Instalación tradicional con servidor local.

#### Opción C: Docker
Usando contenedores Docker.

---

## 🚀 Instalación Paso a Paso

### Método 1: Con DDEV (Recomendado)

#### 1. Instalar DDEV
```bash
# Windows (PowerShell como administrador)
choco install ddev

# O descargar desde: https://ddev.readthedocs.io/en/stable/
```

#### 2. Crear proyecto Drupal
```bash
# Navegar a la carpeta padre
cd ..

# Crear nuevo proyecto Drupal 10
ddev config --project-type=drupal10 --docroot=web --php-version=8.2
ddev start
ddev composer create "drupal/recommended-project:^10" --no-interaction
ddev composer require drush/drush
```

#### 3. Copiar el módulo
```bash
# El módulo ya está en modules/custom/dice_game
# Solo asegúrate de que esté en la ruta correcta
```

#### 4. Instalar Drupal
```bash
ddev drush site:install --account-name=admin --account-pass=admin
```

#### 5. Habilitar el módulo
```bash
ddev drush en dice_game -y
ddev drush cr
```

#### 6. Acceder al sitio
```bash
ddev launch
# URL: https://drupal.ddev.site
```

---

### Método 2: Con XAMPP/WAMP + Composer

#### 1. Instalar XAMPP
- Descargar desde: https://www.apachefriends.org/
- Instalar en `C:\xampp` (o ruta de tu preferencia)
- Iniciar Apache y MySQL desde el panel de control

#### 2. Instalar Composer
- Descargar desde: https://getcomposer.org/
- Instalar globalmente

#### 3. Crear proyecto Drupal
```bash
# Navegar a la carpeta donde quieres el proyecto
cd C:\xampp\htdocs

# Crear proyecto Drupal 10
composer create-project drupal/recommended-project:^10 drupal-dice-game

# O si ya tienes la carpeta, instalar dependencias
cd drupal-dice-game
composer install
```

#### 4. Configurar base de datos
- Abrir phpMyAdmin: http://localhost/phpmyadmin
- Crear nueva base de datos: `drupal_dice_game`

#### 5. Instalar Drupal
- Abrir navegador: http://localhost/drupal-dice-game/web
- Seguir el asistente de instalación:
  - Seleccionar idioma
  - Elegir perfil estándar
  - Configurar base de datos:
    - Base de datos: `drupal_dice_game`
    - Usuario: `root`
    - Contraseña: (vacía por defecto en XAMPP)
    - Host: `localhost`
  - Configurar sitio y usuario administrador

#### 6. Copiar el módulo
El módulo ya está en `modules/custom/dice_game`. Si instalaste Drupal en otra ubicación, copia la carpeta `dice_game` a:
```
ruta-drupal/web/modules/custom/dice_game
```

#### 7. Habilitar el módulo
- Ir a: http://localhost/drupal-dice-game/web/admin/modules
- Buscar "Dice Game"
- Marcar y guardar
- O desde línea de comandos:
```bash
cd C:\xampp\htdocs\drupal-dice-game\web
php core/scripts/drupal quick-start
# Luego:
drush en dice_game -y
drush cr
```

---

### Método 3: Con Docker (Recomendado - Ya configurado) ⭐

**¡Ya está todo configurado!** Solo necesitas Docker Desktop instalado.

#### 1. Verificar Docker
```bash
docker --version
docker-compose --version
```

#### 2. Iniciar contenedores
```bash
docker-compose up -d
```

Esto iniciará:
- Drupal 10 en http://localhost:8080
- MySQL 8.0
- phpMyAdmin en http://localhost:8081

#### 3. Instalar Drupal

**Opción A: Manual (recomendado primera vez)**
- Abrir: http://localhost:8080
- Seguir asistente de instalación
- Base de datos:
  - **Host: `db`** ⚠️ **IMPORTANTE: NO uses "localhost"**
  - Base de datos: `drupal`
  - Usuario: `drupal`
  - Contraseña: `drupal`
  - Puerto: `3306`
  
  **⚠️ Si ves error "No such file or directory"**: Usa `db` como host, NO "localhost"

**Opción B: Automática con Drush**
```bash
docker exec drupal_web drush site:install standard \
  --db-url=mysql://drupal:drupal@db:3306/drupal \
  --account-name=admin \
  --account-pass=admin \
  --site-name="Dice Game Site" \
  --yes
```

#### 4. Habilitar módulo
```bash
docker exec drupal_web drush en dice_game --yes
docker exec drupal_web drush cr
```

#### 5. Configurar y probar
- Configurar consignas: http://localhost:8080/admin/config/development/dice-game
- Probar: http://localhost:8080/dado-virtual

**📖 Ver guía completa en:** `docker/README-DOCKER.md`

---

## ✅ Pasos Finales (Cualquier Método)

### 1. Limpiar caché
```bash
drush cr
# O desde la UI: Configuración > Rendimiento > Limpiar caché
```

### 2. Habilitar el módulo
- **Desde la UI:**
  - Ir a `/admin/modules`
  - Buscar "Dice Game" en la sección "Custom"
  - Marcar y guardar

- **Desde línea de comandos:**
```bash
drush en dice_game -y
drush cr
```

### 3. Configurar consignas
- Ir a: `/admin/config/development/dice-game`
- Completar las 7 consignas
- Guardar

### 4. Probar la página
- Visitar: `/dado-virtual`
- Hacer clic en "Tirar dado" para probar

---

## 🔧 Solución de Problemas

### Error: "Cannot connect to database" / "No such file or directory" (Docker)

**Error común**: `SQLSTATE[HY000] [2002] No such file or directory`

Este error ocurre cuando usas "localhost" como host de la base de datos en Docker. **Solución:**

1. **Si aún no has instalado Drupal**: Usa `db` como host (NO "localhost") en el formulario de instalación
2. **Si ya instalaste con "localhost"**: Ejecuta el script de corrección:
   ```bash
   # Linux/Mac
   chmod +x docker/fix-database-host.sh
   ./docker/fix-database-host.sh
   
   # Windows PowerShell
   .\docker\fix-database-host.ps1
   ```

Ver más detalles en: `docker/README-DOCKER.md`

### Error: "Class not found"
- Ejecutar: `composer install` o `composer update`
- Limpiar caché: `drush cr`

### Error: "Permission denied"
- En Linux/Mac: `chmod -R 755 modules/custom/dice_game`
- En Windows: Verificar permisos de carpeta

### El módulo no aparece en la lista
- Verificar que esté en: `web/modules/custom/dice_game`
- Verificar que `dice_game.info.yml` existe
- Limpiar caché: `drush cr`

### Error de base de datos
- Verificar que MySQL/MariaDB esté corriendo
- Verificar credenciales en `settings.php`

---

## 📝 Notas Importantes

- El módulo es compatible con Drupal 9 y 10
- Requiere PHP 8.1 o superior
- No requiere módulos adicionales
- El módulo está listo para usar después de habilitarlo

---

## 🎯 Ruta Rápida (Si ya tienes Drupal instalado)

```bash
# 1. Limpiar caché
drush cr

# 2. Habilitar módulo
drush en dice_game -y

# 3. Limpiar caché nuevamente
drush cr

# 4. Configurar consignas desde la UI
# /admin/config/development/dice-game

# 5. Probar
# /dado-virtual
```


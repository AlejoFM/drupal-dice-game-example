# 🚀 Inicio Rápido con Docker

## Requisito único: Docker Desktop

Descarga e instala Docker Desktop desde: https://www.docker.com/products/docker-desktop/

## Pasos (3 minutos)

### 1. Iniciar contenedores
```bash
docker-compose up -d
```

### 2. Instalar Drupal

Abre: **http://localhost:8080**

Configuración de base de datos:
- **Host: `db`** ⚠️ **NO uses "localhost"**
- Base de datos: `drupal`
- Usuario: `drupal`
- Contraseña: `drupal`
- Puerto: `3306`

### 3. Habilitar módulo
```bash
docker exec drupal_web drush en dice_game --yes
docker exec drupal_web drush cr
```

### 4. Configurar consignas
Ve a: **http://localhost:8080/admin/config/development/dice-game**

### 5. ¡Listo!
Prueba en: **http://localhost:8080/dado-virtual**

---

## Comandos útiles

```bash
# Ver logs
docker-compose logs -f

# Detener
docker-compose stop

# Reiniciar
docker-compose restart

# Eliminar todo (cuidado: borra datos)
docker-compose down -v
```

---

**¿Problemas?** Ver `docker/README-DOCKER.md` para más detalles.


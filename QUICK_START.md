# Guía de Inicio Rápido

Esta guía te ayudará a poner en marcha el entorno en menos de 10 minutos.

## Paso 1: Levantar el entorno

```bash
# Asegúrate de estar en el directorio del proyecto
cd SQL_EXPERT

# Inicia todos los servicios con Docker Compose
docker-compose up -d

# Espera 2-3 minutos mientras se inicializan todos los servicios
# Puedes ver el progreso con:
docker-compose logs -f
```

## Paso 2: Verificar que todo está funcionando

Abre tu navegador y verifica que estos servicios estén activos:

1. **Airflow**: http://localhost:8080
   - Login: `admin` / `admin`
   - Si ves la UI de Airflow, ¡todo está bien!

2. **pgAdmin**: http://localhost:5050
   - Login: `admin@admin.com` / `admin`
   - Interfaz de administración de PostgreSQL

## Paso 3: Configurar la conexión a la base de datos

### En pgAdmin:

1. Abre http://localhost:5050
2. Login con `admin@admin.com` / `admin`
3. Click derecho en "Servers" → "Create" → "Server"
4. En la pestaña "General":
   - **Name**: `Practice DB`
5. En la pestaña "Connection":
   - **Host**: `postgres`
   - **Port**: `5432`
   - **Database**: `practice_db`
   - **Username**: `airflow`
   - **Password**: `airflow`
6. Click "Save"

### En Airflow (para los DAGs):

1. Abre http://localhost:8080
2. Login con `admin` / `admin`
3. Ve a **Admin** → **Connections**
4. Click en el botón **+** (Add)
5. Llena los campos:
   - **Connection Id**: `postgres_practice`
   - **Connection Type**: `Postgres`
   - **Host**: `postgres`
   - **Schema**: `practice_db`
   - **Login**: `airflow`
   - **Password**: `airflow`
   - **Port**: `5432`
6. Click "Save"

## Paso 4: ¡Empieza a practicar!

### Opción 1: Ejercicios SQL en pgAdmin

1. En pgAdmin, navega a: Practice DB → Databases → practice_db
2. Click derecho en `practice_db` → "Query Tool"
3. Abre el archivo `sql/exercises/01_basico.sql` en tu editor
4. Copia los ejercicios uno por uno a pgAdmin y ejecútalos
5. Compara tus resultados con `sql/solutions/01_basico_soluciones.sql`

### Opción 2: Ejecutar DAGs en Airflow

1. En Airflow UI, ve a la página principal (DAGs)
2. Deberías ver 3 DAGs:
   - `01_basic_sql_queries`
   - `02_etl_sales_analysis`
   - `03_advanced_data_pipeline`
3. Activa el toggle del DAG `01_basic_sql_queries`
4. Click en el nombre del DAG → Click en el botón "Trigger DAG" (▶️)
5. Ve a "Graph View" para ver el progreso

### Opción 3: Python con Pandas

```bash
# Ejecuta el contenedor de Airflow en modo interactivo
docker exec -it airflow_webserver bash

# Navega al directorio de Python
cd /opt/airflow/python/exercises

# Ejecuta los ejercicios
python 01_pandas_basics.py
```

## Explorar la Base de Datos

### Ver las tablas disponibles:

```sql
-- En pgAdmin, ejecuta:
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;
```

Tablas principales:
- `customers` - 25 clientes
- `products` - 48 productos
- `orders` - 75+ órdenes
- `order_details` - Detalles de cada orden
- `categories` - 15 categorías
- `suppliers` - 10 proveedores
- `employees` - 10 empleados
- `product_reviews` - Reseñas de productos

### Query de ejemplo:

```sql
-- Top 5 productos más vendidos
SELECT
    p.product_name,
    SUM(od.quantity) as total_sold,
    SUM(od.line_total) as revenue
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC
LIMIT 5;
```

## Comandos Útiles

```bash
# Ver estado de los contenedores
docker-compose ps

# Ver logs de un servicio específico
docker-compose logs -f airflow-webserver

# Reiniciar todos los servicios
docker-compose restart

# Detener todos los servicios
docker-compose down

# Detener y eliminar TODO (incluyendo datos)
docker-compose down -v
```

## Solución de Problemas Comunes

### Airflow no carga los DAGs

```bash
# Reinicia el scheduler
docker-compose restart airflow-scheduler

# Verifica que los archivos estén en la carpeta correcta
ls -la dags/
```

### No puedo conectarme a PostgreSQL

```bash
# Verifica que el contenedor esté corriendo
docker-compose ps postgres

# Revisa los logs
docker-compose logs postgres

# Reinicia PostgreSQL
docker-compose restart postgres
```

### Error de permisos

```bash
# Asegura que tengas permisos en los directorios
sudo chown -R $USER:$USER .
chmod -R 755 dags/ sql/ python/
```

## Próximos Pasos

1. **Semana 1**: Completa los ejercicios SQL básicos (45 ejercicios)
2. **Semana 2**: Avanza a ejercicios intermedios (JOINs, Window Functions)
3. **Semana 3**: Practica con Pandas y DAGs de Airflow
4. **Semana 4**: Crea tu propio pipeline ETL

## Recursos

- [README completo](README.md)
- [Ejercicios SQL Básico](sql/exercises/01_basico.sql)
- [Ejercicios SQL Intermedio](sql/exercises/02_intermedio.sql)
- [Ejercicios Python](python/exercises/01_pandas_basics.py)

¡Feliz aprendizaje! 🎉

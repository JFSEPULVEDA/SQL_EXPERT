# SQL Learning Pipeline

Pipeline de aprendizaje completo para practicar SQL, Python, Airflow y análisis de datos.

## Descripción

Este proyecto proporciona un entorno completo de aprendizaje con:

- **Base de datos PostgreSQL** con datos de e-commerce realistas
- **Ejercicios SQL** progresivos (básico, intermedio, avanzado)
- **DAGs de Airflow** para practicar pipelines de datos
- **Ejercicios de Python** con Pandas para procesamiento de datos
- **pgAdmin** para administración visual de la base de datos

## Estructura del Proyecto

```
SQL_EXPERT/
├── dags/                          # DAGs de Airflow
│   ├── 01_basic_sql_queries.py
│   ├── 02_etl_sales_analysis.py
│   └── 03_advanced_data_pipeline.py
├── sql/                           # Scripts SQL
│   ├── setup/                     # Scripts de inicialización
│   │   ├── 01_create_practice_database.sql
│   │   └── 02_insert_sample_data.sql
│   ├── exercises/                 # Ejercicios SQL
│   │   ├── 01_basico.sql
│   │   ├── 02_intermedio.sql
│   │   └── 03_avanzado.sql
│   └── solutions/                 # Soluciones
│       ├── 01_basico_soluciones.sql
│       └── 02_intermedio_soluciones.sql
├── python/                        # Scripts Python
│   ├── exercises/
│   │   └── 01_pandas_basics.py
│   └── solutions/
│       └── 01_pandas_basics_soluciones.py
├── data/                          # Datos de ejemplo
├── docs/                          # Documentación
├── docker-compose.yml             # Configuración Docker
└── README.md
```

## Requisitos Previos

- Docker y Docker Compose instalados
- Al menos 4GB de RAM disponible
- 10GB de espacio en disco

## Inicio Rápido

### 1. Clonar y levantar servicios

```bash
cd SQL_EXPERT

# Levantar todos los servicios
docker-compose up -d

# Ver logs
docker-compose logs -f
```

### 2. Esperar a que los servicios estén listos

El proceso de inicialización puede tomar 2-3 minutos. Los servicios estarán disponibles en:

- **Airflow Web UI**: http://localhost:8080
  - Usuario: `admin`
  - Password: `admin`

- **pgAdmin**: http://localhost:5050
  - Email: `admin@admin.com`
  - Password: `admin`

- **PostgreSQL**: `localhost:5432`
  - Usuario: `airflow`
  - Password: `airflow`
  - Base de datos de práctica: `practice_db`

- **Flower (Celery Monitor)**: http://localhost:5555

### 3. Configurar conexión en Airflow

1. Accede a Airflow UI (http://localhost:8080)
2. Ve a Admin > Connections
3. Crea una nueva conexión:
   - Conn Id: `postgres_practice`
   - Conn Type: `Postgres`
   - Host: `postgres`
   - Schema: `practice_db`
   - Login: `airflow`
   - Password: `airflow`
   - Port: `5432`

### 4. Configurar PostgreSQL en pgAdmin

1. Accede a pgAdmin (http://localhost:5050)
2. Click derecho en "Servers" > Create > Server
3. En la pestaña "General":
   - Name: `Practice DB`
4. En la pestaña "Connection":
   - Host: `postgres`
   - Port: `5432`
   - Database: `practice_db`
   - Username: `airflow`
   - Password: `airflow`

## Guía de Aprendizaje

### Nivel 1: SQL Básico

1. **Conecta a la base de datos** usando pgAdmin
2. **Explora las tablas** disponibles:
   - customers (clientes)
   - products (productos)
   - orders (órdenes)
   - order_details (detalles de órdenes)
   - categories (categorías)
   - suppliers (proveedores)
   - employees (empleados)

3. **Practica con los ejercicios**:
   - Abre `sql/exercises/01_basico.sql`
   - Resuelve los ejercicios (45 ejercicios de SELECT, WHERE, JOIN, GROUP BY, etc.)
   - Compara con `sql/solutions/01_basico_soluciones.sql`

### Nivel 2: SQL Intermedio

1. **Avanza a ejercicios intermedios**: `sql/exercises/02_intermedio.sql`
2. **Temas cubiertos**:
   - JOINs avanzados
   - Subconsultas
   - Window Functions
   - CTEs (Common Table Expressions)
   - Agregaciones complejas

3. **Practica con datos reales** de la base de datos de e-commerce

### Nivel 3: SQL Avanzado

1. **Ejercicios avanzados**: `sql/exercises/03_avanzado.sql`
2. **Temas**:
   - Stored Procedures y Functions
   - Triggers
   - Optimización de queries
   - Índices
   - Transacciones
   - Particionamiento

### Python y Pandas

1. **Ejercicios básicos**: `python/exercises/01_pandas_basics.py`
2. **Practica**:
   - Lectura de datos de PostgreSQL
   - Transformaciones con Pandas
   - Agregaciones y análisis
   - Exportación de resultados

### Airflow

1. **DAG Básico**: `dags/01_basic_sql_queries.py`
   - Ejecuta queries SQL simples
   - Aprende PostgresOperator
   - Encadenamiento de tareas

2. **ETL Pipeline**: `dags/02_etl_sales_analysis.py`
   - Extract-Transform-Load completo
   - PythonOperator con Pandas
   - XCom para pasar datos

3. **Pipeline Avanzado**: `dags/03_advanced_data_pipeline.py`
   - TaskFlow API
   - Dynamic Task Mapping
   - Task Groups
   - Análisis complejo

## Comandos Útiles

### Docker

```bash
# Iniciar servicios
docker-compose up -d

# Ver logs
docker-compose logs -f airflow-webserver

# Detener servicios
docker-compose down

# Reiniciar un servicio específico
docker-compose restart airflow-webserver
```

### PostgreSQL

```bash
# Conectar a PostgreSQL
docker exec -it sql_practice_db psql -U airflow -d practice_db

# Ejecutar un script SQL
docker exec -i sql_practice_db psql -U airflow -d practice_db < sql/exercises/01_basico.sql
```

## Roadmap de Aprendizaje Sugerido

### Semana 1: Fundamentos SQL
- Días 1-2: Ejercicios básicos (1-20)
- Días 3-4: Ejercicios básicos (21-45)
- Día 5: Repasar y practicar queries complejos

### Semana 2: SQL Intermedio
- Días 1-2: JOINs y subconsultas
- Días 3-4: Window functions y CTEs
- Día 5: Proyecto personal con los datos

### Semana 3: Python y Airflow
- Días 1-2: Ejercicios de Pandas
- Días 3-4: Practicar con DAGs básicos
- Día 5: Crear tu propio DAG

### Semana 4: Avanzado
- Días 1-2: Optimización y performance
- Días 3-4: Pipeline ETL completo
- Día 5: Proyecto final integrando todo

¡Buena suerte en tu viaje de aprendizaje! 🚀
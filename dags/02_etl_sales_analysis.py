"""
DAG Intermedio: ETL de Análisis de Ventas
==========================================
Este DAG implementa un pipeline ETL completo:
- Extract: Extrae datos de PostgreSQL
- Transform: Procesa y transforma datos con Python/Pandas
- Load: Carga resultados en una tabla de análisis

Objetivos de aprendizaje:
- Usar PythonOperator con pandas
- Trabajar con XCom para pasar datos entre tareas
- Implementar transformaciones de datos
- Crear tablas de análisis
"""

from datetime import datetime, timedelta
from airflow import DAG
from airflow.providers.postgres.operators.postgres import PostgresOperator
from airflow.providers.postgres.hooks.postgres import PostgresHook
from airflow.operators.python import PythonOperator
import pandas as pd

default_args = {
    'owner': 'analytics_team',
    'depends_on_past': False,
    'start_date': datetime(2024, 1, 1),
    'email_on_failure': False,
    'retries': 2,
    'retry_delay': timedelta(minutes=5),
}

dag = DAG(
    '02_etl_sales_analysis',
    default_args=default_args,
    description='Pipeline ETL para análisis de ventas',
    schedule_interval='0 2 * * *',  # Corre diario a las 2 AM
    catchup=False,
    tags=['etl', 'analytics', 'intermedio'],
)


def extract_sales_data(**context):
    """
    Extract: Extrae datos de ventas de la base de datos
    """
    print("Iniciando extracción de datos de ventas...")

    # Conectar a PostgreSQL
    pg_hook = PostgresHook(postgres_conn_id='postgres_practice')
    conn = pg_hook.get_conn()

    # Query para extraer datos
    query = """
        SELECT
            o.order_id,
            o.order_date,
            o.status,
            o.total_amount,
            c.customer_id,
            c.customer_segment,
            c.first_name || ' ' || c.last_name as customer_name,
            co.country_name,
            od.product_id,
            p.product_name,
            cat.category_name,
            od.quantity,
            od.unit_price,
            od.discount_percent,
            od.line_total
        FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
        JOIN countries co ON c.country_id = co.country_id
        JOIN order_details od ON o.order_id = od.order_id
        JOIN products p ON od.product_id = p.product_id
        JOIN categories cat ON p.category_id = cat.category_id
        WHERE o.order_date >= CURRENT_DATE - INTERVAL '30 days'
        AND o.status != 'Cancelled';
    """

    # Cargar en DataFrame
    df = pd.read_sql(query, conn)
    conn.close()

    print(f"Extraídos {len(df)} registros de ventas")

    # Guardar estadísticas para log
    context['task_instance'].xcom_push(key='records_extracted', value=len(df))

    # Guardar DataFrame como CSV temporal (en producción usarías S3, GCS, etc.)
    df.to_csv('/tmp/sales_extract.csv', index=False)

    return f"Extracción completada: {len(df)} registros"


def transform_sales_data(**context):
    """
    Transform: Transforma y agrega los datos
    """
    print("Iniciando transformación de datos...")

    # Cargar datos extraídos
    df = pd.read_csv('/tmp/sales_extract.csv')

    # Convertir fecha
    df['order_date'] = pd.to_datetime(df['order_date'])

    # Agregar columnas calculadas
    df['order_month'] = df['order_date'].dt.to_period('M').astype(str)
    df['order_day_of_week'] = df['order_date'].dt.day_name()
    df['order_hour'] = df['order_date'].dt.hour

    # Calcular margen (simplificado - en producción tendrías cost_price)
    df['revenue'] = df['line_total']

    # Crear agregaciones por cliente
    customer_summary = df.groupby('customer_id').agg({
        'order_id': 'nunique',
        'revenue': 'sum',
        'quantity': 'sum'
    }).reset_index()

    customer_summary.columns = ['customer_id', 'total_orders', 'total_revenue', 'total_items']
    customer_summary['avg_order_value'] = customer_summary['total_revenue'] / customer_summary['total_orders']

    # Crear agregaciones por producto
    product_summary = df.groupby(['product_id', 'product_name', 'category_name']).agg({
        'order_id': 'nunique',
        'quantity': 'sum',
        'revenue': 'sum'
    }).reset_index()

    product_summary.columns = ['product_id', 'product_name', 'category_name', 'orders', 'units_sold', 'revenue']
    product_summary['avg_price'] = product_summary['revenue'] / product_summary['units_sold']

    # Crear agregaciones por categoría
    category_summary = df.groupby('category_name').agg({
        'order_id': 'nunique',
        'quantity': 'sum',
        'revenue': 'sum',
        'customer_id': 'nunique'
    }).reset_index()

    category_summary.columns = ['category_name', 'orders', 'units_sold', 'revenue', 'unique_customers']

    # Análisis temporal
    daily_summary = df.groupby(df['order_date'].dt.date).agg({
        'order_id': 'nunique',
        'customer_id': 'nunique',
        'revenue': 'sum',
        'quantity': 'sum'
    }).reset_index()

    daily_summary.columns = ['date', 'orders', 'customers', 'revenue', 'items_sold']

    print(f"Transformación completada:")
    print(f"  - {len(customer_summary)} clientes analizados")
    print(f"  - {len(product_summary)} productos analizados")
    print(f"  - {len(category_summary)} categorías analizadas")

    # Guardar resultados
    customer_summary.to_csv('/tmp/customer_summary.csv', index=False)
    product_summary.to_csv('/tmp/product_summary.csv', index=False)
    category_summary.to_csv('/tmp/category_summary.csv', index=False)
    daily_summary.to_csv('/tmp/daily_summary.csv', index=False)

    context['task_instance'].xcom_push(key='customers_analyzed', value=len(customer_summary))
    context['task_instance'].xcom_push(key='products_analyzed', value=len(product_summary))

    return "Transformación completada exitosamente"


def load_analysis_results(**context):
    """
    Load: Carga los resultados en tablas de análisis
    """
    print("Iniciando carga de resultados...")

    pg_hook = PostgresHook(postgres_conn_id='postgres_practice')
    conn = pg_hook.get_conn()
    cursor = conn.cursor()

    # Cargar resumen de productos
    product_summary = pd.read_csv('/tmp/product_summary.csv')

    # Crear tabla temporal si no existe
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS analysis_product_summary (
            analysis_date DATE,
            product_id INTEGER,
            product_name VARCHAR(200),
            category_name VARCHAR(100),
            orders INTEGER,
            units_sold INTEGER,
            revenue DECIMAL(12,2),
            avg_price DECIMAL(10,2),
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
    """)

    # Insertar datos
    for _, row in product_summary.iterrows():
        cursor.execute("""
            INSERT INTO analysis_product_summary
            (analysis_date, product_id, product_name, category_name, orders, units_sold, revenue, avg_price)
            VALUES (CURRENT_DATE, %s, %s, %s, %s, %s, %s, %s);
        """, (
            row['product_id'],
            row['product_name'],
            row['category_name'],
            row['orders'],
            row['units_sold'],
            row['revenue'],
            row['avg_price']
        ))

    conn.commit()
    cursor.close()
    conn.close()

    print(f"Cargados {len(product_summary)} registros en analysis_product_summary")

    return f"Load completado: {len(product_summary)} productos"


def generate_insights(**context):
    """
    Genera insights a partir del análisis
    """
    print("Generando insights de negocio...")

    # Cargar datos transformados
    customer_summary = pd.read_csv('/tmp/customer_summary.csv')
    product_summary = pd.read_csv('/tmp/product_summary.csv')
    category_summary = pd.read_csv('/tmp/category_summary.csv')

    insights = []

    # Top productos
    top_products = product_summary.nlargest(5, 'revenue')
    insights.append(f"Top 5 productos por ingresos: {', '.join(top_products['product_name'].tolist())}")

    # Top categorías
    top_categories = category_summary.nlargest(3, 'revenue')
    insights.append(f"Top 3 categorías: {', '.join(top_categories['category_name'].tolist())}")

    # Clientes VIP
    vip_customers = customer_summary.nlargest(10, 'total_revenue')
    insights.append(f"Top 10 clientes generan: ${vip_customers['total_revenue'].sum():,.2f}")

    # Valor promedio de orden
    avg_order_value = customer_summary['avg_order_value'].mean()
    insights.append(f"Valor promedio de orden: ${avg_order_value:,.2f}")

    print("\n=== INSIGHTS DE NEGOCIO ===")
    for insight in insights:
        print(f"  • {insight}")

    return insights


# Crear tabla de análisis
create_analysis_table = PostgresOperator(
    task_id='create_analysis_table',
    postgres_conn_id='postgres_practice',
    sql="""
        CREATE TABLE IF NOT EXISTS analysis_product_summary (
            analysis_date DATE,
            product_id INTEGER,
            product_name VARCHAR(200),
            category_name VARCHAR(100),
            orders INTEGER,
            units_sold INTEGER,
            revenue DECIMAL(12,2),
            avg_price DECIMAL(10,2),
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );

        CREATE INDEX IF NOT EXISTS idx_analysis_date
        ON analysis_product_summary(analysis_date);
    """,
    dag=dag,
)

# Definir tareas
extract_task = PythonOperator(
    task_id='extract_sales_data',
    python_callable=extract_sales_data,
    provide_context=True,
    dag=dag,
)

transform_task = PythonOperator(
    task_id='transform_sales_data',
    python_callable=transform_sales_data,
    provide_context=True,
    dag=dag,
)

load_task = PythonOperator(
    task_id='load_analysis_results',
    python_callable=load_analysis_results,
    provide_context=True,
    dag=dag,
)

insights_task = PythonOperator(
    task_id='generate_insights',
    python_callable=generate_insights,
    provide_context=True,
    dag=dag,
)

# Definir flujo del DAG
create_analysis_table >> extract_task >> transform_task >> load_task >> insights_task


# EJERCICIOS PARA PRACTICAR:
# 1. Agrega una tarea que envíe los insights por email (usa EmailOperator)
# 2. Implementa una tarea que detecte anomalías en las ventas
# 3. Crea una tarea que compare las métricas con el mes anterior
# 4. Agrega validación de datos en la etapa de Extract
# 5. Implementa retry logic personalizado para manejo de errores
# 6. Crea una tarea que genere un reporte en formato JSON
# 7. Agrega logging más detallado en cada etapa

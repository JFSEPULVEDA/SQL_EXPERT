"""
DAG Básico: Ejecutar Queries SQL
================================
Este DAG ejecuta una serie de queries SQL básicas para practicar
la integración de Airflow con PostgreSQL.

Objetivos de aprendizaje:
- Usar PostgresOperator
- Encadenar tareas
- Configurar conexiones
"""

from datetime import datetime, timedelta
from airflow import DAG
from airflow.providers.postgres.operators.postgres import PostgresOperator
from airflow.operators.python import PythonOperator

# Configuración por defecto del DAG
default_args = {
    'owner': 'data_team',
    'depends_on_past': False,
    'start_date': datetime(2024, 1, 1),
    'email_on_failure': False,
    'email_on_retry': False,
    'retries': 1,
    'retry_delay': timedelta(minutes=5),
}

# Definir el DAG
dag = DAG(
    '01_basic_sql_queries',
    default_args=default_args,
    description='Ejercicio básico de queries SQL con Airflow',
    schedule_interval=timedelta(days=1),
    catchup=False,
    tags=['sql', 'basico', 'practica'],
)

# Tarea 1: Contar clientes
count_customers = PostgresOperator(
    task_id='count_customers',
    postgres_conn_id='postgres_practice',
    sql="""
        SELECT
            'Total Customers' as metric,
            COUNT(*) as value
        FROM customers;
    """,
    dag=dag,
)

# Tarea 2: Contar órdenes del día
count_orders_today = PostgresOperator(
    task_id='count_orders_today',
    postgres_conn_id='postgres_practice',
    sql="""
        SELECT
            'Orders Today' as metric,
            COUNT(*) as value
        FROM orders
        WHERE order_date::date = CURRENT_DATE;
    """,
    dag=dag,
)

# Tarea 3: Productos con bajo stock
low_stock_products = PostgresOperator(
    task_id='check_low_stock',
    postgres_conn_id='postgres_practice',
    sql="""
        SELECT
            product_id,
            product_name,
            stock_quantity,
            reorder_level
        FROM products
        WHERE stock_quantity <= reorder_level
        AND is_active = TRUE;
    """,
    dag=dag,
)

# Tarea 4: Top 5 productos más vendidos
top_selling_products = PostgresOperator(
    task_id='top_selling_products',
    postgres_conn_id='postgres_practice',
    sql="""
        SELECT
            p.product_name,
            SUM(od.quantity) as total_sold,
            SUM(od.line_total) as total_revenue
        FROM products p
        JOIN order_details od ON p.product_id = od.product_id
        GROUP BY p.product_id, p.product_name
        ORDER BY total_sold DESC
        LIMIT 5;
    """,
    dag=dag,
)

# Tarea 5: Reporte de ventas del mes
monthly_sales_report = PostgresOperator(
    task_id='monthly_sales_report',
    postgres_conn_id='postgres_practice',
    sql="""
        SELECT
            DATE_TRUNC('day', order_date) as sale_date,
            COUNT(DISTINCT order_id) as orders,
            COUNT(DISTINCT customer_id) as unique_customers,
            SUM(total_amount) as revenue
        FROM orders
        WHERE order_date >= DATE_TRUNC('month', CURRENT_DATE)
        AND status != 'Cancelled'
        GROUP BY DATE_TRUNC('day', order_date)
        ORDER BY sale_date DESC;
    """,
    dag=dag,
)

def print_execution_info(**context):
    """Función de Python para imprimir información de la ejecución"""
    print(f"DAG ID: {context['dag'].dag_id}")
    print(f"Execution Date: {context['execution_date']}")
    print(f"Task Instance: {context['task_instance']}")
    print("Todas las queries SQL se ejecutaron correctamente!")

# Tarea de Python para imprimir resumen
summary_task = PythonOperator(
    task_id='print_summary',
    python_callable=print_execution_info,
    provide_context=True,
    dag=dag,
)

# Definir dependencias (orden de ejecución)
# Las primeras 3 tareas pueden ejecutarse en paralelo
[count_customers, count_orders_today, low_stock_products] >> top_selling_products >> monthly_sales_report >> summary_task

# EJERCICIOS PARA PRACTICAR:
# 1. Agrega una nueva tarea que cuente productos por categoría
# 2. Crea una tarea que identifique clientes inactivos (sin órdenes en 90 días)
# 3. Modifica el schedule_interval para que corra cada hora
# 4. Agrega un sensor que espere a que existan datos nuevos
# 5. Implementa branching para ejecutar diferentes tareas según el día de la semana

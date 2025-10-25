"""
DAG Avanzado: Pipeline de Datos con TaskFlow API
=================================================
Este DAG usa las características modernas de Airflow 2.x:
- TaskFlow API (@task decorator)
- Dynamic Task Mapping
- Task Groups
- Sensores

Objetivos de aprendizaje:
- Dominar TaskFlow API
- Implementar dynamic task mapping
- Usar task groups para organización
- Trabajar con sensores
"""

from datetime import datetime, timedelta
from airflow.decorators import dag, task, task_group
from airflow.providers.postgres.hooks.postgres import PostgresHook
from airflow.sensors.python import PythonSensor
from airflow.operators.python import get_current_context
import pandas as pd
import json


default_args = {
    'owner': 'advanced_analytics',
    'retries': 2,
    'retry_delay': timedelta(minutes=5),
}


@dag(
    dag_id='03_advanced_data_pipeline',
    default_args=default_args,
    description='Pipeline avanzado con TaskFlow API',
    schedule_interval='0 3 * * *',
    start_date=datetime(2024, 1, 1),
    catchup=False,
    tags=['avanzado', 'taskflow', 'analytics'],
)
def advanced_data_pipeline():
    """
    Pipeline avanzado de análisis de datos con TaskFlow API
    """

    @task
    def check_data_freshness():
        """
        Verifica que hay datos recientes disponibles
        """
        pg_hook = PostgresHook(postgres_conn_id='postgres_practice')
        conn = pg_hook.get_conn()

        query = """
            SELECT MAX(order_date) as latest_order
            FROM orders;
        """

        df = pd.read_sql(query, conn)
        conn.close()

        latest_order = df['latest_order'].iloc[0]
        hours_since = (pd.Timestamp.now() - pd.to_datetime(latest_order)).total_seconds() / 3600

        print(f"Última orden: {latest_order}")
        print(f"Horas desde última orden: {hours_since:.2f}")

        return {
            'latest_order': str(latest_order),
            'hours_since': hours_since,
            'is_fresh': hours_since < 48  # Datos frescos si hay órdenes en últimas 48h
        }

    @task
    def get_categories():
        """
        Obtiene lista de categorías para procesamiento dinámico
        """
        pg_hook = PostgresHook(postgres_conn_id='postgres_practice')
        conn = pg_hook.get_conn()

        query = "SELECT category_id, category_name FROM categories ORDER BY category_id;"
        df = pd.read_sql(query, conn)
        conn.close()

        categories = df.to_dict('records')
        print(f"Categorías encontradas: {len(categories)}")

        return categories

    @task
    def analyze_category(category: dict):
        """
        Analiza ventas por categoría (task mapeada dinámicamente)
        """
        print(f"Analizando categoría: {category['category_name']}")

        pg_hook = PostgresHook(postgres_conn_id='postgres_practice')
        conn = pg_hook.get_conn()

        query = f"""
            SELECT
                '{category['category_name']}' as category,
                COUNT(DISTINCT od.order_id) as total_orders,
                SUM(od.quantity) as units_sold,
                SUM(od.line_total) as revenue,
                AVG(od.unit_price) as avg_price,
                COUNT(DISTINCT p.product_id) as products_in_category
            FROM order_details od
            JOIN products p ON od.product_id = p.product_id
            WHERE p.category_id = {category['category_id']}
            GROUP BY p.category_id;
        """

        df = pd.read_sql(query, conn)
        conn.close()

        if len(df) > 0:
            result = df.iloc[0].to_dict()
        else:
            result = {
                'category': category['category_name'],
                'total_orders': 0,
                'units_sold': 0,
                'revenue': 0,
                'avg_price': 0,
                'products_in_category': 0
            }

        print(f"Resultados para {category['category_name']}: ${result.get('revenue', 0):,.2f}")
        return result

    @task
    def combine_category_results(category_results: list):
        """
        Combina resultados de todas las categorías
        """
        print(f"Combinando resultados de {len(category_results)} categorías")

        df = pd.DataFrame(category_results)

        # Calcular totales
        total_revenue = df['revenue'].sum()
        total_orders = df['total_orders'].sum()

        # Calcular porcentaje de cada categoría
        df['revenue_percentage'] = (df['revenue'] / total_revenue * 100).round(2)

        # Ordenar por revenue
        df = df.sort_values('revenue', ascending=False)

        print("\n=== RESUMEN POR CATEGORÍA ===")
        print(df.to_string(index=False))

        # Guardar resultados
        results_dict = df.to_dict('records')

        return {
            'total_revenue': float(total_revenue),
            'total_orders': int(total_orders),
            'category_breakdown': results_dict
        }

    @task_group(group_id='customer_analysis')
    def customer_analysis_group():
        """
        Task Group para análisis de clientes
        """

        @task
        def segment_customers():
            """
            Segmenta clientes por comportamiento
            """
            pg_hook = PostgresHook(postgres_conn_id='postgres_practice')
            conn = pg_hook.get_conn()

            query = """
                SELECT
                    c.customer_id,
                    c.first_name || ' ' || c.last_name as customer_name,
                    c.customer_segment,
                    COUNT(DISTINCT o.order_id) as total_orders,
                    SUM(o.total_amount) as total_spent,
                    MAX(o.order_date) as last_order_date,
                    AVG(o.total_amount) as avg_order_value
                FROM customers c
                LEFT JOIN orders o ON c.customer_id = o.customer_id
                    AND o.status != 'Cancelled'
                GROUP BY c.customer_id, c.first_name, c.last_name, c.customer_segment;
            """

            df = pd.read_sql(query, conn)
            conn.close()

            # Clasificar clientes
            df['days_since_last_order'] = (
                pd.Timestamp.now() - pd.to_datetime(df['last_order_date'])
            ).dt.days

            def classify_customer(row):
                if row['total_orders'] == 0:
                    return 'Never Purchased'
                elif row['days_since_last_order'] > 90:
                    return 'At Risk'
                elif row['days_since_last_order'] > 30:
                    return 'Needs Attention'
                elif row['total_orders'] >= 10:
                    return 'Loyal'
                else:
                    return 'Active'

            df['customer_status'] = df.apply(classify_customer, axis=1)

            # Resumen por estado
            status_summary = df.groupby('customer_status').agg({
                'customer_id': 'count',
                'total_spent': 'sum'
            }).reset_index()

            print("\n=== SEGMENTACIÓN DE CLIENTES ===")
            print(status_summary.to_string(index=False))

            return status_summary.to_dict('records')

        @task
        def identify_vip_customers():
            """
            Identifica clientes VIP
            """
            pg_hook = PostgresHook(postgres_conn_id='postgres_practice')
            conn = pg_hook.get_conn()

            query = """
                WITH customer_metrics AS (
                    SELECT
                        c.customer_id,
                        c.first_name || ' ' || c.last_name as customer_name,
                        c.email,
                        COUNT(DISTINCT o.order_id) as total_orders,
                        SUM(o.total_amount) as lifetime_value
                    FROM customers c
                    JOIN orders o ON c.customer_id = o.customer_id
                    WHERE o.status != 'Cancelled'
                    GROUP BY c.customer_id, c.first_name, c.last_name, c.email
                )
                SELECT *
                FROM customer_metrics
                WHERE lifetime_value > (SELECT PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY lifetime_value)
                                        FROM customer_metrics)
                ORDER BY lifetime_value DESC;
            """

            df = pd.read_sql(query, conn)
            conn.close()

            print(f"\n=== CLIENTES VIP (Top 10%) ===")
            print(f"Total VIP customers: {len(df)}")
            print(f"Total VIP value: ${df['lifetime_value'].sum():,.2f}")

            return df.to_dict('records')

        @task
        def calculate_churn_risk():
            """
            Calcula riesgo de churn
            """
            pg_hook = PostgresHook(postgres_conn_id='postgres_practice')
            conn = pg_hook.get_conn()

            query = """
                SELECT
                    c.customer_id,
                    c.first_name || ' ' || c.last_name as customer_name,
                    c.email,
                    MAX(o.order_date) as last_order_date,
                    COUNT(DISTINCT o.order_id) as total_orders,
                    SUM(o.total_amount) as lifetime_value,
                    CURRENT_DATE - MAX(o.order_date)::date as days_inactive
                FROM customers c
                JOIN orders o ON c.customer_id = o.customer_id
                WHERE o.status != 'Cancelled'
                GROUP BY c.customer_id, c.first_name, c.last_name, c.email
                HAVING CURRENT_DATE - MAX(o.order_date)::date BETWEEN 60 AND 120
                    AND SUM(o.total_amount) > 1000
                ORDER BY lifetime_value DESC;
            """

            df = pd.read_sql(query, conn)
            conn.close()

            print(f"\n=== CLIENTES EN RIESGO DE CHURN ===")
            print(f"Clientes de alto valor en riesgo: {len(df)}")
            print(f"Valor en riesgo: ${df['lifetime_value'].sum():,.2f}")

            return {
                'at_risk_count': len(df),
                'at_risk_value': float(df['lifetime_value'].sum()),
                'customers': df.to_dict('records')[:20]  # Top 20
            }

        # Ejecutar tareas del grupo
        segments = segment_customers()
        vips = identify_vip_customers()
        churn = calculate_churn_risk()

        return {'segments': segments, 'vips': vips, 'churn': churn}

    @task
    def generate_executive_report(freshness_check, category_analysis, customer_insights):
        """
        Genera reporte ejecutivo combinando todos los análisis
        """
        print("\n" + "="*60)
        print(" REPORTE EJECUTIVO DE ANÁLISIS DE DATOS")
        print("="*60)

        print(f"\n📊 ESTADO DE LOS DATOS:")
        print(f"  Última actualización: {freshness_check['latest_order']}")
        print(f"  Horas desde última orden: {freshness_check['hours_since']:.2f}")
        print(f"  Estado: {'✓ Datos Frescos' if freshness_check['is_fresh'] else '⚠ Datos Desactualizados'}")

        print(f"\n💰 RESUMEN DE VENTAS POR CATEGORÍA:")
        print(f"  Ingresos Totales: ${category_analysis['total_revenue']:,.2f}")
        print(f"  Órdenes Totales: {category_analysis['total_orders']:,}")

        print(f"\n  Top 3 Categorías:")
        for i, cat in enumerate(category_analysis['category_breakdown'][:3], 1):
            print(f"    {i}. {cat['category']}: ${cat['revenue']:,.2f} ({cat['revenue_percentage']}%)")

        print(f"\n👥 ANÁLISIS DE CLIENTES:")
        churn_data = customer_insights['churn']
        print(f"  Clientes VIP: {len(customer_insights['vips'])}")
        print(f"  Clientes en Riesgo: {churn_data['at_risk_count']}")
        print(f"  Valor en Riesgo: ${churn_data['at_risk_value']:,.2f}")

        print("\n" + "="*60)

        # Crear reporte JSON
        report = {
            'report_date': datetime.now().isoformat(),
            'data_freshness': freshness_check,
            'sales_summary': category_analysis,
            'customer_insights': {
                'vip_count': len(customer_insights['vips']),
                'churn_risk': churn_data
            }
        }

        # Guardar reporte
        with open('/tmp/executive_report.json', 'w') as f:
            json.dump(report, f, indent=2, default=str)

        return report

    # Flujo del DAG
    freshness = check_data_freshness()

    # Dynamic task mapping por categoría
    categories = get_categories()
    category_analyses = analyze_category.expand(category=categories)
    category_summary = combine_category_results(category_analyses)

    # Task group de análisis de clientes
    customer_insights = customer_analysis_group()

    # Generar reporte final
    final_report = generate_executive_report(freshness, category_summary, customer_insights)

    # Definir dependencias
    freshness >> categories


# Instanciar el DAG
dag_instance = advanced_data_pipeline()


# EJERCICIOS PARA PRACTICAR:
# 1. Agrega un sensor que espere a que existan datos frescos antes de ejecutar
# 2. Implementa una tarea que envíe alertas si se detectan clientes en riesgo
# 3. Crea un task group adicional para análisis de productos
# 4. Agrega dynamic task mapping para analizar ventas por país
# 5. Implementa caching de resultados usando XCom
# 6. Crea una tarea que genere visualizaciones con matplotlib
# 7. Agrega un ExternalTaskSensor para coordinar con otros DAGs
# 8. Implementa un custom operator para análisis específico

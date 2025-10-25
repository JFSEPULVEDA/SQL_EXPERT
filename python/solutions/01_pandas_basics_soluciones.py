"""
Soluciones - Ejercicios de Python Pandas Básico
================================================
"""

import pandas as pd
from sqlalchemy import create_engine
import numpy as np

DATABASE_URL = "postgresql://airflow:airflow@postgres:5432/practice_db"


def setup_connection():
    engine = create_engine(DATABASE_URL)
    return engine


# EJERCICIO 1
def ejercicio_1():
    engine = setup_connection()
    query = "SELECT * FROM customers LIMIT 10"
    df = pd.read_sql(query, engine)
    print("Primeras 10 filas de clientes:")
    print(df)
    print(f"\nShape: {df.shape}")
    return df


# EJERCICIO 2
def ejercicio_2():
    engine = setup_connection()
    df = pd.read_sql("SELECT * FROM products", engine)

    print("=== EXPLORACIÓN DE DATOS - PRODUCTOS ===")
    print(f"\nNúmero de filas: {len(df)}")
    print(f"Número de columnas: {len(df.columns)}")

    print("\nTipos de datos:")
    print(df.dtypes)

    print("\nValores nulos:")
    print(df.isnull().sum())

    print("\nEstadísticas descriptivas:")
    print(df.describe())

    return df


# EJERCICIO 3
def ejercicio_3():
    engine = setup_connection()
    df = pd.read_sql("SELECT * FROM products", engine)

    # Productos con precio > $100
    expensive = df[df['unit_price'] > 100]
    print(f"\nProductos con precio > $100: {len(expensive)}")

    # Productos activos
    active = df[df['is_active'] == True]
    print(f"Productos activos: {len(active)}")

    # Cuenta por categoría
    by_category = df.groupby('category_id').size()
    print("\nProductos por categoría:")
    print(by_category)

    return expensive, active, by_category


# EJERCICIO 4
def ejercicio_4():
    engine = setup_connection()
    df = pd.read_sql("SELECT * FROM orders", engine)

    # Total por status
    by_status = df.groupby('status')['total_amount'].sum()
    print("\nTotal de ventas por status:")
    print(by_status)

    # Promedio por payment_method
    by_payment = df.groupby('payment_method')['total_amount'].mean()
    print("\nPromedio por método de pago:")
    print(by_payment)

    # Suma total
    total = df['total_amount'].sum()
    print(f"\nSuma total de ventas: ${total:,.2f}")

    return by_status, by_payment, total


# EJERCICIO 5
def ejercicio_5():
    engine = setup_connection()

    orders = pd.read_sql("SELECT * FROM orders", engine)
    customers = pd.read_sql("SELECT customer_id, first_name, last_name FROM customers", engine)

    # Crear nombre completo
    customers['customer_name'] = customers['first_name'] + ' ' + customers['last_name']

    # Merge
    merged = orders.merge(customers, on='customer_id', how='left')

    result = merged[['order_id', 'order_date', 'customer_name', 'total_amount']]
    print("\nÓrdenes con información del cliente:")
    print(result.head(10))

    return result


# EJERCICIO 6
def ejercicio_6():
    engine = setup_connection()
    df = pd.read_sql("SELECT customer_id, total_amount FROM orders WHERE status != 'Cancelled'", engine)

    summary = df.groupby('customer_id').agg({
        'total_amount': ['count', 'sum', 'mean']
    }).round(2)

    summary.columns = ['num_orders', 'total_spent', 'avg_per_order']
    print("\nResumen por cliente:")
    print(summary.head(10))

    return summary


# EJERCICIO 7
def ejercicio_7():
    engine = setup_connection()
    df = pd.read_sql("SELECT order_id, order_date FROM orders", engine)

    df['order_date'] = pd.to_datetime(df['order_date'])
    df['year'] = df['order_date'].dt.year
    df['month'] = df['order_date'].dt.month
    df['day_of_week'] = df['order_date'].dt.day_name()

    # Órdenes por mes
    by_month = df.groupby(['year', 'month']).size()
    print("\nÓrdenes por mes:")
    print(by_month)

    # Órdenes por día de semana
    by_dow = df.groupby('day_of_week').size()
    print("\nÓrdenes por día de la semana:")
    print(by_dow)

    return df, by_month, by_dow


# EJERCICIO 8
def ejercicio_8():
    engine = setup_connection()
    df = pd.read_sql("SELECT * FROM orders", engine)

    # Identificar nulls
    null_counts = df.isnull().sum()
    print("\nValores nulos por columna:")
    print(null_counts[null_counts > 0])

    # Rellenar nulls
    df['discount_amount'] = df['discount_amount'].fillna(0)
    df['shipping_cost'] = df['shipping_cost'].fillna(df['shipping_cost'].mean())

    print("\nNulls después de rellenar:")
    print(df.isnull().sum())

    return df


# EJERCICIO 9
def ejercicio_9():
    engine = setup_connection()
    df = pd.read_sql("SELECT * FROM products WHERE cost_price IS NOT NULL", engine)

    # Margen de ganancia
    df['margen_ganancia'] = df['unit_price'] - df['cost_price']
    df['margen_porcentaje'] = ((df['unit_price'] - df['cost_price']) / df['cost_price'] * 100).round(2)

    # Categoría de precio
    df['categoria_precio'] = pd.cut(
        df['unit_price'],
        bins=[0, 50, 200, float('inf')],
        labels=['Bajo', 'Medio', 'Alto']
    )

    print("\nProductos con márgenes calculados:")
    print(df[['product_name', 'unit_price', 'cost_price', 'margen_ganancia', 'margen_porcentaje', 'categoria_precio']].head(10))

    return df


# EJERCICIO 10
def ejercicio_10():
    engine = setup_connection()

    query = """
        SELECT o.order_id, o.status, c.customer_segment
        FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    """
    df = pd.read_sql(query, engine)

    # Crear pivot table
    pivot = pd.pivot_table(
        df,
        values='order_id',
        index='customer_segment',
        columns='status',
        aggfunc='count',
        fill_value=0
    )

    print("\nPivot table - Órdenes por segmento y status:")
    print(pivot)

    return pivot


# EJERCICIO 11
def ejercicio_11():
    engine = setup_connection()
    df = pd.read_sql("""
        SELECT customer_id, order_id, order_date, total_amount
        FROM orders
        WHERE status != 'Cancelled'
        ORDER BY customer_id, order_date
    """, engine)

    # Número de orden por cliente
    df['order_number'] = df.groupby('customer_id').cumcount() + 1

    # Total acumulado
    df['cumulative_total'] = df.groupby('customer_id')['total_amount'].cumsum()

    print("\nWindow functions - Órdenes por cliente:")
    print(df.head(20))

    return df


# EJERCICIO 12
def ejercicio_12():
    engine = setup_connection()
    df = pd.read_sql("""
        SELECT order_date::date as date, SUM(total_amount) as daily_sales
        FROM orders
        WHERE status != 'Cancelled'
        GROUP BY order_date::date
        ORDER BY date
    """, engine)

    df['date'] = pd.to_datetime(df['date'])
    df = df.set_index('date')

    # Promedio móvil de 7 días
    df['moving_avg_7d'] = df['daily_sales'].rolling(window=7).mean()

    # Crecimiento día a día
    df['daily_growth'] = df['daily_sales'].pct_change() * 100

    print("\nAnálisis de series de tiempo:")
    print(df.tail(14))

    return df


# EJERCICIO 13
def ejercicio_13():
    engine = setup_connection()
    df = pd.read_sql("SELECT * FROM customers", engine)

    # Buscar duplicados
    duplicates = df[df.duplicated(subset=['email'], keep=False)]
    print(f"\nEmails duplicados encontrados: {len(duplicates)}")

    # Contar duplicados
    dup_counts = df['email'].value_counts()
    print("\nEmails con duplicados:")
    print(dup_counts[dup_counts > 1])

    # Remover duplicados
    df_clean = df.drop_duplicates(subset=['email'], keep='first')
    print(f"\nFilas originales: {len(df)}")
    print(f"Filas después de limpiar: {len(df_clean)}")

    return df_clean


# EJERCICIO 14
def ejercicio_14():
    engine = setup_connection()
    df = pd.read_sql("SELECT first_name, last_name, email FROM customers", engine)

    # Nombres en mayúsculas
    df['first_name_upper'] = df['first_name'].str.upper()
    df['last_name_upper'] = df['last_name'].str.upper()

    # Extraer dominio del email
    df['email_domain'] = df['email'].str.split('@').str[1]

    # Crear iniciales
    df['initials'] = df['first_name'].str[0] + df['last_name'].str[0]

    print("\nManipulación de strings:")
    print(df[['first_name', 'last_name', 'email_domain', 'initials']].head(10))

    return df


# EJERCICIO 15
def ejercicio_15():
    engine = setup_connection()

    # Top 10 productos
    query_products = """
        SELECT p.product_name, SUM(od.line_total) as total_sales
        FROM products p
        JOIN order_details od ON p.product_id = od.product_id
        GROUP BY p.product_id, p.product_name
        ORDER BY total_sales DESC
        LIMIT 10
    """
    top_products = pd.read_sql(query_products, engine)

    # Resumen por categoría
    query_categories = """
        SELECT c.category_name, COUNT(DISTINCT od.order_id) as orders,
               SUM(od.line_total) as revenue
        FROM categories c
        JOIN products p ON c.category_id = p.category_id
        JOIN order_details od ON p.product_id = od.product_id
        GROUP BY c.category_name
        ORDER BY revenue DESC
    """
    category_summary = pd.read_sql(query_categories, engine)

    # Exportar a CSV
    top_products.to_csv('/tmp/top_products.csv', index=False)
    print("\nExportado: /tmp/top_products.csv")

    # Exportar a Excel
    category_summary.to_excel('/tmp/category_summary.xlsx', index=False)
    print("Exportado: /tmp/category_summary.xlsx")

    # Exportar a JSON
    metrics = {
        'total_products': len(top_products),
        'total_categories': len(category_summary),
        'top_product': top_products.iloc[0]['product_name'],
        'top_category': category_summary.iloc[0]['category_name']
    }
    pd.Series(metrics).to_json('/tmp/metrics.json', indent=2)
    print("Exportado: /tmp/metrics.json")

    return top_products, category_summary


if __name__ == "__main__":
    print("=== SOLUCIONES DE EJERCICIOS DE PANDAS ===\n")

    # Ejecutar todos los ejercicios
    for i in range(1, 16):
        print(f"\n{'='*60}")
        print(f"EJERCICIO {i}")
        print(f"{'='*60}")
        try:
            func = eval(f"ejercicio_{i}")
            func()
        except Exception as e:
            print(f"Error en ejercicio {i}: {e}")

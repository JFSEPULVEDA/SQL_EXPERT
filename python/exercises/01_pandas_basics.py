"""
Ejercicios de Python - Pandas Básico
====================================
Practica manipulación de datos con Pandas conectándote a PostgreSQL

Requisitos:
- pandas
- psycopg2
- sqlalchemy
"""

import pandas as pd
from sqlalchemy import create_engine

# Configuración de conexión
DATABASE_URL = "postgresql://airflow:airflow@postgres:5432/practice_db"


def setup_connection():
    """
    Crea conexión a la base de datos
    """
    engine = create_engine(DATABASE_URL)
    return engine


# ====================
# EJERCICIO 1: Lectura básica de datos
# ====================
def ejercicio_1():
    """
    TODO: Lee la tabla de clientes y muestra las primeras 10 filas
    Usa pd.read_sql()
    """
    engine = setup_connection()

    # Tu código aquí
    query = "SELECT * FROM customers LIMIT 10"
    df = pd.read_sql(query, engine)

    print("Primeras 10 filas de clientes:")
    print(df)
    print(f"\nShape: {df.shape}")


# ====================
# EJERCICIO 2: Exploración de datos
# ====================
def ejercicio_2():
    """
    TODO: Carga la tabla de productos y explora:
    - Número de filas y columnas
    - Tipos de datos
    - Valores nulos
    - Estadísticas descriptivas
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 3: Filtrado de datos
# ====================
def ejercicio_3():
    """
    TODO: De la tabla de productos:
    - Filtra productos con precio > $100
    - Filtra productos activos
    - Cuenta cuántos hay por categoría
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 4: Agregaciones
# ====================
def ejercicio_4():
    """
    TODO: Calcula estadísticas de órdenes:
    - Total de ventas por status
    - Promedio de total_amount por payment_method
    - Suma total de ventas
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 5: Merge/Join
# ====================
def ejercicio_5():
    """
    TODO: Une las tablas orders y customers
    Muestra order_id, order_date, customer_name, total_amount
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 6: GroupBy
# ====================
def ejercicio_6():
    """
    TODO: Agrupa órdenes por customer_id y calcula:
    - Número de órdenes por cliente
    - Total gastado por cliente
    - Promedio de gasto por orden
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 7: Transformaciones de fechas
# ====================
def ejercicio_7():
    """
    TODO: Con la tabla orders:
    - Extrae mes, año, día de la semana de order_date
    - Cuenta órdenes por mes
    - Cuenta órdenes por día de la semana
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 8: Valores nulos
# ====================
def ejercicio_8():
    """
    TODO: Maneja valores nulos en orders:
    - Identifica columnas con nulls
    - Cuenta nulls por columna
    - Rellena nulls apropiadamente
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 9: Creación de columnas
# ====================
def ejercicio_9():
    """
    TODO: En products, crea nuevas columnas:
    - margen_ganancia (unit_price - cost_price)
    - margen_porcentaje ((unit_price - cost_price) / cost_price * 100)
    - categoria_precio (Bajo < 50, Medio 50-200, Alto > 200)
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 10: Pivot tables
# ====================
def ejercicio_10():
    """
    TODO: Crea una tabla pivot de ventas por:
    - Filas: customer_segment
    - Columnas: status
    - Valores: count de order_id
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 11: Window functions con pandas
# ====================
def ejercicio_11():
    """
    TODO: Calcula para cada cliente:
    - Número de orden (ranking por fecha)
    - Total acumulado de sus compras
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 12: Análisis de series de tiempo
# ====================
def ejercicio_12():
    """
    TODO: Analiza ventas en el tiempo:
    - Ventas diarias
    - Promedio móvil de 7 días
    - Crecimiento porcentual día a día
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 13: Duplicados
# ====================
def ejercicio_13():
    """
    TODO: Identifica y maneja duplicados:
    - Busca emails duplicados en customers
    - Cuenta duplicados
    - Remueve duplicados manteniendo el primero
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 14: String operations
# ====================
def ejercicio_14():
    """
    TODO: Manipula strings en customers:
    - Convierte nombres a mayúsculas
    - Extrae dominio del email
    - Crea iniciales (primera letra de first_name + last_name)
    """
    engine = setup_connection()

    # Tu código aquí
    pass


# ====================
# EJERCICIO 15: Exportar resultados
# ====================
def ejercicio_15():
    """
    TODO: Exporta análisis a diferentes formatos:
    - CSV: top 10 productos por ventas
    - Excel: resumen de ventas por categoría
    - JSON: métricas principales
    """
    engine = setup_connection()

    # Tu código aquí
    pass


if __name__ == "__main__":
    print("=== EJERCICIOS DE PANDAS ===\n")

    # Ejecuta los ejercicios aquí
    ejercicio_1()

    # Descomenta para probar otros ejercicios:
    # ejercicio_2()
    # ejercicio_3()
    # etc...

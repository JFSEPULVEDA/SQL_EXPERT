-- ===============================================
-- EJERCICIOS SQL - NIVEL AVANZADO
-- ===============================================
-- Optimización, stored procedures, triggers, transacciones y más
-- Base de datos: practice_db

-- ===============================================
-- STORED PROCEDURES / FUNCTIONS
-- ===============================================

-- 1. Función para calcular descuento por segmento
-- TODO: Crea una función que retorne el % de descuento basado en customer_segment
-- Bronze: 0%, Silver: 5%, Gold: 10%, Platinum: 15%
/*
CREATE OR REPLACE FUNCTION get_discount_by_segment(segment VARCHAR)
RETURNS DECIMAL AS $$
BEGIN
    -- Tu código aquí
END;
$$ LANGUAGE plpgsql;
*/


-- 2. Función para obtener total de ventas de un cliente
-- TODO: Crea una función que reciba customer_id y retorne el total gastado
/*
CREATE OR REPLACE FUNCTION get_customer_total_sales(cust_id INTEGER)
RETURNS DECIMAL AS $$
    -- Tu código aquí
$$ LANGUAGE plpgsql;
*/


-- 3. Procedimiento para actualizar segmento de cliente
-- TODO: Crea un procedimiento que actualice customer_segment basado en total gastado
-- < $1000: Bronze, $1000-$3000: Silver, $3000-$10000: Gold, > $10000: Platinum
/*
CREATE OR REPLACE PROCEDURE update_customer_segment(cust_id INTEGER)
AS $$
BEGIN
    -- Tu código aquí
END;
$$ LANGUAGE plpgsql;
*/


-- 4. Función para calcular comisión de empleado
-- TODO: Función que calcule la comisión total de un empleado en un rango de fechas


-- ===============================================
-- TRIGGERS
-- ===============================================

-- 5. Trigger para actualizar updated_at
-- TODO: Crea un trigger que actualice el campo updated_at antes de UPDATE
/*
CREATE OR REPLACE FUNCTION update_timestamp()
RETURNS TRIGGER AS $$
BEGIN
    -- Tu código aquí
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_product_timestamp
BEFORE UPDATE ON products
FOR EACH ROW
EXECUTE FUNCTION update_timestamp();
*/


-- 6. Trigger para validar stock
-- TODO: Crea un trigger que evite que stock_quantity sea negativo


-- 7. Trigger para auditoría de cambios de precio
-- TODO: Crea una tabla de auditoría y un trigger que registre cambios de precio en productos
/*
CREATE TABLE product_price_audit (
    audit_id SERIAL PRIMARY KEY,
    product_id INTEGER,
    old_price DECIMAL,
    new_price DECIMAL,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
*/


-- 8. Trigger para actualizar total_amount en orders
-- TODO: Trigger que recalcule total_amount cuando se insertan/actualizan order_details


-- ===============================================
-- TRANSACCIONES
-- ===============================================

-- 9. Transacción para procesar una orden completa
-- TODO: Escribe una transacción que:
--       1. Inserte una orden
--       2. Inserte los detalles de la orden
--       3. Actualice el stock de productos
--       4. Si algo falla, haga ROLLBACK
/*
BEGIN;
    -- Tu código aquí
    -- Si todo está bien: COMMIT
    -- Si hay error: ROLLBACK
COMMIT;
*/


-- 10. Transacción con SAVEPOINT
-- TODO: Usa SAVEPOINT para permitir rollback parcial


-- ===============================================
-- ÍNDICES Y OPTIMIZACIÓN
-- ===============================================

-- 11. Crear índice compuesto
-- TODO: Crea un índice en orders(customer_id, order_date)


-- 12. Analizar query plan
-- TODO: Usa EXPLAIN ANALYZE para analizar esta consulta y propón mejoras
/*
SELECT
    c.customer_id,
    COUNT(o.order_id) as order_count,
    SUM(o.total_amount) as total
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_date >= '2024-01-01'
GROUP BY c.customer_id;
*/


-- 13. Índice para búsqueda de texto
-- TODO: Crea un índice GIN para búsqueda de texto en product_name
-- Pista: CREATE INDEX idx_product_search ON products USING GIN(to_tsvector('spanish', product_name));


-- 14. Índice parcial
-- TODO: Crea un índice solo para productos activos con bajo stock


-- ===============================================
-- WINDOW FUNCTIONS AVANZADAS
-- ===============================================

-- 15. Cálculo de moving average
-- TODO: Calcula el promedio móvil de 7 días de ventas
-- Pista: AVG() OVER (ORDER BY date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW)


-- 16. Gap and Island problem
-- TODO: Identifica secuencias consecutivas de fechas con ventas


-- 17. Comparación con múltiples períodos
-- TODO: Compara ventas actuales con mismo mes año anterior


-- ===============================================
-- RECURSIVE CTEs
-- ===============================================

-- 18. Jerarquía de empleados
-- TODO: Usa CTE recursivo para mostrar la jerarquía completa de empleados
/*
WITH RECURSIVE employee_hierarchy AS (
    -- Caso base: empleados sin manager
    SELECT employee_id, first_name, last_name, manager_id, 1 as level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    -- Caso recursivo
    SELECT e.employee_id, e.first_name, e.last_name, e.manager_id, eh.level + 1
    FROM employees e
    INNER JOIN employee_hierarchy eh ON e.manager_id = eh.employee_id
)
SELECT * FROM employee_hierarchy;
*/


-- 19. Jerarquía de categorías
-- TODO: Muestra la jerarquía de categorías y subcategorías


-- 20. Suma recursiva de ventas por jerarquía
-- TODO: Calcula ventas totales incluyendo subcategorías


-- ===============================================
-- VISTAS MATERIALIZADAS
-- ===============================================

-- 21. Vista materializada de ventas diarias
-- TODO: Crea una vista materializada con métricas diarias
/*
CREATE MATERIALIZED VIEW mv_daily_sales AS
SELECT
    order_date::date as sale_date,
    COUNT(DISTINCT order_id) as order_count,
    COUNT(DISTINCT customer_id) as unique_customers,
    SUM(total_amount) as total_revenue
FROM orders
WHERE status != 'Cancelled'
GROUP BY order_date::date;

CREATE UNIQUE INDEX ON mv_daily_sales (sale_date);
*/


-- 22. Refrescar vista materializada
-- TODO: Escribe el comando para refrescar la vista materializada


-- ===============================================
-- PARTICIONAMIENTO
-- ===============================================

-- 23. Crear tabla particionada por fecha
-- TODO: Crea una tabla orders_partitioned con particiones por mes
/*
CREATE TABLE orders_partitioned (
    LIKE orders INCLUDING ALL
) PARTITION BY RANGE (order_date);

CREATE TABLE orders_2024_01 PARTITION OF orders_partitioned
    FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');
*/


-- ===============================================
-- ANÁLISIS ESTADÍSTICO
-- ===============================================

-- 24. Correlación entre precio y ventas
-- TODO: Calcula la correlación entre unit_price y quantity vendida
-- Pista: CORR()


-- 25. Regresión lineal
-- TODO: Calcula pendiente e intersección de ventas en el tiempo
-- Pista: REGR_SLOPE(), REGR_INTERCEPT()


-- 26. Distribución de ventas
-- TODO: Calcula percentiles (25, 50, 75, 95) de order amounts


-- 27. Detección de outliers
-- TODO: Identifica órdenes que son outliers (> 2 desviaciones estándar)


-- ===============================================
-- QUERIES COMPLEJAS DE ANÁLISIS
-- ===============================================

-- 28. Cohort retention analysis
-- TODO: Calcula retención de clientes mes a mes desde su registro


-- 29. Customer churn prediction
-- TODO: Identifica clientes en riesgo (sin compras en últimos 90 días pero activos antes)


-- 30. Product affinity analysis
-- TODO: Encuentra qué productos se compran juntos con frecuencia
-- Usa self-join y calcula confidence score


-- 31. Forecasting simple
-- TODO: Proyecta ventas del próximo mes basado en tendencia


-- 32. Seasonality analysis
-- TODO: Identifica patrones estacionales en ventas


-- ===============================================
-- OPTIMIZACIÓN DE QUERIES
-- ===============================================

-- 33. Reescribir subconsulta como JOIN
-- TODO: Convierte esta subconsulta a JOIN para mejor performance
/*
SELECT *
FROM products
WHERE category_id IN (
    SELECT category_id
    FROM categories
    WHERE category_name LIKE 'Elect%'
);
*/


-- 34. Usar EXISTS en lugar de IN
-- TODO: Reescribe usando EXISTS para mejor performance


-- 35. Evitar SELECT *
-- TODO: Optimiza esta query seleccionando solo campos necesarios


-- ===============================================
-- FULL TEXT SEARCH
-- ===============================================

-- 36. Búsqueda de texto completo
-- TODO: Implementa búsqueda de productos por descripción
/*
SELECT
    product_name,
    description,
    ts_rank(to_tsvector('spanish', description), query) as rank
FROM products,
     to_tsquery('spanish', 'laptop & potente') as query
WHERE to_tsvector('spanish', description) @@ query
ORDER BY rank DESC;
*/


-- 37. Búsqueda fuzzy
-- TODO: Implementa búsqueda con similitud de strings
-- Pista: Usa extensión pg_trgm y similarity()


-- ===============================================
-- JSON OPERATIONS
-- ===============================================

-- 38. Agregar campo JSON a órdenes
-- TODO: Agrega un campo JSONB para metadata y consulta datos
/*
ALTER TABLE orders ADD COLUMN metadata JSONB;

UPDATE orders
SET metadata = '{"source": "web", "device": "mobile"}'::jsonb
WHERE order_id = 1;

-- Consulta
SELECT * FROM orders
WHERE metadata->>'source' = 'web';
*/


-- ===============================================
-- CONSTRAINTS AVANZADOS
-- ===============================================

-- 39. Check constraint complejo
-- TODO: Agrega constraint que valide que shipped_date >= order_date


-- 40. Exclusion constraint
-- TODO: Crea constraint que evite overlapping de promociones
-- Pista: Usa EXCLUDE


-- ===============================================
-- PERFORMANCE TUNING
-- ===============================================

-- 41. Identificar queries lentas
-- TODO: Consulta pg_stat_statements para encontrar queries lentas


-- 42. Analizar uso de índices
-- TODO: Encuentra índices no utilizados
/*
SELECT
    schemaname,
    tablename,
    indexname,
    idx_scan as index_scans
FROM pg_stat_user_indexes
WHERE idx_scan = 0
ORDER BY schemaname, tablename;
*/


-- 43. Vacuum y analyze
-- TODO: Escribe comandos para mantener la base de datos


-- ===============================================
-- SECURITY
-- ===============================================

-- 44. Row level security
-- TODO: Implementa RLS para que usuarios solo vean sus propias órdenes
/*
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

CREATE POLICY customer_orders_policy ON orders
    FOR SELECT
    USING (customer_id = current_setting('app.current_customer_id')::INTEGER);
*/


-- 45. Roles y permisos
-- TODO: Crea roles para sales_team y managers con permisos apropiados


-- ===============================================
-- IMPORT/EXPORT
-- ===============================================

-- 46. Export a CSV
-- TODO: Exporta resultados de una consulta a CSV
/*
COPY (
    SELECT * FROM v_product_sales
) TO '/tmp/product_sales.csv' WITH CSV HEADER;
*/


-- 47. Import desde CSV
-- TODO: Importa datos desde CSV


-- ===============================================
-- ADVANCED AGGREGATIONS
-- ===============================================

-- 48. CUBE y ROLLUP
-- TODO: Usa CUBE para crear subtotales en múltiples dimensiones
/*
SELECT
    COALESCE(c.category_name, 'TOTAL') as category,
    COALESCE(co.country_name, 'TOTAL') as country,
    SUM(od.line_total) as total_sales
FROM order_details od
JOIN products p ON od.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders o ON od.order_id = o.order_id
JOIN customers cu ON o.customer_id = cu.customer_id
JOIN countries co ON cu.country_id = co.country_id
GROUP BY CUBE(c.category_name, co.country_name)
ORDER BY category, country;
*/


-- 49. GROUPING SETS
-- TODO: Usa GROUPING SETS para agregaciones personalizadas


-- 50. FILTER clause
-- TODO: Usa FILTER para agregaciones condicionales
/*
SELECT
    category_id,
    COUNT(*) FILTER (WHERE unit_price > 100) as expensive_products,
    COUNT(*) FILTER (WHERE unit_price <= 100) as affordable_products
FROM products
GROUP BY category_id;
*/


-- ===============================================
-- TEMPORAL QUERIES
-- ===============================================

-- 51. Time series gap filling
-- TODO: Genera serie de fechas y rellena gaps con 0 para días sin ventas


-- 52. Cumulative sum with reset
-- TODO: Calcula suma acumulativa que se resetea cada mes


-- ===============================================
-- ADVANCED DATA MANIPULATION
-- ===============================================

-- 53. UPSERT (INSERT ON CONFLICT)
-- TODO: Implementa lógica de upsert para actualizar o insertar producto
/*
INSERT INTO products (product_id, product_name, unit_price)
VALUES (1, 'Test Product', 99.99)
ON CONFLICT (product_id)
DO UPDATE SET
    product_name = EXCLUDED.product_name,
    unit_price = EXCLUDED.unit_price;
*/


-- 54. Bulk updates con CTE
-- TODO: Actualiza múltiples tablas en una sola transacción usando CTE


-- 55. DELETE con JOIN
-- TODO: Elimina registros basándose en condiciones de otra tabla


-- ===============================================
-- LATERAL JOINS
-- ===============================================

-- 56. LATERAL join para top N por grupo
-- TODO: Obtén los 3 productos más vendidos de cada categoría usando LATERAL
/*
SELECT c.category_name, p.product_name, p.total_sold
FROM categories c
CROSS JOIN LATERAL (
    SELECT pr.product_name, SUM(od.quantity) as total_sold
    FROM products pr
    JOIN order_details od ON pr.product_id = od.product_id
    WHERE pr.category_id = c.category_id
    GROUP BY pr.product_id, pr.product_name
    ORDER BY total_sold DESC
    LIMIT 3
) p;
*/


-- ===============================================
-- CUSTOM TYPES Y DOMAINS
-- ===============================================

-- 57. Crear tipo personalizado
-- TODO: Crea un tipo para direcciones
/*
CREATE TYPE address AS (
    street VARCHAR(200),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_id INTEGER
);
*/


-- 58. Crear dominio
-- TODO: Crea un dominio para emails válidos
/*
CREATE DOMAIN email_address AS VARCHAR(100)
    CHECK (VALUE ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');
*/


-- ===============================================
-- WINDOW FRAMES
-- ===============================================

-- 59. Custom window frame
-- TODO: Calcula suma de últimos 3 meses de ventas por cliente


-- 60. RANGE vs ROWS
-- TODO: Demuestra la diferencia entre RANGE y ROWS en window functions


-- ===============================================
-- FINAL CHALLENGES
-- ===============================================

-- RETO 1: Sistema de recomendaciones
-- TODO: Implementa un sistema básico que recomiende productos basándose en:
--       - Productos comprados por clientes similares
--       - Productos de categorías que el cliente compra frecuentemente
--       - Productos con buenas reseñas que el cliente no ha comprado


-- RETO 2: Dashboard ejecutivo
-- TODO: Crea una query que genere un reporte ejecutivo con:
--       - KPIs principales (ventas, órdenes, clientes nuevos)
--       - Comparación con período anterior
--       - Top productos y categorías
--       - Análisis de clientes por segmento


-- RETO 3: Detección de fraude
-- TODO: Identifica patrones sospechosos:
--       - Múltiples órdenes del mismo cliente en corto tiempo
--       - Órdenes con valores inusualmente altos
--       - Patrones de devolución excesiva


-- ===============================================
-- NOTAS
-- ===============================================
-- Estos ejercicios requieren:
-- 1. Conocimiento profundo de SQL y PostgreSQL
-- 2. Comprensión de performance y optimización
-- 3. Experiencia con características avanzadas
-- 4. Capacidad de diseñar soluciones escalables
--
-- Investiga en la documentación de PostgreSQL cuando sea necesario
-- Usa EXPLAIN ANALYZE para entender el plan de ejecución
-- Practica con datos reales para ver el impacto en performance

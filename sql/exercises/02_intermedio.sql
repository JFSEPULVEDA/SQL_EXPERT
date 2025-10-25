-- ===============================================
-- EJERCICIOS SQL - NIVEL INTERMEDIO
-- ===============================================
-- Practica JOINs, subconsultas, agregaciones avanzadas y más
-- Base de datos: practice_db

-- ===============================================
-- INNER JOIN
-- ===============================================

-- 1. Productos con nombre de categoría
-- TODO: Muestra product_name, unit_price y category_name
-- Pista: JOIN entre products y categories


-- 2. Órdenes con información del cliente
-- TODO: Muestra order_id, order_date, y nombre completo del cliente
-- Pista: JOIN entre orders y customers


-- 3. Productos con información de proveedor
-- TODO: Muestra product_name, unit_price, supplier_name y rating del proveedor


-- 4. Detalles de órdenes con nombres de productos
-- TODO: Muestra order_id, product_name, quantity, unit_price de order_details


-- ===============================================
-- LEFT JOIN
-- ===============================================

-- 5. Todos los productos y sus categorías (incluir productos sin categoría)
-- TODO: Usa LEFT JOIN para incluir productos sin category_id


-- 6. Clientes y su número de órdenes (incluir clientes sin órdenes)
-- TODO: Muestra customer_name y count de órdenes, incluir clientes con 0 órdenes
-- Pista: LEFT JOIN y COUNT


-- 7. Productos y total de reseñas
-- TODO: Muestra product_name y cantidad de reseñas (incluir productos sin reseñas)


-- ===============================================
-- MÚLTIPLES JOINS
-- ===============================================

-- 8. Detalles completos de órdenes
-- TODO: Muestra order_id, customer_name, product_name, quantity, line_total
-- Pista: JOIN orders, customers, order_details, products


-- 9. Productos con categoría, proveedor y país del proveedor
-- TODO: Muestra product_name, category_name, supplier_name, country_name


-- 10. Reseñas con información completa
-- TODO: Muestra product_name, customer_name, rating, review_text
-- Pista: JOIN product_reviews con products y customers


-- ===============================================
-- GROUP BY AVANZADO
-- ===============================================

-- 11. Total de ventas por categoría
-- TODO: Calcula la suma de line_total agrupado por categoría
-- Pista: JOIN products, categories, order_details


-- 12. Promedio de rating por producto con mínimo 3 reseñas
-- TODO: Muestra product_name y avg_rating solo para productos con 3+ reseñas
-- Pista: HAVING COUNT(*) >= 3


-- 13. Top 5 clientes por monto total gastado
-- TODO: Muestra customer_name y sum(total_amount)


-- 14. Ventas mensuales del último año
-- TODO: Agrupa total_amount por mes
-- Pista: DATE_TRUNC('month', order_date)


-- 15. Productos más vendidos (por cantidad)
-- TODO: Muestra product_name y sum(quantity) de order_details


-- ===============================================
-- SUBCONSULTAS
-- ===============================================

-- 16. Productos más caros que el promedio
-- TODO: Muestra productos cuyo precio sea mayor que el precio promedio


-- 17. Clientes que han gastado más de $5,000 en total
-- TODO: Usa subconsulta para filtrar clientes por suma de orders


-- 18. Productos sin ventas
-- TODO: Encuentra productos que NO están en order_details
-- Pista: NOT IN o NOT EXISTS


-- 19. Categoría con más productos
-- TODO: Usa subconsulta para encontrar la categoría con mayor cantidad de productos


-- 20. Empleados que han vendido más que el promedio
-- TODO: Compara comisiones de empleados con el promedio


-- ===============================================
-- WINDOW FUNCTIONS
-- ===============================================

-- 21. Ranking de productos por precio
-- TODO: Muestra product_name, unit_price y ranking
-- Pista: RANK() OVER (ORDER BY unit_price DESC)


-- 22. Número de orden de cada cliente
-- TODO: Asigna un número secuencial a cada orden por cliente
-- Pista: ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date)


-- 23. Comparar ventas con el mes anterior
-- TODO: Muestra ventas mensuales y ventas del mes anterior
-- Pista: LAG() OVER (ORDER BY month)


-- 24. Porcentaje de ventas por categoría
-- TODO: Calcula qué porcentaje representa cada categoría del total
-- Pista: SUM() OVER ()


-- 25. Top 3 productos por categoría
-- TODO: Muestra los 3 productos más caros de cada categoría
-- Pista: DENSE_RANK() OVER (PARTITION BY category_id ORDER BY unit_price DESC)


-- ===============================================
-- CTE (Common Table Expressions)
-- ===============================================

-- 26. Ventas por categoría usando CTE
-- TODO: Crea un CTE para calcular ventas por categoría y luego consultarlo


-- 27. Clientes VIP (top 10% por ventas)
-- TODO: Usa CTE para calcular totales y filtrar top 10%


-- 28. Análisis de cohortes de clientes
-- TODO: Agrupa clientes por mes de registro y calcula su valor promedio


-- ===============================================
-- AGREGACIONES COMPLEJAS
-- ===============================================

-- 29. Estadísticas de productos por categoría
-- TODO: Para cada categoría muestra: count, avg_price, min_price, max_price, total_stock


-- 30. Análisis de órdenes por estado y mes
-- TODO: Pivot de órdenes mostrando count por status y mes


-- 31. Tasa de conversión por segmento de cliente
-- TODO: Calcula ratio de órdenes completadas vs totales por customer_segment


-- ===============================================
-- HAVING
-- ===============================================

-- 32. Categorías con ventas superiores a $10,000
-- TODO: Filtra categorías usando HAVING


-- 33. Clientes con más de 5 órdenes
-- TODO: Muestra clientes que tienen más de 5 órdenes


-- 34. Productos con rating promedio mayor a 4.5
-- TODO: Solo productos con avg(rating) > 4.5


-- ===============================================
-- CASE AVANZADO
-- ===============================================

-- 35. Segmentación de clientes por valor
-- TODO: Clasifica clientes en 'Alto valor' (>$5000), 'Medio' ($1000-$5000), 'Bajo' (<$1000)


-- 36. Performance de empleados
-- TODO: Clasifica empleados por comisiones totales


-- 37. Estado de inventario detallado
-- TODO: Clasifica productos: 'Agotado', 'Crítico', 'Bajo', 'Normal', 'Alto'


-- ===============================================
-- SELF JOIN
-- ===============================================

-- 38. Empleados y sus managers
-- TODO: Muestra employee_name y manager_name
-- Pista: Self join en employees


-- 39. Productos de la misma categoría
-- TODO: Para cada producto, muestra otros productos de su misma categoría


-- ===============================================
-- SUBCONSULTAS CORRELACIONADAS
-- ===============================================

-- 40. Productos más caros que el promedio de su categoría
-- TODO: Usa subconsulta correlacionada para comparar con promedio de categoría


-- 41. Clientes con última orden hace más de 3 meses
-- TODO: Identifica clientes inactivos


-- ===============================================
-- UNION y UNION ALL
-- ===============================================

-- 42. Lista combinada de nombres
-- TODO: Combina nombres de customers y employees en una sola lista
-- Pista: UNION


-- 43. Todos los emails del sistema
-- TODO: UNION de emails de customers, employees, suppliers


-- ===============================================
-- FECHAS AVANZADAS
-- ===============================================

-- 44. Días promedio entre orden y entrega
-- TODO: Calcula AVG(delivery_date - order_date) para órdenes entregadas


-- 45. Ventas por día de la semana
-- TODO: Agrupa ventas por día de la semana
-- Pista: EXTRACT(DOW FROM order_date)


-- 46. Tendencia de crecimiento mensual
-- TODO: Calcula el % de crecimiento de ventas mes a mes


-- ===============================================
-- ANÁLISIS DE COHORTES
-- ===============================================

-- 47. Retención de clientes por mes de registro
-- TODO: Calcula cuántos clientes de cada mes han hecho compras en meses siguientes


-- ===============================================
-- STRING FUNCTIONS AVANZADAS
-- ===============================================

-- 48. Extraer dominio de emails
-- TODO: Extrae la parte después de @ en los emails
-- Pista: SPLIT_PART o SUBSTRING


-- 49. Iniciales de clientes
-- TODO: Crea un campo con las iniciales (primera letra nombre + primera letra apellido)


-- ===============================================
-- DESAFÍOS COMPLEJOS
-- ===============================================

-- 50. RFM Analysis básico
-- TODO: Calcula Recency (días desde última compra), Frequency (num órdenes), Monetary (total gastado)


-- 51. Productos que siempre se compran juntos
-- TODO: Encuentra pares de productos que aparecen en las mismas órdenes
-- Pista: Self join en order_details


-- 52. Margen de ganancia por orden
-- TODO: Calcula la ganancia (unit_price - cost_price) * quantity para cada orden


-- 53. Tasa de reseña por producto
-- TODO: Calcula qué % de ventas resultaron en reseñas


-- 54. Clientes que compraron en todos los meses del año
-- TODO: Identifica clientes con compras en 12 meses diferentes


-- 55. Análisis ABC de inventario
-- TODO: Clasifica productos en A (top 20% ventas), B (siguiente 30%), C (resto)


-- ===============================================
-- OPTIMIZACIÓN Y PERFORMANCE
-- ===============================================

-- 56. Explain plan de consulta compleja
-- TODO: Usa EXPLAIN ANALYZE en una consulta con múltiples joins


-- 57. Índices sugeridos
-- TODO: Identifica columnas que se beneficiarían de índices


-- ===============================================
-- VISTAS MATERIALIZADAS
-- ===============================================

-- 58. Crear vista materializada de ventas diarias
-- TODO: CREATE MATERIALIZED VIEW con agregaciones de ventas


-- ===============================================
-- WINDOW FUNCTIONS AVANZADAS
-- ===============================================

-- 59. Running total de ventas
-- TODO: Calcula suma acumulativa de ventas por fecha
-- Pista: SUM() OVER (ORDER BY date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)


-- 60. Percentil de productos por precio
-- TODO: Calcula en qué percentil está cada producto
-- Pista: PERCENT_RANK() o NTILE()


-- ===============================================
-- NOTAS
-- ===============================================
-- Estos ejercicios son más desafiantes y requieren:
-- 1. Comprensión de JOINs y sus diferencias
-- 2. Capacidad de usar subconsultas
-- 3. Conocimiento de window functions
-- 4. Habilidad para combinar múltiples conceptos
--
-- Practica paso a paso y consulta la documentación cuando sea necesario

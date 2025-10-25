-- ===============================================
-- EJERCICIOS SQL - NIVEL BÁSICO
-- ===============================================
-- Practica los fundamentos de SQL con estos ejercicios
-- Base de datos: practice_db

-- ===============================================
-- SELECT BÁSICO
-- ===============================================

-- 1. Mostrar todos los clientes
-- TODO: Escribe una consulta que muestre todos los campos de la tabla customers


-- 2. Mostrar solo nombres y emails de clientes
-- TODO: Selecciona first_name, last_name y email de todos los clientes


-- 3. Mostrar los primeros 10 productos
-- TODO: Muestra los primeros 10 productos usando LIMIT


-- ===============================================
-- WHERE - FILTROS BÁSICOS
-- ===============================================

-- 4. Clientes de México
-- TODO: Muestra todos los clientes donde country_id = 2 (México)


-- 5. Productos con precio mayor a $500
-- TODO: Muestra product_name y unit_price de productos que cuesten más de $500


-- 6. Órdenes entregadas
-- TODO: Muestra todas las órdenes con status = 'Delivered'


-- 7. Productos activos
-- TODO: Muestra todos los productos donde is_active = TRUE


-- ===============================================
-- OPERADORES LÓGICOS
-- ===============================================

-- 8. Clientes Gold o Platinum
-- TODO: Muestra clientes que sean segmento 'Gold' O 'Platinum'
-- Pista: Usa OR o IN


-- 9. Productos entre $50 y $200
-- TODO: Muestra productos con precio entre $50 y $200
-- Pista: Usa BETWEEN


-- 10. Productos de categoría Electrónica con stock bajo
-- TODO: Muestra productos de category_id = 1 Y stock_quantity < 50


-- ===============================================
-- ORDENAMIENTO
-- ===============================================

-- 11. Clientes ordenados por nombre
-- TODO: Muestra todos los clientes ordenados por first_name ascendente


-- 12. Productos más caros primero
-- TODO: Muestra product_name y unit_price ordenados por precio descendente


-- 13. Órdenes más recientes
-- TODO: Muestra las últimas 20 órdenes ordenadas por order_date descendente


-- ===============================================
-- FUNCIONES DE AGREGACIÓN
-- ===============================================

-- 14. Contar total de clientes
-- TODO: Cuenta cuántos clientes hay en total


-- 15. Precio promedio de productos
-- TODO: Calcula el precio promedio de todos los productos


-- 16. Producto más caro
-- TODO: Encuentra el precio del producto más caro
-- Pista: Usa MAX()


-- 17. Producto más barato
-- TODO: Encuentra el precio del producto más barato
-- Pista: Usa MIN()


-- 18. Suma total de stock
-- TODO: Calcula la suma total de stock_quantity de todos los productos


-- ===============================================
-- GROUP BY BÁSICO
-- ===============================================

-- 19. Contar clientes por país
-- TODO: Cuenta cuántos clientes hay por cada country_id


-- 20. Contar productos por categoría
-- TODO: Cuenta cuántos productos hay en cada category_id


-- 21. Precio promedio por categoría
-- TODO: Calcula el precio promedio de productos agrupados por category_id


-- ===============================================
-- LIKE - BÚSQUEDA DE PATRONES
-- ===============================================

-- 22. Clientes con nombre que empieza con 'M'
-- TODO: Busca clientes cuyo first_name empiece con 'M'
-- Pista: Usa LIKE 'M%'


-- 23. Productos que contengan 'Pro' en el nombre
-- TODO: Busca productos que contengan 'Pro' en cualquier parte del nombre
-- Pista: Usa LIKE '%Pro%'


-- 24. Emails con dominio 'email.com'
-- TODO: Busca clientes con email que termine en 'email.com'


-- ===============================================
-- DISTINCT
-- ===============================================

-- 25. Listar países únicos de clientes
-- TODO: Muestra los country_id únicos de la tabla customers


-- 26. Métodos de pago únicos
-- TODO: Muestra los diferentes payment_method de la tabla orders


-- ===============================================
-- IS NULL / IS NOT NULL
-- ===============================================

-- 27. Órdenes sin fecha de envío
-- TODO: Muestra órdenes donde shipped_date es NULL


-- 28. Órdenes con fecha de entrega
-- TODO: Muestra órdenes donde delivery_date NO es NULL


-- ===============================================
-- FUNCIONES DE CADENA
-- ===============================================

-- 29. Nombre completo de clientes
-- TODO: Concatena first_name y last_name en una columna llamada 'full_name'
-- Pista: Usa CONCAT() o ||


-- 30. Emails en mayúsculas
-- TODO: Muestra los emails de clientes en mayúsculas
-- Pista: Usa UPPER()


-- ===============================================
-- FUNCIONES DE FECHA
-- ===============================================

-- 31. Órdenes del último mes
-- TODO: Muestra órdenes del último mes
-- Pista: Usa CURRENT_DATE - INTERVAL '1 month'


-- 32. Clientes registrados en 2023
-- TODO: Muestra clientes registrados en el año 2023
-- Pista: Usa EXTRACT(YEAR FROM registration_date) = 2023


-- ===============================================
-- CASE WHEN
-- ===============================================

-- 33. Clasificar productos por precio
-- TODO: Clasifica productos como 'Económico' (< $100), 'Medio' ($100-$500), 'Premium' (> $500)
-- Pista: Usa CASE WHEN


-- 34. Estado de stock
-- TODO: Muestra product_name y un campo 'stock_status' que sea:
--       'Bajo' si stock_quantity <= reorder_level
--       'Normal' si no
-- Pista: Usa CASE WHEN


-- ===============================================
-- DESAFÍOS BÁSICOS
-- ===============================================

-- 35. Top 10 clientes por segmento
-- TODO: Muestra los 10 clientes Gold ordenados por fecha de registro


-- 36. Productos sin stock
-- TODO: Muestra productos donde stock_quantity = 0


-- 37. Contar órdenes por estado
-- TODO: Cuenta cuántas órdenes hay en cada status


-- 38. Promedio de shipping_cost
-- TODO: Calcula el costo promedio de envío de las órdenes


-- 39. Proveedores con mejor rating
-- TODO: Muestra los 5 proveedores con mejor rating


-- 40. Clientes inactivos
-- TODO: Muestra clientes donde is_active = FALSE


-- ===============================================
-- BONUS - RETOS ADICIONALES
-- ===============================================

-- 41. Productos de la categoría 'Electrónica' ordenados por precio
-- TODO: Combina filtro de categoría con ordenamiento


-- 42. Contar órdenes por método de pago
-- TODO: Agrupa y cuenta órdenes por payment_method


-- 43. Clientes con Gmail
-- TODO: Busca clientes con email que contenga 'gmail'


-- 44. Productos con margen de ganancia
-- TODO: Muestra product_name, cost_price, unit_price y calcula el margen (unit_price - cost_price)


-- 45. Empleados contratados en 2022
-- TODO: Muestra empleados contratados durante el año 2022


-- ===============================================
-- NOTAS
-- ===============================================
-- Pistas para practicar:
-- 1. Usa \d nombre_tabla en psql para ver la estructura de una tabla
-- 2. Prueba tus consultas primero con LIMIT para ver resultados rápidos
-- 3. Los comentarios -- explican qué debes hacer
-- 4. Compara tus resultados con el archivo de soluciones cuando termines
-- 5. Experimenta modificando las consultas para aprender más

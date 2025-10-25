-- ===============================================
-- SOLUCIONES - EJERCICIOS SQL NIVEL BÁSICO
-- ===============================================

-- 1. Mostrar todos los clientes
SELECT * FROM customers;

-- 2. Mostrar solo nombres y emails de clientes
SELECT first_name, last_name, email FROM customers;

-- 3. Mostrar los primeros 10 productos
SELECT * FROM products LIMIT 10;

-- 4. Clientes de México
SELECT * FROM customers WHERE country_id = 2;

-- 5. Productos con precio mayor a $500
SELECT product_name, unit_price
FROM products
WHERE unit_price > 500;

-- 6. Órdenes entregadas
SELECT * FROM orders WHERE status = 'Delivered';

-- 7. Productos activos
SELECT * FROM products WHERE is_active = TRUE;

-- 8. Clientes Gold o Platinum
SELECT * FROM customers
WHERE customer_segment IN ('Gold', 'Platinum');
-- O también:
SELECT * FROM customers
WHERE customer_segment = 'Gold' OR customer_segment = 'Platinum';

-- 9. Productos entre $50 y $200
SELECT product_name, unit_price
FROM products
WHERE unit_price BETWEEN 50 AND 200;

-- 10. Productos de categoría Electrónica con stock bajo
SELECT * FROM products
WHERE category_id = 1 AND stock_quantity < 50;

-- 11. Clientes ordenados por nombre
SELECT * FROM customers
ORDER BY first_name ASC;

-- 12. Productos más caros primero
SELECT product_name, unit_price
FROM products
ORDER BY unit_price DESC;

-- 13. Órdenes más recientes
SELECT * FROM orders
ORDER BY order_date DESC
LIMIT 20;

-- 14. Contar total de clientes
SELECT COUNT(*) as total_customers FROM customers;

-- 15. Precio promedio de productos
SELECT AVG(unit_price) as avg_price FROM products;

-- 16. Producto más caro
SELECT MAX(unit_price) as max_price FROM products;

-- 17. Producto más barato
SELECT MIN(unit_price) as min_price FROM products;

-- 18. Suma total de stock
SELECT SUM(stock_quantity) as total_stock FROM products;

-- 19. Contar clientes por país
SELECT country_id, COUNT(*) as customer_count
FROM customers
GROUP BY country_id
ORDER BY customer_count DESC;

-- 20. Contar productos por categoría
SELECT category_id, COUNT(*) as product_count
FROM products
GROUP BY category_id
ORDER BY product_count DESC;

-- 21. Precio promedio por categoría
SELECT category_id, AVG(unit_price) as avg_price
FROM products
GROUP BY category_id
ORDER BY avg_price DESC;

-- 22. Clientes con nombre que empieza con 'M'
SELECT * FROM customers
WHERE first_name LIKE 'M%';

-- 23. Productos que contengan 'Pro' en el nombre
SELECT * FROM products
WHERE product_name LIKE '%Pro%';

-- 24. Emails con dominio 'email.com'
SELECT * FROM customers
WHERE email LIKE '%email.com';

-- 25. Listar países únicos de clientes
SELECT DISTINCT country_id FROM customers
ORDER BY country_id;

-- 26. Métodos de pago únicos
SELECT DISTINCT payment_method FROM orders
WHERE payment_method IS NOT NULL;

-- 27. Órdenes sin fecha de envío
SELECT * FROM orders
WHERE shipped_date IS NULL;

-- 28. Órdenes con fecha de entrega
SELECT * FROM orders
WHERE delivery_date IS NOT NULL;

-- 29. Nombre completo de clientes
SELECT
    customer_id,
    first_name || ' ' || last_name as full_name,
    email
FROM customers;
-- También se puede usar CONCAT:
SELECT
    customer_id,
    CONCAT(first_name, ' ', last_name) as full_name,
    email
FROM customers;

-- 30. Emails en mayúsculas
SELECT
    first_name,
    last_name,
    UPPER(email) as email_uppercase
FROM customers;

-- 31. Órdenes del último mes
SELECT * FROM orders
WHERE order_date >= CURRENT_DATE - INTERVAL '1 month'
ORDER BY order_date DESC;

-- 32. Clientes registrados en 2023
SELECT * FROM customers
WHERE EXTRACT(YEAR FROM registration_date) = 2023
ORDER BY registration_date;

-- 33. Clasificar productos por precio
SELECT
    product_name,
    unit_price,
    CASE
        WHEN unit_price < 100 THEN 'Económico'
        WHEN unit_price BETWEEN 100 AND 500 THEN 'Medio'
        ELSE 'Premium'
    END as price_category
FROM products
ORDER BY unit_price;

-- 34. Estado de stock
SELECT
    product_name,
    stock_quantity,
    reorder_level,
    CASE
        WHEN stock_quantity <= reorder_level THEN 'Bajo'
        ELSE 'Normal'
    END as stock_status
FROM products
ORDER BY stock_status, stock_quantity;

-- 35. Top 10 clientes por segmento
SELECT * FROM customers
WHERE customer_segment = 'Gold'
ORDER BY registration_date
LIMIT 10;

-- 36. Productos sin stock
SELECT * FROM products
WHERE stock_quantity = 0;

-- 37. Contar órdenes por estado
SELECT
    status,
    COUNT(*) as order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- 38. Promedio de shipping_cost
SELECT
    AVG(shipping_cost) as avg_shipping_cost,
    MIN(shipping_cost) as min_shipping,
    MAX(shipping_cost) as max_shipping
FROM orders;

-- 39. Proveedores con mejor rating
SELECT * FROM suppliers
ORDER BY rating DESC
LIMIT 5;

-- 40. Clientes inactivos
SELECT * FROM customers
WHERE is_active = FALSE;

-- 41. Productos de la categoría 'Electrónica' ordenados por precio
SELECT
    p.product_name,
    p.unit_price,
    c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE c.category_name = 'Electrónica'
ORDER BY p.unit_price DESC;

-- 42. Contar órdenes por método de pago
SELECT
    payment_method,
    COUNT(*) as order_count,
    SUM(total_amount) as total_revenue
FROM orders
WHERE payment_method IS NOT NULL
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- 43. Clientes con Gmail
SELECT * FROM customers
WHERE email LIKE '%gmail%';

-- 44. Productos con margen de ganancia
SELECT
    product_name,
    cost_price,
    unit_price,
    unit_price - cost_price as profit_margin,
    ROUND(((unit_price - cost_price) / cost_price * 100), 2) as profit_margin_percent
FROM products
WHERE cost_price IS NOT NULL
ORDER BY profit_margin DESC;

-- 45. Empleados contratados en 2022
SELECT * FROM employees
WHERE EXTRACT(YEAR FROM hire_date) = 2022
ORDER BY hire_date;

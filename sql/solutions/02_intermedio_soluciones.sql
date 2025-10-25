-- ===============================================
-- SOLUCIONES - EJERCICIOS SQL NIVEL INTERMEDIO
-- ===============================================

-- 1. Productos con nombre de categoría
SELECT
    p.product_name,
    p.unit_price,
    c.category_name
FROM products p
INNER JOIN categories c ON p.category_id = c.category_id
ORDER BY p.unit_price DESC;

-- 2. Órdenes con información del cliente
SELECT
    o.order_id,
    o.order_date,
    o.total_amount,
    c.first_name || ' ' || c.last_name as customer_name,
    c.email
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;

-- 3. Productos con información de proveedor
SELECT
    p.product_name,
    p.unit_price,
    s.supplier_name,
    s.rating
FROM products p
INNER JOIN suppliers s ON p.supplier_id = s.supplier_id
ORDER BY s.rating DESC, p.unit_price DESC;

-- 4. Detalles de órdenes con nombres de productos
SELECT
    od.order_id,
    p.product_name,
    od.quantity,
    od.unit_price,
    od.line_total
FROM order_details od
INNER JOIN products p ON od.product_id = p.product_id
ORDER BY od.order_id, od.line_total DESC;

-- 5. Todos los productos y sus categorías (incluir productos sin categoría)
SELECT
    p.product_name,
    p.unit_price,
    c.category_name
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id;

-- 6. Clientes y su número de órdenes (incluir clientes sin órdenes)
SELECT
    c.first_name || ' ' || c.last_name as customer_name,
    c.email,
    COUNT(o.order_id) as order_count,
    COALESCE(SUM(o.total_amount), 0) as total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
ORDER BY order_count DESC, total_spent DESC;

-- 7. Productos y total de reseñas
SELECT
    p.product_name,
    COUNT(pr.review_id) as review_count,
    COALESCE(AVG(pr.rating), 0) as avg_rating
FROM products p
LEFT JOIN product_reviews pr ON p.product_id = pr.product_id
GROUP BY p.product_id, p.product_name
ORDER BY review_count DESC;

-- 8. Detalles completos de órdenes
SELECT
    o.order_id,
    o.order_date,
    c.first_name || ' ' || c.last_name as customer_name,
    p.product_name,
    od.quantity,
    od.unit_price,
    od.line_total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN order_details od ON o.order_id = od.order_id
INNER JOIN products p ON od.product_id = p.product_id
ORDER BY o.order_date DESC, o.order_id, od.line_total DESC;

-- 9. Productos con categoría, proveedor y país del proveedor
SELECT
    p.product_name,
    c.category_name,
    s.supplier_name,
    co.country_name
FROM products p
INNER JOIN categories c ON p.category_id = c.category_id
INNER JOIN suppliers s ON p.supplier_id = s.supplier_id
INNER JOIN countries co ON s.country_id = co.country_id
ORDER BY co.country_name, c.category_name;

-- 10. Reseñas con información completa
SELECT
    pr.review_id,
    p.product_name,
    c.first_name || ' ' || c.last_name as customer_name,
    pr.rating,
    pr.review_text,
    pr.review_date,
    pr.is_verified_purchase
FROM product_reviews pr
INNER JOIN products p ON pr.product_id = p.product_id
INNER JOIN customers c ON pr.customer_id = c.customer_id
ORDER BY pr.review_date DESC;

-- 11. Total de ventas por categoría
SELECT
    c.category_name,
    COUNT(DISTINCT od.order_id) as total_orders,
    SUM(od.quantity) as total_units_sold,
    SUM(od.line_total) as total_revenue,
    AVG(od.line_total) as avg_line_value
FROM categories c
INNER JOIN products p ON c.category_id = p.category_id
INNER JOIN order_details od ON p.product_id = od.product_id
GROUP BY c.category_id, c.category_name
ORDER BY total_revenue DESC;

-- 12. Promedio de rating por producto con mínimo 3 reseñas
SELECT
    p.product_name,
    COUNT(pr.review_id) as review_count,
    AVG(pr.rating) as avg_rating,
    MIN(pr.rating) as min_rating,
    MAX(pr.rating) as max_rating
FROM products p
INNER JOIN product_reviews pr ON p.product_id = pr.product_id
GROUP BY p.product_id, p.product_name
HAVING COUNT(pr.review_id) >= 3
ORDER BY avg_rating DESC;

-- 13. Top 5 clientes por monto total gastado
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name as customer_name,
    c.customer_segment,
    COUNT(o.order_id) as total_orders,
    SUM(o.total_amount) as total_spent,
    AVG(o.total_amount) as avg_order_value
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.first_name, c.last_name, c.customer_segment
ORDER BY total_spent DESC
LIMIT 5;

-- 14. Ventas mensuales del último año
SELECT
    DATE_TRUNC('month', o.order_date) as month,
    COUNT(DISTINCT o.order_id) as total_orders,
    COUNT(DISTINCT o.customer_id) as unique_customers,
    SUM(o.total_amount) as total_revenue,
    AVG(o.total_amount) as avg_order_value
FROM orders o
WHERE o.order_date >= CURRENT_DATE - INTERVAL '1 year'
    AND o.status != 'Cancelled'
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month DESC;

-- 15. Productos más vendidos (por cantidad)
SELECT
    p.product_name,
    c.category_name,
    SUM(od.quantity) as total_quantity_sold,
    COUNT(DISTINCT od.order_id) as times_ordered,
    SUM(od.line_total) as total_revenue
FROM products p
INNER JOIN order_details od ON p.product_id = od.product_id
INNER JOIN categories c ON p.category_id = c.category_id
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY total_quantity_sold DESC
LIMIT 20;

-- 16. Productos más caros que el promedio
SELECT
    product_name,
    unit_price,
    (SELECT AVG(unit_price) FROM products) as avg_price,
    unit_price - (SELECT AVG(unit_price) FROM products) as difference_from_avg
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price DESC;

-- 17. Clientes que han gastado más de $5,000 en total
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name as customer_name,
    c.customer_segment,
    (SELECT SUM(o.total_amount)
     FROM orders o
     WHERE o.customer_id = c.customer_id
       AND o.status != 'Cancelled') as total_spent
FROM customers c
WHERE (SELECT SUM(o.total_amount)
       FROM orders o
       WHERE o.customer_id = c.customer_id
         AND o.status != 'Cancelled') > 5000
ORDER BY total_spent DESC;

-- 18. Productos sin ventas
SELECT
    p.product_id,
    p.product_name,
    p.unit_price,
    p.stock_quantity,
    c.category_name
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id
WHERE NOT EXISTS (
    SELECT 1
    FROM order_details od
    WHERE od.product_id = p.product_id
)
ORDER BY p.unit_price DESC;

-- 19. Categoría con más productos
SELECT
    category_name,
    product_count
FROM (
    SELECT
        c.category_name,
        COUNT(p.product_id) as product_count
    FROM categories c
    LEFT JOIN products p ON c.category_id = p.category_id
    GROUP BY c.category_id, c.category_name
) as category_counts
ORDER BY product_count DESC
LIMIT 1;

-- 20. Empleados que han vendido más que el promedio
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name as employee_name,
    e.job_title,
    COUNT(es.sale_id) as total_sales,
    SUM(es.commission_amount) as total_commission,
    AVG(es.commission_amount) as avg_commission_per_sale
FROM employees e
INNER JOIN employee_sales es ON e.employee_id = es.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name, e.job_title
HAVING SUM(es.commission_amount) > (
    SELECT AVG(total_comm)
    FROM (
        SELECT SUM(commission_amount) as total_comm
        FROM employee_sales
        GROUP BY employee_id
    ) as emp_totals
)
ORDER BY total_commission DESC;

-- 21. Ranking de productos por precio
SELECT
    product_name,
    category_id,
    unit_price,
    RANK() OVER (ORDER BY unit_price DESC) as price_rank,
    DENSE_RANK() OVER (ORDER BY unit_price DESC) as price_dense_rank
FROM products
ORDER BY price_rank
LIMIT 20;

-- 22. Número de orden de cada cliente
SELECT
    c.first_name || ' ' || c.last_name as customer_name,
    o.order_id,
    o.order_date,
    o.total_amount,
    ROW_NUMBER() OVER (PARTITION BY c.customer_id ORDER BY o.order_date) as order_number
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_id, order_number;

-- 23. Comparar ventas con el mes anterior
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', order_date) as month,
        SUM(total_amount) as total_sales
    FROM orders
    WHERE status != 'Cancelled'
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT
    month,
    total_sales,
    LAG(total_sales) OVER (ORDER BY month) as previous_month_sales,
    total_sales - LAG(total_sales) OVER (ORDER BY month) as sales_difference,
    ROUND(
        ((total_sales - LAG(total_sales) OVER (ORDER BY month)) /
         NULLIF(LAG(total_sales) OVER (ORDER BY month), 0) * 100),
        2
    ) as growth_percentage
FROM monthly_sales
ORDER BY month DESC;

-- 24. Porcentaje de ventas por categoría
SELECT
    c.category_name,
    SUM(od.line_total) as category_revenue,
    SUM(SUM(od.line_total)) OVER () as total_revenue,
    ROUND(
        SUM(od.line_total) * 100.0 / SUM(SUM(od.line_total)) OVER (),
        2
    ) as percentage_of_total
FROM categories c
INNER JOIN products p ON c.category_id = p.category_id
INNER JOIN order_details od ON p.product_id = od.product_id
GROUP BY c.category_id, c.category_name
ORDER BY category_revenue DESC;

-- 25. Top 3 productos por categoría
WITH ranked_products AS (
    SELECT
        c.category_name,
        p.product_name,
        p.unit_price,
        DENSE_RANK() OVER (PARTITION BY c.category_id ORDER BY p.unit_price DESC) as price_rank
    FROM products p
    INNER JOIN categories c ON p.category_id = c.category_id
)
SELECT *
FROM ranked_products
WHERE price_rank <= 3
ORDER BY category_name, price_rank;

-- 26. Ventas por categoría usando CTE
WITH category_sales AS (
    SELECT
        c.category_id,
        c.category_name,
        SUM(od.line_total) as total_sales,
        COUNT(DISTINCT od.order_id) as order_count
    FROM categories c
    INNER JOIN products p ON c.category_id = p.category_id
    INNER JOIN order_details od ON p.product_id = od.product_id
    GROUP BY c.category_id, c.category_name
)
SELECT
    category_name,
    total_sales,
    order_count,
    total_sales / order_count as avg_per_order
FROM category_sales
ORDER BY total_sales DESC;

-- 27. Clientes VIP (top 10% por ventas)
WITH customer_totals AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name as customer_name,
        SUM(o.total_amount) as lifetime_value,
        NTILE(10) OVER (ORDER BY SUM(o.total_amount) DESC) as decile
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.status != 'Cancelled'
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT *
FROM customer_totals
WHERE decile = 1
ORDER BY lifetime_value DESC;

-- 28. Análisis de cohortes de clientes
WITH cohorts AS (
    SELECT
        DATE_TRUNC('month', registration_date) as cohort_month,
        customer_id
    FROM customers
),
cohort_sales AS (
    SELECT
        co.cohort_month,
        COUNT(DISTINCT co.customer_id) as cohort_size,
        COUNT(DISTINCT o.customer_id) as customers_with_orders,
        SUM(o.total_amount) as total_revenue,
        AVG(o.total_amount) as avg_order_value
    FROM cohorts co
    LEFT JOIN orders o ON co.customer_id = o.customer_id
        AND o.status != 'Cancelled'
    GROUP BY co.cohort_month
)
SELECT
    cohort_month,
    cohort_size,
    customers_with_orders,
    ROUND(customers_with_orders::numeric / cohort_size * 100, 2) as activation_rate,
    ROUND(total_revenue, 2) as total_revenue,
    ROUND(avg_order_value, 2) as avg_order_value
FROM cohort_sales
ORDER BY cohort_month DESC;

-- 29. Estadísticas de productos por categoría
SELECT
    c.category_name,
    COUNT(p.product_id) as product_count,
    ROUND(AVG(p.unit_price), 2) as avg_price,
    MIN(p.unit_price) as min_price,
    MAX(p.unit_price) as max_price,
    SUM(p.stock_quantity) as total_stock,
    ROUND(AVG(p.stock_quantity), 2) as avg_stock_per_product
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY product_count DESC;

-- 32. Categorías con ventas superiores a $10,000
SELECT
    c.category_name,
    SUM(od.line_total) as total_sales,
    COUNT(DISTINCT od.order_id) as order_count
FROM categories c
INNER JOIN products p ON c.category_id = p.category_id
INNER JOIN order_details od ON p.product_id = od.product_id
GROUP BY c.category_id, c.category_name
HAVING SUM(od.line_total) > 10000
ORDER BY total_sales DESC;

-- 33. Clientes con más de 5 órdenes
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name as customer_name,
    c.customer_segment,
    COUNT(o.order_id) as order_count,
    SUM(o.total_amount) as total_spent
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.customer_segment
HAVING COUNT(o.order_id) > 5
ORDER BY order_count DESC;

-- 34. Productos con rating promedio mayor a 4.5
SELECT
    p.product_name,
    COUNT(pr.review_id) as review_count,
    ROUND(AVG(pr.rating), 2) as avg_rating
FROM products p
INNER JOIN product_reviews pr ON p.product_id = pr.product_id
GROUP BY p.product_id, p.product_name
HAVING AVG(pr.rating) > 4.5
ORDER BY avg_rating DESC, review_count DESC;

-- 35. Segmentación de clientes por valor
SELECT
    customer_id,
    customer_name,
    customer_segment,
    total_spent,
    CASE
        WHEN total_spent > 5000 THEN 'Alto Valor'
        WHEN total_spent BETWEEN 1000 AND 5000 THEN 'Valor Medio'
        ELSE 'Bajo Valor'
    END as value_segment
FROM (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name as customer_name,
        c.customer_segment,
        COALESCE(SUM(o.total_amount), 0) as total_spent
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
        AND o.status != 'Cancelled'
    GROUP BY c.customer_id, c.first_name, c.last_name, c.customer_segment
) as customer_values
ORDER BY total_spent DESC;

-- 38. Empleados y sus managers
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name as employee_name,
    e.job_title,
    COALESCE(m.first_name || ' ' || m.last_name, 'Sin Manager') as manager_name,
    m.job_title as manager_title
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id
ORDER BY m.employee_id NULLS FIRST, e.employee_id;

-- 40. Productos más caros que el promedio de su categoría
SELECT
    p.product_name,
    c.category_name,
    p.unit_price,
    cat_avg.avg_price as category_avg_price,
    ROUND(p.unit_price - cat_avg.avg_price, 2) as diff_from_category_avg
FROM products p
INNER JOIN categories c ON p.category_id = c.category_id
INNER JOIN (
    SELECT
        category_id,
        AVG(unit_price) as avg_price
    FROM products
    GROUP BY category_id
) cat_avg ON p.category_id = cat_avg.category_id
WHERE p.unit_price > cat_avg.avg_price
ORDER BY c.category_name, diff_from_category_avg DESC;

-- 44. Días promedio entre orden y entrega
SELECT
    AVG(delivery_date - order_date) as avg_delivery_days,
    MIN(delivery_date - order_date) as min_delivery_days,
    MAX(delivery_date - order_date) as max_delivery_days,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY delivery_date - order_date) as median_delivery_days
FROM orders
WHERE delivery_date IS NOT NULL AND status = 'Delivered';

-- 45. Ventas por día de la semana
SELECT
    TO_CHAR(order_date, 'Day') as day_name,
    EXTRACT(DOW FROM order_date) as day_number,
    COUNT(*) as order_count,
    SUM(total_amount) as total_sales,
    AVG(total_amount) as avg_order_value
FROM orders
WHERE status != 'Cancelled'
GROUP BY day_name, day_number
ORDER BY day_number;

-- 50. RFM Analysis básico
WITH rfm AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name as customer_name,
        CURRENT_DATE - MAX(o.order_date)::date as recency_days,
        COUNT(o.order_id) as frequency,
        SUM(o.total_amount) as monetary
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
        AND o.status != 'Cancelled'
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT
    customer_name,
    recency_days,
    frequency,
    ROUND(monetary, 2) as total_spent,
    NTILE(5) OVER (ORDER BY recency_days DESC) as r_score,
    NTILE(5) OVER (ORDER BY frequency) as f_score,
    NTILE(5) OVER (ORDER BY monetary) as m_score
FROM rfm
WHERE frequency > 0
ORDER BY m_score DESC, f_score DESC, r_score DESC;

-- 59. Running total de ventas
SELECT
    order_date::date as order_day,
    total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date::date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) as running_total
FROM orders
WHERE status != 'Cancelled'
ORDER BY order_date::date;

-- 60. Percentil de productos por precio
SELECT
    product_name,
    unit_price,
    NTILE(100) OVER (ORDER BY unit_price) as price_percentile,
    PERCENT_RANK() OVER (ORDER BY unit_price) as percent_rank,
    CASE
        WHEN NTILE(4) OVER (ORDER BY unit_price) = 1 THEN 'Q1 (Más Barato)'
        WHEN NTILE(4) OVER (ORDER BY unit_price) = 2 THEN 'Q2'
        WHEN NTILE(4) OVER (ORDER BY unit_price) = 3 THEN 'Q3'
        ELSE 'Q4 (Más Caro)'
    END as quartile
FROM products
ORDER BY unit_price DESC;

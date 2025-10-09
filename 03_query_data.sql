-- 1. Clientes y sus órdenes
SELECT 
    c.id AS customer_id,
    c.name AS customer_name,
    o.id AS order_id,
    o.order_date
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
ORDER BY c.id, o.order_date;

-- 2. Órdenes y sus productos
SELECT
    o.id AS order_id,
    o.order_date,
    p.id AS product_id,
    p.name AS product_name,
    oi.quantity,
    p.price
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
ORDER BY o.id, p.name;

-- 3. Total gastado por cliente
SELECT
    c.id AS customer_id,
    c.name AS customer_name,
    COALESCE(SUM(oi.quantity * p.price), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
LEFT JOIN order_items oi ON o.id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.id
GROUP BY c.id, c.name
ORDER BY total_spent DESC;

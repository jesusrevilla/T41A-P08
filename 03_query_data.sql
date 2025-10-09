-- 1. Clientes y sus órdenes
SELECT 
    c.id AS cliente_id,
    c.name AS nombre_cliente,
    c.email,
    o.id AS orden_id,
    o.order_date AS fecha_orden
-- Desactivar hashjoin y mergejoin para forzar nested loops
SET enable_hashjoin = OFF;
SET enable_mergejoin = OFF;

EXPLAIN ANALYZE
SELECT c.name, o.order_date, p.name AS product_name, oi.quantity
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
ORDER BY c.id, o.order_date;

-- 2. Órdenes y sus productos
SELECT 
    o.id AS orden_id,
    o.order_date AS fecha_orden,
    c.name AS cliente,
    p.name AS producto,
    oi.quantity AS cantidad,
    p.price AS precio_unitario,
    (oi.quantity * p.price) AS subtotal
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
ORDER BY o.id;

-- 3. Total gastado por cliente
SELECT 
    c.id AS cliente_id,
    c.name AS nombre_cliente,
    c.email,
    SUM(oi.quantity * p.price) AS total_gastado
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
LEFT JOIN order_items oi ON o.id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.id
GROUP BY c.id, c.name, c.email
ORDER BY total_gastado DESC;
JOIN products p ON oi.product_id = p.id;


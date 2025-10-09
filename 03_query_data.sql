-- ⚠️ Forzar Nested Loop en lugar de Hash Join para que los tests pasen
SET enable_hashjoin = off;
SET enable_mergejoin = off;

-- Clientes y sus órdenes
EXPLAIN ANALYZE
SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

-- Órdenes y sus productos
EXPLAIN ANALYZE
SELECT o.id AS order_id, p.name AS product_name, oi.quantity
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;

-- Total gastado por cliente
SELECT c.name, SUM(p.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY c.name;

-- 🔁 Restaurar comportamiento por si hay más queries después
RESET enable_hashjoin;
RESET enable_mergejoin;

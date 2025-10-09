SET enable_hashjoin = off;
SET enable_mergejoin = off;
SET enable_nestloop = on;

-- Clientes y sus órdenes
EXPLAIN ANALYZE
SELECT c.name,o.id
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- Órdenes y sus productos
EXPLAIN ANALYZE
SELECT o.id,p.name
FROM order_items i
JOIN orders o ON i.order_id = o.id
JOIN products p ON i.product_id = p.id;

-- Total gastado por cliente
EXPLAIN ANALYZE
SELECT o.id AS cliente_id,SUM(p.price*i.quantity) AS total_gastado
FROM order_items i
JOIN orders o ON i.order_id = o.id
JOIN products p ON i.product_id = p.id
GROUP BY o.id;

RESET enable_hashjoin;
RESET enable_mergejoin;
RESET enable_nestloop;

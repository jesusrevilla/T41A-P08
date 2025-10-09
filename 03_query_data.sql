SET enable_hashjoin = off;
SET enable_mergejoin = off;

-- Clientes y sus órdenes
SELECT c.name,o.id
FROM orders o
JOIN customers c ON o.customer_id = c.id;

RESET enable_hashjoin;
RESET enable_mergejoin;

-- Órdenes y sus productos
SET enable_hashjoin = off;
SET enable_mergejoin = off;

SELECT o.id,p.name
FROM order_items i
JOIN orders o ON i.order_id = o.id
JOIN products p ON i.product_id = p.id;

RESET enable_hashjoin;
RESET enable_mergejoin;

-- Total gastado por cliente
SELECT o.id AS cliente_id,SUM(p.price*i.quantity) AS total_gastado
FROM order_items i
JOIN orders o ON i.order_id = o.id
JOIN products p ON i.product_id = p.id
GROUP BY o.id;

RESET enable_hashjoin;
RESET enable_mergejoin;
RESET enable_nestloop;

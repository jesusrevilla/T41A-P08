SET enable_hashjoin = off;
SET enable_mergejoin = off;

-- Clientes y sus órdenes
SELECT c.name,o.id
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- Órdenes y sus productos
SELECT o.id,p.name
FROM order_items i
JOIN orders o ON i.order_id = o.id
JOIN products p ON i.product_id = p.id;

-- Total gastado por cliente
SELECT o.id AS cliente_id,SUM(p.price*i.quantity) AS total_gastado
FROM order_items i
JOIN orders o ON i.order_id = o.id
JOIN products p ON i.product_id = p.id
GROUP BY o.id;

SET enable_hashjoin = on;
SET enable_mergejoin = on;

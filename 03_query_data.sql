SET enable_hashjoin = off;
SET enable_mergejoin = off;

SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

RESET enable_hashjoin;
RESET enable_mergejoin;

-- 🔹 CONSULTA 2: órdenes y sus productos
SET enable_hashjoin = off;
SET enable_mergejoin = off;

SELECT o.id AS order_id, p.name AS product_name, oi.quantity
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;

RESET enable_hashjoin;
RESET enable_mergejoin;

-- 🔹 CONSULTA 3: total gastado por cliente
SELECT c.name AS customer_name,
       SUM(p.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY c.name
ORDER BY total_spent DESC;

--Ajustes para pasar el test (orzar el tipo de join a Nested Loop deshabilitando los otros tipos)
SET enable_hashjoin = OFF;
SET enable_mergejoin = OFF;

SELECT 
c.name AS cliente,
o.id AS id_orden,
o.order_date AS fecha_orden
FROM customers c
JOIN orders o ON c.id = o.customer_id
ORDER BY c.name;

SELECT 
o.id AS id_orden,
c.name AS cliente,
p.name AS producto,
oi.quantity AS cantidad,
p.price AS precio_unitario
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
ORDER BY o.id;

SELECT c.name AS cliente,
SUM(p.price * oi.quantity) AS total_gastado
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY c.name
ORDER BY total_gastado DESC;

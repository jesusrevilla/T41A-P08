-- Clientes y sus órdenes
SELECT c.name AS cliente, o.id AS id_orden, o.order_date AS fecha
FROM customers c
JOIN orders o ON c.id = o.customer_id
ORDER BY c.name;

-- Órdenes y sus productos
SELECT o.id AS orden_id, p.name AS producto, oi.quantity AS cantidad
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON p.id = oi.product_id
ORDER BY o.id;

-- Total gastado por cliente
SELECT c.name AS cliente,
       SUM(p.price * oi.quantity) AS total_gastado
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON p.id = oi.product_id
GROUP BY c.name
ORDER BY total_gastado DESC;

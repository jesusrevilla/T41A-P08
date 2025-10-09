SELECT c.name AS nombre_cliente, o.id AS id_orden, o.order_date AS fecha_orden
FROM customers c JOIN orders o ON c.id = o.customer_id
ORDER BY c.name, o.order_date;

SELECT oi.order_id AS id_orden, p.name AS nombre_producto, oi.quantity AS cantidad, p.price AS precio_unitario
FROM order_items oi JOIN products p ON oi.product_id = p.id
ORDER BY oi.order_id, p.name;

SELECT c.name AS nombre_cliente, SUM(p.price * oi.quantity) AS total_gastado
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY c.name
ORDER BY total_gastado DESC;

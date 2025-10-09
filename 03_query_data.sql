SELECT c.name as cliente, c.email, o.id as orden_id, o.order_date as fecha_orden
FROM customers c
JOIN orders o ON c.id = o.customer_id;

SELECT o.id as orden_id, o.order_date as fecha, c.name as cliente, 
       p.name as producto, oi.quantity as cantidad, p.price as precio
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;

SELECT c.name as cliente, SUM(p.price * oi.quantity) as total_gastado
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY c.name
ORDER BY total_gastado DESC;

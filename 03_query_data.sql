SELECT c.name, o.order_date FROM customers c JOIN orders o ON c.id = o.customer_id;
SELECT o.id, p.name, oi.quantity FROM orders o JOIN order_items oi ON o.id = oi.order_id JOIN products p ON oi.product_id = p.id;
SELECT c.name AS cliente, SUM(oi.quantity * p.price) AS total_gastado
FROM customers c JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id GROUP BY c.name;

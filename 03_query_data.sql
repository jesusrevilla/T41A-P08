SELECT c.name, o.order_date FROM  orders o JOIN customers c ON o.customer_id = c.id;

SELECT o.id, p.name FROM orders o JOIN order_items j ON o.id = j.order_id JOIN products p ON J.product_id = p.id;

SELECT c.name,SUM(oi.quantity * p.price) AS total_gastado FROM customers c JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id JOIN products p ON oi.product_id = p.id GROUP BY c.id, c.name
ORDER BY total_gastado DESC; 

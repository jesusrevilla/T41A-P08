SELECT c.id, c.name, o.id, o.order_date FROM customers c JOIN orders o ON c.id = o.customer_id; 

SELECT o.id, o.order_date, p.id, p.name, oi.quantity, p.price FROM orders o JOIN order_items oi 
ON o.id = oi.order_id JOIN products p ON oi.product_id = p.id;

SELECT c.id, c.name, SUM(oi.quantity * p.price) FROM customers c JOIN orders o ON c.id = o.customer_id 
JOIN order_items oi ON o.id = oi.order_id JOIN products p ON oi.product_id = p.id GROUP BY c.id, c.name;


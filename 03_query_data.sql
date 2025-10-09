SELECT c.id, c.name, o.id, o.order_date FROM customers AS c JOIN orders AS o ON c.id = o.customer_id; 

SELECT o.id, o.order_date, p.id, p.name, oi.quantity, p.price FROM orders AS o JOIN order_items AS oi 
ON o.id = oi.order_id JOIN products AS p ON oi.product_id = p.id;

SELECT c.id, c.name, SUM(oi.quantity * p.price) FROM customers AS c JOIN orders AS o ON c.id = o.customer_id 
JOIN order_items AS oi ON o.id = oi.order_id JOIN products AS p ON oi.product_id = p.id GROUP BY c.id, c.name;


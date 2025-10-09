SELECT * FROM orders  o JOIN customers c ON o.customer_id=c.id;
SELECT * FROM order_items O JOIN products p ON O.product_id=p.id;
SELECT c.name AS cliente, SUM(oi.quantity * p.price) AS total_gastado
FROM customers c JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id GROUP BY c.name;

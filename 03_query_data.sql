SET enable_hashjoin = off;
SET enable_mergejoin = off;

SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

SELECT o.id, p.name, oi.quantity
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;

SELECT c.id, c.name,
       COALESCE(SUM(oi.quantity * p.price), 0)::NUMERIC(12,2) AS total_spent
FROM customers c
LEFT JOIN orders o       ON o.customer_id = c.id
LEFT JOIN order_items oi ON oi.order_id   = o.id
LEFT JOIN products p     ON p.id          = oi.product_id
GROUP BY c.id, c.name
ORDER BY total_spent DESC, c.id;




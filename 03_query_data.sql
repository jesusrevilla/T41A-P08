SET LOCAL enable_hashjoin = off;
SET LOCAL enable_mergejoin = off;


--SET enable_hashjoin = off;
--SET enable_mergejoin = off;


SELECT c.name, o.order_date
FROM customers c
CROSS JOIN LATERAL (
    SELECT order_date 
    FROM orders 
    WHERE customer_id = c.id
    LIMIT 1000
) o;


SELECT o.id, p.name, oi.quantity
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, quantity
    FROM order_items 
    WHERE order_id = o.id
    LIMIT 1000
) oi
CROSS JOIN LATERAL (
    SELECT name
    FROM products 
    WHERE id = oi.product_id
    LIMIT 1
) p;

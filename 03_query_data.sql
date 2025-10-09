
SET enable_hashjoin = off;

SELECT
    name,
    orders.id,
    order_date
FROM
    customers
JOIN
    orders ON customers.id = orders.customer_id;


SELECT
    order_id, 
    name,
    quantity
FROM
    order_items
JOIN
    products ON order_items.product_id = products.id
ORDER BY
    order_id;

SELECT
    customers.name, 
    SUM(price * quantity) 
FROM
    customers
JOIN
    orders ON customers.id = orders.customer_id
JOIN
    order_items ON orders.id = order_items.order_id
JOIN
    products ON order_items.product_id = products.id
GROUP BY
    customers.name 
ORDER BY
    SUM(price * quantity) DESC;

SET enable_hashjoin = on;

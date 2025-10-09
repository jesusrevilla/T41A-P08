SELECT
    c.name AS customer_name,
    o.id AS order_id,
    o.order_date
FROM
    customers c
JOIN
    orders o ON c.id = o.customer_id
ORDER BY
    c.name, o.order_date;

SELECT
    o.id AS order_id,
    p.name AS product_name,
    p.price AS unit_price,
    oi.quantity
FROM
    orders o
JOIN
    order_items oi ON o.id = oi.order_id
JOIN
    products p ON oi.product_id = p.id
ORDER BY
    o.id, p.name;

SELECT
    c.name AS customer_name,
    SUM(p.price * oi.quantity) AS total_spent
FROM
    customers c
JOIN
    orders o ON c.id = o.customer_id
JOIN
    order_items oi ON o.id = oi.order_id
JOIN
    products p ON oi.product_id = p.id
GROUP BY
    c.name
ORDER BY
    total_spent DESC;

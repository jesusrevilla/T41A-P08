SELECT
    c.name AS nombre_cliente,
    c.email,
    o.id AS id_orden,
    o.order_date AS fecha_orden
FROM
    customers c
INNER JOIN
    orders o ON c.id = o.customer_id
ORDER BY
    c.name;
    
SELECT
    o.id AS id_orden,
    p.name AS nombre_producto,
    oi.quantity AS cantidad,
    p.price AS precio_unitario
FROM
    orders o
INNER JOIN
    order_items oi ON o.id = oi.order_id
INNER JOIN
    products p ON oi.product_id = p.id
ORDER BY
    o.id;
    
SELECT
    c.name AS nombre_cliente,
    SUM(oi.quantity * p.price) AS total_gastado
FROM
    customers c
INNER JOIN
    orders o ON c.id = o.customer_id
INNER JOIN
    order_items oi ON o.id = oi.order_id
INNER JOIN
    products p ON oi.product_id = p.id
GROUP BY
    c.id, c.name
ORDER BY
    total_gastado DESC;

-- Clientes y sus ordenes
SELECT
    c.name AS nombre_cliente,
    o.id AS id_orden,
    o.order_date AS fecha_orden
FROM
    customers c
JOIN
    orders o ON c.id = o.customer_id;

-- Órdenes y sus productos

SELECT
    oi.order_id AS id_orden,
    p.name AS nombre_producto
FROM
    order_items oi
JOIN
    products p ON oi.product_id = p.id;
    
-- Total gastado por cliente

SELECT
    c.name AS nombre_cliente,
    SUM(oi.quantity * p.price) AS total_gastado
FROM
    customers c
JOIN
    orders o ON c.id = o.customer_id
JOIN
    order_items oi ON o.id = oi.order_id
JOIN
    products p ON oi.product_id = p.id
GROUP BY
    c.name;

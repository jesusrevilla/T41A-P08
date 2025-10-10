
-- 3. Consultas

-- Clientes y sus órdenes
SELECT
    c.name AS "Nombre del Cliente",
    o.id AS "ID de Orden",
    o.order_date AS "Fecha de la Orden"
FROM
    customers c
JOIN
    orders o ON c.id = o.customer_id
ORDER BY
    "Nombre del Cliente", "Fecha de la Orden";



-- Órdenes y sus productos
SELECT
    o.id AS "ID de Orden",
    o.order_date AS "Fecha de la Orden",
    p.name AS "Nombre del Producto",
    oi.quantity AS "Cantidad"
FROM
    orders o
JOIN
    order_items oi ON o.id = oi.order_id
JOIN
    products p ON oi.product_id = p.id
ORDER BY
    "ID de Orden", "Nombre del Producto";



-- Total gastado por cliente
SELECT
    c.name AS "Nombre del Cliente",
    SUM(oi.quantity * p.price) AS "Total Gastado" -- Cantidad * Precio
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
    "Total Gastado" DESC;


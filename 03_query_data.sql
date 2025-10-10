
-- 3. Consultas

-- Clientes y sus órdenes
SELECT
    c.name AS "Nombre del Cliente",
    o.id AS "ID de Orden",
    o.order_date AS "Fecha de la Orden",
    c.city AS "Ciudad"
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
    oi.quantity AS "Cantidad Comprada",
    p.price AS "Precio Unitario"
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
    SUM(p.price * oi.quantity) AS "Total Gastado" -- (Precio * Cantidad) para cada ítem, luego SUMA
FROM
    customers c
JOIN
    orders o ON c.id = o.customer_id
JOIN
    order_items oi ON o.id = oi.order_id
JOIN
    products p ON oi.product_id = p.id
GROUP BY
    c.name -- Agrupa los resultados por cliente
ORDER BY
    "Total Gastado" DESC;


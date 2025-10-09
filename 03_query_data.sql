-- Clientes y sus órdenes
SELECT
    c.id AS cliente_id,
    c.name AS nombre_cliente,
    o.id AS orden_id,
    o.order_date AS fecha_orden
FROM customers c
JOIN orders o ON c.id = o.customer_id;


-- Órdenes y sus productos
SELECT
    o.id AS orden_id,
    p.name AS producto,
    oi.quantity AS cantidad,
    p.price AS precio_unitario
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;



-- Total gastado por cliente
SELECT
    c.id AS cliente_id,
    c.name AS nombre_cliente,
    SUM(oi.quantity * p.price) AS total_gastado
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY  c.id, c.name;

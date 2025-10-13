-- Clientes y sus órdenes
-- (El test hace su propio EXPLAIN ANALYZE, aquí dejamos la consulta limpia).
SELECT
  c.name,
  o.order_date
FROM customers c
JOIN orders    o ON o.customer_id = c.id
ORDER BY c.name, o.order_date;

-- Órdenes y sus productos
SELECT
  o.id          AS order_id,
  p.name        AS product_name,
  oi.quantity
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
JOIN products p     ON p.id = oi.product_id
ORDER BY o.id, p.name;

-- Total gastado por cliente
SELECT
  c.name,
  SUM(p.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o       ON o.customer_id = c.id
JOIN order_items oi ON oi.order_id = o.id
JOIN products p     ON p.id = oi.product_id
GROUP BY c.name
ORDER BY total_spent DESC, c.name;


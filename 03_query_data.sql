-- Clientes y sus ordenes
SELECT name, id_orders, order_date FROM customers JOIN orders ON customers.id_customers = orders.customer_id;

-- Órdenes y sus productos
SELECT id_order_items, name FROM order_items JOIN products ON order_items.product_id = products.id_products;
    
-- Total gastado por cliente
SELECT name, SUM(quantity * price) FROM customers JOIN orders ON customers.id_customers = orders.customer_id JOIN
    order_items ON orders.id_orders = order_items.order_id JOIN products ON order_items.product_id = product.id_product GROUP BY customers.name;

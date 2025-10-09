INSERT INTO customers (name, email, city, signup_date) VALUES
('Ana Gómez', 'ana@example.com', 'Madrid', '2023-01-15'),
('Luis Pérez', 'luis@example.com', 'Barcelona', '2023-03-22'),
('Marta Ruiz', 'marta@example.com', 'Valencia', '2023-06-10'),
('Carlos López', 'carlos@example.com', 'Madrid', '2023-07-05');


INSERT INTO products (name, price) VALUES
('Laptop', 999.99),
('Mouse', 25.50),
('Teclado', 45.00),
('Monitor', 150.00);


INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-07-10'),
(2, '2023-08-12'),
(1, '2023-08-15'),
(3, '2023-09-01');


INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  -- Ana compra 1 Laptop
(1, 2, 2),  -- Ana compra 2 Mouse
(2, 3, 1),  -- Luis compra 1 Teclado
(3, 4, 1),  -- Ana compra 1 Monitor
(3, 2, 1),  -- Ana compra 1 Mouse
(4, 1, 1);  -- Marta compra 1 Laptop


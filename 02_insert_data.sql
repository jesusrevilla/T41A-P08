-- Customers (4 registros)
INSERT INTO customers (name, email, city, signup_date) VALUES
('Emily', 'Emily@gmail.com', 'Saltillo', '2025-10-15'),
('Yazmin', 'Yazmin@gmail.com', 'Guadalajara', '2025-10-20'),
('Carlitos', 'Carlitos@gmail.com', 'CDMX', '2025-10-25'),
('Ana', 'Ana@gmail.com', 'San Luis Potosí', '2025-10-01');

-- Products (4 registros)
INSERT INTO products (name, price) VALUES
('Laptop', 18000.50),
('Mouse', 250.10),
('Teclado', 800.00),
('Monitor', 4200.99);

-- Orders (4 registros)
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-10-25'),
(2, '2025-10-26'),
(3, '2025-10-27'),
(1, '2025-10-02');

-- Order Items (6 registros)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 4, 1),
(4, 2, 1),
(4, 3, 1);

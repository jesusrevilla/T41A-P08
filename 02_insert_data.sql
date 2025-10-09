
-- customers (4 registros)
INSERT INTO customers (name, email, city, signup_date) VALUES
('Ana Pérez', 'ana@example.com', 'Madrid', '2023-01-15'),
('Luis Gómez', 'luis@example.com', 'Barcelona', '2023-02-20'),
('Marta Ruiz', 'marta@example.com', 'Valencia', '2023-03-10'),
('Carlos Díaz', 'carlos@example.com', 'Sevilla', '2023-04-05');

-- products (4 registros)
INSERT INTO products (name, price) VALUES
('Camiseta', 15.99),
('Pantalones', 35.50),
('Zapatos', 50.00),
('Sombrero', 20.75);

-- orders (4 registros)
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-03'),
(3, '2023-05-04'),
(4, '2023-05-05');

-- order_items (6 registros)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 3, 1),
(2, 2, 1),
(3, 4, 3),
(4, 1, 1),
(4, 2, 2);


-- Insertar 4 registros en customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Angel Saucedo', 'angel.saucedo@upslp.edu.com', 'SLP', '2025-10-08'),
('Luis Gómez', 'luis.gomez@upslp.com', 'SLP', '2024-02-20'),
('Marta Ruiz', 'marta.ruiz@prueba.com', 'Mexicali', '2023-03-10'),
('Jorge López', 'jorge.lopez@upslp.com', 'Rio Verde', '2023-04-05');

-- Insertar 4 registros en products
INSERT INTO products (name, price) VALUES
('Camiseta', 15.99),
('Pantalones', 39.50),
('Zapatos', 59.99),
('Tenis', 79.99);

-- Insertar 4 registros en orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-03'),
(3, '2023-05-04'),
(1, '2023-05-10');

-- Insertar 6 registros en order_items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),  -- Pedido 1: 2 camisetas
(1, 3, 1),  -- Pedido 1: 1 par de zapatos
(2, 2, 1),  -- Pedido 2: 1 pantalón
(3, 4, 1),  -- Pedido 3: 1 chaqueta
(4, 1, 1),  -- Pedido 4: 1 camiseta
(4, 2, 2);  -- Pedido 4: 2 pantalones

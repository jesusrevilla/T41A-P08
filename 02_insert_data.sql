-- Insertar 4 registros en customers
INSERT INTO customers (name, email, city, signup_date) VALUES

('Pablo Moeno', 'ppmoeno@outlook.com', 'San Luis Potosi', '2025-02-16'),
('Sofia Lopez', 'soflpz@outlook.com', 'CDMX', '2025-08-01'),
('Marcia Alvaez ', 'mace@outlook.com', 'San Luis Potosi', '2024-10-30'),
('Luis Gracia', 'luisgar@outlook.com', 'San Luis Potosi', '2024-11-08');

-- Insertar 4 registros en products
INSERT INTO products (name, price) VALUES
('producto a', 525.50),
('producto b', 980.00),
('producto c', 200.50),
('producto d', 124.00);

-- Insertar 4 registros en orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-10-01'),
(2, '2025-10-03'),
(3, '2025-10-05'),
(4, '2025-10-07');
-- Insertar 6 registros en order_items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),  -- Pedido 1: 2 camisetas
(1, 3, 1),  -- Pedido 1: 1 par de zapatos
(2, 2, 1),  -- Pedido 2: 1 pantalón
(3, 4, 1),  -- Pedido 3: 1 chaqueta
(4, 1, 1),  -- Pedido 4: 1 camiseta
(4, 2, 2);  -- Pedido 4: 2 pantalones

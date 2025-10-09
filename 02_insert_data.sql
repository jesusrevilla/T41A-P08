-- Insertar 4 registros en customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Pablo Moeno', 'ppmoeno@outlook.com', 'San Luis Potosi', '2025-02-16'),
('Sofia Lopez', 'soflpz@outlook.com', 'CDMX', '2025-08-01'),
('Marcia Alvaez ', 'mace@outlook.com', 'San Luis Potosi', '2024-10-30'),
('Luis Gracia', 'luisgar@outlook.com', 'MTY', '2024-11-08');
-- Insertar 4 registros en products
INSERT INTO products (name, price) VALUES
('producto a', 525.50),
('producto b', 980.00),
('producto c', 200.50),
('producto d', 124.00);

-- Insertar 4 registros en orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-03'),
(1, '2023-05-15'),
(3, '2023-06-01');

-- Insertar 6 registros en order_items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 4, 2),
(3, 3, 1),
(3, 2, 1),
(4, 1, 1);

ANALYZE customers;
ANALYZE products;
ANALYZE orders;
ANALYZE order_items;

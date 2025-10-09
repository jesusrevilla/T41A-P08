-- 2. Insertar la siguiente cantidad de registros por tabla
INSERT INTO customers (name, email, city, signup_date) VALUES
('Pablo Moeno', 'ppmoeno@outlook.com', 'San Luis Potosi', '2025-02-16'),
('Sofia Lopez', 'soflpz@outlook.com', 'CDMX', '2025-08-01'),
('Marcia Alvaez ', 'mace@outlook.com', 'San Luis Potosi', '2024-10-30'),
('Luis Gracia', 'luisgar@outlook.com', 'San Luis Potosi', '2024-11-08');

INSERT INTO products (name, price) VALUES
('producto a', 525.50),
('producto b', 980.00),
('producto c', 200.50),
('producto d', 124.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-10-01'),
(2, '2025-10-03'),
(3, '2025-10-05'),
(4, '2025-10-07');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),  -- producto a en orden 1
(1, 3, 1),  -- producto c en orden 1
(2, 2, 1),  -- producto b en orden 2
(3, 4, 4),  -- producto d en orden 3
(4, 1, 1),  -- producto a en orden 4
(4, 2, 2);  -- producto b en orden 4

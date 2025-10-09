-- Insertar 4 registros en customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Pablo Moeno', 'ppmoeno@outlook.com', 'San Luis Potosi', '2025-02-16'),
('Sofia Lopez', 'soflpz@outlook.com', 'CDMX', '2025-08-01'),
('Marcia Alvaez ', 'mace@outlook.com', 'San Luis Potosi', '2024-10-30'),
('Luis Gracia', 'luisgar@outlook.com', 'San Luis Potosi', '2024-11-08');
-- Insertar 4 registros en products
INSERT INTO products (name, price) VALUES
('Producto a', 15.99),
('Producto b', 39.50),
('Producto C', 59.99),
('Producto D', 79.99);

-- Insertar 4 registros en orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-04-03'),
(3, '2023-03-04'),
(1, '2023-02-10');

-- Insertar 6 registros en order_items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2), 
(1, 3, 1),  
(2, 2, 1), 
(3, 4, 1),
(4, 1, 1), 
(4, 2, 2);  

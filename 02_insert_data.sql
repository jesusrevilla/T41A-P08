INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice Johnson',   'alice@example.com',     'New York',   '2023-01-10'),
('Bob Martin',      'bob.martin@example.com','Los Angeles','2023-02-20'),
('Carla Gomez',     'carla.gomez@mail.com', 'Miami',      '2023-03-05'),
('David Lopez',     'david.lopez@mail.com', 'Austin',     '2023-04-15');

-- PRODUCTS (4)
INSERT INTO products (name, price) VALUES
('Widget A',    10.50),
('Widget B',    25.00),
('Gadget Pro',  199.99),
('Accessory X', 5.75);

-- ORDERS (4)
-- cada orden referencia a un cliente existente
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),  -- Alice
(2, '2023-05-03'),  -- Bob
(1, '2023-05-10'),  -- Alice (segunda orden)
(3, '2023-05-15');  -- Carla

-- ORDER_ITEMS (6)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),  -- Alice: 2 x Widget A
(1, 4, 1),  -- Alice: 1 x Accessory X
(2, 2, 1),  -- Bob: 1 x Widget B
(3, 3, 1),  -- Alice: 1 x Gadget Pro (segunda orden)
(4, 1, 3),  -- Carla: 3 x Widget A
(4, 4, 2);  -- Carla: 2 x Accessory X

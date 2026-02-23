INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice Johnson', 'alice@example.com', 'New York', '2023-10-01'), -- ID 1 (Usado en FK/UNIQUE tests)
('Bob Smith', 'bob@example.com', 'Chicago', '2023-10-15'),      -- ID 2
('Charlie Brown', 'charlie@example.com', 'New York', '2023-11-05'),
('Diana Prince', 'diana@example.com', 'Miami', '2023-12-01');

INSERT INTO products (name, price) VALUES
('Laptop Pro', 1200.00),    -- ID 1 (Usado en FK tests)
('Mouse Pad XL', 15.50),    -- ID 2
('Webcam HD', 75.99),       -- ID 3
('USB-C Cable', 10.00);     -- ID 4

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-01-10'), -- Orden ID 1 de Alice (Usada en FK tests)
(2, '2024-01-15'), -- Orden ID 2 de Bob
(1, '2024-02-01'), -- Orden ID 3 de Alice
(3, '2024-02-15'); -- Orden ID 4 de Charlie

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  -- Alice: 1 Laptop
(1, 2, 2),  -- Alice: 2 Mouse Pads
(2, 3, 1),  -- Bob: 1 Webcam
(3, 1, 1),  -- Alice: 1 Laptop (segunda orden)
(4, 4, 3),  -- Charlie: 3 cables
(4, 3, 1);  -- Charlie: 1 Webcam


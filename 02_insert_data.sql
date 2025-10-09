
-- customers (4 registros)
INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice', 'alice@example.com', 'New York', '2023-01-01'),
('Bob', 'bob@example.com', 'Los Angeles', '2023-02-15'),
('Carol', 'carol@example.com', 'Chicago', '2023-03-20'),
('Dave', 'dave@example.com', 'Houston', '2023-04-10');

-- products (4 registros)
INSERT INTO products (name, price) VALUES
('Product A', 10.50),
('Product B', 20.00),
('Product C', 15.75),
('Product D', 5.25);

-- orders (4 registros)
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-02'),
(3, '2023-05-03'),
(1, '2023-05-04');

-- order_items (6 registros)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),  -- Alice's first order: 2x Product A
(1, 3, 1),  -- Alice's first order: 1x Product C
(2, 2, 4),  -- Bob's order: 4x Product B
(3, 4, 3),  -- Carol's order: 3x Product D
(4, 1, 1),  -- Alice's second order: 1x Product A
(4, 2, 2);  -- Alice's second order: 2x Product B

(1, 4, 2), -- Alice buys 2 Headphones
(2, 2, 1), -- Alice buys 1 Phone
(3, 3, 2), -- Bob buys 2 Tablets
(4, 2, 1), -- Carol buys 1 Phone
(4, 4, 1); -- Carol buys 1 Headphones

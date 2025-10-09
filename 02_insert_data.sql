
-- 4 registros en la tabla customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice', 'alice@example.com', 'New York', '2023-01-10'),
('Bob', 'bob@example.com', 'Los Angeles', '2023-02-15'),
('Carol', 'carol@example.com', 'Chicago', '2023-03-20'),
('Dave', 'dave@example.com', 'Houston', '2023-04-25');

-- 4 registros en la tabla products
INSERT INTO products (name, price) VALUES
('Laptop', 1200.00),
('Phone', 800.00),
('Tablet', 600.00),
('Headphones', 150.00);

-- 4 registros en la tabla orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(1, '2023-06-01'),
(2, '2023-06-15'),
(3, '2023-07-10');

-- 6 registros en la tabla order_items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), -- Alice buys 1 Laptop
(1, 4, 2), -- Alice buys 2 Headphones
(2, 2, 1), -- Alice buys 1 Phone
(3, 3, 2), -- Bob buys 2 Tablets
(4, 2, 1), -- Carol buys 1 Phone
(4, 4, 1); -- Carol buys 1 Headphones

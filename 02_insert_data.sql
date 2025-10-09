-- Customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice', 'alice@example.com', 'New York', '2023-01-01'),
('Bob', 'bob@example.com', 'Chicago', '2023-02-15'),
('Carol', 'carol@example.com', 'Los Angeles', '2023-03-10'),
('Dave', 'dave@example.com', 'Houston', '2023-04-05');

-- Products
INSERT INTO products (name, price) VALUES
('Laptop', 1200.00),
('Phone', 800.00),
('Tablet', 500.00),
('Headphones', 150.00);

-- Orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-03'),
(3, '2023-05-05'),
(1, '2023-05-07');

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  -- Alice buys 1 Laptop
(1, 4, 2),  -- Alice buys 2 Headphones
(2, 2, 1),  -- Bob buys 1 Phone
(3, 3, 2),  -- Carol buys 2 Tablets
(4, 2, 1),  -- Alice buys 1 Phone
(4, 3, 1);  -- Alice buys 1 Tablet

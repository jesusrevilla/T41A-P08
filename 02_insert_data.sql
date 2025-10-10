
INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice Johnson', 'alice@example.com', 'New York', '2023-01-15'),
('Bob Smith', 'bob@example.com', 'Los Angeles', '2023-02-20'),
('Carol Davis', 'carol@example.com', 'Chicago', '2023-03-10');

INSERT INTO products (name, price) VALUES
('Laptop', 999.99),
('Mouse', 19.99),
('Keyboard', 49.99);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-04-01'),
(1, '2023-05-15'),
(2, '2023-04-10'),
(3, '2023-05-20');
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 1, 1),
(4, 2, 3);

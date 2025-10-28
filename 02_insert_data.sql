INSERT INTO customers (name, email, city, signup_date) VALUES
('Fernando', 'ferni@example.com', 'Mexico', '2025-01-10'),
('Daniela', 'dany@example.com', 'EEUU', '2025-02-15'),
('Alberto', 'art@example.com', 'Chicago', '2025-03-20'),
('Paulina', 'pal@example.com', 'SLP', '2025-04-25');

INSERT INTO products (name, price) VALUES
('Laptop', 1200.50),
('Smartphone', 800.00),
('Tablet', 450.75),
('Headphones', 150.25);

-- Orders (4 registros)
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-10'),
(3, '2023-06-15'),
(4, '2023-07-20');

-- Order Items (6 registros)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 4, 2),
(2, 2, 1),
(3, 3, 3),
(4, 1, 1),
(4, 2, 1);

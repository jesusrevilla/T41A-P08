
-- 2. Insertar registros

INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice', 'alice@example.com', 'New York', '2023-01-10'),
('Bob', 'bob@example.com', 'Los Angeles', '2023-02-15'),
('Carol', 'carol@example.com', 'Chicago', '2023-03-20'),
('Dave', 'dave@example.com', 'Houston', '2023-04-25');

INSERT INTO products (name, price) VALUES
('Laptop', 1200.00),
('Smartphone', 800.00),
('Tablet', 400.00),
('Headphones', 150.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-03'),
(3, '2023-05-05'),
(4, '2023-05-07');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 4, 2),
(2, 2, 1),
(3, 3, 3),
(4, 1, 1),
(4, 2, 1);

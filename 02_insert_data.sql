INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice Johnson', 'alice@example.com', 'New York', '2023-01-15'),
('Bob Smith', 'bob@example.com', 'Chicago', '2023-02-20'),
('Charlie Brown', 'charlie@example.com', 'Los Angeles', '2023-03-10'),
('Diana Prince', 'diana@example.com', 'Miami', '2023-04-05');
INSERT INTO products (name, price) VALUES
('Laptop', 1200.00),
('Mouse', 25.50),
('Keyboard', 75.00),
('Monitor', 300.00);
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-03'),
(3, '2023-05-05'),
(4, '2023-05-10');
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  -- Alice compra una laptop
(1, 2, 2),  -- Alice compra 2 mouse
(2, 3, 1),  -- Bob compra un teclado
(3, 4, 2),  -- Charlie compra 2 monitores
(4, 1, 1),  -- Diana compra una laptop
(4, 3, 1);  -- Diana compra un teclado


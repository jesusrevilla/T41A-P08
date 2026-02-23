INSERT INTO customers (name, email, city, signup_date) VALUES
('Edgar', 'edgar@email.com', 'singapur', '2021-01-01'),
('Alberto', 'alberto@email.com', 'budapest', '2022-02-02'),
('David', 'david@email.com', 'monrovia', '2023-03-03'),
('Cruz', 'cruz@email.com', 'andorra', '2024-04-04');

INSERT INTO products (name, price) VALUES
('limon', 12),
('Chile', 15),
('Dulce', 0.75),
('Gomitas', 3);

-- Insertar 4 registros en orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2021-01-01'),
(2, '2022-02-02'),
(3, '2023-03-03'),
(1, '2024-04-04');

-- Insertar 6 registros en order_items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(2, 2, 2),
(2, 4, 3),
(3, 3, 4),
(3, 2, 5),
(3, 1, 6);

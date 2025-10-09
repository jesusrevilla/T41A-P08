-- 4 clientes
INSERT INTO customers (name, email, city, signup_date) VALUES
('Fernando', 'ferni@example.com', 'Mexico', '2025-01-10'),
('Daniela', 'dany@example.com', 'EEUU', '2025-02-15'),
('Alberto', 'art@example.com', 'Chicago', '2025-03-20'),
('Paulina', 'pal@example.com', 'Houston', '2025-04-25');

-- 4 productos
INSERT INTO products (name, price) VALUES
('Laptop', 1200.50),
('Audifonos', 199.99),
('Teclado', 89.99),
('Raton', 49.99);

-- 4 órdenes
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-05-01'),
(2, '2025-05-03'),
(3, '2025-05-05'),
(4, '2025-05-07');

-- 6 items de orden
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 4, 3),
(4, 1, 1),
(4, 2, 1);

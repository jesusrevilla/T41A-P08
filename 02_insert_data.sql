INSERT INTO customers (name, email, city, signup_date) VALUES
('Ángel Castillo', 'angel.castillo@upslp.edu.mx', 'SLP', '2024-05-10'),
('Yazmín Guerrero', 'yazmin.guerrero@upslp.edu.mx', 'SLP', '2024-05-12'),
('Rafael Sánchez', 'yazmin.guerrero@upslp.edu.mx', 'SLP', '2024-05-15'),
('Cruz Ángel', 'cruz.angel@upslp.edu.mx', 'Tokio', '2024-05-18');

INSERT INTO products (name, price) VALUES
('Laptop', 15999.99),
('Mouse', 499.50),
('Teclado', 899.00),
('Audífonos', 1299.99);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-05-11'),
(2, '2024-05-13'),
(3, '2024-05-16'),
(4, '2024-05-20');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(2, 4, 2),
(3, 2, 3),
(4, 1, 1);


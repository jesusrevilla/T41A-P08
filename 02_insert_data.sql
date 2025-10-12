INSERT INTO customers (name, email, city, signup_date) VALUES
('Juan Pérez', 'correo1@gmail.com', 'Ciudad de México', '2023-01-15'),
('Ana García', 'correo2@gmail.com', 'Guadalajara', '2023-02-20'),
('Luis Martínez', 'correo3@gmail.com', 'Monterrey', '2023-03-10'),
('Sofía Fernandez', 'alice@example.com', 'Puebla', '2023-04-05');

INSERT INTO products (name, price) VALUES
('Laptop', 25000.50),
('Mouse', 750.00),
('Teclado', 1800.75),
('Monitor', 8500.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-05-10'),
(2, '2024-05-12'),
(1, '2024-06-15'),
(3, '2024-06-20');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), 
(1, 2, 1), 
(2, 4, 2), 
(3, 3, 1),
(4, 1, 1), 
(4, 2, 2);

ANALYZE;
ALTER DATABASE test_db SET random_page_cost = 1.1;
ALTER DATABASE test_db SET seq_page_cost = 100;
ALTER DATABASE test_db SET enable_mergejoin = off;

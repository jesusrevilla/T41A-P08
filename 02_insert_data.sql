INSERT INTO customers (name, email, city, signup_date) VALUES
('Cliente0', 'alice@example.com', 'Ciudad1', '2023-01-10'),
('Cliente1', 'cliente1@ejemplo.com', 'Ciudad1', '2025-01-10'),
('Cliente2', 'cliente2@ejemplo.com', 'Ciudad2', '2024-02-15'),
('Cliente3', 'cliente3@ejemplo.com', 'Ciudad3', '2023-03-20'),
('Cliente4', 'cliente4@ejemplo.com', 'Ciudad4', '2022-04-25');

INSERT INTO products (name, price) VALUES
('Producto1', 100.50),
('Producto2', 200.75),
('Producto3', 150.00),
('Producto4', 300.25);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-05-01'),
(2, '2024-05-02'),
(3, '2023-05-03'),
(4, '2022-05-04');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2), 
(1, 2, 1),   
(2, 3, 3),  
(3, 4, 1),   
(3, 1, 2),   
(4, 2, 1);   

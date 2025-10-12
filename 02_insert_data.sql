INSERT INTO customers (name, email, city, signup_date) VALUES 
('AAA', 'correo122@gmail.com', 'San Luis Potosí', '2024-08-14'),
('BBB', 'correo23@gmail.com', 'San Luis Potosí', '2025-06-07'),
('CCC', 'correo13@gmail.com', 'San Luis Potosí', '2022-04-22'),
('DDD', 'correo24@gmail.com', 'San Luis Potosí', '2024-03-17');

INSERT INTO products (name, price) VALUES
('Monitor', 2699.00),
('PC', 14699.00),
('Teclado', 1249.35),
('Mouse', 699.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-05-11'),
(2, '2024-05-13'),
(3, '2024-05-16'),
(4, '2024-05-20');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), 
(1, 2, 1), 
(2, 4, 2), 
(3, 3, 1),
(4, 1, 1), 
(4, 2, 2);

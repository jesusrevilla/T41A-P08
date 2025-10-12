INSERT INTO customers (name, email, city, signup_date) VALUES 
('AAA', 'correo1@gmail.com', 'San Luis Potosí', '2024-08-14'),
('BBB', 'correo2@gmail.com', 'San Luis Potosí', '2025-06-07'),
('CCC', 'correo3@gmail.com', 'San Luis Potosí', '2022-04-22'),
('DDD', 'correo4@gmail.com', 'San Luis Potosí', '2024-03-17');

INSERT INTO products (name, price) VALUES
('Monitor', 2699.00),
('PC', 14699.00),
('Teclado', 1249.35),
('Mouse', 699.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, NOW()),
(2, NOW()),
(1, NOW()),
(3, NOW());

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

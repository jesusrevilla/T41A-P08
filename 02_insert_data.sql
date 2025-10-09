-- Insertar 4 customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice', 'alice@example.com', 'Wonderland', '2023-01-01'),
('Bob', 'bob@example.com', 'Builderland', '2023-02-01'),
('Charlie', 'charlie@example.com', 'Chocolate Factory', '2023-03-01'),
('Diana', 'diana@example.com', 'Themyscira', '2023-04-01');

-- Insertar 4 products
INSERT INTO products (name, price) VALUES
('Hammer', 15.50),
('Chocolate Bar', 3.25),
('Lasso', 100.00),
('Wrench', 22.75);

-- Insertar 4 orders (cada uno con un customer_id válido)
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-02'),
(3, '2023-05-03'),
(4, '2023-05-04');

-- Insertar 6 order_items (referenciando orders y products existentes)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),  
(1, 2, 5),  
(2, 4, 1),  
(3, 2, 10),
(3, 3, 1),
(4, 1, 3);



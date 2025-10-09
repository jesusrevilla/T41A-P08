-- Insertar Customers
SET enable_hashjoin = OFF;
SET enable_mergejoin = OFF;

INSERT INTO customers (name, email, city, signup_date) VALUES
('Sofia Torres', 'sofia.torres@example.com', 'San Luis', '2024-02-20'),
('Jose Pineda', 'jose.pineda@example.com', 'CDMX', '2021-12-20'),
('Estrella Aguilar', 'estrella.aguilar@example.com', 'Hidalgo', '2025-05-03'),
('Italia Tovar', 'italia.tovar@example.com', 'Puebla', '2023-10-10');


-- Insertar Products

INSERT INTO products (name, price) VALUES
('Iphone 15"', 18999.99),
('Control Inalámbrico', 499.50),
('Mouse Gamer', 1299.00),
('Disco SSD"', 4599.99);


-- Insertar Orders

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2022-02-02'),
(2, '2023-03-03'),
(3, '2024-04-04'),
(1, '2025-05-05');


-- Insertar Order Items

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),   
(1, 2, 1),  
(2, 3, 2),   
(3, 4, 1),   
(4, 2, 2),   
(4, 3, 1);   


INSERT INTO customers (name, email, city, signup_date) VALUES
('Erik Dlr', 'erik@upslp.com', 'CDMX', '2024-01-15'),
('Bruno Díaz', 'bruno@upslp.com', 'GDL', '2024-02-20'),
('Carla Torres', 'carla@upslp.com', 'MTY', '2024-03-10'),
('David Soto', 'david@upslp.com', 'SLP', '2024-04-05');

INSERT INTO products (name, price) VALUES
('Laptop', 25000.50),
('Teclado', 800.00),
('Monitor', 4500.75),
('Mouse', 350.00);


INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-08-10'), 
(2, '2025-09-15'), 
(1, '2025-09-20'),
(3, '2025-10-01');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 4, 1), 
(2, 2, 2),
(3, 3, 1), 
(4, 2, 1),
(4, 4, 1);

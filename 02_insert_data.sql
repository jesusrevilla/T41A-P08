INSERT INTO customers (name, email, city, signup_date) VALUES
('Uriel', 'urielexample.com', 'México', '2025-01-10'),
('Victor', 'victor@example.com', 'SLP', '2025-02-15'),
('Cristo', 'cristo@example.com', 'CD Valles', '2025-03-20'),
('Erika', 'erika@example.com', 'EU', '2025-04-25');
INSERT INTO products (name, price) VALUES
('Laptop', 5000.00),
('Celular', 6000.00),
('Smartwatch',1000.00),
('Monitor', 500.99);
INSERT INTO orders (customer_id, order_date) VALUES
(1,'2025-09-10'),
(2,'2025-09-15'),
(3,'2025-10-8'),
(4,'2025-10-9');
INSERT INTO order_items (order_id, product_id,quantity) VALUES
(1,2,4),
(2,1,2),
(3,3,4),
(4,4,2),
(2,3,2),
(4,2,4);

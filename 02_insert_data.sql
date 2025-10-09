INSERT INTO customers (name, email, city, signup_date)
VALUES 
('Juan', 'juan@example.com', 'San Luis', '2025-07-19'),
('Pablo', 'pablo@example.com', 'Guanajuato', '2023-06-20'),
('Marin', 'marin@example.com', 'Sinaloa', '2023-01-04');

-- Products
INSERT INTO products (name, price)
VALUES 
('Laptop', 1200.00),
('Telefono', 800.00),
('Audifonos', 150.00);

-- Orders
INSERT INTO orders (customer_id, order_date)
VALUES 
(1, '2025-07-19'),
(2, '2023-06-20'),
(3, '2023-01-04');

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity)
VALUES 
(1, 1, 1), 
(2, 2, 2), 
(3, 3, 3); 

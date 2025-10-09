INSERT INTO customers (name, email, city, signup_date) VALUES
('Ana López', 'ana.lopez@example.com', 'Monterrey', '2023-01-15'),
('Carlos Ruiz', 'carlos.ruiz@example.com', 'Guadalajara', '2023-02-10'),
('María Torres', 'maria.torres@example.com', 'CDMX', '2023-03-05'),
('Luis Fernández', 'luis.fernandez@example.com', 'Puebla', '2023-04-20');

INSERT INTO products (name, price) VALUES
('Laptop', 15000.00),
('Smartphone', 8500.50),
('Audífonos', 1200.99),
('Monitor', 3200.75);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-03'),
(3, '2023-05-05'),
(4, '2023-05-07');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  
(1, 3, 2),  
(2, 2, 1),  
(3, 4, 1),  
(3, 3, 1),  
(4, 2, 2); 

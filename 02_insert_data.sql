INSERT INTO customers (name, email, city, signup_date) VALUES
('Ana Gómez', 'ana.gomez@mail.com', 'Madrid', '2025-08-19'),
('Luis Pérez', 'luis.perez@mail.com', 'Barcelona', '2025-04-12'),
('Marta Ruiz', 'marta.ruiz@mail.com', 'Valencia', '2025-10-02'),
('Javier Soto', 'javier.soto@mail.com', 'Sevilla', '2025-12-04');

INSERT INTO products (name, price) VALUES
('Laptop', 1200.00),
('Smartphone', 800.00),
('Tablet', 400.00),
('Auriculares', 150.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-01-08'),
(2, '2025-03-04'),
(3, '2025-05-20'),
(4, '2025-07-30');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), 
(1, 4, 2),  
(2, 2, 1),  
(3, 3, 3),  
(3, 4, 1), 
(4, 1, 2);

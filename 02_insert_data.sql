INSERT INTO customers (name, email, city, signup_date) VALUES
('Ana Gómez', 'ana.gomez@mail.com', 'Madrid', '19-08-2025'),
('Luis Pérez', 'luis.perez@mail.com', 'Barcelona', '12-04-2025'),
('Marta Ruiz', 'marta.ruiz@mail.com', 'Valencia', '02-10-2025'),
('Javier Soto', 'javier.soto@mail.com', 'Sevilla', '04-12-2025');

INSERT INTO products (name, price) VALUES
('Laptop', 1200.00),
('Smartphone', 800.00),
('Tablet', 400.00),
('Auriculares', 150.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '08-01-2025'),
(2, '04-03-2025'),
(3, '20-05-2025'),
(4, '30-07-2025');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), 
(1, 4, 2),  
(2, 2, 1),  
(3, 3, 3),  
(3, 4, 1), 
(4, 1, 2);

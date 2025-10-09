INSERT INTO customers (name, email, city, singup_date) VALUES
('Juan Pablo', 'juapi@gmail.com', 'Venezuela', '2020-02-10 11:32:35'),
('Cristian Godin', 'Godinslp@gmail.com', 'Argentina', '2010-12-12 11:12:15'),
('Diego Ortiz', 'Orto@gmail.com', 'Peru', '2015-03-06 11:32:35'),
('Angel', 'Pelon@gmail.com', 'Lima', '2020-02-18 11:32:35');

INSERT INTO products (name, price) VALUES
('Raton volador', 800.50),
('Tecaldo mecanico', 1800.50),
('Monito curvo', 1250.00),
('LAPTOP HP', 3200.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-06-03 15:00:00'), 
(2, '2023-08-09 16:30:00'), 
(1, '2024-01-10 10:45:00'), 
(3, '2024-04-12 12:00:00'); 

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), 
(1, 4, 2), 
(2, 2, 1), 
(3, 1, 1), 
(3, 3, 1), 
(4, 4, 3); 

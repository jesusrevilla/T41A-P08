INSERT INTO customers (name, email, city, signup_date) VALUES
('Diora Acosta', 'diora@gmail.com', 'Morelia', '2023-01-15'),
('Aldara Adams', 'aldara@gmail.com', 'Toluca', '2023-02-20'),
('Harper Adkins', 'harper@gmail.com', 'Ciudad de Mexico', '2023-03-10'),
('Belen Aguilar', 'belen@gmail.com', 'San Luis Potosi', '2023-04-05');

INSERT INTO products (name, price) VALUES
('Laptop Gamer', 1200.50),
('Iphone X', 799.99),
('Auriculares', 150.75),
('Teclado Mecánico', 95.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-05-10'), 
(3, '2024-05-12'), 
(1, '2024-06-01'), 
(2, '2024-06-03'); 

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), 
(1, 4, 1), 

(2, 2, 1), 

(3, 3, 2),

(4, 1, 1), 
(4, 2, 1); 

INSERT INTO customers(name,email,city, signup_date) VALUES 
('Alice Johnson', 'alice@example.com', 'New York', '2023-01-15'),
('Bryan Yareth', 'Bryan04@gmail.com','Mexico','2025-03-20'),
('Mildred Sanchez', 'milis03@gmail.com','Mexico','2024-05-20'),
('Juan Pablo G', 'jplil@gmail.com','Mexico','2024-03-20');

INSERT INTO products(name,price) VALUES 
('Widget', 10.00);
('Carpeta', 20.45),
('libreta', 15.36),
('lapicera',25.02);

INSERT INTO orders(customer_id,order_date) VALUES 
(1, '2023-01-02');
(2, '2025-10-01'),
(3,'2025-10-10'),
(4,'2025-10-11');

INSERT INTO order_items(order_id,  product_id,quantity) VALUES 
(1, 1, 3);
(2, 2, 5),
(2, 4, 5),
(3, 3, 4),
(3, 1, 4),
(4, 4, 6);

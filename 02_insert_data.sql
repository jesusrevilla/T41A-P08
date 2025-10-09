
INSERT INTO customers (name,email,city,signup_date) values
('Bryan Gamez','bryan@gmail.com','SLP','2025-10-08'),
('Yareth Contreras','alice@example.com','SLP','2025-10-07'),
('Coral Dominguez','coral@gmail.com','SLP','2025-10-06'),
('Fernanda Camacho','fernanda@gmail.com','SLP','2025-10-05');

INSERT INTO products(name,price) values
('laptop','10500.20'),
('mouse','520.14'),
('teclado','1100.14'),
('mousepad','420.15');

INSERT INTO orders(customer_id,order_date) values
(1,'2025-10-08'),
(2,'2025-10-07'),
(3,'2025-10-06'),
(4,'2025-10-05');

INSERT INTO order_items(order_id,product_id,quantity) values
(1,1,1),
(1,2,2),
(2,3,4),
(3,1,1),
(4,4,6),
(2,1,2);

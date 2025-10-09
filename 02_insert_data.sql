INSERT INTO customers(name,email,city,signup_date) VALUES 
('Nadia','nadia@gmail.com','San Luis Potosi','2025-10-08'),
('Armida','armida@gmail.com','San Martin','2025-10-03'),
('Ulises','ulises@gmail.com','Toluca','2025-07-08'),
('Vicente','vicente@gmail.com','Ciudad de Mexico','2025-03-12');

INSERT INTO products(name,price) VALUES 
('Celular',12300.5),
('Pantalla',23000),
('Computadora',9200),
('Impresora',5300);

INSERT INTO orders(customer_id,order_date) VALUES
(1,'2025-09-18'),
(2,'2025-09-19'),
(3,'2025-09-20'),
(4,'2025-09-21');

INSERT INTO order_items(order_id,product_id,quantity) VALUES
(1,1,2),
(2,2,4),
(3,3,1),
(4,4,1),
(1,2,1),
(2,3,1);

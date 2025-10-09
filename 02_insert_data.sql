--4 registros en customers
INSERT INTO customers(name, email, city, signup_date) VALUES
('Angel castillo','angel@email.com','San Luis Potosi',NOW()),
('Rafael Saucedo','rafa@email.com','Cerritos',NOW()),
('Luis David','luisD@email.com','Wakanda',NOW()),
('Emiliano Rosales','emox@email.com','Hollywood',NOW());

--4 registros en products
INSERT INTO products(name, price) VALUES
('coca cola',12.50),('sabritas',15.00),('chocotorro',12.50),('picafresa',1.50);

--4 registros en orders
INSERT INTO orders(customer_id,order_date) VALUES
(2,NOW()),(1,NOW()),(4,NOW()),(3,NOW());

--6 registros en order_items
INSERT INTO order_items(order_id,product_id,quantity) VALUES
(1,2,2),(1,1,1),(2,3,1),(2,2,1),(3,4,5),(4,1,3);

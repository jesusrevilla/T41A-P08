INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice', 'alice@example.com', 'New York', '2023-01-01'),
('Bob', 'bob@example.com', 'Los Angeles', '2023-02-01'),
('Charlie', 'charlie@example.com', 'Chicago', '2023-03-01'),
('Diana', 'diana@example.com', 'Houston', '2023-04-01');


INSERT INTO products (name, price) VALUES
('Laptop', 1000.00),
('Phone', 500.00),
('Tablet', 300.00),
('Headphones', 150.00);


INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-02'),
(3, '2023-05-03'),
(1, '2023-05-04');


INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  
(1, 4, 2),  
(2, 2, 1),  
(3, 3, 3), 
(4, 2, 1), 
(4, 3, 1); 


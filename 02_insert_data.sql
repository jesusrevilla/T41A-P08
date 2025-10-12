INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice Johnson', 'alice@example.com', 'New York', '2023-01-10'),
('Bob Smith', 'bob@example.com', 'Los Angeles', '2023-01-15'),
('Charlie Brown', 'charlie@example.com', 'New York', '2023-02-01'),
('Diana Prince', 'diana@example.com', 'Chicago', '2023-03-20');

INSERT INTO products (name, price) VALUES
('Laptop Pro', 1200.00),
('Mouse Inalámbrico', 25.50),
('Monitor 27"', 350.75),
('Teclado Mecánico', 75.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-04-05'),
(2, '2023-04-10'),
(1, '2023-04-12'),
(4, '2023-05-01');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(2, 4, 1),
(3, 1, 1),
(4, 3, 2);

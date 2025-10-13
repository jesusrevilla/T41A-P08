INSERT INTO customers (name, email, city, signup_date) VALUES
    ('Alice Johnson', 'alice@example.com', 'New York', '2023-01-10'),
    ('Bob Smith', 'bob@example.net', 'San Luis Potosi', '2023-02-15'),
    ('Charlie Brown', 'charlie@web.org', 'New York', '2023-03-20'),
    ('Diana Prince', 'diana@amazon.com', 'Ciudad de Mexico', '2023-04-01');

INSERT INTO products (name, price) VALUES
    ('Laptop Pro', 1200.00),
    ('Mechanical Keyboard', 95.50),
    ('Wireless Mouse', 25.00),
    ('Monitor 4K', 450.99);

INSERT INTO orders (customer_id, order_date) VALUES
    (1, '2023-05-01'),
    (1, '2023-06-15'), 
    (2, '2023-07-01'), 
    (4, '2023-08-10'); 


INSERT INTO order_items (order_id, product_id, quantity) VALUES
    (1, 1, 1),
    (1, 3, 1),
    (2, 2, 1),
    (3, 1, 1),
    (3, 4, 2),
    (4, 3, 5);

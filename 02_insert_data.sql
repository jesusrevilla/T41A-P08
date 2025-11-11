INSERT INTO customers (name, email, city, signup_date) VALUES
  ('Alice',  'alice@example.com', 'Monterrey',   '2023-01-01'),
  ('Bob',    'bob@example.com',   'Guadalajara', '2023-02-10'),
  ('Carol',  'carol@example.com', 'Monterrey',   '2023-03-15'),
  ('Dave',   'dave@example.com',  'CDMX',        '2023-04-20');

INSERT INTO products (name, price) VALUES
  ('Laptop',   1500.00),
  ('Mouse',      25.50),
  ('Keyboard',   45.00),
  ('Monitor',   220.99);

INSERT INTO orders (customer_id, order_date) VALUES
  (1, '2023-05-01'), 
  (2, '2023-05-03'), 
  (1, '2023-05-06'), 
  (3, '2023-05-07');  

INSERT INTO order_items (order_id, product_id, quantity) VALUES
  (1, 1, 1),  
  (1, 2, 2);  

INSERT INTO order_items (order_id, product_id, quantity) VALUES
  (2, 3, 1); 

INSERT INTO order_items (order_id, product_id, quantity) VALUES
  (3, 2, 1), 
  (3, 4, 2);  

INSERT INTO order_items (order_id, product_id, quantity) VALUES
  (4, 1, 1);  

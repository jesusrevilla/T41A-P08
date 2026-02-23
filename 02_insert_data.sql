

INSERT INTO customers (name, email, city, signup_date) VALUES
('nombreUno', 'uno@gmail.com', 'San Luis Potosí', '2023-01-15'),
('nombreDos', 'dos@gmail.com', 'Ciudad de México', '2023-02-20'),
('nombreTres', 'tres@gmail.com', 'Guadalajara', '2023-03-05'),
('nombreCuatro', 'cuatro@gmail.com', 'Monterrey', '2023-04-10'),
('Alice', 'alice@example.com', 'TestCity', '2023-01-01');


INSERT INTO products (name, price) VALUES
('Laptop', 1200.00),
('Celular', 800.50),
('Audifonos', 150.75),
('Teclado', 99.99);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-03'),
(1, '2023-05-15'),
(3, '2023-06-01');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 4, 1),
(2, 2, 1),
(2, 3, 2),
(3, 4, 2),
(4, 1, 1);

-- Insertar 4 registros en customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice Pérez', 'alice@example.com', 'Madrid', '2023-01-15'),
('Ana López', 'ana.lopez@email.com', 'Barcelona', '2023-02-20'),
('Carlos García', 'carlos.garcia@email.com', 'Sevilla', '2023-03-05'),
('Laura Martínez', 'laura.martinez@email.com', 'Madrid', '2023-04-10');

-- Insertar 4 registros en products
INSERT INTO products (name, price) VALUES
('Laptop', 1200.50),
('Mouse', 25.00),
('Teclado', 75.75),
('Monitor', 300.00);

-- Insertar 4 registros en orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-03'),
(1, '2023-05-15'),
(3, '2023-06-01');

-- Insertar 6 registros en order_items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 4, 2),
(3, 3, 1),
(3, 2, 1),
(4, 1, 1);

ANALYZE customers;
ANALYZE products;
ANALYZE orders;
ANALYZE order_items;

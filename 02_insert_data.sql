-- Insertar 4 clientes
INSERT INTO customers (name, email, city, signup_date) VALUES
('Juan Pérez', 'juan.perez@email.com', 'Madrid', '2023-01-15'),
('María García', 'maria.garcia@email.com', 'Barcelona', '2023-02-20'),
('Carlos López', 'carlos.lopez@email.com', 'Madrid', '2023-03-10'),
('Ana Martínez', 'ana.martinez@email.com', 'Valencia', '2023-04-05');

-- Insertar 4 productos
INSERT INTO products (name, price) VALUES
('Laptop', 899.99),
('Mouse', 25.50),
('Teclado', 75.00),
('Monitor', 299.99);

-- Insertar 4 órdenes
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),  -- Juan
(2, '2023-05-02'),  -- María
(3, '2023-05-03'),  -- Carlos
(1, '2023-05-04');  -- Juan otra vez

-- Insertar 6 items de órdenes
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  -- Orden 1: 1 Laptop
(1, 2, 2),  -- Orden 1: 2 Mouse
(2, 3, 1),  -- Orden 2: 1 Teclado
(3, 4, 1),  -- Orden 3: 1 Monitor
(4, 2, 1),  -- Orden 4: 1 Mouse
(4, 3, 1);  -- Orden 4: 1 Teclado

(4, 2, 1),  -- Orden 4: 1 Mouse
(4, 3, 1);  -- Orden 4: 1 Teclado
(1, 1, 2),  -- Alice bought 2 of Product A
(1, 2, 1),  -- Alice bought 1 of Product B
(2, 2, 3);  -- Bob bought 3 of Product B

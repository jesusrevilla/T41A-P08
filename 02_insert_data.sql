-- Customers (4)
INSERT INTO customers (name, email, city, signup_date) VALUES
('Ana Pérez',   'ana@example.com',   'Monterrey',  '2025-01-10'),
('Luis Gómez',  'luis@example.com',  'Guadalajara','2025-02-05'),
('María Ruiz',  'maria@example.com', 'CDMX',       '2025-03-12'),
('Javier Cruz', 'javier@example.com','San Luis',   '2025-04-20');

-- Products (4)
INSERT INTO products (name, price) VALUES
('Teclado',      499.90),
('Mouse',        299.50),
('Monitor 24"',  2899.00),
('Audífonos',    749.00);

-- Orders (4)
-- Asignadas a distintos clientes y fechas
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-05-01'),
(1, '2025-05-15'),
(2, '2025-06-02'),
(4, '2025-06-18');

-- Order items (6)
-- Orden 1 (Ana)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),   -- Teclado x1
(1, 2, 2);   -- Mouse x2

-- Orden 2 (Ana)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(2, 4, 1);   -- Audífonos x1

-- Orden 3 (Luis)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(3, 3, 1),   -- Monitor 24" x1
(3, 2, 1);   -- Mouse x1

-- Orden 4 (Javier)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(4, 1, 1);   -- Teclado x1


(4, 2, 1),  -- Orden 4: 1 Mouse
(4, 3, 1);  -- Orden 4: 1 Teclado
(1, 1, 2),  -- Alice bought 2 of Product A
(1, 2, 1),  -- Alice bought 1 of Product B
(2, 2, 3);  -- Bob bought 3 of Product B

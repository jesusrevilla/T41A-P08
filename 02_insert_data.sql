
-- 2. Insertar registros

-- 4 registros en customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Andrea Soto', 'andrea.soto@mail.com', 'Madrid', '2023-01-15'),
('Benito Castro', 'benito.castro@mail.com', 'Barcelona', '2023-03-22'),
('Carmen Díaz', 'carmen.diaz@mail.com', 'Madrid', '2023-05-10'),
('Daniel Luna', 'daniel.luna@mail.com', 'Valencia', '2024-02-01');

-- 4 registros en products
INSERT INTO products (name, price) VALUES
('Televisor QLED 55"', 750.00),
('Silla Gamer Pro', 220.50),
('Webcam HD', 45.00),
('Disco Duro Externo 1TB', 68.99);

-- 4 registros en orders
-- Nota: Usamos IDs de cliente del 1 al 4, asumiendo que SERIAL comienza en 1.
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-04-05'),  -- Orden 1 (Andrea)
(1, '2024-04-12'),  -- Orden 2 (Andrea)
(2, '2024-05-01'),  -- Orden 3 (Benito)
(4, '2024-05-18');  -- Orden 4 (Daniel)

-- 6 registros en order_items
-- Nota: Usamos IDs de orden del 1 al 4.
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), -- Andrea: 1 Televisor
(1, 3, 2), -- Andrea: 2 Webcam HD
(2, 4, 1), -- Andrea: 1 Disco Duro
(3, 2, 2), -- Benito: 2 Silla Gamer
(4, 1, 1), -- Daniel: 1 Televisor
(4, 3, 1); -- Daniel: 1 Webcam HD

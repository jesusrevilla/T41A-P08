
-- 2. Insertar registros

-- 4 registros en customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Ana López', 'ana@mail.com', 'Madrid', '2023-01-10'),
('Borja Ruiz', 'borja@mail.com', 'Barcelona', '2023-02-15'),
('Clara Sanz', 'clara@mail.com', 'Madrid', '2023-03-20'),
('David Gil', 'david@mail.com', 'Valencia', '2024-01-05');

-- 4 registros en products
INSERT INTO products (name, price) VALUES
('Laptop Z1', 1200.00),
('Mouse Pad', 15.50),
('Monitor 27"', 350.00),
('Teclado RGB', 85.99);

-- 4 registros en orders (usando IDs de customers: 1, 2, 3, 4)
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-04-01'), -- Orden 1, Ana
(1, '2024-04-10'), -- Orden 2, Ana
(2, '2024-05-05'), -- Orden 3, Borja
(4, '2024-05-15'); -- Orden 4, David

-- 6 registros en order_items (usando IDs de orders: 1, 2, 3, 4 y productos: 1, 2, 3, 4)
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), -- Ana: 1 Laptop Z1
(1, 2, 2), -- Ana: 2 Mouse Pad
(2, 4, 1), -- Ana: 1 Teclado RGB
(3, 3, 2), -- Borja: 2 Monitor 27"
(4, 1, 1), -- David: 1 Laptop Z1
(4, 2, 1); -- David: 1 Mouse Pad
(4, 1, 1),
(4, 2, 1);

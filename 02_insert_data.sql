-- 4 registros 
INSERT INTO customers (name, email, city, signup_date) VALUES
('Alicia Perez', 'alicia.perez@ejemplo.com', 'Madrid', '2023-01-15'),
('Benito Lopez', 'benito.lopez@ejemplo.com', 'Barcelona', '2023-02-20'),
('Carla Gómez', 'carla.gomez@ejemplo.com', 'Madrid', '2023-03-10'),
('David Ruiz', 'david.ruiz@ejemplo.com', 'Sevilla', '2023-04-05');

INSERT INTO products (name, price) VALUES
('Portátil Pro', 1200.00),
('Ratón Ergonómico', 25.50),
('Monitor 4K', 450.99),
('Teclado Mecánico', 80.00);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'), -- Orden de Alicia
(2, '2023-05-05'), -- Orden de Benito
(1, '2023-05-10'), -- Segunda orden de Alicia
(3, '2023-05-15'); -- Orden de Carla

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 1);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(2, 3, 1),
(2, 4, 2);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(3, 2, 3);

-- Orden 4 (Carla): Portátil
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(4, 1, 1);

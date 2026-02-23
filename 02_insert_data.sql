-- Customers (4).
INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice Johnson',  'alice@example.com',  'Monterrey',  '2023-01-10'),
('Bob Martínez',   'bob@example.com',    'Guadalajara','2023-02-15'),
('Carol Rivera',   'carol@example.com',  'CDMX',       '2023-03-20'),
('Dave López',     'dave@example.com',   'Puebla',     '2023-04-05');

-- Products (4)
INSERT INTO products (name, price) VALUES
('Keyboard Mecánico', 1299.90),
('Mouse Inalámbrico',  599.00),
('Monitor 24"',       2799.50),
('USB-C Cable',         149.99);

-- Orders (4) — referencian customers(id)
-- Suponiendo que los IDs de customers son 1..4 en orden de inserción
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(1, '2023-05-15'),
(2, '2023-06-02'),
(3, '2023-07-10');

-- Order Items (6) — combinaciones variadas
-- Suponiendo que las orders quedaron con id 1..4 y products 1..4
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),   -- Alice compra un teclado
(1, 4, 2),   -- y dos cables
(2, 3, 1),   -- Alice compra un monitor
(3, 2, 1),   -- Bob compra un mouse
(4, 3, 1),   -- Carol compra un monitor
(4, 4, 3);   -- y tres cables


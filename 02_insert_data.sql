INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice Johnson', 'alice@example.com', 'New York', '2023-01-15'),
('Cliente1', 'cliente1@ejemplo.com', 'Ciudad1', '2023-01-10'),
('Cliente2', 'cliente2@ejemplo.com', 'Ciudad2', '2023-02-15'),
('Cliente3', 'cliente3@ejemplo.com', 'Ciudad3', '2023-03-20'),
('Cliente4', 'cliente4@ejemplo.com', 'Ciudad4', '2023-04-25');

INSERT INTO products (name, price) VALUES
('Producto1', 100.50),
('Producto2', 200.75),
('Producto3', 150.00),
('Producto4', 300.25);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-05-01'),
(2, '2023-05-05'),
(3, '2023-05-10'),
(4, '2023-05-15');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),   -- Orden1: 2 unidades de Producto1
(1, 2, 1),   -- Orden1: 1 unidad de Producto2
(2, 3, 3),   -- Orden2: 3 unidades de Producto3
(3, 4, 1),   -- Orden3: 1 unidad de Producto4
(3, 1, 2),   -- Orden3: 2 unidades de Producto1
(4, 2, 1);   -- Orden4: 1 unidad de Producto2

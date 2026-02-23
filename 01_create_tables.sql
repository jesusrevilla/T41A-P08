
-- 1. Creación de tablas e índices

-- Tabla: customers
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    city TEXT NOT NULL,
    signup_date DATE NOT NULL
);

-- Índices para optimizar búsquedas
CREATE INDEX idx_customers_city ON customers(city);                 -- Para búsquedas por ciudad
CREATE INDEX idx_customers_signup_date ON customers(signup_date);  -- Para rangos de fechas


-- Tabla: products
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    price NUMERIC(10, 2) NOT NULL
);

-- Índice para búsquedas por nombre
CREATE INDEX idx_products_name ON products(name);


-- Tabla: orders
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    order_date DATE NOT NULL
);

-- Índices para optimizar búsquedas
CREATE INDEX idx_orders_order_date ON orders(order_date);         -- Para rangos de fechas
CREATE INDEX idx_orders_customer_id ON orders(customer_id);       -- Para búsquedas por cliente


-- Tabla: order_items
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL
);

-- Índices para búsquedas por orden y producto
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);


-- Índices
CREATE INDEX idx_order_items_order_id ON order_items(order_id);       -- Búsquedas por orden
CREATE INDEX idx_order_items_product_id ON order_items(product_id);   -- Búsquedas por producto




-- 1. Creación de tablas e índices

-- Tabla customers
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    signup_date DATE NOT NULL
);

-- Índice para búsquedas por ciudad
CREATE INDEX idx_customers_city ON customers(city);

-- Índice para rangos de fechas de signup_date
CREATE INDEX idx_customers_signup_date ON customers(signup_date);

-- Tabla products
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(10, 2) NOT NULL
);

-- Índice para búsquedas por nombre
CREATE INDEX idx_products_name ON products(name);

-- Tabla orders
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    order_date DATE NOT NULL
);

-- Índice para rangos de fechas en order_date
CREATE INDEX idx_orders_order_date ON orders(order_date);

-- Índice para búsquedas por customer_id
CREATE INDEX idx_orders_customer_id ON orders(customer_id);

-- Tabla order_items
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL
);

-- Índice para búsquedas por order_id
CREATE INDEX idx_order_items_order_id ON order_items(order_id);

-- Índice para búsquedas por product_id
CREATE INDEX idx_order_items_product_id ON order_items(product_id);

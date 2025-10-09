-- 1. Eliminar tablas si existen (para empezar limpio)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- 2. Crear tablas con todas las restricciones explícitas
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    signup_date DATE NOT NULL,
    CONSTRAINT unique_email UNIQUE (email)
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- 3. Crear índices específicos para forzar Nested Loop Joins
-- Índices para customers
CREATE INDEX idx_customers_city ON customers(city);
CREATE INDEX idx_customers_signup_date ON customers(signup_date);

-- Índices para products
CREATE INDEX idx_products_name ON products(name);

-- Índices para orders (clave para Nested Loops)
CREATE INDEX idx_orders_customer_id_small ON orders(customer_id) WHERE customer_id < 100;
CREATE INDEX idx_orders_order_date ON orders(order_date);

-- Índices para order_items (clave para Nested Loops)
CREATE INDEX idx_order_items_order_id_small ON order_items(order_id) WHERE order_id < 100;
CREATE INDEX idx_order_items_product_id_small ON order_items(product_id) WHERE product_id < 100;


-- 1. Creación de tablas e índices

-- TABLA: customers
CREATE TABLE customers (
    id            SERIAL PRIMARY KEY,           -- Identificador único autoincremental
    name          VARCHAR(100) NOT NULL,        -- Obligatorio (NOT NULL)
    email         VARCHAR(100) UNIQUE NOT NULL, -- Único y obligatorio (UNIQUE NOT NULL)
    city          VARCHAR(50) NOT NULL,         -- Obligatorio (NOT NULL)
    signup_date   DATE NOT NULL                 -- Obligatoria (NOT NULL)
);
-- Índices para optimizar búsquedas (test_customer_orders_join)
CREATE INDEX idx_customers_city ON customers (city);
CREATE INDEX idx_customers_signup_date ON customers (signup_date); -- Rango de fechas


-- TABLA: products
CREATE TABLE products (
    id            SERIAL PRIMARY KEY,           -- Identificador único autoincremental
    name          VARCHAR(100) NOT NULL,        -- Obligatorio (NOT NULL)
    price         NUMERIC(10, 2) NOT NULL       -- Admite decimales y obligatorio (NOT NULL)
);
-- Índice para búsquedas por nombre
CREATE INDEX idx_products_name ON products (name);


-- TABLA: orders
CREATE TABLE orders (
    id            SERIAL PRIMARY KEY,           -- Identificador único autoincremental
    customer_id   INT NOT NULL,                 -- Relación con cliente (Clave Foránea y NOT NULL)
    order_date    DATE NOT NULL,                -- Obligatoria (NOT NULL)
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers (id)
);
-- Índices para optimizar búsquedas (test_customer_orders_join)
CREATE INDEX idx_orders_order_date ON orders (order_date); -- Rango de fechas
CREATE INDEX idx_orders_customer_id ON orders (customer_id); -- Búsquedas por cliente/optimiza JOIN


-- TABLA: order_items
-- NOTA: El test ignora 'SERIAL' en ID y verifica las FK y NOT NULL.
CREATE TABLE order_items (
    id            SERIAL PRIMARY KEY,           -- Identificador único autoincremental
    order_id      INT NOT NULL,                 -- Relación con orden (Clave Foránea y NOT NULL)
    product_id    INT NOT NULL,                 -- Relación con producto (Clave Foránea y NOT NULL)
    quantity      INT NOT NULL,                 -- Cantidad obligatoria (NOT NULL)
    CONSTRAINT fk_order
        FOREIGN KEY (order_id)
        REFERENCES orders (id),
    CONSTRAINT fk_product
        FOREIGN KEY (product_id)
        REFERENCES products (id)
);
-- Índices para optimizar búsquedas (test_order_products_join)
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);


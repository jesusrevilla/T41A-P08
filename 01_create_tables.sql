
-- 1. Creación de tablas e índices

-- TABLA: customers
CREATE TABLE customers (
    id            SERIAL PRIMARY KEY,           -- Identificador único autoincremental
    name          VARCHAR(100) NOT NULL,        -- Nombre del cliente (obligatorio)
    email         VARCHAR(100) UNIQUE NOT NULL, -- Email único y obligatorio
    city          VARCHAR(50) NOT NULL,         -- Ciudad del cliente (obligatorio)
    signup_date   DATE NOT NULL                 -- Fecha de registro (obligatoria)
);

-- Índices para optimizar búsquedas y rangos
CREATE INDEX idx_customers_city ON customers (city);
CREATE INDEX idx_customers_signup_date ON customers (signup_date);


-- TABLA: products
CREATE TABLE products (
    id            SERIAL PRIMARY KEY,           -- Identificador único autoincremental
    name          VARCHAR(100) NOT NULL,        -- Nombre del producto (obligatorio)
    price         NUMERIC(10, 2) NOT NULL       -- Precio del producto (admite decimales)
);

-- Índice para búsquedas por nombre
CREATE INDEX idx_products_name ON products (name);


-- TABLA: orders
CREATE TABLE orders (
    id            SERIAL PRIMARY KEY,           -- Identificador único autoincremental
    customer_id   INT NOT NULL,                 -- Relación con cliente (clave foránea)
    order_date    DATE NOT NULL,                -- Fecha de la orden (obligatoria)
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers (id)
);

-- Índices para optimizar búsquedas y rangos
CREATE INDEX idx_orders_order_date ON orders (order_date);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);


-- TABLA: order_items
CREATE TABLE order_items (
    id            SERIAL PRIMARY KEY,           -- Identificador único autoincremental
    order_id      INT NOT NULL,                 -- Relación con orden (clave foránea)
    product_id    INT NOT NULL,                 -- Relación con producto (clave foránea)
    quantity      INT NOT NULL,                 -- Cantidad del producto (obligatoria)
    CONSTRAINT fk_order
        FOREIGN KEY (order_id)
        REFERENCES orders (id),
    CONSTRAINT fk_product
        FOREIGN KEY (product_id)
        REFERENCES products (id)
);

-- Índices para optimizar búsquedas por orden y producto
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);

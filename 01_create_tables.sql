
-- 1. Creación de tablas e índices

-- TABLA: orders
CREATE TABLE orders (
    -- ... (otras columnas)
    customer_id   INT NOT NULL,
    -- ...
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers (id)
);
-- ¡IMPORTANTE! Índice para búsquedas por cliente (optimiza la unión)
CREATE INDEX idx_orders_customer_id ON orders (customer_id);

-- TABLA: order_items
CREATE TABLE order_items (
    -- ... (otras columnas)
    order_id      INT NOT NULL,
    product_id    INT NOT NULL,
    -- ...
    CONSTRAINT fk_order
        FOREIGN KEY (order_id)
        REFERENCES orders (id),
    CONSTRAINT fk_product
        FOREIGN KEY (product_id)
        REFERENCES products (id)
);
-- ¡IMPORTANTE! Índices para búsquedas por orden y producto (optimizan las uniones)
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);

-- TABLA: customers
CREATE TABLE customers (
    id            SERIAL PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(100) UNIQUE NOT NULL, -- <<-- AQUÍ ESTÁ LA CLAVE
    city          VARCHAR(50) NOT NULL,
    signup_date   DATE NOT NULL
);

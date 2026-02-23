-- Re-ejecutable sin fallar si ya existen.
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

-- =========================
-- Tabla: customers
-- =========================
CREATE TABLE customers (
    id           SERIAL PRIMARY KEY,
    name         VARCHAR(120)  NOT NULL,               -- requerido (lo valida el test)
    email        VARCHAR(255)  NOT NULL UNIQUE,        -- único (lo valida el test)
    city         VARCHAR(120)  NOT NULL,               -- requerido
    signup_date  DATE          NOT NULL                -- requerido
);

-- Índices sugeridos por la práctica
CREATE INDEX idx_customers_city ON customers(city);
CREATE INDEX idx_customers_signup_date ON customers(signup_date);

-- =========================
-- Tabla: products
-- =========================
CREATE TABLE products (
    id     SERIAL PRIMARY KEY,
    name   VARCHAR(150)  NOT NULL,                     -- requerido (lo valida el test)
    price  NUMERIC(12,2) NOT NULL                      -- admite decimales (lo usa el test)
);

CREATE INDEX idx_products_name ON products(name);

-- =========================
-- Tabla: orders
-- =========================
CREATE TABLE orders (
    id           SERIAL PRIMARY KEY,
    customer_id  INTEGER      NOT NULL,
    order_date   DATE         NOT NULL,                -- requerido (lo valida el test)
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers(id)
            ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);

-- =========================
-- Tabla: order_items
-- =========================
CREATE TABLE order_items (
    id          SERIAL PRIMARY KEY,
    order_id    INTEGER     NOT NULL,
    product_id  INTEGER     NOT NULL,
    quantity    INTEGER     NOT NULL CHECK (quantity > 0), -- requerido (lo valida el test)
    CONSTRAINT fk_oi_order
        FOREIGN KEY (order_id) REFERENCES orders(id)
            ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_oi_product
        FOREIGN KEY (product_id) REFERENCES products(id)
            ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE INDEX idx_order_items_order_id   ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);


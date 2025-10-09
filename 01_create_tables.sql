CREATE TABLE customers (
    id            SERIAL PRIMARY KEY,      -- Identificador único autoincremental
    name          VARCHAR(255) NOT NULL,   -- Nombre del cliente (obligatorio)
    email         VARCHAR(255) UNIQUE NOT NULL, -- Email único y obligatorio
    city          VARCHAR(100) NOT NULL,   -- Ciudad del cliente (obligatorio)
    signup_date   DATE NOT NULL            -- Fecha de registro (obligatoria)
);

-- Índices para optimizar búsquedas y rangos
CREATE INDEX idx_customers_city ON customers (city);             -- Índice para búsquedas por ciudad
CREATE INDEX idx_customers_signup_date ON customers (signup_date); -- Índice para rangos de fechas de registro

CREATE TABLE products (
    id            SERIAL PRIMARY KEY,      -- Identificador único autoincremental
    name          VARCHAR(255) NOT NULL,   -- Nombre del producto (obligatorio)
    price         NUMERIC(10, 2) NOT NULL  -- Precio del producto (obligatorio, admite decimales)
);

-- Índice para optimizar búsquedas por nombre
CREATE INDEX idx_products_name ON products (name);

CREATE TABLE orders (
    id            SERIAL PRIMARY KEY,      -- Identificador único autoincremental
    customer_id   INT NOT NULL REFERENCES customers(id), -- Relación con cliente (clave foránea)
    order_date    DATE NOT NULL            -- Fecha de la orden (obligatoria)
);

-- Índices para optimizar búsquedas y rangos
CREATE INDEX idx_orders_order_date ON orders (order_date);          -- Índice para rangos de fechas
CREATE INDEX idx_orders_customer_id ON orders (customer_id);        -- Índice para búsquedas por cliente

CREATE TABLE order_items (
    id            SERIAL PRIMARY KEY,      -- Identificador único autoincremental (nuevo requisito)
    order_id      INT NOT NULL REFERENCES orders(id),   -- Relación con orden (clave foránea)
    product_id    INT NOT NULL REFERENCES products(id), -- Relación con producto (clave foránea)
    quantity      INT NOT NULL,            -- Cantidad del producto (obligatoria)

    -- Restricción para asegurar que un producto solo se lista una vez por orden
    UNIQUE (order_id, product_id)
);

-- Índices para optimizar búsquedas por claves foráneas
CREATE INDEX idx_order_items_order_id ON order_items (order_id);     -- Índice para búsquedas por orden
CREATE INDEX idx_order_items_product_id ON order_items (product_id); 

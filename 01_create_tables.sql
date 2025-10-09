
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,           -- Identificador único autoincremental
    name TEXT NOT NULL,      -- Nombre del cliente (obligatorio)
    email TEXT UNIQUE NOT NULL,-- Email único y obligatorio
    city TEXT NOT NULL,                 -- Ciudad del cliente (obligatorio)
    signup_date DATE NOT NULL       -- Fecha de registro (obligatoria)
);
-- Índices para optimizar búsquedas
CREATE INDEX idx_city ON customers(city);              -- Índice para búsquedas por ciudad
CREATE INDEX idx_signup_date on customers(signup_date);             -- Índice para rangos de fechas

-- Tabla: products
CREATE TABLE products (
    id SERIAL PRIMARY KEY,                    -- Identificador único autoincremental
    name TEXT NOT NULL,                  -- Nombre del producto (obligatorio)
    price NUMERIC(10,2) NOT NULL         -- Precio del producto (obligatorio, admite decimales)
);
CREATE INDEX idx_name ON products(name);              -- Índice para búsquedas por nombre

-- Tabla: orders
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,                    -- Identificador único autoincremental
    customer_id INT REFERENCES customers(id),           -- Relación con cliente (clave foránea)
    order_date DATE NOT NULL            -- Fecha de la orden (obligatoria)
);
CREATE INDEX idx_order_date ON orders(order_date);              -- Índice para rangos de fechas
CREATE INDEX idx_customer ON orders(customer_id);              -- Índice para búsquedas por cliente

-- Tabla: order_items
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,             -- Identificador único autoincremental
    order_id INT REFERENCES orders(id),    -- Relación con orden (clave foránea)
    product_id INT REFERENCES products(id),        -- Relación con producto (clave foránea)
    quantity INT NOT NULL              -- Cantidad del producto (obligatoria)
);
CREATE INDEX idx_order2 ON order_items(order_id);   -- Índice para búsquedas por orden
CREATE INDEX idx_product ON order_items(product_id);

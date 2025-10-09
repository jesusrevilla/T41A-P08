CREATE TABLE customers (
    id SERIAL PRIMARY KEY,                    -- Identificador único autoincremental
    name VARCHAR(100) NOT NULL,                  -- Nombre del cliente (obligatorio)
    email TEXT NOT NULL,                 -- Email único y obligatorio
    city TEXT NOT NULL,                -- Ciudad del cliente (obligatorio)
    signup_date DATE NOT NULL          -- Fecha de registro (obligatoria)
);

CREATE INDEX idx_city ON customers(city);--Índice para búsquedas por ciudad
CREATE INDEX idx_signup_date ON customers(signup_date);-- Índice para rangos de fechas

CREATE TABLE products (
    id SERIAL PRIMARY KEY, -- Identificador único autoincremental
    name VARCHAR (100) NOT NULL,  -- Nombre del producto (obligatorio)
    price NUMERIC(10,2) NOT NULL-- Precio del producto (obligatorio, admite decimales)
);
CREATE INDEX idx_name ON products(name); -- Índice para búsquedas por nombre

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,-- Identificador único autoincremental
    customer_id INTEGER REFERENCES customers(id),  -- Relación con cliente (clave foránea)
    order_date  DATE NOT NULL-- Fecha de la orden (obligatoria)
);
CREATE INDEX idx_orderDate ON orders(order_date);              -- Índice para rangos de fechas
CREATE INDEX idx_customerId ON orders(customer_id);              -- Índice para búsquedas por cliente

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,             -- Identificador único autoincremental
    order_id INTEGER REFERENCES orders(id),      -- Relación con orden (clave foránea)
    product_id INTEGER REFERENCES products(id),    -- Relación con producto (clave foránea)
    quantity INTEGER NOT NULL -- Cantidad del producto (obligatoria)
);
CREATE INDEX idx_orden ON order_items(id);          -- Índice para búsquedas por orden
CREATE INDEX idx_productId ON order_items(product_id);

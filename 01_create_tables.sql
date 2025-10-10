
-- 1. Creación de tablas e índices

-- Tabla: customers
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,                  -- Identificador único autoincremental
    name TEXT NOT NULL,                     -- Nombre del cliente (obligatorio)
    email TEXT UNIQUE NOT NULL,             -- Email único y obligatorio
    city TEXT NOT NULL,                     -- Ciudad del cliente (obligatorio)
    signup_date DATE NOT NULL               -- Fecha de registro (obligatoria)
);

-- Índices para optimizar búsquedas
CREATE INDEX idx_customers_city ON customers(city);                    -- Búsquedas por ciudad
CREATE INDEX idx_customers_signup_date ON customers(signup_date);     -- Rangos de fechas

-- Tabla: products
CREATE TABLE products (
    id SERIAL PRIMARY KEY,                  -- Identificador único autoincremental
    name TEXT NOT NULL,                     -- Nombre del producto (obligatorio)
    price DECIMAL(10, 2) NOT NULL           -- Precio del producto (obligatorio, admite decimales)
);

-- Índice para búsquedas por nombre
CREATE INDEX idx_products_name ON products(name);

-- Tabla: orders
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,                  -- Identificador único autoincremental
    customer_id INT REFERENCES customers(id), -- Relación con cliente
    order_date DATE NOT NULL                -- Fecha de la orden (obligatoria)
);

-- Índices
CREATE INDEX idx_orders_order_date ON orders(order_date);             -- Rangos de fechas
CREATE INDEX idx_orders_customer_id ON orders(customer_id);           -- Búsquedas por cliente

-- Tabla: order_items
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,                  -- Identificador único autoincremental
    order_id INT REFERENCES orders(id),     -- Relación con orden
    product_id INT REFERENCES products(id), -- Relación con producto
    quantity INT NOT NULL                   -- Cantidad del producto (obligatoria)
);

-- Índices
CREATE INDEX idx_order_items_order_id ON order_items(order_id);       -- Búsquedas por orden
CREATE INDEX idx_order_items_product_id ON order_items(product_id);   -- Búsquedas por producto



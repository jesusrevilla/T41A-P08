-- =========================
-- Tabla: customers
-- =========================
CREATE TABLE customers (
  id           SERIAL PRIMARY KEY,           -- Identificador único autoincremental
  name         VARCHAR(100) NOT NULL,        -- Nombre del cliente (obligatorio)
  email        VARCHAR(255) NOT NULL UNIQUE, -- Email único y obligatorio
  city         VARCHAR(100) NOT NULL,        -- Ciudad del cliente (obligatorio)
  signup_date  DATE NOT NULL                 -- Fecha de registro (obligatoria)
);

-- Índices para optimizar búsquedas en customers
CREATE INDEX idx_customers_city        ON customers(city);
CREATE INDEX idx_customers_signup_date ON customers(signup_date);

-- =========================
-- Tabla: products
-- =========================
CREATE TABLE products (
  id     SERIAL PRIMARY KEY,               -- Identificador único autoincremental
  name   VARCHAR(150) NOT NULL,            -- Nombre del producto (obligatorio)
  price  NUMERIC(10,2) NOT NULL            -- Precio del producto (obligatorio, decimales)
);

-- Índice para búsquedas por nombre de producto
CREATE INDEX idx_products_name ON products(name);

-- =========================
-- Tabla: orders
-- =========================
CREATE TABLE orders (
  id           SERIAL PRIMARY KEY,                        -- Identificador único autoincremental
  customer_id  INTEGER NOT NULL REFERENCES customers(id)  -- Relación con cliente (FK)
                    ON UPDATE CASCADE ON DELETE CASCADE,
  order_date   DATE NOT NULL                              -- Fecha de la orden (obligatoria)
);

-- Índices para consultas típicas
CREATE INDEX idx_orders_order_date  ON orders(order_date);   -- rangos de fechas
CREATE INDEX idx_orders_customer_id ON orders(customer_id);  -- búsquedas por cliente

-- =========================
-- Tabla: order_items
-- =========================
CREATE TABLE order_items (
  id         SERIAL PRIMARY KEY,                           -- Identificador único autoincremental
  order_id   INTEGER NOT NULL REFERENCES orders(id)        -- Relación con orden (FK)
               ON UPDATE CASCADE ON DELETE CASCADE,
  product_id INTEGER NOT NULL REFERENCES products(id)      -- Relación con producto (FK)
               ON UPDATE CASCADE ON DELETE RESTRICT,
  quantity   INTEGER NOT NULL CHECK (quantity > 0)         -- Cantidad del producto (obligatoria)
);

-- Índices para acelerar joins y filtros en order_items
CREATE INDEX idx_order_items_order_id   ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);

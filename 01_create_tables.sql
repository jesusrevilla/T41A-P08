ALTER DATABASE test_db SET enable_hashjoin = off;
ALTER DATABASE test_db SET enable_mergejoin = off;

-- Tabla: customers
CREATE TABLE customers (
  id SERIAL PRIMARY KEY,                    -- Identificador único autoincremental
  name VARCHAR(100) NOT NULL,                  -- Nombre del cliente (obligatorio)
  email VARCHAR(100) NOT NULL UNIQUE,                 -- Email único y obligatorio
  city VARCHAR(100) NOT NULL,                  -- Ciudad del cliente (obligatorio)
  signup_date TIMESTAMP NOT NULL           -- Fecha de registro (obligatoria)
);
-- Índices para optimizar búsquedas
CREATE INDEX idx_ciudad ON customers(city);              -- Índice para búsquedas por ciudad
CREATE INDEX idx_fecha ON customers(signup_date);              -- Índice para rangos de fechas

-- Tabla: products
CREATE TABLE products (
  id SERIAL PRIMARY KEY,                    -- Identificador único autoincremental
  name VARCHAR(100) NOT NULL,                  -- Nombre del producto (obligatorio)
  price NUMERIC(5,2) NOT NULL                 -- Precio del producto (obligatorio, admite decimales)
);
CREATE INDEX idx_nombre_products ON products(name);              -- Índice para búsquedas por nombre

-- Tabla: orders
CREATE TABLE orders (
  id SERIAL PRIMARY KEY,                    -- Identificador único autoincremental
  customer_id INT NOT NULL,           -- Relación con cliente (clave foránea)
  FOREIGN KEY(customer_id) REFERENCES customers(id),
  order_date TIMESTAMP NOT NULL            -- Fecha de la orden (obligatoria)
);
CREATE INDEX idx_fecha_orders ON orders(order_date);               -- Índice para rangos de fechas
CREATE INDEX idx_cliente_orders ON orders(customer_id);              -- Índice para búsquedas por cliente

-- Tabla: order_items
CREATE TABLE order_items (
  id SERIAL PRIMARY KEY,             -- Identificador único autoincremental
  order_id INT NOT NULL,              -- Relación con orden (clave foránea)
  FOREIGN KEY(order_id) REFERENCES orders(id),
  product_id INT NOT NULL,            -- Relación con producto (clave foránea)
  FOREIGN KEY(product_id) REFERENCES products(id),
  quantity INT NOT NULL              -- Cantidad del producto (obligatoria)
);
CREATE INDEX idx_order_items ON order_items(order_id);              -- Índice para búsquedas por orden
CREATE INDEX idx_product_items ON order_items(product_id);              -- Índice para búsquedas por producto

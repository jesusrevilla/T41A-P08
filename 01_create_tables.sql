-- Tabla: customers
CREATE TABLE customers (
    id  SERIAL PRIMARY KEY ,-- Identificador único autoincremental
    name VARCHAR(30) NOT NULL, -- Nombre del cliente (obligatorio)
    email VARCHAR(30) NOT NULL UNIQUE,-- Email único y obligatorio
    city VARCHAR(20) NOT NULL,         -- Ciudad del cliente (obligatorio)
    signup_date DATE NOT NULL        -- Fecha de registro (obligatoria)
);
-- Índices para optimizar búsquedas
CREATE INDEX idxCity ON customers(city);  -- Índice para búsquedas por ciudad
CREATE INDEX idxDate ON customers(signup_date);  -- Índice para rangos de fechas

-- Tabla: products
CREATE TABLE products (
    id SERIAL PRIMARY KEY,                   -- Identificador único autoincremental
    name  VARCHAR(20) NOT NULL,                -- Nombre del producto (obligatorio)
    price DECIMAL NOT NULL              -- Precio del producto (obligatorio, admite decimales)
);
CREATE INDEX idxName ON products(name);             -- Índice para búsquedas por nombre

-- Tabla: orders
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,                 -- Identificador único autoincremental
    customer_id INTEGER REFERENCES customers(id),   -- Relación con cliente (clave foránea)
    order_date DATE NOT NULL           -- Fecha de la orden (obligatoria)
);
CREATE INDEX idxOrderDate ON orders(order_date);-- Índice para rangos de fechas
CREATE INDEX idxCustomer_id ON orders(customer_id);   -- Índice para búsquedas por cliente

-- Tabla: order_items
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,-- Identificador único autoincremental
    order_id INTEGER REFERENCES orders(id),  -- Relación con orden (clave foránea)
    product_id INTEGER REFERENCES products(id), -- Relación con producto (clave foránea)
    quantity INTEGER NOT NULL              -- Cantidad del producto (obligatoria)
);
CREATE INDEX idxOrder_id ON order_items(order_id); -- Índice para búsquedas por orden
CREATE INDEX idxProduct_id ON order_items(product_id);-- Índice para búsquedas por producto

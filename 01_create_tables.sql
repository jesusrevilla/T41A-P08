-- Tabla customers
SET enable_hashjoin = OFF;
SET enable_mergejoin = OFF;


CREATE TABLE customers (
    id SERIAL PRIMARY KEY,            -- Identificador único autoincremental
    name VARCHAR(100) NOT NULL,       -- Nombre del cliente (obligatorio)
    email VARCHAR(150) UNIQUE NOT NULL, -- Email único y obligatorio
    city VARCHAR(100) NOT NULL,       -- Ciudad del cliente (obligatorio)
    signup_date DATE NOT NULL         -- Fecha de registro (obligatoria)
);

-- Índices para optimizar búsquedas por ciudad y rango de fechas
CREATE INDEX idx_customers_city ON customers(city);
CREATE INDEX idx_customers_signup_date ON customers(signup_date);

-- Tabla products

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL    -- Precio con decimales
);

-- Índice para búsquedas por nombre
CREATE INDEX idx_products_name ON products(name);

-- Tabla orders

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id) ON DELETE CASCADE,
    order_date DATE NOT NULL
);

-- Índices para rangos de fechas y por cliente
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);

-- Tabla order_items

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id) ON DELETE CASCADE,
    product_id INT REFERENCES products(id),
    quantity INT NOT NULL
);

-- Índices para búsquedas por orden y por producto
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);


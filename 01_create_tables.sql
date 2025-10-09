ALTER DATABASE test_db SET enable_hashjoin = off;
ALTER DATABASE test_db SET enable_mergejoin = off;


ALTER ROLE postgres SET enable_hashjoin = off;
ALTER ROLE postgres SET enable_mergejoin = off;

-- Reinicio seguro (evita error si ya existen)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- Tabla: customers
CREATE TABLE customers (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(150) NOT NULL,
    email       VARCHAR(200) NOT NULL UNIQUE,
    city        VARCHAR(100) NOT NULL,
    signup_date DATE NOT NULL
);

-- Índice para búsquedas por ciudad
CREATE INDEX idx_customers_city ON customers(city);

-- Índice para rangos de fechas (signup_date)
CREATE INDEX idx_customers_signup_date ON customers(signup_date);

-- Tabla: products
CREATE TABLE products (
    id    SERIAL PRIMARY KEY,
    name  VARCHAR(200) NOT NULL,
    price NUMERIC(12,2) NOT NULL
);

-- Índice para búsquedas por nombre
CREATE INDEX idx_products_name ON products(name);

-- Tabla: orders
CREATE TABLE orders (
    id          SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    order_date  DATE NOT NULL
);

-- Índice para rangos de fechas (order_date)
CREATE INDEX idx_orders_order_date ON orders(order_date);

-- Índice para búsquedas por cliente (fk)
CREATE INDEX idx_orders_customer ON orders(customer_id);

-- Tabla: order_items
CREATE TABLE order_items (
    id         SERIAL PRIMARY KEY,
    order_id   INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE ON UPDATE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    quantity   INTEGER NOT NULL CHECK (quantity > 0)
);

-- Índices para búsquedas por orden y por producto
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);

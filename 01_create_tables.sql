-- Tabla: customers
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) SERIAL NOT NULL,
    city VARCHAR(50) NOT NULL,
    signup_date TIMESTAMP NOT NULL
);
-- Índices para optimizar búsquedas
CREATE INDEX idx_customers_city ON customer (city)
CREATE INDEX idx_customers_singup_date ON costumers (singup_date)

-- Tabla: products
CREATE TABLE products (
    id SERIAL PRIMARY KEY,                  
    name VARCHAR(50) NOT NULL,                 
    price NUMERIC(8,2) NOT NULL
);
CREATE INDEX idx_products_name ON products(name);

-- Tabla: orders
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,                 
    customer_id INTEGER NOT NULL REFERENCES,
    order_date TIMESTAMP NOT NULL
);
CREATE INDEX idx_orders_order_date ON orders (order_date);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);

-- Tabla: order_items
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL CHECK (quantity > 0)
);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);             -- Índice para búsquedas por producto

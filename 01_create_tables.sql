-- Tabla: customers
CREATE TABLE customers (
    id_customers SERIAL UNIQUE PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    city VARCHAR(255) NOT NULL,
    signup_date DATE NOT NULL
);

-- Índices para optimizar búsquedas
CREATE INDEX idx_city ON customers (city);
CREATE INDEX idx_signup_date ON customers (signup_date);

-- Tabla: products
CREATE TABLE products (
    id_products SERIAL UNIQUE PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

-- Índice para optimizar búsquedas
CREATE INDEX idx_products_name ON products (name);

-- Tabla: orders
CREATE TABLE orders (
    id_orders SERIAL UNIQUE PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id_costumers)
);

-- Índices para optimizar búsquedas
CREATE INDEX idx_order_date ON orders (order_date);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);

-- Tabla: order_items
CREATE TABLE order_items (
    id_order_items SERIAL UNIQUE PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id_orders),
    FOREIGN KEY (product_id) REFERENCES products(id_products)
);

-- Índices para optimizar búsquedas
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);

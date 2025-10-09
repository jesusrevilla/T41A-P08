CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL, -- Requisito para test_customers_constraints
    city VARCHAR(100) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE INDEX idx_customers_city ON customers (city);
CREATE INDEX idx_customers_signup_date ON customers (signup_date);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL, -- Requisito para test_products_constraints
    price NUMERIC(10, 2) NOT NULL
);

CREATE INDEX idx_products_name ON products (name);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id), -- Clave Foránea (Requisito)
    order_date DATE NOT NULL -- Requisito para test_orders_constraints
);

CREATE INDEX idx_orders_order_date ON orders (order_date);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),     -- Clave Foránea (Requisito)
    product_id INTEGER NOT NULL REFERENCES products(id), -- Clave Foránea (Requisito)
    quantity INTEGER NOT NULL -- Requisito para test_order_items_constraints
);

CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);

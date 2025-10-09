-- Tabla: customers
CREATE TABLE customers (
    id SERIAL PRIMARY KEY, 
    name VARCHAR(100) NOT NULL, 
    email VARCHAR(100) UNIQUE NOT NULL, 
    city VARCHAR(100) NOT NULL, 
    signup_date DATE NOT NULL 
);
-- Índices para optimizar búsquedas
CREATE INDEX index_customers_city ON customers(city);
CREATE INDEX index_customers_date ON customers(signup_date);        

-- Tabla: products
CREATE TABLE products (
    id SERIAL PRIMARY KEY, 
    name VARCHAR(100) NOT NULL, 
    price DECIMAL(10,2) NOT NULL 
);
CREATE INDEX index_products_name ON products(name); 

-- Tabla: orders
CREATE TABLE orders (
    id SERIAL PRIMARY KEY, 
    customer_id INTEGER NOT NULL, 
    order_date DATE NOT NULL, 
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
CREATE INDEX index_order_date ON orders(order_date); 
CREATE INDEX index_order_customer ON orders(customer_id); 

-- Tabla: order_items
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY, 
    order_id INTEGER NOT NULL, 
    product_id INTEGER NOT NULL, 
    quantity INTEGER NOT NULL, 
    FOREIGN KEY (order_id) REFERENCES orders(id), 
    FOREIGN KEY (product_id) REFERENCES products(id)
);
CREATE INDEX index_orderitems_order ON order_items(order_id); 
CREATE INDEX index_orderitems_product ON order_items(product_id);

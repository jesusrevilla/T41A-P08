DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,                    
    name VARCHAR(100) NOT NULL,               
    email VARCHAR(100) UNIQUE NOT NULL,       
    city VARCHAR(100) NOT NULL,               
    signup_date DATE NOT NULL                 
);

-- Índices para optimizar búsquedas
CREATE INDEX idx_customers_city ON customers(city);            
CREATE INDEX idx_customers_signup_date ON customers(signup_date);

-- Tabla: products
CREATE TABLE products (
    id SERIAL PRIMARY KEY,                    
    name VARCHAR(100) NOT NULL,               
    price NUMERIC(10,2) NOT NULL              
);

CREATE INDEX idx_products_name ON products(name);  

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,                   
    customer_id INT REFERENCES customers(id),  
    order_date DATE NOT NULL                  
);

CREATE INDEX idx_orders_order_date ON orders(order_date);       
CREATE INDEX idx_orders_customer_id ON orders(customer_id);     

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,                    
    order_id INT REFERENCES orders(id),       
    product_id INT REFERENCES products(id),    
    quantity INT NOT NULL                     
);

CREATE INDEX idx_order_items_order_id ON order_items(order_id);     
CREATE INDEX idx_order_items_product_id ON order_items(product_id); 

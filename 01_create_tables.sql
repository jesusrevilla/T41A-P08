CREATE TABLE customers (
    id SERIAL PRIMARY KEY,                    
    name varchar(50) NOT NULL,                 
    email varchar(50) UNIQUE,                  
    city  varchar(50) NOT NULL,                
    signup_date date NOT NULL          
);

CREATE INDEX idx_customers_city ON customers (city); 
CREATE INDEX idx_customers_signup_date ON customers (signup_date);              

CREATE TABLE products (
    id SERIAL PRIMARY KEY,                     
    name varchar(50) NOT NULL,                 
    price numeric(10,2) NOT NULL        
);

CREATE INDEX idx_products_name ON products (name);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,                  
    customer_id INT,        
    order_date date NOT NULL,
    FOREIGN KEY (customer_id) references customers(id)
);

CREATE INDEX idx_orders_order_date ON orders (order_date); 
CREATE INDEX idx_orders_customer_id ON orders (customer_id); 

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,         
    order_id INT,              
    product_id INT,      
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) references orders(id),
    FOREIGN KEY (product_id) references products(id)
);
CREATE INDEX idx_order_items_order_id ON order_items (order_id); 
CREATE INDEX idx_order_items_product_id ON order_items (product_id); 

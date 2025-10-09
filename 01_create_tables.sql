CREATE TABLE customers (
    id SERIAL PRIMARY KEY,                   
    name VARCHAR(100) NOT NULL,              
    email TEXT UNIQUE NOT NULL,                
    city TEXT NOT NULL,               
    signup_date DATE NOT NULL          
);

CREATE INDEX idx_city ON customers(city);
CREATE INDEX idx_signup_date ON customers(signup_date);

CREATE TABLE products (
    id SERIAL PRIMARY KEY, 
    name VARCHAR (100) NOT NULL, 
    price NUMERIC(10,2) NOT NULL
);
CREATE INDEX idx_name ON products(name); 

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id), 
    order_date  DATE NOT NULL
);
CREATE INDEX idx_orderDate ON orders(order_date);                    
CREATE INDEX idx_orders_customer_id ON orders(customer_id);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,            
    order_id INTEGER REFERENCES orders(id),     
    product_id INTEGER REFERENCES products(id),    
    quantity INTEGER NOT NULL 
);
      
CREATE INDEX idx_order_items_order_id ON order_items(order_id);         
CREATE INDEX idx_order_items_product_id ON order_items(product_id);




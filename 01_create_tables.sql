CREATE TABLE customers (
    id INTEGER GENERATED ALWAYS AS IDENTITY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    city TEXT,
    signup_date DATE,
    CONSTRAINT customers_pk PRIMARY KEY (id)
);

CREATE TABLE products (
    id INTEGER GENERATED ALWAYS AS IDENTITY,
    name TEXT NOT NULL,
    price NUMERIC NOT NULL,
    CONSTRAINT products_pk PRIMARY KEY (id)
);

CREATE TABLE orders (
    id INTEGER GENERATED ALWAYS AS IDENTITY,
    customer_id INTEGER,
    order_date DATE NOT NULL,
    CONSTRAINT orders_pk PRIMARY KEY (id),
    CONSTRAINT orders_customer_fk FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_items (
    id INTEGER GENERATED ALWAYS AS IDENTITY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER NOT NULL,
    CONSTRAINT order_items_pk PRIMARY KEY (id),
    CONSTRAINT order_items_order_fk FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT order_items_product_fk FOREIGN KEY (product_id) REFERENCES products(id)
);

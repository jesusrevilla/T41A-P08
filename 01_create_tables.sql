CREATE TABLE customers (
  id Serial NOT NULL UNIQUE,
  name VARCHAR(50) NOT NULL,
  email TEXT NOT NULL UNIQUE,
  city VARCHAR(50) NOT NULL,
  signup_date DATE NOT NULL,
  PRIMARY KEY (id)
);

CREATE INDEX idx_city ON customers(city);
CREATE INDEX idx_dates ON customers(signup_date);

CREATE TABLE products (
  id Serial NOT NULL UNIQUE,
  name VARCHAR(50) NOT NULL,
  price NUMERIC(19, 2) NOT NULL
);

CREATE INDEX idx_name ON products(name);

CREATE TABLE orders (
  id Serial NOT NULL UNIQUE,
  customer_id INTEGER NOT NULL,
  order_date TIMESTAMP NOT NULL,
  FOREIGN KEY (id) REFERENCEs customers(id)
);

CREATE INDEX idx_date_range ON orders (order_date);
CREATE INDEX idx_client_search ON orders (customer_id)

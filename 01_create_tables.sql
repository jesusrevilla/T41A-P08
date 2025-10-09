-- Tabla: customers
CREATE TABLE customers (
    id SERIAL primary key,               -- Identificador único autoincremental
    name varchar(100) NOT NULL,   -- Nombre del cliente (obligatorio)
    email varchar(100) unique NOT NULL,-- Email único y obligatorio
    city varchar(50) NOT NULL,   -- Ciudad del cliente (obligatorio)
    signup_date date NOT NULL      -- Fecha de registro (obligatoria)
);
-- Índices para optimizar búsquedas
CREATE INDEX on customers(city);             -- Índice para búsquedas por ciudad
CREATE INDEX on customers(signup_date);              -- Índice para rangos de fechas
 
-- Tabla: products
CREATE TABLE products (
    id SERIAL PRIMARY KEY,              -- Identificador único autoincremental
    name varchar(100) NOT NULL,                  -- Nombre del producto (obligatorio)
    price numeric (10, 2) NOT NULL                -- Precio del producto (obligatorio, admite decimales)
);
 
CREATE INDEX on products(name);         -- Índice para búsquedas por nombre
 
-- Tabla: orders
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,                 -- Identificador único autoincremental
    customer_id INT,           -- Relación con cliente (clave foránea)
    order_date DATE NOT NULL,            -- Fecha de la orden (obligatoria)
    FOREIGN KEY(customer_id) references customers (id)
);
CREATE INDEX on orders(order_date);          -- Índice para rangos de fechas
CREATE INDEX on orders(customer_id);            -- Índice para búsquedas por cliente
 
-- Tabla: order_items
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,           -- Identificador único autoincremental
    order_id INT,              -- Relación con orden (clave foránea)
    product_id  INT,          -- Relación con producto (clave foránea)
    quantity  INT NOT NULL,            -- Cantidad del producto (obligatoria)
    FOREIGN KEY (order_id) references orders(id),
    FOREIGN KEY (product_id) references products(id)
);
CREATE INDEX on order_items(order_id);            -- Índice para búsquedas por orden
CREATE INDEX on order_items(product_id);              -- Índice para búsquedas por producto

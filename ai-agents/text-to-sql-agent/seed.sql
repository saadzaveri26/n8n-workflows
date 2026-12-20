CREATE TABLE customers (id serial PRIMARY KEY, name text, city text, signup_date date);
CREATE TABLE products (id serial PRIMARY KEY, name text, category text, price numeric(8,2));
CREATE TABLE orders (id serial PRIMARY KEY, customer_id int REFERENCES customers(id), order_date date, status text);
CREATE TABLE order_items (id serial PRIMARY KEY, order_id int REFERENCES orders(id), product_id int REFERENCES products(id), qty int);

INSERT INTO customers (name, city, signup_date)
SELECT 'Customer ' || g, (ARRAY['Mumbai','Delhi','Bengaluru','Pune','Chennai'])[1 + g % 5], DATE '2025-01-01' + g * 2
FROM generate_series(1, 200) g;

INSERT INTO products (name, category, price)
SELECT 'Product ' || g, (ARRAY['Laptops','Phones','Audio','Accessories'])[1 + g % 4], round((10 + (g * 173) % 990)::numeric, 2)
FROM generate_series(1, 40) g;

INSERT INTO orders (customer_id, order_date, status)
SELECT 1 + g % 200, DATE '2026-01-01' + g % 340, (ARRAY['delivered','delivered','delivered','shipped','cancelled'])[1 + g % 5]
FROM generate_series(1, 1500) g;

INSERT INTO order_items (order_id, product_id, qty)
SELECT 1 + g % 1500, 1 + (g * 7) % 40, 1 + g % 3
FROM generate_series(1, 3500) g;

CREATE ROLE n8n_ro LOGIN PASSWORD 'readonly_demo';
GRANT CONNECT ON DATABASE shop TO n8n_ro;
GRANT USAGE ON SCHEMA public TO n8n_ro;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO n8n_ro;
ALTER ROLE n8n_ro SET default_transaction_read_only = on;
ALTER ROLE n8n_ro SET statement_timeout = '5s';
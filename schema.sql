

CREATE TABLE regions(
region_id SERIAL PRIMARY KEY,
region_name VARCHAR(50)
);

CREATE TABLE customers(
customer_id SERIAL PRIMARY KEY,
customer_name VARCHAR(100),
region_id INT REFERENCES regions(region_id)
);

CREATE TABLE categories(
category_id SERIAL PRIMARY KEY,
category_name VARCHAR(50)
);

CREATE TABLE products(
product_id SERIAL PRIMARY KEY,
product_name VARCHAR(100),
category_id INT REFERENCES categories(category_id),
price NUMERIC,
cost NUMERIC
);

CREATE TABLE orders(
order_id SERIAL PRIMARY KEY,
customer_id INT REFERENCES customers(customer_id),
order_date DATE

);

CREATE TABLE order_details(
order_detail_id SERIAL PRIMARY KEY,
order_id INT REFERENCES orders(order_id),
product_id INT REFERENCES products(product_id),
quantity INT
);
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

INSERT INTO regions(region_name)
VALUES ('North'), ('South'), ('East'), ('West');

INSERT INTO customers (customer_name, region_id)
VALUES
('Amit', 1),
('Sneha', 2),
('Rahul', 3),
('Priya', 4);

INSERT INTO categories(category_name)
VALUES('Electronics'),('Furniture');

INSERT INTO products(product_name, category_id, price, cost)
VALUES
('Laptop',1,60000,45000),
('Phone', 1, 30000,20000),
('Chair', 2, 5000, 3000),
('Table',2,8000, 5000);

INSERT INTO orders(customer_id, order_date)
VALUES
(1, '2024-01-10'),
(2, '2024-02-11'),
(3, '2024-03-05'),
(4, '2024-03-20');

INSERT INTO order_details(order_id, product_id, quantity)
VALUES
(1,1,1),
(1,2,1),
(2,3,2),
(3,2,2),
(4,4,1);
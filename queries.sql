-- Total revenue

SELECT 
SUM(od.quantity*p.price) AS tot_revenue
FROM order_details od 
JOIN products p ON od.product_id=p.product_id;


-- revenue by category
SELECT c.category_name,
SUM(od.quantity*p.price) AS revenue 
FROM order_details od 
JOIN products p ON od.product_id=p.product_id
JOIN categories c ON p.category_id=c.category_id
GROUP BY c.category_name;

-- revenue by region

SELECT r.region_name,
SUM(od.quantity*p.price) AS revenue
FROM customers cu  
JOIN regions r ON cu.region_id=r.region_id
JOIN orders o ON cu.customer_id=o.customer_id
JOIN order_details od ON o.order_id=od.order_id
JOIN products p ON od.product_id=p.product_id
GROUP BY r.region_name;



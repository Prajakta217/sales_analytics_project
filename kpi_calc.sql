-- Profit

SELECT 
SUM(od.quantity * (p.price-p.cost)) AS tot_profit
FROM order_details od 
JOIN products p ON od.product_id=p.product_id;

-- Profit margin

SELECT 
(SUM(od.quantity*(p.price-p.cost))/
SUM(od.quantity*p.price)) * 100 AS profit_margin FROM order_details od  
JOIN products p ON od.product_id=p.product_id;


-- AVG order value

SELECt 
SUM(od.quantity*p.price)/COUNT(DISTINCT o.order_id) AS avg_val 
FROM orders o
JOIN order_details od ON o.order_id=od.order_id
JOIN products p ON od.product_id=p.product_id;


-- customer lifetime value
SELECT cu.customer_name,
SUM(od.quantity * p.price) AS lifetime_value
FROM customers cu
JOIN orders o ON cu.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
GROUP BY cu.customer_name
ORDER BY lifetime_value DESC;

-- product ranking

SELECT c.category_name,
       p.product_name,
       SUM(od.quantity * p.price) AS revenue,
       RANK() OVER (PARTITION BY c.category_name
                    ORDER BY SUM(od.quantity * p.price) DESC) AS rank_in_category
FROM order_details od
JOIN products p ON od.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name, p.product_name;
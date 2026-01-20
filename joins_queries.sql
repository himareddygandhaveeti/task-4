
-- Task 4: SQL Intermediate – Joins

-- INNER JOIN: Orders with Customers
SELECT o.order_id, o.order_date, c.customer_name, c.region, o.sales
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id;

-- LEFT JOIN: Customers with no orders
SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Join Orders and Products to calculate revenue per product
SELECT p.product_name, SUM(o.sales) AS total_revenue
FROM orders o
INNER JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name;

-- Join Products and Categories for category-wise revenue
SELECT cat.category_name, SUM(o.sales) AS category_revenue
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
INNER JOIN categories cat ON p.category_id = cat.category_id
GROUP BY cat.category_name;

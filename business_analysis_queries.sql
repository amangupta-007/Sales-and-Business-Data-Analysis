USE sales_analysis;

-- 1. Total Revenue
SELECT SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- 2. Best Selling Products
SELECT p.product_name, SUM(o.quantity) AS total_quantity_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC;

-- 3. Top Customers
SELECT c.customer_name,
       SUM(o.quantity * p.price) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

-- 4. Monthly Sales
SELECT MONTHNAME(o.order_date) AS sales_month,
       SUM(o.quantity * p.price) AS monthly_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY MONTH(o.order_date), MONTHNAME(o.order_date)
ORDER BY MONTH(o.order_date);

-- 5. Category-wise Sales
SELECT p.category,
       SUM(o.quantity * p.price) AS category_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 6. Complete Order Details
SELECT o.order_id, c.customer_name, p.product_name,
       p.category, o.quantity, p.price,
       (o.quantity * p.price) AS total_amount,
       o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
ORDER BY o.order_date;
-- 7. Filter Orders Using WHERE
SELECT *
FROM orders
WHERE order_date >= '2026-11-10'
ORDER BY order_date;
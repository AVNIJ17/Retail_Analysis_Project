USE retail_analytics;

-- 01. Overall KPIs
SELECT COUNT(*) AS total_orders,
       SUM(quantity) AS units_sold,
       ROUND(SUM(revenue),2) AS total_revenue,
       ROUND(AVG(revenue),2) AS average_order_value
FROM sales;

-- 02. Monthly revenue and orders
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
       COUNT(*) AS orders,
       SUM(revenue) AS revenue
FROM sales
GROUP BY DATE_FORMAT(order_date,'%Y-%m')
ORDER BY month;

-- 03. Revenue by category
SELECT category,
       COUNT(*) AS orders,
       SUM(quantity) AS units_sold,
       ROUND(SUM(revenue),2) AS revenue
FROM sales
GROUP BY category
ORDER BY revenue DESC;

-- 04. Top 10 products
SELECT product_name,
       SUM(quantity) AS units_sold,
       ROUND(SUM(revenue),2) AS revenue
FROM sales
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

-- 05. City performance
SELECT city,
       COUNT(*) AS orders,
       ROUND(SUM(revenue),2) AS revenue,
       ROUND(AVG(revenue),2) AS average_order_value
FROM sales
GROUP BY city
ORDER BY revenue DESC;

-- 06. Channel performance
SELECT channel,
       COUNT(*) AS orders,
       SUM(quantity) AS units_sold,
       ROUND(SUM(revenue),2) AS revenue,
       ROUND(AVG(revenue),2) AS average_order_value
FROM sales
GROUP BY channel
ORDER BY revenue DESC;

-- 07. New vs returning customers
SELECT customer_type,
       COUNT(*) AS orders,
       ROUND(SUM(revenue),2) AS revenue,
       ROUND(AVG(revenue),2) AS average_order_value
FROM sales
GROUP BY customer_type;

-- 08. Discount analysis
SELECT discount,
       COUNT(*) AS orders,
       ROUND(SUM(revenue),2) AS revenue,
       ROUND(AVG(revenue),2) AS average_order_value
FROM sales
GROUP BY discount
ORDER BY discount;

-- 09. Payment method analysis
SELECT payment_method,
       COUNT(*) AS orders,
       ROUND(SUM(revenue),2) AS revenue
FROM sales
GROUP BY payment_method
ORDER BY revenue DESC;

-- 10. Category + city performance
SELECT category, city,
       ROUND(SUM(revenue),2) AS revenue
FROM sales
GROUP BY category, city
ORDER BY revenue DESC;

-- 11. High-value orders
SELECT order_id, order_date, product_name, city, channel, revenue
FROM sales
WHERE revenue >= 5000
ORDER BY revenue DESC;

-- 12. Best-selling products by units
SELECT product_name, SUM(quantity) AS units_sold
FROM sales
GROUP BY product_name
ORDER BY units_sold DESC
LIMIT 10;

-- 13. Weekend vs weekday revenue
SELECT
    CASE WHEN DAYOFWEEK(order_date) IN (1,7)
         THEN 'Weekend' ELSE 'Weekday' END AS day_type,
    COUNT(*) AS orders,
    ROUND(SUM(revenue),2) AS revenue
FROM sales
GROUP BY day_type;

-- 14. Monthly category trend
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
       category,
       ROUND(SUM(revenue),2) AS revenue
FROM sales
GROUP BY month, category
ORDER BY month, revenue DESC;

-- 15. Revenue contribution by channel
SELECT channel,
       ROUND(100 * SUM(revenue) / (SELECT SUM(revenue) FROM sales),2) AS revenue_share_pct
FROM sales
GROUP BY channel
ORDER BY revenue_share_pct DESC;

-- 16. Returning customer revenue share
SELECT customer_type,
       ROUND(100 * SUM(revenue) / (SELECT SUM(revenue) FROM sales),2) AS revenue_share_pct
FROM sales
GROUP BY customer_type;

-- 17. Average discount by category
SELECT category, ROUND(AVG(discount)*100,2) AS avg_discount_pct
FROM sales
GROUP BY category
ORDER BY avg_discount_pct DESC;

-- 18. Top city for each category (using CTE + window function)
WITH city_category AS (
    SELECT category, city, SUM(revenue) AS revenue
    FROM sales
    GROUP BY category, city
),
ranked AS (
    SELECT category, city, revenue,
           RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS rnk
    FROM city_category
)
SELECT category, city, ROUND(revenue,2) AS revenue
FROM ranked
WHERE rnk = 1;

-- 19. Orders above average order value
SELECT order_id, product_name, revenue
FROM sales
WHERE revenue > (SELECT AVG(revenue) FROM sales)
ORDER BY revenue DESC;

-- 20. Revenue by product category and channel
SELECT category, channel, ROUND(SUM(revenue),2) AS revenue
FROM sales
GROUP BY category, channel
ORDER BY category, revenue DESC;

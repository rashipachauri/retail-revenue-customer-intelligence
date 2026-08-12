USE retail_intelligence;


-- 1. Regional performance
SELECT
    region,
    ROUND(SUM(sales), 2) AS revenue,
    COUNT(DISTINCT order_id) AS orders,
    COUNT(DISTINCT customer_id) AS customers,
    ROUND(AVG(sales), 2) AS avg_sale
FROM superstore
GROUP BY region
ORDER BY revenue DESC;


-- 2. Top 15 states by revenue
SELECT
    state,
    ROUND(SUM(sales), 2) AS revenue,
    COUNT(DISTINCT order_id) AS orders,
    COUNT(DISTINCT customer_id) AS customers
FROM superstore
GROUP BY state
ORDER BY revenue DESC
LIMIT 15;


-- 3. Top 15 cities by revenue
SELECT
    city,
    state,
    ROUND(SUM(sales), 2) AS revenue,
    COUNT(DISTINCT order_id) AS orders
FROM superstore
GROUP BY city, state
ORDER BY revenue DESC
LIMIT 15;
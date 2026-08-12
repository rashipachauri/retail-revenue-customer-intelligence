USE retail_intelligence;

-- 1. Category performance
SELECT
    category,
    ROUND(SUM(sales), 2) AS revenue,
    COUNT(DISTINCT order_id) AS orders,
    COUNT(DISTINCT customer_id) AS customers,
    ROUND(AVG(sales), 2) AS avg_sale
FROM superstore
GROUP BY category
ORDER BY revenue DESC;


-- 2. Sub-category performance
SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS revenue,
    COUNT(DISTINCT order_id) AS orders,
    COUNT(DISTINCT customer_id) AS customers
FROM superstore
GROUP BY category, sub_category
ORDER BY revenue DESC;


-- 3. Top 15 products by revenue
SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS revenue,
    COUNT(DISTINCT order_id) AS orders
FROM superstore
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY revenue DESC
LIMIT 15;


-- 4. Revenue contribution by category
WITH category_sales AS (
    SELECT
        category,
        SUM(sales) AS revenue
    FROM superstore
    GROUP BY category
)
SELECT
    category,
    ROUND(revenue, 2) AS revenue,
    ROUND(
        revenue / SUM(revenue) OVER () * 100,
        2
    ) AS revenue_share_pct
FROM category_sales
ORDER BY revenue DESC;
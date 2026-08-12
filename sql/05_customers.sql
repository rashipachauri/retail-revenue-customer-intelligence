USE retail_intelligence;

-- 1. Top customers by revenue
SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(AVG(sales), 2) AS avg_order_value
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_revenue DESC
LIMIT 20;


-- 2. One-time vs repeat customers
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count
    FROM superstore
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-time customer'
        ELSE 'Repeat customer'
    END AS customer_type,
    COUNT(*) AS customers
FROM customer_orders
GROUP BY
    CASE
        WHEN order_count = 1 THEN 'One-time customer'
        ELSE 'Repeat customer'
    END;


-- 3. Revenue contribution: one-time vs repeat customers
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count,
        SUM(sales) AS revenue
    FROM superstore
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-time customer'
        ELSE 'Repeat customer'
    END AS customer_type,
    COUNT(*) AS customers,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS avg_customer_revenue
FROM customer_orders
GROUP BY
    CASE
        WHEN order_count = 1 THEN 'One-time customer'
        ELSE 'Repeat customer'
    END;


-- 4. Top 10% customer revenue concentration
WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(sales) AS revenue
    FROM superstore
    GROUP BY customer_id
),
ranked_customers AS (
    SELECT
        customer_id,
        revenue,
        ROW_NUMBER() OVER (ORDER BY revenue DESC) AS customer_rank,
        COUNT(*) OVER () AS total_customers
    FROM customer_revenue
)
SELECT
    ROUND(
        SUM(
            CASE
                WHEN customer_rank <= total_customers * 0.10
                THEN revenue
                ELSE 0
            END
        ), 2
    ) AS top_10pct_revenue,

    ROUND(SUM(revenue), 2) AS total_revenue,

    ROUND(
        SUM(
            CASE
                WHEN customer_rank <= total_customers * 0.10
                THEN revenue
                ELSE 0
            END
        ) / SUM(revenue) * 100,
        2
    ) AS top_10pct_revenue_share
FROM ranked_customers;
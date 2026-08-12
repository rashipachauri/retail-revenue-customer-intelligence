USE retail_intelligence;

WITH yearly_sales AS (
    SELECT
        order_year,
        SUM(sales) AS revenue
    FROM superstore
    GROUP BY order_year
)
SELECT
    order_year,
    ROUND(revenue, 2) AS revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY order_year))
        / LAG(revenue) OVER (ORDER BY order_year) * 100,
        2
    ) AS yoy_growth_pct
FROM yearly_sales
ORDER BY order_year;
USE retail_intelligence;

SELECT
    order_year,
    order_month,
    order_month_name,
    ROUND(SUM(sales), 2) AS revenue
FROM superstore
GROUP BY
    order_year,
    order_month,
    order_month_name
ORDER BY
    order_year,
    order_month;
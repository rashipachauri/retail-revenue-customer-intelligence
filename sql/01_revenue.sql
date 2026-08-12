USE retail_intelligence;

SELECT
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(AVG(sales), 2) AS avg_sale,
    ROUND(MIN(sales), 2) AS min_sale,
    ROUND(MAX(sales), 2) AS max_sale
FROM superstore;
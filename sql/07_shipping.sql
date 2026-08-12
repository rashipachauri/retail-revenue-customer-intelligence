USE retail_intelligence;


-- 1. Shipping performance by ship mode
SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(AVG(shipping_days), 2) AS avg_shipping_days,
    MIN(shipping_days) AS fastest_shipping,
    MAX(shipping_days) AS slowest_shipping
FROM superstore
GROUP BY ship_mode
ORDER BY avg_shipping_days;


-- 2. Shipping performance by region
SELECT
    region,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(AVG(shipping_days), 2) AS avg_shipping_days
FROM superstore
GROUP BY region
ORDER BY avg_shipping_days DESC;


-- 3. Shipping performance by region and ship mode
SELECT
    region,
    ship_mode,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(AVG(shipping_days), 2) AS avg_shipping_days
FROM superstore
GROUP BY region, ship_mode
ORDER BY region, avg_shipping_days;
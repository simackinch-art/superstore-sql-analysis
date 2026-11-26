SELECT 
    ROUND(AVG(EXTRACT(DAY FROM (ship_date - order_date)))::numeric, 1) AS avg_delivery_days
FROM superstore;
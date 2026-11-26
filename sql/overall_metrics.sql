SELECT 
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit,
    ROUND(AVG(sales)::numeric, 2) AS avg_order_value,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore;

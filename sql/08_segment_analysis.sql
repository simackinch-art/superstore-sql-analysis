SELECT segment,
ROUND(AVG(sales)::numeric, 2) AS avg_order_value,
ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM superstore
GROUP BY segment
ORDER BY avg_order_value DESC;

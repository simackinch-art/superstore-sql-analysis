SELECT state,
ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM superstore
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

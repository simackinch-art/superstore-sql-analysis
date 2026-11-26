SELECT category,
ROUND(SUM(sales)::numeric, 2) AS total_sales,
ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;
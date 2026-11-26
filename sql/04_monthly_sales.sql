SELECT EXTRACT(MONTH FROM order_date) AS month,
ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM superstore
GROUP BY EXTRACT(MONTH FROM order_date)
ORDER BY month;

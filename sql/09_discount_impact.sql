SELECT CASE 
	WHEN discount = 0 THEN '0% (без скидки)'
    WHEN discount <= 0.1 THEN '1-10%'
    WHEN discount <= 0.2 THEN '11-20%'
    WHEN discount <= 0.3 THEN '21-30%'
    ELSE '30%+'
    END AS discount_group,
COUNT(*) AS orders_count,
ROUND(SUM(profit)::numeric, 2) AS total_profit,
ROUND(AVG(profit)::numeric, 2) AS avg_profit
FROM superstore
GROUP BY discount_group
ORDER BY discount_group;
WITH ranked_subcats AS (
SELECT category, sub_category,
ROUND(SUM(profit)::numeric, 2) AS total_profit,
ROW_NUMBER() OVER(PARTITION BY category ORDER BY SUM(profit) DESC) AS rank
FROM superstore
GROUP BY category, sub_category)
SELECT *  FROM ranked_subcats
WHERE rank <= 3
ORDER BY category, rank;
-- The category with the highest revenue for each month, showing only that category.

WITH monthly_category AS (
SELECT order_month,
	category,
	SUM (quantity * unit_price) AS revenue
FROM orders
WHERE order_status = 'delivered'
GROUP BY order_month, category),


ranking_columns AS (
SELECT
order_month,
category,
revenue,
RANK () OVER (PARTITION BY order_month ORDER BY revenue DESC) AS ranking
FROM monthly_category
)

SELECT order_month, category, revenue
FROM ranking_columns
WHERE ranking = 1;
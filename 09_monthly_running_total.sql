--Total revenue by order_month, with the month-by-month cumulative total shown alongside it.

WITH monthly AS (
SELECT order_month,
SUM (quantity * unit_price) AS monthly_revenue
FROM orders
WHERE order_status = 'delivered' 
GROUP BY order_month
)
SELECT order_month,
	monthly_revenue,
	SUM (monthly_revenue) OVER (ORDER BY order_month ASC) AS running_total
FROM monthly;

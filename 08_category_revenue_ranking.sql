--Total revenue by category for delivered orders, with the categories ranked from highest to lowest. If two categories are tied, they should be assigned the same rank number.

SELECT category,
SUM (quantity * unit_price) AS total_revenue,
DENSE_RANK () OVER (ORDER BY SUM (quantity * unit_price) DESC) AS ranking
FROM orders
WHERE order_status = 'delivered'
GROUP BY category
ORDER BY ranking;
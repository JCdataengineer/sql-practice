-- For each delivered order, show the revenue from the same customer's previous order. The first order for each customer should display 0 instead of NULL.

SELECT customer_id,
	order_id,
	order_date,
	COALESCE (LAG (quantity * unit_price) OVER (PARTITION BY 	customer_id ORDER BY order_date ASC, order_id ASC), 0) AS 	previous_revenue
FROM orders
WHERE order_status = 'delivered';
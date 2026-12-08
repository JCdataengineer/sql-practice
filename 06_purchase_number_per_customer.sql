-- For each delivered order, the customer's purchase number: 1 for their first order, 2 for the second, and so on.

SELECT customer_id,
	order_id,
	order_date,
ROW_NUMBER () OVER (PARTITION BY customer_id ORDER BY order_date ASC, order_id ASC) AS purchase_number
FROM orders
WHERE order_status = 'delivered';
"""сколько денег принес клиент"""
SELECT
customer_id,
SUM(amount) AS ltv
FROM orders
GROUP BY customer_id;
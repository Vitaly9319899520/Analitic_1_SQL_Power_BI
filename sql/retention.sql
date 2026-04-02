WITH first_order AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_date
        FROM orders
        GROUP BY customer_id ), next_orders AS (
    SELECT
        o.customer_id,
        DATE_TRUNC('month', o.order_date) AS order_month,
        DATE_TRUNC('month', f.first_date) AS first_month
        FROM orders o
        JOIN first_order f
        ON o.customer_id = f.customer_id )
        SELECT first_month, order_month,
        COUNT(DISTINCT customer_id) AS users
        FROM next_orders
        GROUP BY first_month, order_month
        ORDER BY first_month, order_month;
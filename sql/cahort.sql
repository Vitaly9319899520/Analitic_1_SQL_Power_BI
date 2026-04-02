WITH cohort AS (
    SELECT
    c.customer_id,
    DATE_TRUNC('month', c.signup_date) AS cohort_month,
    DATE_TRUNC('month', o.order_date) AS order_month
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
),cohort_index AS (
SELECT *,
    (DATE_PART('year', order_month) - DATE_PART('year', cohort_month)) * 12 +
    (DATE_PART('month', order_month) - DATE_PART('month', cohort_month))
AS cohort_index
FROM cohort
)

SELECT
    cohort_month,
    cohort_index,
COUNT(DISTINCT customer_id) AS users
FROM cohort_index
GROUP BY cohort_month, cohort_index
ORDER BY cohort_month, cohort_index;
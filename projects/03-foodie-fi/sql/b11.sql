WITH ordered_events AS (
    SELECT
        customer_id,
        plan_id,
        start_date,
        LAG(plan_id) OVER (
            PARTITION BY customer_id
            ORDER BY start_date, plan_id
        ) AS previous_plan_id
    FROM subscriptions
)
SELECT COUNT(DISTINCT customer_id) AS downgraded_customers
FROM ordered_events
WHERE previous_plan_id = 2
  AND plan_id = 1
  AND start_date BETWEEN '2020-01-01' AND '2020-12-31'
WITH customer_events AS (
    SELECT
        customer_id,
        plan_id,
        start_date,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY start_date, plan_id
        ) AS event_number
    FROM subscriptions
)
SELECT
    SUM(CASE WHEN plan_id = 4 AND event_number = 2 THEN 1 ELSE 0 END)
        AS churned_after_trial,
    ROUND(
        100.0
        * SUM(CASE WHEN plan_id = 4 AND event_number = 2 THEN 1 ELSE 0 END)
        / COUNT(DISTINCT customer_id),
        0
    ) AS percentage_of_customers
FROM customer_events;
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
),
plan_counts AS (
    SELECT
        p.plan_id,
        p.plan_name,
        COUNT(*) AS customer_count
    FROM customer_events AS ce
    JOIN plans AS p USING (plan_id)
    WHERE ce.event_number = 2
    GROUP BY p.plan_id, p.plan_name
),
total AS (
    SELECT COUNT(DISTINCT customer_id) AS total_customers
    FROM customer_events
)
SELECT
    pc.plan_id,
    pc.plan_name,
    pc.customer_count,
    ROUND(100.0 * pc.customer_count / t.total_customers, 1)
        AS percentage_of_customers
FROM plan_counts AS pc
CROSS JOIN total AS t
ORDER BY pc.plan_id;
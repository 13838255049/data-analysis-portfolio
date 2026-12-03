WITH order_revenue AS (
    SELECT
        ro.order_id,
        ro.distance,
        SUM(CASE co.pizza_id WHEN 1 THEN 12 WHEN 2 THEN 10 END)
            AS pizza_revenue
    FROM v_customer_orders AS co
    JOIN v_runner_orders AS ro USING (order_id)
    WHERE ro.cancellation IS NULL
    GROUP BY ro.order_id, ro.distance
)
SELECT
    ROUND(SUM(pizza_revenue) - SUM(distance) * 0.30, 2)
        AS revenue_after_runner_cost
FROM order_revenue;

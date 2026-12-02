WITH order_level AS (
    SELECT
        order_id,
        MIN(customer_id) AS customer_id,
        MIN(order_time) AS order_time,
        COUNT(*) AS total_pizzas
    FROM v_customer_orders
    GROUP BY order_id
)
SELECT
    ol.customer_id,
    ol.order_id,
    ro.runner_id,
    rr.rating,
    ol.order_time,
    ro.pickup_time,
    ROUND(
        TIMESTAMPDIFF(SECOND, ol.order_time, ro.pickup_time) / 60.0,
        2
    ) AS minutes_to_pickup,
    ro.duration AS delivery_duration_minutes,
    ROUND(ro.distance / (ro.duration / 60.0), 2) AS average_speed_kmh,
    ol.total_pizzas
FROM order_level AS ol
JOIN v_runner_orders AS ro USING (order_id)
JOIN runner_ratings AS rr USING (order_id)
WHERE ro.cancellation IS NULL
ORDER BY ol.order_id;
```

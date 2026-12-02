WITH delivered_pizzas AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY co.order_id, co.customer_id, co.pizza_id,
                     co.order_time, co.exclusions, co.extras
        ) AS record_id,
        co.*
    FROM v_customer_orders AS co
    JOIN v_runner_orders AS ro USING (order_id)
    WHERE ro.cancellation IS NULL
),
pizza_revenue AS (
    SELECT
        record_id,
        CASE pizza_id WHEN 1 THEN 12 WHEN 2 THEN 10 END AS pizza_price
    FROM delivered_pizzas
),
extra_ingredients AS (
    SELECT
        dp.record_id,
        CAST(jt.topping_id AS UNSIGNED) AS topping_id
    FROM delivered_pizzas AS dp
    CROSS JOIN JSON_TABLE(
        CONCAT('["', REPLACE(REPLACE(dp.extras, ' ', ''), ',', '","'), '"]'),
        '$[*]' COLUMNS (topping_id VARCHAR(10) PATH '$')
    ) AS jt
    WHERE dp.extras IS NOT NULL
),
extra_charge AS (
    SELECT record_id, COUNT(*) AS extra_units
    FROM extra_ingredients
    GROUP BY record_id
)
SELECT
    SUM(pr.pizza_price) + SUM(COALESCE(ec.extra_units, 0)) AS total_revenue
FROM pizza_revenue AS pr
LEFT JOIN extra_charge AS ec USING (record_id);
```
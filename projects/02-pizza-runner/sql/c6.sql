WITH pizza_records AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY co.order_id, co.customer_id, co.pizza_id,
                     co.order_time, co.exclusions, co.extras
        ) AS record_id,
        co.*
    FROM v_customer_orders AS co
),
delivered_pizzas AS (
    SELECT pr.*
    FROM pizza_records AS pr
    JOIN v_runner_orders AS ro USING (order_id)
    WHERE ro.cancellation IS NULL
),
recipe_ingredients AS (
    SELECT
        pr.pizza_id,
        CAST(jt.topping_id AS UNSIGNED) AS topping_id
    FROM pizza_recipes AS pr
    CROSS JOIN JSON_TABLE(
        CONCAT('["', REPLACE(REPLACE(pr.toppings, ' ', ''), ',', '","'), '"]'),
        '$[*]' COLUMNS (topping_id VARCHAR(10) PATH '$')
    ) AS jt
),
exclusion_ingredients AS (
    SELECT
        dp.record_id,
        CAST(jt.topping_id AS UNSIGNED) AS topping_id
    FROM delivered_pizzas AS dp
    CROSS JOIN JSON_TABLE(
        CONCAT('["', REPLACE(REPLACE(dp.exclusions, ' ', ''), ',', '","'), '"]'),
        '$[*]' COLUMNS (topping_id VARCHAR(10) PATH '$')
    ) AS jt
    WHERE dp.exclusions IS NOT NULL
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
base_ingredients AS (
    SELECT
        dp.record_id,
        ri.topping_id
    FROM delivered_pizzas AS dp
    JOIN recipe_ingredients AS ri USING (pizza_id)
    LEFT JOIN exclusion_ingredients AS ei
      ON ei.record_id = dp.record_id
     AND ei.topping_id = ri.topping_id
    WHERE ei.topping_id IS NULL
),
all_ingredients AS (
    SELECT record_id, topping_id FROM base_ingredients
    UNION ALL
    SELECT record_id, topping_id FROM extra_ingredients
)
SELECT
    pt.topping_name,
    COUNT(*) AS total_quantity
FROM all_ingredients AS ai
JOIN pizza_toppings AS pt USING (topping_id)
GROUP BY pt.topping_name
ORDER BY total_quantity DESC, pt.topping_name;
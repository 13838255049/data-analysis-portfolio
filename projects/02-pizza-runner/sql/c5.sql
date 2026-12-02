WITH pizza_records AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY order_id, customer_id, pizza_id,
                     order_time, exclusions, extras
        ) AS record_id,
        co.*
    FROM v_customer_orders AS co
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
        pr.record_id,
        CAST(jt.topping_id AS UNSIGNED) AS topping_id
    FROM pizza_records AS pr
    CROSS JOIN JSON_TABLE(
        CONCAT('["', REPLACE(REPLACE(pr.exclusions, ' ', ''), ',', '","'), '"]'),
        '$[*]' COLUMNS (topping_id VARCHAR(10) PATH '$')
    ) AS jt
    WHERE pr.exclusions IS NOT NULL
),
extra_ingredients AS (
    SELECT
        pr.record_id,
        CAST(jt.topping_id AS UNSIGNED) AS topping_id
    FROM pizza_records AS pr
    CROSS JOIN JSON_TABLE(
        CONCAT('["', REPLACE(REPLACE(pr.extras, ' ', ''), ',', '","'), '"]'),
        '$[*]' COLUMNS (topping_id VARCHAR(10) PATH '$')
    ) AS jt
    WHERE pr.extras IS NOT NULL
),
base_ingredients AS (
    SELECT
        pr.record_id,
        ri.topping_id
    FROM pizza_records AS pr
    JOIN recipe_ingredients AS ri USING (pizza_id)
    LEFT JOIN exclusion_ingredients AS ei
      ON ei.record_id = pr.record_id
     AND ei.topping_id = ri.topping_id
    WHERE ei.topping_id IS NULL
),
all_ingredients AS (
    SELECT record_id, topping_id FROM base_ingredients
    UNION ALL
    SELECT record_id, topping_id FROM extra_ingredients
),
ingredient_quantities AS (
    SELECT
        ai.record_id,
        pt.topping_name,
        COUNT(*) AS quantity
    FROM all_ingredients AS ai
    JOIN pizza_toppings AS pt USING (topping_id)
    GROUP BY ai.record_id, pt.topping_name
)
SELECT
    pr.order_id,
    pr.customer_id,
    CONCAT(
        REPLACE(pn.pizza_name, 'Meatlovers', 'Meat Lovers'),
        ': ',
        GROUP_CONCAT(
            CASE
                WHEN iq.quantity > 1
                    THEN CONCAT(iq.quantity, 'x', iq.topping_name)
                ELSE iq.topping_name
            END
            ORDER BY LOWER(iq.topping_name)
            SEPARATOR ', '
        )
    ) AS ingredient_list
FROM pizza_records AS pr
JOIN pizza_names AS pn USING (pizza_id)
JOIN ingredient_quantities AS iq USING (record_id)
GROUP BY pr.record_id, pr.order_id, pr.customer_id, pn.pizza_name
ORDER BY pr.order_id, pr.record_id;

WITH pizza_records AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY order_id, customer_id, pizza_id,
                     order_time, exclusions, extras
        ) AS record_id,
        co.*
    FROM v_customer_orders AS co
),
exclusion_lists AS (
    SELECT
        pr.record_id,
        GROUP_CONCAT(
            pt.topping_name
            ORDER BY LOWER(pt.topping_name)
            SEPARATOR ', '
        ) AS exclusion_list
    FROM pizza_records AS pr
    CROSS JOIN JSON_TABLE(
        CONCAT('["', REPLACE(REPLACE(pr.exclusions, ' ', ''), ',', '","'), '"]'),
        '$[*]' COLUMNS (topping_id VARCHAR(10) PATH '$')
    ) AS jt
    JOIN pizza_toppings AS pt
      ON pt.topping_id = CAST(jt.topping_id AS UNSIGNED)
    WHERE pr.exclusions IS NOT NULL
    GROUP BY pr.record_id
),
extra_lists AS (
    SELECT
        pr.record_id,
        GROUP_CONCAT(
            pt.topping_name
            ORDER BY LOWER(pt.topping_name)
            SEPARATOR ', '
        ) AS extra_list
    FROM pizza_records AS pr
    CROSS JOIN JSON_TABLE(
        CONCAT('["', REPLACE(REPLACE(pr.extras, ' ', ''), ',', '","'), '"]'),
        '$[*]' COLUMNS (topping_id VARCHAR(10) PATH '$')
    ) AS jt
    JOIN pizza_toppings AS pt
      ON pt.topping_id = CAST(jt.topping_id AS UNSIGNED)
    WHERE pr.extras IS NOT NULL
    GROUP BY pr.record_id
)
SELECT
    pr.order_id,
    pr.customer_id,
    CONCAT(
        REPLACE(pn.pizza_name, 'Meatlovers', 'Meat Lovers'),
        COALESCE(CONCAT(' - Exclude ', el.exclusion_list), ''),
        COALESCE(CONCAT(' - Extra ', xl.extra_list), '')
    ) AS order_item
FROM pizza_records AS pr
JOIN pizza_names AS pn USING (pizza_id)
LEFT JOIN exclusion_lists AS el USING (record_id)
LEFT JOIN extra_lists AS xl USING (record_id)
ORDER BY pr.order_id, pr.customer_id, pr.pizza_id, pr.record_id;
-- ============================================================
-- Danny's Diner | 8 Week SQL Challenge - Case Study #1
-- 文件: dannys_diner.sql
-- 方言: PostgreSQL 13
-- ============================================================
-- 数据表:
--   dannys_diner.sales   (customer_id, order_date, product_id)
--   dannys_diner.menu    (product_id, product_name, price)
--   dannys_diner.members (customer_id, join_date)
-- ============================================================


-- ============================================================
-- Q1. What is the total amount each customer spent at the restaurant?
-- 每位顾客在餐厅消费的总金额
-- ============================================================

-- 思路:
-- [按顾客分组排序，然后累加计算总消费额]

-- SQL:
SELECT
    s.customer_id,
    SUM(m.price) AS total_pay
FROM dannys_diner.sales AS s
JOIN dannys_diner.menu AS m
    ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY s.customer_id;

-- 结果:
-- A = 76
-- B = 74
-- C = 36


-- ============================================================
-- Q2. How many days has each customer visited the restaurant?
-- 每位顾客到店的天数
-- ============================================================

-- 思路:
-- [按顾客分组，计算天数行数，去除相同的]

-- SQL:
SELECT
    s.customer_id,
    COUNT(DISTINCT s.order_date) AS total_days
FROM dannys_diner.sales AS s
GROUP BY s.customer_id
ORDER BY s.customer_id;

-- 结果:
-- A = 4
-- B = 6
-- C = 2


-- ============================================================
-- Q3. What was the first item from the menu purchased by each customer?
-- 每位顾客最早购买的商品
-- ============================================================

-- 思路:
-- [先统计，再排名，最后选择第一，使用窗口函数,查询时要排除相同的，避免点一样的]

-- SQL:
WITH ranked_orders AS (
    SELECT
        s.customer_id,
        s.order_date,
        m.product_name,
        DENSE_RANK() OVER (
            PARTITION BY s.customer_id
            ORDER BY s.order_date
        ) AS date_rank
    FROM dannys_diner.sales AS s
    JOIN dannys_diner.menu AS m
        ON s.product_id = m.product_id
)
SELECT DISTINCT
    customer_id,
    product_name
FROM ranked_orders
WHERE date_rank = 1
ORDER BY customer_id, product_name;

-- 结果:
-- A = curry, sushi
-- B = curry
-- C = ramen


-- ============================================================
-- Q4. What is the most purchased item on the menu and how many times
-- was it purchased by all customers?
-- 全店最畅销商品及其购买次数
-- ============================================================

-- 思路:
-- [根据商品分组，用行数来计算销量，最后销量降序查询第一]

-- SQL:
SELECT
    m.product_name,
    COUNT(*) AS total_product
FROM dannys_diner.sales AS s
JOIN dannys_diner.menu AS m
    ON s.product_id = m.product_id
GROUP BY m.product_name
ORDER BY total_product DESC
LIMIT 1;

-- 结果:
-- ramen = 8 次


-- ============================================================
-- Q5. Which item was the most popular for each customer?
-- 每位顾客购买次数最多的商品
-- ============================================================

-- 思路:
-- [先统计，按照顾客和产品分组，然后根据统计的降序排名，查询选择第一]

-- SQL:
WITH customer_item_counts AS (
    SELECT
        s.customer_id,
        m.product_name,
        COUNT(*) AS order_count
    FROM dannys_diner.sales AS s
    JOIN dannys_diner.menu AS m
        ON s.product_id = m.product_id
    GROUP BY s.customer_id, m.product_name
),
ranked_items AS (
    SELECT
        customer_id,
        product_name,
        order_count,
        RANK() OVER (
            PARTITION BY customer_id
            ORDER BY order_count DESC
        ) AS item_rank
    FROM customer_item_counts
)
SELECT
    customer_id,
    product_name,
    order_count
FROM ranked_items
WHERE item_rank = 1
ORDER BY customer_id, product_name;

-- 结果:
-- A = ramen（3 次）
-- B = curry、ramen、sushi（各 2 次，并列）
-- C = ramen（3 次）


-- ============================================================
-- Q6. Which item was purchased first by the customer
-- after they became a member?
-- 成为会员后首次购买的商品
-- ============================================================

-- 思路:
-- [跟第五题类似，多加一个日期限制条件]

-- SQL:
WITH ranked_orders AS (
    SELECT
        s.customer_id,
        m.product_name,
        DENSE_RANK() OVER (
            PARTITION BY s.customer_id
            ORDER BY s.order_date
        ) AS date_rank
    FROM dannys_diner.sales AS s
    JOIN dannys_diner.menu AS m
        ON s.product_id = m.product_id
    JOIN dannys_diner.members AS mb
        ON s.customer_id = mb.customer_id
    WHERE s.order_date >= mb.join_date
)
SELECT DISTINCT
    customer_id,
    product_name
FROM ranked_orders
WHERE date_rank = 1
ORDER BY customer_id, product_name;

-- 结果:
-- A = curry
-- B = sushi


-- ============================================================
-- Q7. Which item was purchased just before the customer
-- became a member?
-- 成为会员前最后购买的商品
-- ============================================================

-- 思路:
-- [相对于第六题，在排序处改为倒序，日期条件相反即可]

-- SQL:
WITH ranked_orders AS (
    SELECT
        s.customer_id,
        m.product_name,
        DENSE_RANK() OVER (
            PARTITION BY s.customer_id
            ORDER BY s.order_date DESC
        ) AS date_rank
    FROM dannys_diner.sales AS s
    JOIN dannys_diner.menu AS m
        ON s.product_id = m.product_id
    JOIN dannys_diner.members AS mb
        ON s.customer_id = mb.customer_id
    WHERE s.order_date < mb.join_date
)
SELECT DISTINCT
    customer_id,
    product_name
FROM ranked_orders
WHERE date_rank = 1
ORDER BY customer_id, product_name;

-- 结果:
-- A = curry, sushi
-- B = sushi


-- ============================================================
-- Q8. What is the total items and amount spent for each member
-- before they became a member?
-- 每位会员入会前的购买件数和消费金额
-- ============================================================

-- 思路:
-- [用查行数计算总数，用求和计算金额，再加入日期限制]

-- SQL:
SELECT
    s.customer_id,
    COUNT(*) AS total_product,
    SUM(m.price) AS total_price
FROM dannys_diner.sales AS s
JOIN dannys_diner.menu AS m
    ON s.product_id = m.product_id
JOIN dannys_diner.members AS mb
    ON s.customer_id = mb.customer_id
WHERE s.order_date < mb.join_date
GROUP BY s.customer_id
ORDER BY s.customer_id;

-- 结果:
-- A = 2 件，25 美元
-- B = 3 件，40 美元


-- ============================================================
-- Q9. If each $1 spent equates to 10 points and sushi has a 2x
-- points multiplier - how many points would each customer have?
-- 每位顾客的积分
-- ============================================================

-- 思路:
-- [用case when来分类条件]

-- SQL:
SELECT
    s.customer_id,
    SUM(
        CASE
            WHEN m.product_name = 'sushi' THEN m.price * 20
            ELSE m.price * 10
        END
    ) AS total_points
FROM dannys_diner.sales AS s
JOIN dannys_diner.menu AS m
    ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY s.customer_id;

-- 结果:
-- A = 860
-- B = 940
-- C = 360


-- ============================================================
-- Q10. In the first week after a customer joins the program
-- (including their join date) they earn 2x points on all items,
-- not just sushi - how many points do customer A and B have
-- at the end of January?
-- A、B 截至一月底的积分
-- ============================================================

-- 思路:
-- [跟第九题类似，额外加入日期约束]

-- SQL:
SELECT
    s.customer_id,
    SUM(
        CASE
            WHEN s.order_date >= mb.join_date
             AND s.order_date < mb.join_date + INTERVAL '7 days'
                THEN m.price * 20
            WHEN m.product_name = 'sushi'
                THEN m.price * 20
            ELSE m.price * 10
        END
    ) AS total_points
FROM dannys_diner.sales AS s
JOIN dannys_diner.menu AS m
    ON s.product_id = m.product_id
JOIN dannys_diner.members AS mb
    ON s.customer_id = mb.customer_id
WHERE s.order_date <= DATE '2021-01-31'
GROUP BY s.customer_id
ORDER BY s.customer_id;

-- 结果（常见题解口径）:
-- A = 1370
-- B = 820
--
-- 若只计算入会后的消费:
-- A = 1020
-- B = 320
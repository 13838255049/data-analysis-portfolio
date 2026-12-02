WITH ranked_events AS (
	SELECT
		s.plan_id,
		s.customer_id,
		s.start_date,
		row_number () over ( PARTITION BY customer_id ORDER BY start_date DESC, plan_id DESC ) AS recency_rank 
	FROM
		subscriptions AS s 
	WHERE
		s.start_date <= '2020-12-31' 
	),
	snapshot_counts AS (
	SELECT
		p.plan_id,
		p.plan_name,
		count(*) AS customer_count 
	FROM
		ranked_events AS re
		JOIN plans AS p USING ( plan_id ) 
	WHERE
		recency_rank = 1 
	GROUP BY
		p.plan_id,
		p.plan_name 
	),
	total AS ( SELECT count( DISTINCT customer_id ) AS total_customers FROM subscriptions ) SELECT
	sc.plan_id,
	sc.plan_name,
	sc.customer_count,
	concat( round( 100.0 * customer_count / total_customers, 1 ), '%' ) AS percentage 
FROM
	snapshot_counts AS sc
	CROSS JOIN total AS t 
GROUP BY
	sc.plan_id,
	sc.plan_name 
ORDER BY
	sc.plan_id
WITH joins AS ( SELECT customer_id, min( start_date ) AS join_date FROM subscriptions WHERE plan_id = 0 GROUP BY customer_id ),
annuals AS ( SELECT customer_id, min( start_date ) AS annual_date FROM subscriptions WHERE plan_id = 3 GROUP BY customer_id ) SELECT
count(*) AS counts,
round( avg( datediff( a.annual_date, j.join_date ) ), 2 ) AS avg_days_to_annual 
FROM
	annuals AS a
	JOIN joins AS j USING (
	customer_id)
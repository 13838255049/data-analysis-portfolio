WITH joins AS ( SELECT customer_id, MIN( start_date ) AS join_date FROM subscriptions WHERE plan_id = 0 GROUP BY customer_id ),
annuals AS ( SELECT customer_id, MIN( start_date ) AS annual_date FROM subscriptions WHERE plan_id = 3 GROUP BY customer_id ),
annual_journeys AS ( SELECT DATEDIFF( a.annual_date, j.join_date ) AS day_count FROM joins AS j JOIN annuals AS a USING ( customer_id ) ),
periods AS ( SELECT day_count, CEIL( day_count / 30.0 ) AS period_number FROM annual_journeys ) SELECT
( period_number - 1 ) * 30 + 1 AS period_start_day,
period_number * 30 AS period_end_day,
COUNT(*) AS customer_count 
FROM
	periods 
GROUP BY
	period_number 
ORDER BY
	period_number;
```
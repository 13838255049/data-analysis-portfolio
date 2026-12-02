SELECT
	count( DISTINCT customer_id ) AS annual_upgrades_in_2020 
FROM
	subscriptions 
WHERE
	plan_id = 3 
	AND start_date BETWEEN '2020-01-01' 
	AND '2020-12-31'
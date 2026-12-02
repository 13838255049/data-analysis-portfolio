select 	
     customer_id,
		 group_concat(
		 concat(plan_name,' (',date_format(start_date,'%Y-%m-%d'),')')
		 order by start_date,plan_id
		 separator' -> '
		 )as onboarding_journey
from subscriptions
join plans using(plan_id)
GROUP BY customer_id
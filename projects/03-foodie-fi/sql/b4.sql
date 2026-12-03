select
     count(distinct s.customer_id)as ever_churned_customers,
		 concat(round(
		      100.0*count(distinct s.customer_id)
					/(
					 select count(distinct customer_id)
					 from subscriptions
					 ),1
					 ),'%')as ever_churn_rate
from subscriptions as s
where s.plan_id = 4

select 
    date_sub(
		     s.start_date,
				 interval dayofmonth(s.start_date) -1 day
	  )as month_start,
		count(*) as trial_starts
from subscriptions as s
join plans using(plan_id)
where plan_name='trial'
group by month_start
order by month_start
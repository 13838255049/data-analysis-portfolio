select 
    p.plan_id,
		p.plan_name,
		count(*) as event_count
from subscriptions as s
join plans as p using (plan_id)
where s.start_date>='2021-01-01'
group by p.plan_id,p.plan_name
order by p.plan_id
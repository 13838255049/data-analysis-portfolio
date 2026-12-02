with excluded_ingredients as(
select co.order_id,
cast(jt.topping_id as unsigned)as topping_id
from v_customer_orders as co
cross join json_table(
concat('["',replace(replace(co.exclusions,' ',''),',','","'),'"]'),
'$[*]' columns (topping_id varchar (10)path '$')
)as jt
where co.exclusions is not NULL
),
counts as(
select pt.topping_name,
count(*)as times_added
from excluded_ingredients as ei
join pizza_toppings as pt using(topping_id)
group by pt.topping_name
),
ranked as(
select topping_name,times_added,dense_rank()over(order by times_added desc)as rnk
from counts
)
select topping_name,times_added
from ranked
where rnk=1
order by topping_name
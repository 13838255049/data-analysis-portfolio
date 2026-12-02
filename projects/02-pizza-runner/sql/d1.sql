select sum(case co.pizza_id when 1 then 12 when 2 then 10 end)as total_price
from v_customer_orders as co
join v_runner_orders as ro using(order_id)
where ro.cancellation is Null
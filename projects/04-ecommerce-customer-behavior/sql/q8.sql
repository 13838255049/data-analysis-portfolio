with item_counts as(
select category,item_purchased,
       count(customer_id)as total_customers,
row_number()over(
partition by category
order by count(customer_id)desc,item_purchased)
as item_rank
from customer
group by category,item_purchased
)
select item_rank,category,item_purchased,total_customers
from item_counts
where item_rank<=3
order by category,item_rank

select shipping_type,count(*)as transactions,
round(avg(purchase_amount),2)as average_purchase_amount
from customer
where shipping_type in ('Standard','Express')
group by shipping_type
order by average_purchase_amount desc
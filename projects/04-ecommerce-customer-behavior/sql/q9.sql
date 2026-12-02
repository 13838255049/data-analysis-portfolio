select subscription_status,count(customer_id)as repeat_buyers
from customer
where previous_purchases>5
group by subscription_status
order by repeat_buyers desc
select gender,sum(purchase_amount)as revenue
from customer
group by gender
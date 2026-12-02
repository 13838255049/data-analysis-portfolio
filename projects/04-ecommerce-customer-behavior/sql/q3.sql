select  item_purchased,round(avg(review_rating),2)as "Average Product Rating"
from customer
group by item_purchased
order by avg(review_rating) desc
limit 5
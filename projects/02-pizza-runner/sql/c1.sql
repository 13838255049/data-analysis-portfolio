with recipe_ingredients as(
select pr.pizza_id,
 cast(jt.topping_id as unsigned)as topping_id
 from pizza_recipes as pr
 cross join json_table(
 concat(
 '["',replace(replace(pr.toppings,' ',''),',','","'),'"]'),
 '$[*]' COLUMNS (topping_id varchar(10) path '$')
 )as jt
 )
select pn.pizza_name,
group_concat(pt.topping_name order by lower(pt.topping_name) separator', ')as standard_ingredients
from recipe_ingredients as ri
join pizza_names as pn using(pizza_id)
join pizza_toppings as pt using(topping_id)
group by pn.pizza_name
order by pn.pizza_name

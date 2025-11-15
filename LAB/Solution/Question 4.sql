
select * from order_details
select * from pizzas

--Question 4
--Identify the most common pizza size ordered.
select pizzas.size , count(order_details.order_details_id) as Total_count_size
from order_details join pizzas 
on pizzas.pizza_id = order_details.pizza_id
group by pizzas.size
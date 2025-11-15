select * from orders
select * from order_details
select * from pizzas
select * from pizza_types
--Question 3
--Identify the highest-priced pizza.
select top 1 pizza_types.name as Pizza_name, round(pizzas.price,2) as Pizza_price
from pizza_types join pizzas
on pizzas.pizza_type_id =pizza_types.pizza_type_id
order by pizzas.price desc 
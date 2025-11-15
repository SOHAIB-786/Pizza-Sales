
select * from order_details
select * from pizzas
select * from pizza_types
--Question 5
--List the top 5 most ordered pizza types along with their quantities.

select top 5 pizza_types.name,cast(sum(order_details.quantity) as  int) as quantity
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id=pizzas.pizza_id
group by pizza_types.name
order by quantity desc

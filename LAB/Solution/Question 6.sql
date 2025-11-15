select * from orders
select * from pizzas
select * from order_details
select * from pizza_types
--Question 6
--Join the necessary tables to find the total quantity of each pizza category ordered.
select pizza_types.category , cast(sum(order_details.quantity) as int) as quantity
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details 
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.category 
order by quantity
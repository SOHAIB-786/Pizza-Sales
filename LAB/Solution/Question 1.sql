select * from orders
select * from order_details
select * from pizzas
select * from pizza_types

--Question 1 
--Retrieve the total number of orders placed.
select count(order_id) as total_orders
from orders


select sum(order_details.quantity*pizzas.price) as total_sales
from order_details join pizzas
on pizzas.pizza_id=order_details.pizza_id
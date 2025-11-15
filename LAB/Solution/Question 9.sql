select * from orders
select * from order_details
select * from pizzas
select * from pizza_types
--Question 9
--.Group the orders by date and calculate the average number of pizzas ordered per day.
select avg(quantity) from 
(select  orders.date, cast(sum(order_details.quantity) as int) as quantity
from orders join order_details
on orders.order_id = order_details.order_id
group by orders.date) as order_quantity
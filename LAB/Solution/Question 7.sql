select * from orders
select * from order_details
select * from pizzas
select * from pizza_types
--Question 7
--.Determine the distribution of orders by hour of the day.

select  DATEPART(hour,time) as order_time  , count(order_id) as orders from orders
group by DATEPART(hour,time) order by order_time 
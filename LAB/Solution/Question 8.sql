select * from orders
select * from order_details
select * from pizzas
select * from pizza_types
--Question 8
--.Join relevant tables to find the category-wise distribution of pizzas.


select category , count(name) as name
from pizza_types
group by category
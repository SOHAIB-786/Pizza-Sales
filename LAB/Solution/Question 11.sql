select * from orders
select * from order_details
select * from pizzas
select * from pizza_types
--Question 11
--.Calculate the percentage contribution of each pizza type to total revenue.
SELECT 
    pt.category,
    ROUND(
        (SUM(od.quantity * p.price) * 100.0) /
        (SELECT SUM(od2.quantity * p2.price)
         FROM order_details od2
         JOIN pizzas p2 ON od2.pizza_id = p2.pizza_id)
    , 2) AS revenue_percentage
FROM pizza_types pt
JOIN pizzas p ON p.pizza_type_id = pt.pizza_type_id
JOIN order_details od ON od.pizza_id = p.pizza_id
GROUP BY pt.category
ORDER BY revenue_percentage DESC;

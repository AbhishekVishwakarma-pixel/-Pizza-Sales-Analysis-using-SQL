#Retrieve the total number of orders placed.

select count(order_id) as total_orders
from orders;

#Calculate the total revenue generated from pizza sales.

select round(sum(od.quantity*P.price),2)as total_sales
from order_details as od
join pizzas as P
using(pizza_id);




#Identify the highest-priced pizza.

select pt.name,P.price
from pizza_types as pt
join pizzas as P
using(pizza_type_id)
order by price desc
limit 1;


#Identify the most common pizza size ordered.

select P.size,count(od.order_details_id) as total_orders 
from pizzas as P
join order_details as od
using(pizza_id)
group by P.size
order by total_orders desc limit 1;


#List the top 5 most ordered pizza types along with their quantities.

 select pt.name,sum(od.quantity) as total_quantity
from pizzas as P
join pizza_types as pt
using(pizza_type_id)
join order_details as od
using(pizza_id)
group by 1
order by count(od.order_details_id) desc limit 5;

#Join the necessary tables to find the total quantity of each pizza category ordered.
select pt.category,sum(od.quantity)
from pizza_types as pt
join pizzas as P
using(pizza_type_id)
join order_details as od
using(pizza_id)
group by pt.category;

#Determine the distribution of orders by hour of the day.
select hour(O.order_time) as ordering_hour,count(distinct O.order_id) as total_orders
from orders as O
join order_details as od
using(order_id)
group by ordering_hour
order by ordering_hour asc;


#Join relevant tables to find the category-wise distribution of pizzas.
select pt.category,sum(od.quantity) as pizza_quantity
from order_details as od 
join pizzas as P
using(pizza_id)
join pizza_types as pt
using(pizza_type_id)
group by pt.category;

#Group the orders by date and calculate the average number of pizzas ordered per day.
with cte as(select distinct O.order_date as order_date,sum(od.quantity) as total_pizza
from orders as O
join order_details as od
using(order_id)
group by 1)
select round(AVG(total_pizza),2)
from cte;

#Determine the top 3 most ordered pizza types based on revenue.
select pt.name,round(sum(od.quantity*P.price),2) as revenue
from pizza_types as pt
join pizzas as P
using(pizza_type_id)
join order_details as od
using(pizza_id)
group by pt.name
order by sum(od.quantity*P.price) desc
limit 3;

#Calculate the percentage contribution of each pizza type to total revenue.
with cte2 as(select pt.name,sum(od.quantity*P.price)as total_revenue
from order_details as od
join pizzas as P
using(pizza_id)
join pizza_types as pt
using(pizza_type_id)
group by pt.name)
select name,round(total_revenue/sum(total_revenue)over()*100,2) as percentage_share
from cte2 order by percentage_share desc;


#Analyze the cumulative revenue generated over time.
with cte3 as(select O.order_date,round(sum(od.quantity*P.price),2) as revenue_of_that_day
from order_details as od
join orders as O
using (order_id)
join pizzas as P
using(pizza_id)
group by O.order_date)
select *,round(sum(revenue_of_that_day)over(order by order_date asc),2) as Cumulative_total
from cte3;


#Determine the top 3 most ordered pizza types based on revenue for each pizza category.
with cte4 as (select pt.category,pt.name,sum(od.quantity*P.price) as revenue,row_number()over(partition by pt.category order by sum(od.quantity*P.price) desc) as rn
from order_details as od 
join pizzas as P
using(pizza_id) 
join pizza_types as pt
using(pizza_type_id)
group by pt.category,pt.name)
select category,name,round(revenue,2) as revenue
from cte4
where rn<4
order by category,revenue desc;